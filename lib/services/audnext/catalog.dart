import 'dart:convert';

import 'client.dart';
import 'completion.dart';
import 'mapper.dart';
import 'paging.dart';

class AudnextCatalog {
  final AudnextClient client;
  final AudnextCompletion completion;
  AudnextCatalog(this.client, {AudnextCompletion? completion})
    : completion = completion ?? AudnextCompletion(client);
  final covers = <String, String?>{};
  final progress = <String, Json>{};
  final continuing = <String, int>{};
  final knownProgress = <String>{};
  final _items = <String, Json>{};
  String? title(String id) => _items[id]?['media']['metadata']['title'];
  Json? _lastTimeline;
  String? _lastItemId;

  Future<Json> timeline(String id) async {
    if (_lastItemId == id && _lastTimeline != null) return _lastTimeline!;
    final data = await client.get('/items/$id');
    final edition = data['timeline'] as Json;
    _lastItemId = id;
    return _lastTimeline = edition;
  }

  final _versions = <String, String>{};
  final _coverLoads = <String, Future<String?>>{};

  Json item(Json data, {String? libraryId}) {
    final id = data['item_id'] as String;
    if (data['timeline'] != null) {
      _lastItemId = id;
      _lastTimeline = data['timeline'];
    }
    final mapped = AudnextMapper.item(data, libraryId: libraryId);
    final media = mapped['media'] as Json;
    if (client.rules?['web_playback'] == false ||
        client.rules?['maintenance'] == true) {
      mapped['audnext']['playable'] = false;
      mapped['audnext']['downloadable'] = false;
    }
    covers[id] = media['coverPath'];
    for (final kind in ['series', 'authors', 'narrators']) {
      for (final entry in rows(data[kind])) {
        _names[entry['id']] = entry['name'];
      }
    }
    final version = data['media_version_id'];
    if (version is String) _versions[id] = version;
    final card = data['card'] as Json?;
    if (card != null) {
      knownProgress.add(id);
      final value = card['progress_ms'];
      if (value == null && card['completed'] != true) {
        progress.remove(id);
      } else {
        progress[id] = AudnextMapper.progress(
          id,
          value,
          data['duration_ms'],
          card['completed'] == true,
        );
      }
    } else if (data['position'] != null &&
        data['preview']?['version_matches'] != false) {
      knownProgress.add(id);
      continuing[id] = data['revision'];
      progress[id] = AudnextMapper.progress(
        id,
        data['position']['book_ms'],
        data['preview']?['duration_ms'],
        false,
      );
    }
    if (!_items.containsKey(id) ||
        data['timeline'] != null ||
        data['card'] != null) {
      _items[id] = mapped;
    }
    return mapped;
  }

  Future<String?> cover(String id) async {
    if (covers.containsKey(id)) return covers[id];
    return _coverLoads[id] ??= client
        .get('/items/$id')
        .then((d) {
          final path = d['cover']?['url'] as String?;
          return covers[id] = path;
        })
        .whenComplete(() {
          _coverLoads.remove(id);
        });
  }

  final _libraryNames = <String, String>{};

  String? libraryLabel(String? id) =>
      _libraryNames.length > 1 ? _libraryNames[id] : null;

  Future<List<Json>> libraries() async {
    final list = <Json>[];
    String? cursor;
    do {
      final data = await client.get('/libraries', {
        'limit': '100',
        if (cursor != null) 'cursor': cursor,
      });
      list.addAll(rows(data['items']).map(AudnextMapper.library));
      cursor = data['next_cursor'];
    } while (cursor != null);
    _libraryNames
      ..clear()
      ..addEntries(
        list.map((library) => MapEntry(library['id'], library['name'])),
      );
    return list;
  }

  late final _pages = AudnextPages(client);
  final _names = <String, String>{};
  final _narrators = <String, List<Json>>{};

