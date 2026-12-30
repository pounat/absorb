import 'dart:async';
import 'dart:convert';

import 'package:absorb/services/api_service.dart';
import 'package:absorb/services/audnext/bookmarks.dart';
import 'package:absorb/services/audnext/client.dart';
import 'package:absorb/services/audnext/mapper.dart';
import 'package:absorb/services/bookmark_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const edition = {
  'media_version_id': 'v',
  'duration_ms': 10000,
  'tracks': [
    {'track_id': 'a', 'offset_ms': 0},
    {'track_id': 'b', 'offset_ms': 5000},
  ],
};

class _Api extends Fake implements AudnextApiService {
  @override
  final AudnextBookmarks bookmarks;
  _Api(this.bookmarks);
}

class _Site extends Fake implements AudnextClient {
  final notes = <String, Json>{};
  final creations = <String, Json>{};
  final methods = <String>[];
  bool lost = false;
  @override
  bool closed = false;

  @override
  Future<Json> get(String path, [Map<String, String>? query]) async => {
    'items': notes.values.toList(),
    'next_cursor': null,
  };

  @override
  Future<Json> request(
    String method,
    String path, {
    Json? body,
    Map<String, String>? query,
    String? key,
  }) async {
    methods.add(method);
    final id = method == 'POST' ? 'note-${notes.length}' : path.split('/').last;
    final old = notes[id];
    if (method != 'POST') {
      final rev = method == 'DELETE'
          ? int.parse(query!['expected_revision']!)
          : body!['expected_revision'];
      if (rev != old!['revision'])
        throw const AudnextError(409, 'REVISION_MISMATCH', 'changed');
    }
    if (method == 'DELETE') {
      notes.remove(id);
      return {};
    }
    if (creations.containsKey(key)) return creations[key]!;
    final row = notes[id] = {
      ...?old,
      ...body!,
      'bookmark_id': id,
      'revision': (old?['revision'] ?? 0) + 1,
      'updated_at': '2026-01-01T00:00:00Z',
    };
    if (method == 'POST') creations[key!] = row;
    if (lost) throw TimeoutException('lost reply');
    return row;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late SharedPreferences prefs;
  late _Site api;
  late AudnextBookmarks bookmarks;
  const key = 'user:bookmarks_book';
  List<Json> local() =>
      prefs.getStringList(key)!.map((r) => jsonDecode(r) as Json).toList();
  Future<void> add(String id) => bookmarks.sync(
    'book',
    key,
    create: {
      'id': id,
      'pos': 4.999,
      'ts': 42,
      'title': 'Title $id',
      'note': 'one',
    },
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    api = _Site();
    bookmarks = AudnextBookmarks(api, (_) async => edition);
  });

  test(
    'shared sync fetches Audnext notes even with an empty ABS list',
    () async {
      await add('a');
      await add('b');
      final service = BookmarkService();
      await service.syncBookmarks(
        'book',
        _Api(bookmarks),
        preloadedServerBookmarks: const [],
      );
      final synced = await service.getBookmarks('book');
      expect(
        synced.map((b) => b.title),
        unorderedEquals(['Title a', 'Title b']),
      );
    },
  );

  test(
    'same-time notes keep separate ids and moves patch the original',
    () async {
      await add('a');
      await add('b');
      expect(local().map((b) => b['id']), ['a', 'b']);
      await bookmarks.sync('book', key, id: 'b', note: 'updated');
      await bookmarks.sync('book', key, id: 'b', moveTo: 5);
      await bookmarks.sync('book', key, id: 'a', delete: true);
      expect(api.methods, ['POST', 'POST', 'PATCH', 'PATCH', 'DELETE']);
      expect(api.notes.values.single['position'], positionAt(edition, 5000));
      expect(api.notes.values.single['note'], 'Title b - updated');
      expect(local().single['id'], 'b');
    },
  );

  test(
    'replay uses the same idempotency key after a lost create reply',
    () async {
      api.lost = true;
      await add('a');
      expect(local().single['pending'], hasLength(1));
      api.lost = false;
      await AudnextBookmarks(api, (_) async => edition).sync('book', key);
      expect(api.creations, hasLength(1));
      expect(api.notes, hasLength(1));
      expect(local().single['id'], 'a');
    },
  );

  test(
    'reconnect finds a pending delete even when no visible bookmarks remain',
    () async {
      const book = 'a0000000-0000-4000-b000-000000000001';
      const prefix = 'user:bookmarks_';
      const stored = '$prefix$book';
      await bookmarks.sync(
        book,
        stored,
        create: {'id': 'x', 'title': 'old', 'pos': 3.2, 'ts': 41},
      );
      final disconnected = AudnextBookmarks(
        api,
        (_) async => throw TimeoutException('offline'),
      );
      await disconnected.sync(book, stored, id: 'x', delete: true);
      expect(jsonDecode(prefs.getStringList(stored)!.single)['removed'], true);
      final restored = AudnextBookmarks(api, (_) async => edition);
      await restored.retry('other:bookmarks_');
      expect(api.notes, hasLength(1));
      await restored.retry(prefix);
      expect(api.notes, isEmpty);
      expect(prefs.getStringList(stored), isEmpty);
    },
  );

  test(
    'stale deletion keeps a newer remote note, and old editions are not retimed',
    () async {
      await add('a');
      final remote = api.notes.values.single;
      remote['revision'] = 2;
      remote['note'] = 'Updated elsewhere';
      await bookmarks.sync('book', key, id: 'a', delete: true);
      expect(local().single['title'], 'Updated elsewhere');
      remote['position']['media_version_id'] = 'v0';
      await bookmarks.sync('book', key);
      expect(local(), isEmpty);
      expect(api.notes, hasLength(1));
    },
  );
}
