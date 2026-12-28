import 'dart:async';

import 'package:absorb/services/audnext/client.dart';
import 'package:absorb/services/audnext/mapper.dart';
import 'package:absorb/services/audnext/media.dart';
import 'package:absorb/services/audnext/playback.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

const _session = {
  'session_id': 's',
  'device_id': 'phone',
  'state': 'active',
  'media_version_id': 'edition',
};
const _timeline = {
  'duration_ms': 30000,
  'media_version_id': 'edition',
  'tracks': [
    {'track_id': 'first', 'offset_ms': 0},
    {'track_id': 'second', 'offset_ms': 10000},
  ],
};

Json _target(String track, {bool preparing = false}) {
  final origin = track == 'first' ? 0 : 10000;
  final kind = track == 'first' ? 'tracks' : 'artifacts';
  return {
    'session': _session,
    'timeline': _timeline,
    'target_id': track,
    'state': preparing ? 'preparing' : 'ready',
    'position': positionAt(_timeline, origin),
    if (!preparing)
      'resources': [
        {
          'track_id': track,
          'resource_id': track,
          'kind': kind,
          'url': '/api/v1/media/edition/$kind/$track',
          'time_origin_ms': origin,
        },
      ],
  };
}

class _Site extends Fake implements AudnextClient {
  final requests = <Json>[];
  final methods = <String>[];
  final positions = <int>[];
  final keys = <String?>[];
  final mediaPaths = <String>[];
  final mediaHeaders = <Map<String, String>>[];
  int polls = 0;
  bool timeout = false;

  @override
  bool get closed => false;
  @override
  String get deviceId => 'phone';

  @override
  Future<Json> request(
    String method,
    String path, {
    Json? body,
    Map<String, String>? query,
    String? key,
  }) async {
    keys.add(key);
    requests.add(body!);
    if (path.endsWith('/cancel-creation')) return {};
    if (timeout) throw TimeoutException('lost response');
    if (path.endsWith('/playback')) {
      positions.add(body['position']['book_ms']);
      return _target(
        body['position']['track_id'],
        preparing: positions.length == 1,
      );
    }
    if (body['preference'] == 'direct_only') {
      throw const AudnextError(409, 'DIRECT_UNSUPPORTED', 'Unsupported codec');
    }
    return _target('first');
  }

  @override
  Future<Json> get(String path, [Map<String, String>? query]) async {
    expect(path, '/playback/sessions/s/playback');
    expect(query, {'target_id': 'second'});
    polls++;
    return _target('second');
  }

  @override
  Future<http.StreamedResponse> media(
    String method,
    String path,
    Map<String, String> headers,
  ) async {
    methods.add(method);
    mediaPaths.add(path);
    mediaHeaders.add(headers);
    return http.StreamedResponse(
      Stream.value(method == 'HEAD' ? [] : [1, 2]),
      206,
      headers: {
        'content-type': 'audio/mp4',
        'content-length': '2',
        'content-range': 'bytes 1-2/4',
        'set-cookie': 'private',
        'etag': '"test"',
      },
    );
  }
}

void main() {
  final item = {
    'item_id': 'item',
    'media_version_id': 'edition',
    'timeline': _timeline,
  };
  test('incompatible direct play falls back to MP4, not Ogg on iOS', () async {
    final site = _Site();
    await AudnextPlayback.create(
      site,
      item,
      android: false,
      forceDirect: false,
      convert: false,
      startSeconds: 10,
    );
    expect(site.keys.toSet(), hasLength(2));
    final last = site.requests.last;
    expect(last['preference'], 'auto');
    expect(last['start_position'], positionAt(_timeline, 10000));
    expect(last['capabilities']['hls'], false);
    expect(
      rows(last['capabilities']['formats']).map((p) => p['container']),
      isNot(contains('ogg')),
    );
  });

  test(
    'ambiguous session creation is cancelled with the original key and body',
    () async {
      final site = _Site()..timeout = true;
      await expectLater(
        AudnextPlayback.create(
          site,
          item,
          android: true,
          forceDirect: false,
          convert: false,
        ),
        throwsA(isA<TimeoutException>()),
      );
      expect(site.keys.first, isNotNull);
      expect(site.keys.last, site.keys.first);
      expect(site.requests.last, site.requests.first);
    },
  );

  test(
    'serialize target switches and poll the preparing target before serving ranges',
    () async {
      final site = _Site();
      final initial = _target('first');
      final source = AudnextPlayback(site, initial);
      await source.prepare(initial);
      final proxy = AudnextMedia(site, (_) async => null);
      await proxy.start();
      addTearDown(proxy.close);
      final second = Uri.parse(proxy.trackUrl(source, 'second'));
      final first = Uri.parse(proxy.trackUrl(source, 'first'));
      expect(second.host, '127.0.0.1');
      final response = await http.get(
        second,
        headers: {
          'Range': 'bytes=1-2',
          'If-Range': '"test"',
          'Cookie': 'discard',
          'Authorization': 'discard',
        },
      );
      expect(response.statusCode, 206);
      expect(response.bodyBytes, [1, 2]);
      expect(response.headers['content-range'], 'bytes 1-2/4');
      expect(response.headers['set-cookie'], isNull);
      expect(site.mediaHeaders.single, {
        'range': 'bytes=1-2',
        'if-range': '"test"',
      });
      expect((await http.head(second)).bodyBytes, isEmpty);
      expect((await http.get(first)).statusCode, 206);
      expect(site.methods, ['GET', 'HEAD', 'GET']);
      expect(site.mediaPaths.first, '/api/v1/media/edition/artifacts/second');
      expect(site.polls, 1);
      expect(site.positions, [10000, 0]);
      expect(
        (await http.get(
          first.replace(path: '/wrong/stream/s/first'),
        )).statusCode,
        404,
      );
      proxy.release('s');
      expect((await http.get(first)).statusCode, 404);
      expect(site.methods, hasLength(3));
    },
  );
}
