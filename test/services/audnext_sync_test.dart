import 'dart:async';
import 'dart:convert';

import 'package:absorb/services/audnext/client.dart';
import 'package:absorb/services/audnext/mapper.dart';
import 'package:absorb/services/audnext/sync.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const timeline = {
  'media_version_id': 'v1',
  'duration_ms': 900000,
  'tracks': [
    {'track_id': 'track1', 'offset_ms': 0, 'duration_ms': 60029},
    {'track_id': 'track2', 'offset_ms': 60029, 'duration_ms': 839971},
  ],
};

final session = {
  'session_id': 'session',
  'item_id': 'item',
  'branch_id': 'branch',
  'media_version_id': 'v1',
  'device_id': 'device',
  'initial_base_revision': 7,
  'start_position': positionAt(timeline, 0),
};

class _Site extends Fake implements AudnextClient {
  @override
  final String scope;
  @override
  bool closed = false;
  final batches = <Json>[];
  final receipts = <String, Json>{};
  int queries = 0;
  bool dropReply = false, conflict = false, historyOnly = false;
  Json? decision;
  Completer<void>? wait;
  int closes = 0;

  _Site([this.scope = 'a']);

  @override
  Future<void> ready() async {}

  @override
  Future<Json> get(String path, [Map<String, String>? query]) async {
    if (path == '/sync/conflicts/one') {
      return {
        'conflict_id': 'one',
        'current': {'revision': 12},
        'current_media_version_id': 'v1',
      };
    }
    if (path == '/items/item')
      return {
        'permissions': {'play': true},
      };
    queries++;
    return receipts[path.split('/').last] ??
        (throw const AudnextError(404, 'NOT_FOUND', 'missing receipt'));
  }