  Future<Json> page(
    Map<String, String> filters,
    int start,
    int count, {
    bool countResults = false,
  }) async {
    final result = await _pages.load(
      '/items',
      {'has_audio': 'true', 'cards': 'true', ...filters},
      start,
      count,
      countResults: countResults,
    );
    final series = filters['series_id'];
    final books = <Json>[];
    for (final entry in rows(result['results'])) {
      final book = item(entry);
      if (series != null) {
        book['media']['metadata']['series'] = [
          {
            'id': series,
            'name': _names[series] ?? '',
            'sequence': entry['card']?['series_volume']?.toString(),
          },
        ];
      }
      books.add(book);
    }
    return {...result, 'results': books};
  }

  Future<Json> entities(
    String library,
    String kind,
    int page,
    int size, {
    String? search,
  }) async {
    final result = await _pages.load(
      '/discovery/entities',
      {'kind': kind, 'library_id': library, if (search != null) 'q': search},
      page * size,
      size,
      countResults: search == null,
    );
    final mapped = <Json>[];
    for (final row in rows(result['results'])) {
      _names[row['entity_id']] = row['name'];
      mapped.add({
        'id': row['entity_id'],
        'name': row['name'],
        'numBooks': row['item_count'],
      });
    }
    if (kind == 'narrators' && size == 0 && search == null)
      _narrators[library] = mapped;
    return {...result, 'results': mapped};
  }

  Future<List<Json>> narrators(String library, {bool reload = false}) async {
    if (!reload && _narrators[library] != null) return _narrators[library]!;
    await entities(library, 'narrators', 0, 0);
    return _narrators[library]!;
  }

  Future<List<Json>> byEntity(
    String? library,
    String kind,
    String id,
    int limit,
  ) async {
    final result = await page(
      {
        if (library != null && library.isNotEmpty) 'library_id': library,
        '${kind}_id': id,
        'sort': kind == 'series' ? 'volume' : 'title',
      },
      0,
      limit,
    );
    return rows(result['results']);
  }

  Future<Json> entity(String? library, String kind, String id) async {
    final books = await byEntity(library, kind, id, 0);
    return {
      'id': id,
      'name': _names[id] ?? '',
      'total': books.length,
      if (kind == 'series') 'books': books else 'libraryItems': books,
    };
  }

  /// A favorite is an audio file on one edition. Chapters can span files
  /// and the server can retain a favorite after its file was replaced.
  Future<Json> tracks({String? itemId, String? cursor}) async {
    const path = '/me/track-favorites';
    if (itemId == null) {
      final page = await client.get(path, {
        'limit': '50',
        if (cursor != null) 'cursor': cursor,
      });
      return {
        'items': [
          for (final entry in rows(page['items'])) {...entry, 'favorite': true},
        ],
        'next_cursor': page['next_cursor'],
      };
    }
    final data = await Future.wait([
      client.get('/items/$itemId'),
      client.get('$path/$itemId'),
    ]);
    final info = data.first;
    final ids = data.last['media_version_id'] == info['media_version_id']
        ? (data.last['track_ids'] as List).toSet()
        : const <String>{};
    return {
      'items': [
        for (final track in rows(info['timeline']?['tracks']))
          {
            'item': info,
            'track': track,
            'favorite': ids.contains(track['track_id']),
            'media_version_id': info['media_version_id'],
            'playable':
                info['permissions']?['play'] == true &&
                info['availability'] == 'available',
          },
      ],
    };
  }

  Future<void> saveTrack(Json row, bool save) async {
    await client.request(
      save ? 'PUT' : 'DELETE',
      '/me/track-favorites/${row['item']['item_id']}/${row['track']['track_id']}',
    );
    row['favorite'] = save;
  }

  Future<Json> favorites(int start, int count) async {
    final page = await _pages.load(
      '/me/shelf',
      {'cards': 'true', 'recent': 'true'},
      start,
      count,
    );
    return {
      ...page,
      'results': [
        for (final e in rows(page['results']))
          {
            ...item(e['item']),
            if (libraryLabel(e['item']['library_id']) case final String name)
              'shelfLibrary': name,
          },
      ],
    };
  }

