import 'dart:async';

import 'package:http/http.dart' as http;

import 'client.dart';
import 'mapper.dart';

abstract interface class AudnextSource {
  String get id;
  String? mime(String track);
  void release();
  Future<http.StreamedResponse> open(
    String track,
    String method,
    Map<String, String> headers,
  );
}

/// An all-direct lease has every URL. If even one track needs conversion,
/// auto + MP4 (without HLS) provides a complete, seekable file per target.
/// Selecting another target can retire the previous file. Serialize target
/// selection through opening the upstream response, not through its body.
class AudnextPlayback implements AudnextSource {
  final AudnextClient client;
  final Json session;
  final Json timeline;
  final _tracks = <String, Json>{};
  final _resources = <String, Json>{};
  Future<void> _selection = Future.value();
  bool _released = false;
  @override
  String get id => session['session_id'];
  String get _path => '/playback/sessions/$id/playback';

  AudnextPlayback(this.client, Json created)
    : session = created['session'],
      timeline = created['timeline'] {
    for (final t in rows(timeline['tracks'])) {
      _tracks[t['track_id']] = t;
    }
    if (_tracks.isEmpty ||
        session['state'] != 'active' ||
        session['device_id'] != client.deviceId ||
        session['media_version_id'] != timeline['media_version_id']) {
      throw const FormatException('Invalid playback session');
    }
  }

  static Future<Json> create(
    AudnextClient client,
    Json item, {
    required bool android,
    required bool forceDirect,
    required bool convert,
    double? startSeconds,
  }) async {
    final request = <String, dynamic>{
      'device_id': client.deviceId,
      'item_id': item['item_id'],
      'media_version_id': item['media_version_id'],
      if (startSeconds != null)
        'start_position': positionAt(
          item['timeline'],
          (startSeconds * 1000).round(),
        ),
      'preference': convert ? 'auto' : 'direct_only',
      'capabilities': {
        'formats': [
          {'container': 'mp4', 'codec': 'aac'},
          if (!convert) ...[
            {'container': 'mp3', 'codec': 'mp3'},
            {'container': 'flac', 'codec': 'flac'},
            if (android) ...[
              {'container': 'ogg', 'codec': 'vorbis'},
              {'container': 'ogg', 'codec': 'opus'},
            ],
          ],
        ],
        'hls': false,
      },
    };
    Future<Json> send(Json body) async {
      final key = newId();
      try {
        return await client.request(
          'POST',
          '/playback/sessions',
          body: body,
          key: key,
        );
      } on TimeoutException {
        await client.request(
          'POST',
          '/playback/sessions/cancel-creation',
          body: body,
          key: key,
        );
        rethrow;
      }
    }

    try {
      return await send(request);
    } on AudnextError catch (error) {
      if (forceDirect || convert || error.code != 'DIRECT_UNSUPPORTED') rethrow;
      return send({...request, 'preference': 'auto'});
    }
  }

  @override
  void release() => _released = true;

  void _check() {
    if (_released || client.closed) {
      throw const AudnextError(410, 'SESSION_CLOSED', 'Playback ended.');
    }
  }

  Future<void> prepare(Json target) async {
    final targetId = target['target_id'];
    final wanted = target['position']['track_id'];
    final timeout = Stopwatch()..start();
    while (target['state'] == 'preparing') {
      if (timeout.elapsed > const Duration(minutes: 2)) {
        throw TimeoutException('Audnext media preparation');
      }
      final wait = (target['retry_after_seconds'] as int? ?? 1).clamp(1, 30);
      await Future<void>.delayed(Duration(seconds: wait));
      _check();
      target = await client.get(_path, {'target_id': targetId});
    }
    _check();
    if (target['target_id'] != targetId ||
        target['state'] != 'ready' ||
        target['session']['session_id'] != id ||
        target['position']['track_id'] != wanted ||
        target['position']['media_version_id'] !=
            timeline['media_version_id']) {
      throw const FormatException('Unexpected playback target');
    }
    _resources.clear();
    for (final file in rows(target['resources'])) {
      final track = _tracks[file['track_id']];
      final kind = file['kind'];
      if (track == null ||
          (kind != 'tracks' && kind != 'artifacts') ||
          file['time_origin_ms'] != track['offset_ms'] ||
          file['url'] !=
              '/api/v1/media/${timeline['media_version_id']}/$kind/${file['resource_id']}') {
        throw const FormatException('Invalid track resource');
      }
      _resources[file['track_id']] = file;
    }
    if (!_resources.containsKey(wanted)) {
      throw const FormatException('Missing selected track');
    }
  }

  @override
  String? mime(String track) => _resources[track]?['content_type'];

  @override
  Future<http.StreamedResponse> open(
    String track,
    String method,
    Map<String, String> headers,
  ) {
    final result = _selection.then((_) async {
      _check();
      if (!_resources.containsKey(track)) {
        final t = _tracks[track];
        if (t == null) throw const FormatException('Unknown track');
        final target = await client.request(
          'POST',
          _path,
          key: newId(),
          body: {'position': positionAt(timeline, t['offset_ms'])},
        );
        await prepare(target);
      }
      return client.media(method, _resources[track]!['url'], headers);
    });
    _selection = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }
}
