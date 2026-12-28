import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

import 'client.dart';
import 'completion.dart';
import 'mapper.dart';

Object? _ordered(Object? value) {
  if (value is Json) {
    final keys = value.keys.toList()..sort();
    return {for (final key in keys) key: _ordered(value[key])};
  }
  if (value is List) return value.map(_ordered).toList();
  return value;
}

String requestDigest(Json batch) => digest(jsonEncode(_ordered(batch)));

bool matchesReceipt(Json batch, Json receipt) {
  final events = rows(batch['events']);
  final ids = receipt['event_ids'];
  return receipt['durable'] == true &&
      receipt['batch_id'] == batch['batch_id'] &&
      receipt['branch_id'] == batch['branch_id'] &&
      receipt['base_revision'] == batch['base_revision'] &&
      receipt['request_sha256'] == requestDigest(batch) &&
      events.isNotEmpty &&
      receipt['accepted_through_sequence'] == events.last['sequence'] &&
      ids is List &&
      ids.length == events.length &&
      events.indexed.every((entry) => ids[entry.$1] == entry.$2['event_id']) &&
      switch (receipt['outcome']) {
        'applied' || 'history_only' => receipt['next_base_revision'] is int,
        'conflict_pending' =>
          receipt['next_base_revision'] == null &&
              receipt['conflict_id'] is String,
        _ => false,
      };
}

/// Pending events belong to the original login's device, edition and branch.
/// Keep the exact batch until its durable receipt has been checked, including
/// when new events arrive while the previous request is still in flight.
class AudnextSync {
  final AudnextClient client;
  late final completion = AudnextCompletion(client);
  final Future<String?> Function(Json conflict)? choosePosition;
  int limit = 100;
  final Map<String, Json> _branches = {};
  final Map<String, Future<void>> _sending = {};
  Future<void>? _loading;
  Future<void> _writes = Future.value();
  final _deferred = <String>{};
  AudnextSync(this.client, {this.choosePosition});

  late final String _prefix = 'audnext.sync.${client.scope}.';

  Future<void> _save(Json branch) {
    final key = '$_prefix${branch['id']}';
    final remove =
        branch['closed'] == true &&
        branch['offline'] == null &&
        branch['events'].isEmpty &&
        branch['conflict'] == null;
    final snapshot = remove ? null : jsonEncode(branch);
    _writes = _writes.catchError((_) {}).then((_) async {
      final prefs = await SharedPreferences.getInstance();
      final saved = snapshot == null
          ? await prefs.remove(key)
          : await prefs.setString(key, snapshot);
      if (!saved) throw StateError('Could not save Audnext listening events');
    });
    if (remove) _branches.remove(branch['id']);
    return _writes;
  }

  Future<void> _restore() async {
    await client.ready();
    final prefs = await SharedPreferences.getInstance();
    for (final key in prefs.getKeys().where((key) => key.startsWith(_prefix))) {
      final data = prefs.get(key);
      if (data is! String) continue;
      try {
        final branch = jsonDecode(data);
        if (branch is! Json ||
            branch['next'] is! int ||
            branch['revision'] is! int ||
            branch['item'] is! String ||
            key != '$_prefix${branch['id']}' ||
            branch['events'] is! List ||
            branch['session'] is! String ||
            branch['id'] is! String)
          continue;
        _branches[branch['id']] = branch;
        // A process death may have left the last lease open.
        branch['closing'] = true;
      } on FormatException {
        // One damaged record must not prevent all other books from opening.
      }
    }
  }

  Future<void> init() => _loading ??= _restore();

  Future<void> retry({String? itemId}) async {
    if (client.closed) return;
    await init();
    if (client.closed) return;
    await completion.retry(itemId: itemId);
    final pending = _branches.values.toList();
    for (final branch in pending) {
      if (client.closed) break;
      if (itemId != null) {
        if (itemId != branch['item']) continue;
        // A deliberate new play gives a deferred decision another chance.
        _deferred.remove(branch['conflict']);
      }
      await flush(branch['id']);
    }
  }