  Future<Json> browse(
    String library,
    int pageIndex,
    int limit,
    String sort,
    String? filter,
  ) async {
    final rules = client.rules ?? await client.site();
    final query = {
      'library_id': library,
      'sort':
          (sort == 'addedAt' || sort == 'updatedAt') &&
              rules['recent_item_sort'] == true
          ? 'recent'
          : 'title',
    };
    if (filter != null && filter.contains('.')) {
      final parts = filter.split('.');
      final value = utf8.decode(base64.decode(parts.last));
      if (parts.first == 'progress') {
        final status = const {
          'finished': 'completed',
          'not-started': 'not_started',
          'in-progress': 'in_progress',
        }[value];
        if (status != null) query['listening'] = status;
      } else if (parts.first == 'series') {
        query['series_id'] = value;
        query['sort'] = 'volume';
      } else if (parts.first == 'authors') {
        query['author_id'] = value;
      }
    }
    final size = limit.clamp(0, 500);
    return page(query, pageIndex * size, size, countResults: size > 0);
  }

  Future<Json> search(String library, String query, int limit) async {
    final size = limit.clamp(1, 100);
    final data = await page(
      {'library_id': library, 'q': query, 'sort': 'relevance'},
      0,
      size,
    );
    final hits = query.runes.length > 128
        ? <Json>[]
        : await Future.wait([
            for (final kind in ['series', 'authors', 'narrators'])
              entities(
                library,
                kind,
                0,
                size,
                search: query,
              ).catchError((_) => <String, dynamic>{}),
          ]);
    return {
      'book': [
        for (final b in data['results']) {'libraryItem': b},
      ],
      'series': [
        if (hits.isNotEmpty)
          for (final row in rows(hits[0]['results'])) {'series': row},
      ],
      'authors': hits.isEmpty ? const [] : hits[1]['results'],
      'narrators': [
        if (hits.isNotEmpty)
          for (final row in rows(hits[2]['results'])) row['name'] as String,
      ],
    };
  }

  Future<List<Json>> home(String library, int? limit) async {
    final scope = {'library_id': library};
    final responses = await Future.wait([
      client.get('/me/library-home', {
        ...scope,
        'recent_limit': '${(limit ?? 12).clamp(1, 12)}',
      }),
      client.get('/me/continue', {
        ...scope,
        'preview': 'true',
        'limit': '${(limit ?? 20).clamp(1, 100)}',
      }),
      client.get('/me/shelf', {
        'cards': 'true',
        'recent': 'true',
        'limit': '100',
      }),
    ]);
    final home = responses[0];
    final list = <Json>[];
    void add(String id, String label, Iterable<Json> books) {
      final entities = books.map((b) => item(b, libraryId: library)).toList();
      if (entities.isNotEmpty)
        list.add({
          'id': id,
          'label': label,
          'type': 'book',
          'entities': entities,
        });
    }

    add(
      'continue-listening',
      'Continue Listening',
      rows(responses[1]['items']),
    );
    add('recently-added', 'Recently Added', rows(home['recently_added']));
    add(
      'audnext-favorites',
      'Favorites',
      rows(
        responses[2]['items'],
      ).map((r) => r['item'] as Json).where((b) => b['library_id'] == library),
    );
    add('continue-series', 'Continue Series', rows(home['continue_series']));
    return list;
  }

  Future<List<Json>> allProgress() async {
    final data = await _pages.load('/me/continue', {'preview': 'true'}, 0, 0);
    continuing.clear();
    for (final row in rows(data['results'])) {
      item(row);
    }
    return progress.values.toList();
  }

  Future<Json?> getProgress(String id) async {
    final info = await client.get('/items/$id/progress');
    final p = info['position'];
    if (p == null) {
      if (progress[id]?['isFinished'] != true) progress.remove(id);
      return progress[id];
    }
    if (_versions[id] == null) item(await client.get('/items/$id'));
    if (_versions[id] != p['media_version_id']) {
      progress.remove(id);
      return null;
    }
    final duration = _items[id]?['media']['duration'] as num? ?? 0;
    return progress[id] = AudnextMapper.progress(
      id,
      p['book_ms'],
      duration * 1000,
      progress[id]?['isFinished'] == true,
    );
  }

