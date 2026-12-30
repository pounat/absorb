import 'dart:async';

import 'package:absorb/services/audnext/client.dart';
import 'package:absorb/services/audnext/completion.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Site extends Fake implements AudnextClient {
  @override
  bool closed = false;
  @override
  String scope = 'reader';
  int revision = 7;
  bool completed = false, dropReply = false;
  final writes = <(String?, Json)>[];
  final receipts = <String?, Json>{};

  Json get status => {
    'item_id': 'book',
    'revision': revision,
    'completed': completed,
  };

  @override
  Future<void> ready() async {}

  @override
  Future<Json> get(String path, [Map<String, String>? query]) async {
    expect(path, '/items/book/completion');
    return status;
  }

  @override
  Future<Json> request(
    String method,
    String path, {
    Json? body,
    Map<String, String>? query,
    String? key,
  }) async {
    expect(method, 'PUT');
    expect(path, '/items/book/completion');
    writes.add((key, body!));
    if (receipts.containsKey(key)) return receipts[key]!;
    if (revision != body['expected_revision']) {
      throw const AudnextError(409, 'REVISION_MISMATCH', 'stale');
    }
    revision++;
    completed = body['completed'];
    receipts[key] = status;
    if (dropReply) throw TimeoutException('lost');
    return status;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _Site site;
  late SharedPreferences prefs;
  late AudnextCompletion changes;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    site = _Site();
    changes = AudnextCompletion(site);
    await changes.refresh('book');
  });

  test(
    'offline finish and unmark survive restart on the same device',
    () async {
      await prefs.setBool('manual_offline_mode', true);
      await changes.set('book', true);
      await changes.set('book', false);
      await changes.retry();
      expect(site.writes, isEmpty);
      await prefs.setBool('manual_offline_mode', false);
      await AudnextCompletion(_Site()..scope = 'other').retry();
      expect(
        prefs.getStringList('audnext.completion.reader.book'),
        hasLength(2),
      );
      await AudnextCompletion(site).retry();
      expect(site.writes.map((w) => w.$2), [
        {'expected_revision': 7, 'completed': true},
        {'expected_revision': 8, 'completed': false},
      ]);
      expect(site.revision, 9);
      expect(prefs.containsKey('audnext.completion.reader.book'), false);
    },
  );

  test('a lost response replays the same key, body and revision', () async {
    site.dropReply = true;
    await changes.set('book', true);
    await AudnextCompletion(site).retry();
    expect(site.writes.first.$1, isNotNull);
    expect(site.writes.first.$1, site.writes.last.$1);
    expect(site.writes.first.$2, site.writes.last.$2);
    expect(site.revision, 8);
    expect(site.completed, true);
    expect(prefs.containsKey('audnext.completion.reader.book'), false);
  });

  test(
    'a newer remote revision is never overwritten by offline edits',
    () async {
      await prefs.setBool('manual_offline_mode', true);
      await changes.set('book', true);
      site.revision = 9;
      await prefs.setBool('manual_offline_mode', false);
      await changes.retry();
      await changes.retry();
      expect(site.writes, hasLength(1));
      expect(site.completed, false);
      await changes.set('book', true);
      expect(site.writes.last.$2['expected_revision'], 9);
      expect(site.revision, 10);
    },
  );
}