  // Download authorization and the event sync window are independent.
  // Keep the sequence, last position and base revision even after releasing
  // a prepared session's playback slot and receiving all pending receipts.
  Json? offlineBranch(String item, String version) {
    for (final branch in _branches.values) {
      final session = branch['offline'] as Json?;
      if (session == null ||
          branch['item'] != item ||
          session['media_version_id'] != version)
        continue;
      if (branch['historyOnly'] == true ||
          branch['expired'] == true ||
          DateTime.parse(session['sync_deadline_at']).isBefore(DateTime.now()))
        return null;
      return {
        ...session,
        'start_position': branch['position'] ?? session['start_position'],
        'base_revision': branch['revision'],
        'unconfirmed':
            branch['events'].isNotEmpty || branch['conflict'] != null,
      };
    }
    return null;
  }

  Future<void> releaseDownload(String item) async {
    for (final branch in _branches.values.toList()) {
      if (branch['item'] != item || branch['offline'] == null) continue;
      branch.remove('offline');
      await _save(branch);
    }
  }

  Future<void> open(Json session, {bool offline = false}) async {
    await init();
    final id = session['branch_id'];
    if (_branches.containsKey(id)) return;
    if (offline) await releaseDownload(session['item_id']);
    final branch = <String, dynamic>{
      'id': id,
      'session': session['session_id'],
      'item': session['item_id'],
      'revision': session['initial_base_revision'],
      'events': <Json>[],
      'next': 1,
      if (offline) 'offline': session,
    };
    _branches[id] = branch;
    await _save(branch);
  }

  Future<void> enqueue(String id, List<Json> points) async {
    final branch = _branches[id];
    if (branch == null ||
        (branch['closing'] == true && branch['offline'] == null))
      return;
    for (final point in points) {
      point['sequence'] = branch['next']++;
      branch['events'].add(point);
      if (branch['offline'] != null) branch['position'] = point['position'];
    }
    await _save(branch);
  }

  Future<void> close(String id) async {
    final branch = _branches[id];
    if (branch == null) return;
    branch['closing'] = true;
    await _save(branch);
    // Stop and account switch must remain responsive on a dead connection.
    // An in-flight request still owns this persisted branch until confirmed.
    await flush(id).timeout(const Duration(seconds: 3), onTimeout: () {});
  }

  Future<void> flush(String id) async {
    final existing = _sending[id];
    if (existing != null) {
      await existing;
      if (!_branches.containsKey(id)) return;
    }
    final branch = _branches[id];
    if (branch == null || client.closed || branch['expired'] == true) return;
    await (_sending[id] ??= _drain(branch).whenComplete(() {
      _sending.remove(id);
    }));
  }

  Future<void> _closeLease(Json branch) async {
    if (branch['closing'] != true || branch['closed'] == true) return;
    await client.request(
      'POST',
      '/playback/sessions/${branch['session']}/close',
    );
    branch['closed'] = true;
    await _save(branch);
  }

  Future<void> _drain(Json branch) async {
    try {
      await _writes;
      if ((await SharedPreferences.getInstance()).getBool(
            'manual_offline_mode',
          ) ==
          true)
        return;
      await _closeLease(branch);
      while (!client.closed) {
        if (branch['conflict'] != null && !await _resolve(branch)) return;
        final queue = branch['events'] as List;
        if (queue.isEmpty) break;
        final retry = branch['batch'] != null;
        final batch = branch['batch'] ??= <String, dynamic>{
          'batch_id': newId(),
          'branch_id': branch['id'],
          'base_revision': branch['revision'],
          'events': queue.take(limit.clamp(1, 100)).toList(),
        };
        await _save(branch);
        Json? ack;
        if (retry) {
          try {
            ack = await client.get('/sync/batches/${batch['batch_id']}');
          } on AudnextError catch (e) {
            if (e.status != 404) rethrow;
            // A receipt can also be hidden after loss of permission.
            final item = await client.get(
              '/items/${batch['events'][0]['item_id']}',
            );
            if (item['permissions']?['play'] != true) return;
          }
        }
        ack ??= await client.request('POST', '/sync/batches', body: batch);
        if (!matchesReceipt(batch, ack)) return;
        queue.removeRange(0, (batch['events'] as List).length);
        branch.remove('batch');
        if (ack['outcome'] == 'conflict_pending') {
          branch['conflict'] = ack['conflict_id'];
        } else {
          branch['revision'] = ack['next_base_revision'];
          if (ack['outcome'] == 'history_only') branch['historyOnly'] = true;
        }
        await _save(branch);
      }
      await _closeLease(branch);
    } on AudnextError catch (e) {
      if (e.status == 410) {
        branch['expired'] = true;
        await _save(branch);
      }
    } catch (_) {
      // Keep the saved batch for reconnect, the next tick or app restart.
    }
  }

