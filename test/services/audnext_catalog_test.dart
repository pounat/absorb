import 'package:absorb/services/audnext/catalog.dart';
import 'package:absorb/services/audnext/client.dart';
import 'package:absorb/services/audnext/mapper.dart';
import 'package:absorb/services/audnext/paging.dart';
import 'package:flutter_test/flutter_test.dart';

class _Site extends Fake implements AudnextClient {
  final calls = <Map<String, String>>[];
  bool stale = false;

  @override
  Future<Json> get(String path, [Map<String, String>? query]) async {
    final q = query!;
    calls.add(q);
    final limit = int.parse(q['limit']!);
    final offset = int.parse(q['cursor'] ?? '0');
    if (stale && offset != 0) {
      stale = false;
      throw const AudnextError(400, 'VALIDATION_FAILED', 'invalid cursor');
    }
    final end = (offset + limit).clamp(0, 188);
    return {
      'items': [
        for (var i = offset; i < end; i++)
          {
            'item_id': '$i',
            'title': 'Volume $i',
            'duration_ms': 20000,
            'card': {'progress_ms': 4000, 'completed': i == 0},
          },
      ],
      'next_cursor': end == 188 ? null : '$end',
      if (q['include_total'] == 'true') 'total_pages': (188 / limit).ceil(),
    };
  }

  @override
  Json get rules => {'recent_item_sort': true};
}

class _Tracks extends Fake implements AudnextClient {
  final Json timeline;
  final writes = <String>[];
  String version = 'version';
  _Tracks(this.timeline);

  @override
  Future<Json> get(String path, [Map<String, String>? query]) async {
    if (path == '/items/album') {
      return {
        'item_id': 'album',
        'media_version_id': 'version',
        'timeline': timeline,
        'permissions': {'play': true},
        'availability': 'available',
      };
    }
    expect(path, '/me/track-favorites/album');
    return {
      'track_ids': ['b'],
      'media_version_id': version,
    };
  }

  @override
  Future<Json> request(
    String method,
    String path, {
    Json? body,
    Map<String, String>? query,
    String? key,
  }) async {
    expect(body, isNull);
    expect(key, isNull);
    writes.add('$method $path');
    return {};
  }
}

void main() {
  const edition = {
    'media_version_id': 'version',
    'duration_ms': 150073,
    'tracks': [
      {'track_id': 'a', 'label': '第一集', 'offset_ms': 0, 'duration_ms': 60029},
      {
        'track_id': 'b',
        'label': '第二集',
        'offset_ms': 60029,
        'duration_ms': 90044,
      },
    ],
  };

  test(
    'book positions keep milliseconds and the next track owns a boundary',
    () {
      expect(positionAt(edition, -1)['book_ms'], 0);
      expect(positionAt(edition, 60028)['track_id'], 'a');
      expect(positionAt(edition, 60029), {
        'media_version_id': 'version',
        'track_id': 'b',
        'book_ms': 60029,
        'track_ms': 0,
      });
      expect(positionAt(edition, 150074)['track_ms'], 90044);
      expect(AudnextMapper.chapters(edition).last['start'], 60.029);
    },
  );

  test(
    'track favorites are specific to a media version, separate from the shelf',
    () async {
      final site = _Tracks(edition);
      final catalog = AudnextCatalog(site);
      final entries = rows((await catalog.tracks(itemId: 'album'))['items']);
      expect(entries.map((e) => e['favorite']), [false, true]);
      await catalog.saveTrack(entries[0], true);
      await catalog.saveTrack(entries[1], false);
      expect(site.writes, [
        'PUT /me/track-favorites/album/a',
        'DELETE /me/track-favorites/album/b',
      ]);
      site.version = 'previous';
      final fresh = rows((await catalog.tracks(itemId: 'album'))['items']);
      expect(fresh.map((e) => e['favorite']), [false, false]);
    },
  );

  test('chapters may span tracks and lists may have no cover', () {
    final mapped = AudnextMapper.item({
      'item_id': 'book',
      'title': '夜航',
      'favorite': true,
      'authors': [
        {'name': '作者', 'id': 'one'},
      ],
      'narrators': [
        {'name': 'Reader', 'id': 'two'},
      ],
      'series': [
        {'id': 'series', 'name': 'Test', 'sequence': '2a', 'volume': 2},
      ],
      'duration_ms': 150073,
      'timeline': {
        ...edition,
        'chapters': [
          {'title': 'One', 'start_ms': 0, 'end_ms': 150073},
        ],
      },
    });
    final media = mapped['media'];
    expect(media['coverPath'], isNull);
    expect(media['metadata']['authorName'], '作者');
    expect(media['metadata']['narratorName'], 'Reader');
    expect(media['metadata']['series'].single['sequence'], '2a');
    expect(media['chapters'].single['end'], 150.073);
    expect(media['tracks'].length, 2);
    expect(mapped['audnext']['favorite'], isTrue);
  });

  test(
    'changing page sizes, exact totals and completion on a later page',
    () async {
      final site = _Site();
      final catalog = AudnextCatalog(site);
      final ids = <String>[];
      for (final (page, size) in [
        (0, 20),
        (1, 20),
        (1, 40),
        (1, 80),
        (2, 80),
      ]) {
        final result = await catalog.browse(
          'library',
          page,
          size,
          'addedAt',
          null,
        );
        if (page == 0) expect(result['total'], 188);
        ids.addAll(rows(result['results']).map((item) => item['id'] as String));
        expect(result['hasMore'], ids.length < 188);
      }
      expect(ids, List.generate(188, (i) => '$i'));
      expect(
        site.calls.every((q) => q['sort'] == 'recent' && q['cards'] == 'true'),
        isTrue,
      );
      expect(catalog.progress['0']!['isFinished'], isTrue);
      expect(catalog.progress['187']!['progress'], 0.2);
    },
  );

  test(
    'a removed sort anchor restarts with the same filters; split large pages',
    () async {
      final site = _Site();
      final pages = AudnextPages(site);
      const query = {'q': '夜航', 'library_id': 'fiction', 'sort': 'relevance'};
      await pages.load('/items', query, 0, 40);
      site.stale = true;
      final result = await pages.load('/items', query, 40, 500);
      expect(rows(result['results']).first['item_id'], '40');
      expect(rows(result['results']), hasLength(148));
      expect(
        site.calls.every(
          (q) => int.parse(q['limit']!) <= 100 && q['q'] == '夜航',
        ),
        isTrue,
      );
      expect(site.calls.where((q) => q['cursor'] == null), hasLength(2));
    },
  );
}