  @override
  Future<Json> request(
    String method,
    String path, {
    Json? body,
    Map<String, String>? query,
    String? key,
  }) async {
    if (path == '/playback/sessions/session/close') {
      closes++;
      return {'state': 'closed'};
    }
    if (path == '/sync/conflicts/one/resolve') {
      decision = body!;
      historyOnly = body['choice'] == 'current';
      conflict = false;
      return {
        'conflict_id': 'one',
        'state': 'resolved',
        'next_base_revision': 13,
      };
    }
    if (path != '/sync/batches' || method != 'POST') throw StateError(path);
    final batch = body!;
    batches.add(batch);
    if (wait != null) await wait!.future;
    final events = rows(batch['events']);
    final receipt = receipts[batch['batch_id']] = {
      'durable': true,
      'batch_id': batch['batch_id'],
      'branch_id': batch['branch_id'],
      'base_revision': batch['base_revision'],
      'request_sha256': requestDigest(batch),
      'event_ids': events.map((e) => e['event_id']).toList(),
      'accepted_through_sequence': events.last['sequence'],
      'outcome': conflict
          ? 'conflict_pending'
          : historyOnly
          ? 'history_only'
          : 'applied',
      'next_base_revision': conflict ? null : batch['base_revision'] + 1,
      if (conflict) 'conflict_id': 'one',
    };
    if (dropReply) throw TimeoutException('reply lost');
    return receipt;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late SharedPreferences prefs;
  late _Site site;
  late AudnextSync sync;
  late AudnextRecorder recorder;
  const key = 'audnext.sync.a.branch';
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    site = _Site();
    sync = AudnextSync(site);
    await sync.open(session);
    recorder = AudnextRecorder(session, timeline, sync);
  });

  test('speed, pauses, seeks, long listening and track boundaries', () async {
    await recorder.record(0, action: 'play', speed: 2);
    await recorder.record(4000, elapsedMs: 2000);
    await recorder.record(60029, action: 'seek', elapsedMs: 50);
    await recorder.record(62029, action: 'pause', elapsedMs: 1000);
    await recorder.record(62029, action: 'play', speed: 1, elapsedMs: 60000);
    await recorder.record(322029, action: 'stop', elapsedMs: 260000);
    await sync.close('branch').timeout(const Duration(seconds: 2));
    expect(site.closes, 1);
    final batch = site.batches.single;
    final events = rows(batch['events']);
    var previous = session['start_position'];
    int total = 0;
    for (final (index, e) in events.indexed) {
      expect(e['sequence'], index + 1);
      if (e['action'] == 'listen') {
        expect(e['interval_start'], previous);
        expect(e['listened_ms'], inInclusiveRange(1, 120000));
        total += e['listened_ms'] as int;
      } else {
        expect(e.containsKey('listened_ms'), isFalse);
      }
      previous = e['position'];
    }
    expect(total, 263000);
    expect(
      events.firstWhere((e) => e['action'] == 'seek')['position']['track_id'],
      'track2',
    );
    expect(prefs.containsKey(key), isFalse);
    final ack = site.receipts.values.single;
    for (final change in [
      {'request_sha256': 'wrong'},
      {'event_ids': []},
      {'durable': false},
      {'accepted_through_sequence': 0},
      {'branch_id': 'other'},
      {'base_revision': 0},
    ]) {
      expect(matchesReceipt(batch, {...ack, ...change}), isFalse);
    }
  });

  test(
    'lost ack recovered by original device after restart, without re-posting',
    () async {
      site.dropReply = true;
      await recorder.record(0, action: 'play');
      await sync.flush('branch');
      final saved = jsonDecode(prefs.getString(key)!) as Json;
      expect(saved['batch'], site.batches.single);
      await AudnextSync(_Site('another-device')).retry();
      expect(prefs.containsKey(key), isTrue);
      await AudnextSync(site).retry();
      expect(site.closes, 1);
      expect(site.queries, 1);
      expect(site.batches, hasLength(1));
      expect(prefs.containsKey(key), isFalse);
    },
  );

  test(
    'events arriving during flush survive and use the new revision',
    () async {
      site.wait = Completer<void>();
      await recorder.record(0, action: 'play');
      final flushing = sync.flush('branch');
      await Future<void>.delayed(Duration.zero);
      await recorder.record(1000, action: 'pause', elapsedMs: 1000);
      final closing = sync.close('branch');
      site.wait!.complete();
      await Future.wait([
        flushing,
        closing,
      ]).timeout(const Duration(seconds: 2));
      expect(site.batches.map((e) => e['base_revision']), [7, 8]);
      expect(site.batches[1]['events'].first['sequence'], 2);
      expect(prefs.containsKey(key), isFalse);
    },
  );

  test(
    'release a download slot and resume its sequence across process deaths',
    () async {
      await prefs.remove(key);
      final q = AudnextSync(site);
      await q.open({
        ...session,
        'sync_deadline_at': DateTime.now()
            .toUtc()
            .add(const Duration(days: 2))
            .toIso8601String(),
      }, offline: true);
      await q.close('branch');
      expect(site.closes, 1);
      await prefs.setBool('manual_offline_mode', true);
      final rec = AudnextRecorder(q.offlineBranch('item', 'v1')!, timeline, q);
      await rec.record(40000, action: 'play');
      await rec.record(43000, action: 'stop', elapsedMs: 3000);
      await q.close('branch');
      expect(site.batches, isEmpty);
      final restored = AudnextSync(site);
      await restored.init();
      expect(
        restored.offlineBranch('item', 'v1')!['start_position']['book_ms'],
        43000,
      );
      expect(restored.offlineBranch('item', 'v2'), isNull);
      await prefs.setBool('manual_offline_mode', false);
      await restored.retry();
      final second = AudnextRecorder(
        restored.offlineBranch('item', 'v1')!,
        timeline,
        restored,
      );
      await second.record(43000, action: 'play');
      await restored.flush('branch');
      expect(site.batches.last['base_revision'], 8);
      expect(site.batches.last['events'].single['sequence'], 4);
      expect(site.closes, 1);
      await restored.releaseDownload('item');
      expect(prefs.containsKey(key), false);
    },
  );

  test('one malformed local record cannot hide other pending events', () async {
    await prefs.setString('audnext.sync.a.invalid', '[');
    await prefs.setString('audnext.sync.a.array', '[]');
    await prefs.setInt('audnext.sync.a.integer', 123);
    await recorder.record(0, action: 'play');
    await AudnextSync(site).retry();
    expect(site.batches, hasLength(1));
    expect(prefs.containsKey(key), false);
  });

  for (final choice in ['branch', 'current']) {
    test(
      'defer then choose $choice on fresh user intent, preserving history',
      () async {
        site.conflict = true;
        String? answer;
        final q = AudnextSync(site, choosePosition: (_) async => answer)
          ..limit = 1;
        // Use a clean store for a separate playback branch.
        await prefs.remove(key);
        await q.open(session);
        final rec = AudnextRecorder(session, timeline, q);
        await rec.record(0, action: 'play');
        await rec.record(1000, action: 'pause', elapsedMs: 1000);
        await q.flush('branch');
        expect(site.decision, isNull);
        expect(site.batches.length, 1);
        answer = choice;
        await q.retry(itemId: 'item');
        await q.close('branch');
        expect(site.decision, {
          'choice': choice,
          'expected_revision': 12,
          'expected_media_version_id': 'v1',
        });
        expect(site.batches[1]['base_revision'], 13);
        expect(site.batches[1]['events'].first['action'], 'listen');
        expect(site.historyOnly, choice == 'current');
        expect(prefs.containsKey(key), isFalse);
      },
    );
  }
}
