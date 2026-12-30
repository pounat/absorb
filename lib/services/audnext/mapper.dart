import 'client.dart';

List<Json> rows(Object? value) =>
    (value as List? ?? const []).whereType<Json>().toList();
double seconds(num? ms) => (ms ?? 0) / 1000.0;

/// All native positions are on the immutable edition's integer timeline.
/// At an internal boundary the next track owns the position.
Json positionAt(Json timeline, int requested) {
  final tracks = timeline['tracks'] as List;
  final ms = requested.clamp(0, timeline['duration_ms'] as int);
  var lo = 0, hi = tracks.length;
  while (lo + 1 < hi) {
    final mid = (lo + hi) ~/ 2;
    if (tracks[mid]['offset_ms'] <= ms) {
      lo = mid;
    } else {
      hi = mid;
    }
  }
  final track = tracks[lo];
  return {
    'media_version_id': timeline['media_version_id'],
    'track_id': track['track_id'],
    'book_ms': ms,
    'track_ms': ms - track['offset_ms'],
  };
}

class AudnextMapper {
  static Json user(String id, Json me) => {
    'id': id,
    'username': me['username'],
    'type': 'user',
    'isActive': true,
    'permissions': {
      'download': false,
      'upload': false,
      'update': false,
      'delete': false,
    },
    'bookmarks': const [],
    'mediaProgress': const [],
  };

  static Json library(Json data) => {
    'id': data['library_id'],
    'name': data['name'],
    'mediaType': 'book',
    'icon': 'database',
    'folders': const [],
    'settings': {'coverAspectRatio': 1},
  };

  static Json progress(String item, num? ms, num? duration, bool completed) => {
    'id': item,
    'libraryItemId': item,
    'currentTime': seconds(ms),
    'duration': seconds(duration),
    'progress': completed
        ? 1.0
        : duration != null && duration > 0
        ? ((ms ?? 0) / duration).clamp(0.0, 1.0)
        : 0.0,
    'isFinished': completed,
    'episodeId': null,
  };

  static List<Json> chapters(Json timeline) {
    final chapters = rows(timeline['chapters']);
    final source = chapters.isEmpty ? rows(timeline['tracks']) : chapters;
    return [
      for (final (index, c) in source.indexed)
        {
          'id': index,
          'start': seconds(c['start_ms'] ?? c['offset_ms']),
          'end': seconds(c['end_ms'] ?? (c['offset_ms'] + c['duration_ms'])),
          'title': c['title'] ?? c['label'] ?? '${index + 1}',
        },
    ];
  }

  static Json item(Json data, {String? libraryId}) {
    final id = data['item_id'] as String;
    final card = (data['card'] ?? data['preview'] ?? data) as Json;
    final bibliography = data['bibliography'] as Json?;
    final duration = data['duration_ms'] ?? card['duration_ms'];
    final cover = data['cover']?['url'] ?? card['cover_url'];
    final timeline = data['timeline'] as Json?;
    final tracks = rows(timeline?['tracks']);
    final names = <String>[];
    final authors = <Json>[];
    for (final a in card['authors'] ?? const []) {
      if (a is String) {
        names.add(a);
      } else if (a is Json) {
        names.add(a['name']);
        authors.add(a);
      }
    }
    final narrators = [
      for (final n in card['narrators'] ?? const [])
        if (n is String) n else if (n is Json) n['name'] as String,
    ];
    final series = rows(data['series'])
        .map(
          (s) => <String, dynamic>{
            'id': s['id'],
            'name': s['name'],
            'sequence': (s['sequence'] ?? s['volume'])?.toString(),
          },
        )
        .toList();
    final chapters = timeline == null
        ? <Json>[]
        : AudnextMapper.chapters(timeline);
    final files = <Json>[
      for (final t in tracks)
        {
          'index': t['ordinal'],
          'ino': t['track_id'],
          'duration': seconds(t['duration_ms']),
          'startOffset': seconds(t['offset_ms']),
          'title': t['label'],
          'metadata': {'filename': t['label'] ?? '${t['ordinal']}'},
        },
    ];
    final count =
        tracks.isEmpty && (card['has_audio'] == true || (duration ?? 0) > 0)
        ? 1
        : tracks.length;
    final title = data['title'] as String;
    final added = DateTime.tryParse(
      data['first_media_version_at'] ?? '',
    )?.millisecondsSinceEpoch;
    return {
      'id': id,
      'ino': id,
      'libraryId': data['library_id'] ?? libraryId ?? '',
      'mediaType': 'book',
      'isFile': false,
      'isMissing': false,
      'isInvalid': false,
      'path': '',
      'relPath': '',
      'numFiles': count,
      'libraryFiles': const [],
      'size': 0,
      'addedAt': added,
      'media': {
        'id': id,
        'libraryItemId': id,
        'coverPath': cover,
        'duration': seconds(duration),
        'metadata': {
          'title': title,
          'titleIgnorePrefix': title,
          'authors': authors,
          'authorName': names.join(', '),
          'authorNameLF': names.join(', '),
          'narrators': narrators,
          'narratorName': narrators.join(', '),
          'series': series,
          'seriesName': series.map((s) => s['name']).join(', '),
          'description': data['description'],
          'subtitle': bibliography?['subtitle'],
          'genres': bibliography?['genres'] ?? const [],
          'explicit': bibliography?['explicit'] == true,
          'abridged': false,
        },
        'tags': data['tags'] ?? const [],
        'numTracks': count,
        'numAudioFiles': count,
        'numChapters': chapters.length,
        'chapters': chapters,
        'audioFiles': files,
        'tracks': files,
        'size': 0,
      },
      'audnext': {
        'mediaVersionId': data['media_version_id'],
        'favorite': card['favorite'] == true,
        'downloadable':
            data['availability'] == 'available' &&
            data['permissions']?['play'] == true &&
            data['permissions']?['download'] == true,
        'playable':
            data['availability'] != null && data['availability'] != 'available'
            ? false
            : data['permissions']?['play'] ?? card['playable'],
      },
    };
  }
}
