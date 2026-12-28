import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'client.dart';

/// Completion has its own revision, independent of the playback branch.
/// A finished book can be unmarked again before the phone gets back online.
/// Keep the exact sequence of idempotent writes across ambiguous responses.
class AudnextCompletion {
  final AudnextClient client;
  final _writes = <String, Future<void>>{};
  late final String _prefix = 'audnext.completion.${client.scope}.';
  AudnextCompletion(this.client);

  /// Remember the revision the listener saw, including for a downloaded
  /// book that may finish without a network connection.
  Future<Json> refresh(String id) async {
    final status = await client.get('/items/$id/completion');
    await _remember(id, status);
    return status;
  }

  Future<void> _remember(String id, Json status) async {
    if (status['item_id'] != id ||
        status['completed'] is! bool ||
        status['revision'] is! int)
      throw const FormatException('Invalid completion');
    final prefs = await SharedPreferences.getInstance();
    final key = 'audnext.status.${client.scope}.$id';
    final previous = prefs.getString(key);
    if (previous != null &&
        jsonDecode(previous)['revision'] >= status['revision'])
      return;
    if (!await prefs.setString(key, jsonEncode(status))) {
      throw StateError('Could not store completion state');
    }
  }

  bool isFinished(SharedPreferences prefs, String id) {
    final last =
        prefs.getStringList('$_prefix$id')?.lastOrNull ??
        prefs.getString('audnext.status.${client.scope}.$id');
    return last != null && jsonDecode(last)['completed'] == true;
  }

  Future<void> retry({String? itemId}) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('manual_offline_mode') == true) return;
    for (final key in prefs.getKeys().where((key) => key.startsWith(_prefix))) {
      if (client.closed) return;
      final id = key.substring(_prefix.length);
      if (itemId != null && id != itemId) continue;
      try {
        await _run(id, null);
      } catch (_) {
        // Other books may still be accessible.
      }
    }
  }

  Future<void> set(String id, bool completed) => _run(id, completed);

  Future<void> _run(String id, bool? desired) {
    final previous = _writes[id] ?? Future<void>.value();
    final call = previous.catchError((_) {}).then((_) => _update(id, desired));
    _writes[id] = call;
    return call.whenComplete(() {
      if (identical(_writes[id], call)) _writes.remove(id);
    });
  }

  Future<void> _update(String id, bool? desired) async {
    await client.ready();
    final prefs = await SharedPreferences.getInstance();
    final offline = prefs.getBool('manual_offline_mode') == true;
    final key = '$_prefix$id';
    final pending = prefs.getStringList(key) ?? [];
    Future<void> save() async {
      final saved = pending.isEmpty
          ? await prefs.remove(key)
          : await prefs.setStringList(key, pending);
      if (!saved) throw StateError('Could not store pending completion');
    }

    if (desired != null) {
      final cached = prefs.getString('audnext.status.${client.scope}.$id');
      final Json old;
      if (pending.isNotEmpty) {
        final last = jsonDecode(pending.last);
        old = {
          'revision': last['expected_revision'] + 1,
          'completed': last['completed'],
        };
      } else if (cached != null) {
        old = jsonDecode(cached);
      } else if (!offline) {
        old = await refresh(id);
      } else {
        throw const AudnextError(
          0,
          'NO_REVISION',
          'Connect to check completion first.',
        );
      }
      if (old['completed'] != desired) {
        pending.add(
          jsonEncode({
            'key': newId(),
            'expected_revision': old['revision'],
            'completed': desired,
          }),
        );
        await save();
      }
    }
    if (offline) return;
    while (pending.isNotEmpty) {
      final change = jsonDecode(pending.first) as Json;
      final token = change.remove('key');
      try {
        final result = await client.request(
          'PUT',
          '/items/$id/completion',
          body: change,
          key: token,
        );
        await _remember(id, result);
        pending.removeAt(0);
        await save();
      } on AudnextError catch (e) {
        if (e.code == 'REVISION_MISMATCH') {
          // Another device made a newer decision. Do not rebase old taps
          // onto that revision, even if there are several pending changes.
          await refresh(id);
          pending.clear();
          await save();
          rethrow;
        }
        if (e.status < 500 && e.status != 429) rethrow;
        return;
      } on TimeoutException {
        return;
      } on IOException {
        return;
      } on http.ClientException {
        return;
      }
    }
  }
}