  Future<Json> detail(String id) async {
    final data = await client.get('/items/$id');
    final book = item(data);
    final status = await completion.refresh(id);
    final p = await getProgress(id);
    if (status['completed'] == true) {
      progress[id] = AudnextMapper.progress(
        id,
        p == null ? null : p['currentTime'] * 1000,
        data['duration_ms'],
        true,
      );
    } else if (p == null) {
      progress.remove(id);
    } else {
      progress[id] = AudnextMapper.progress(
        id,
        p['currentTime'] * 1000,
        data['duration_ms'],
        false,
      );
    }
    knownProgress.add(id);
    book['userMediaProgress'] = progress[id];
    return book;
  }

  Future<List<Json>> batch(List<String> ids) async {
    final result = <Json>[];
    for (final id in ids.toSet()) {
      try {
        result.add(_items[id] ?? item(await client.get('/items/$id')));
      } on AudnextError catch (e) {
        if (e.status != 404) rethrow;
      }
    }
    return result;
  }

  Future<Json> listening(String zone) async {
    final summary = await client.get('/me/listening', {
      'days': '30',
      'time_zone': zone,
    });
    // Start at a UTC date to count calendar days over DST changes. The
    // server has already grouped the intervals in the device's IANA zone.
    final start = DateTime.parse("${summary['start_date']}T00:00:00Z");
    final days = <String, dynamic>{};
    for (final (index, day) in rows(summary['series']).indexed) {
      final date = start
          .add(Duration(days: index))
          .toIso8601String()
          .substring(0, 10);
      days[date] = seconds(day['listened_ms']);
    }
    return {
      'audnext': true,
      'totalTime': seconds(summary['totals']['listened_ms']),
      'days': days,
      'items': {
        for (final entry in rows(summary['top']))
          entry['item_id']: {
            'mediaMetadata': {'title': entry['title']},
            'timeListening': seconds(entry['listened_ms']),
          },
      },
    };
  }

  /// History is newest first and contains one entry per credited interval.
  /// Navigation and pauses do not add to the listening duration.
  Future<List<Json>> history(String id) async {
    final sessions = <String, Json>{};
    String? cursor;
    do {
      final result = await client.get('/items/$id/history', {
        'limit': '100',
        if (cursor != null) 'cursor': cursor,
      });
      for (final row in rows(result['items'])) {
        final sessionId = row['session_id'] as String;
        final end = DateTime.parse(
          row['client_at'] ?? row['committed_at'],
        ).millisecondsSinceEpoch;
        final elapsed = row['listened_ms'] as int;
        final session = sessions.putIfAbsent(
          sessionId,
          () => {
            'id': sessionId,
            'libraryItemId': id,
            'updatedAt': end,
            'currentTime': seconds(row['position']['book_ms']),
            'duration': _items[id]?['media']['duration'],
            'timeListening': 0.0,
          },
        );
        session['timeListening'] += seconds(elapsed);
        // Intervals accepted in one batch can share a commit timestamp
        // and arrive in event-id order. Do not infer chronology from that.
        if (session['startedAt'] == null ||
            end - elapsed < session['startedAt']) {
          session['startTime'] = seconds(row['interval_start']['book_ms']);
          session['startedAt'] = end - elapsed;
        }
        if (end > session['updatedAt']) {
          session['currentTime'] = seconds(row['position']['book_ms']);
          session['updatedAt'] = end;
        }
      }
      cursor = result['next_cursor'];
    } while (cursor != null);
    return sessions.values.toList();
  }

  Future<void> complete(String id, bool completed) async {
    await completion.set(id, completed);
    knownProgress.add(id);
    final current = progress[id];
    final duration = _items[id]?['media']['duration'] as num? ?? 0;
    progress[id] = AudnextMapper.progress(
      id,
      (current?['currentTime'] ?? 0) * 1000,
      duration * 1000,
      completed,
    );
  }
}
