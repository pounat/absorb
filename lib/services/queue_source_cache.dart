import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'scoped_prefs.dart';

/// The playlist or collection the queue plays through, saved so the queue
/// still knows its order when the app starts with no connection. Only the
/// one active source is kept, trimmed to what the queue reads from it.
class QueueSourceCache {
  QueueSourceCache._();

  static const _key = 'queue_source_copy';

  static String? _raw;
  static Map<String, dynamic>? _decoded;

  static Future<Map<String, dynamic>?> read(String kind, String id) async {
    final saved = await _load();
    if (saved == null || saved['kind'] != kind || saved['id'] != id) {
      return null;
    }
    final data = saved['data'];
    return data is Map<String, dynamic> ? data : null;
  }

  static Future<void> write(
    String kind,
    String id,
    Map<String, dynamic> source,
  ) async {
    try {
      final raw = jsonEncode({
        'kind': kind,
        'id': id,
        'data': trim(kind, source),
      });
      if (raw == await ScopedPrefs.getString(_key)) return;
      await ScopedPrefs.setString(_key, raw);
    } catch (e) {
      debugPrint('[QueueSource] Failed to save $kind $id: $e');
    }
  }

  /// Forgets the saved copy of [id] when it belongs to [libraryId], for a
  /// source that library no longer lists.
  static Future<void> dropIfIn(String kind, String id, String libraryId) async {
    final data = await read(kind, id);
    if (data == null || data['libraryId'] != libraryId) return;
    await ScopedPrefs.remove(_key);
  }

  static Future<Map<String, dynamic>?> _load() async {
    final raw = await ScopedPrefs.getString(_key);
    if (raw == null || raw.isEmpty) return null;
    if (raw == _raw) return _decoded;
    Map<String, dynamic>? decoded;
    try {
      final value = jsonDecode(raw);
      if (value is Map<String, dynamic>) decoded = value;
    } catch (_) {}
    _raw = raw;
    _decoded = decoded;
    return decoded;
  }

  @visibleForTesting
  static Map<String, dynamic> trim(String kind, Map<String, dynamic> source) {
    final out = <String, dynamic>{
      for (final key in const ['id', 'name', 'libraryId'])
        if (source[key] != null) key: source[key],
    };
    if (kind == 'playlist') {
      out['items'] = [
        for (final item in source['items'] as List<dynamic>? ?? const [])
          if (item is Map) _trimPlaylistItem(item),
      ];
    } else {
      out['books'] = [
        for (final book in source['books'] as List<dynamic>? ?? const [])
          if (book is Map) _trimLibraryItem(book),
      ];
    }
    return out;
  }

  static Map<String, dynamic> _trimPlaylistItem(Map<dynamic, dynamic> item) {
    final libraryItem = item['libraryItem'];
    final episodeId = item['episodeId'];
    var episode = item['episode'];
    if (episode is! Map && episodeId != null && libraryItem is Map) {
      final episodes = (libraryItem['media'] as Map?)?['episodes'];
      if (episodes is List) {
        episode = episodes
            .whereType<Map>()
            .where((e) => e['id'] == episodeId)
            .firstOrNull;
      }
    }
    return {
      'libraryItemId': item['libraryItemId'],
      if (episodeId != null) 'episodeId': episodeId,
      if (episode is Map) 'episode': _trimEpisode(episode),
      if (libraryItem is Map) 'libraryItem': _trimLibraryItem(libraryItem),
    };
  }

  static Map<String, dynamic> _trimEpisode(Map<dynamic, dynamic> episode) {
    final audioDuration = (episode['audioFile'] as Map?)?['duration'];
    return {
      for (final key in const [
        'id',
        'title',
        'duration',
        'publishedAt',
        'season',
        'episode',
      ])
        if (episode[key] != null) key: episode[key],
      if (audioDuration != null) 'audioFile': {'duration': audioDuration},
    };
  }

  static Map<String, dynamic> _trimLibraryItem(Map<dynamic, dynamic> item) {
    final media = item['media'];
    final metadata = media is Map ? media['metadata'] : null;
    return {
      for (final key in const ['id', 'libraryId', 'mediaType'])
        if (item[key] != null) key: item[key],
      if (media is Map)
        'media': {
          for (final key in const ['duration', 'chapters'])
            if (media[key] != null) key: media[key],
          if (metadata is Map)
            'metadata': {
              for (final key in const [
                'title',
                'subtitle',
                'author',
                'authorName',
                'narratorName',
                'seriesName',
                'series',
              ])
                if (metadata[key] != null) key: metadata[key],
            },
        },
    };
  }
}