  Future<bool> _resolve(Json branch) async {
    final id = branch['conflict'] as String;
    if (_deferred.contains(id)) return false;
    final path = '/sync/conflicts/$id';
    final conflict = await client.get(path);
    Json? answer = conflict['resolution'];
    if (answer == null) {
      if (conflict['current_media_version_id'] == null) return false;
      final choice = await choosePosition?.call(conflict);
      if (choice == null) {
        _deferred.add(id);
        return false;
      }
      if (client.closed || (choice != 'current' && choice != 'branch'))
        return false;
      answer = await client.request(
        'POST',
        '$path/resolve',
        key: newId(),
        body: {
          'expected_revision': conflict['current']['revision'],
          'expected_media_version_id': conflict['current_media_version_id'],
          'choice': choice,
        },
      );
    }
    if (answer['conflict_id'] != id ||
        answer['state'] != 'resolved' ||
        answer['next_base_revision'] is! int)
      return false;
    branch['revision'] = answer['next_base_revision'];
    if (answer['branch_mode'] == 'history_only') branch['historyOnly'] = true;
    branch.remove('conflict');
    await _save(branch);
    return true;
  }
}

/// Capture navigation at the player boundary. Wall time spent paused,
/// buffering or seeking must never become listening history.
class AudnextRecorder {
  final Json session;
  final Json timeline;
  final Stopwatch _clock = Stopwatch();
  final AudnextSync sync;
  late Json _last;
  bool _started = false;
  double _speed = 1;
  AudnextRecorder(this.session, this.timeline, this.sync) {
    _last = session['start_position'];
  }
  String get branch => session['branch_id'];

  Json _event(String action, Json point, {int? listened}) {
    final result = <String, dynamic>{
      for (final k in [
        'session_id',
        'device_id',
        'item_id',
        'media_version_id',
      ])
        k: session[k],
      'event_id': newId(),
      'action': action,
      'client_at': DateTime.now().toUtc().toIso8601String(),
      'position': point,
      if (listened != null) ...{
        'interval_start': _last,
        'listened_ms': listened,
      },
    };
    _last = point;
    return result;
  }

  Future<void> record(
    int ms, {
    String? action,
    double? speed,
    int? elapsedMs,
  }) async {
    final point = positionAt(timeline, ms);
    final now = point['book_ms'] as int;
    final before = _last['book_ms'] as int;
    final elapsed = elapsedMs ?? _clock.elapsedMilliseconds;
    final delta = now - before;
    final events = <Json>[];
    if (action == 'stop' && !_started) return;
    if (delta != 0 && action != 'play' && action != 'seek') {
      if (delta > 0 &&
          _clock.isRunning &&
          elapsed > 0 &&
          delta <= elapsed * _speed + 1500) {
        final time = min(elapsed, (delta / _speed).round()).clamp(1, delta * 8);
        final parts = (time / 120000).ceil();
        for (int i = 1; i <= parts; i++) {
          final end = positionAt(timeline, before + (delta * i ~/ parts));
          events.add(
            _event(
              'listen',
              end,
              listened: time * i ~/ parts - time * (i - 1) ~/ parts,
            ),
          );
        }
      } else if (_clock.isRunning && action == null) {
        events.add(_event('seek', point));
      }
    }
    if (action != null) events.add(_event(action, point));
    if (action == 'play') {
      _started = true;
      _clock.start();
    }
    if (action == 'pause' || action == 'stop') _clock.stop();
    _clock.reset();
    if (speed != null) _speed = speed;
    if (events.isNotEmpty) await sync.enqueue(branch, events);
  }
}
