import 'dart:convert';
import 'dart:typed_data';

import 'package:absorb/services/api_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

// A movie header with a millisecond timescale.
Uint8List _mp4(int milliseconds) {
  final bytes = Uint8List(128);
  final data = ByteData.sublistView(bytes);
  data.setUint32(0, 16);
  bytes.setAll(4, ascii.encode('ftyp'));
  data.setUint32(16, 112);
  bytes.setAll(20, ascii.encode('moov'));
  data.setUint32(24, 104);
  bytes.setAll(28, ascii.encode('mvhd'));
  data.setUint32(44, 1000);
  data.setUint32(48, milliseconds);
  return bytes;
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    BookOrbitApiService.clearCaches();
  });

  final requests = <http.Request>[];
  BookOrbitApiService api({
    bool ranges = true,
    int audio = 200,
    int secondMs = 100000,
    String? hash = 'original',
    String? contentVersion,
  }) {
    requests.clear();
    return BookOrbitApiService(
      baseUrl: 'https://example.invalid/books',
      token: '',
      customHeaders: const {'X-Proxy': 'test'},
      httpClient: MockClient((request) async {
        final path = request.url.path;
        if (path.endsWith('/books/1')) {
          return http.Response(
            jsonEncode({
              'id': 1,
              'files': [
                {'id': 2, 'role': 'content', 'format': 'm4a'},
                {
                  'id': 3,
                  'role': 'primary',
                  'format': 'epub',
                  'fileHash': hash,
                  'contentVersion': contentVersion,
                  'mediaOverlay': {'available': true},
                },
              ],
              'readAloudSync': {
                'state': 'enabled',
                'overlayFileId': 3,
                'audioDurationSeconds': audio,
                'overlayDurationSeconds': 195,
              },
            }),
            200,
          );
        }
        if (path.endsWith('/media-overlay')) {
          return http.Response(
            jsonEncode({
              'items': [
                for (final i in [1, 2])
                  {
                    'audioHref': 'Audio/$i.mp4',
                    'textHref': '$i.xhtml',
                    'sectionIndex': i,
                    'clipBeginSeconds': 0,
                    'clipEndSeconds': i == 1 ? 95 : 100,
                  },
              ],
            }),
            200,
          );
        }
        if (path.endsWith('/info')) return http.Response('{}', 200);
        if (!path.contains('/media-overlay/file/')) return http.Response('', 404);
        requests.add(request);
        return http.Response.bytes(
          _mp4(path.endsWith('/2.mp4') ? secondMs : 100000),
          ranges ? 206 : 200,
          headers: {'content-range': 'bytes 0-127/128'},
        );
      }),
    );
  }

  test('the pause after the last word stays on its own track', () async {
    final client = api();
    final overlay = (await client.readAlongTimingsFor('1'))!;
    expect(overlay.tracks.last.start, 100);
    expect(overlay.sections.last.start, 100);
    expect(overlay.clips.first.end, 95);
    expect(overlay.clipAt(99)?.section, 1);
    expect(overlay.clipAt(100)?.section, 2);
    expect(await client.readAlongTimingsFor('1'), same(overlay));
    expect(requests, hasLength(2));
    for (final request in requests) {
      expect(request.url.path, startsWith('/books/api/v1/epub/1/media-overlay/file/Audio/'));
      expect(request.url.queryParameters['fileId'], '3');
      expect(request.headers['Range'], 'bytes=0-4095');
      expect(request.headers['X-Proxy'], 'test');
    }
  });

  test('keeps proportional timing when the server ignores ranges', () async {
    final overlay = (await api(ranges: false).readAlongTimingsFor('1'))!;
    expect(overlay.tracks.last.start, closeTo(95 * 200 / 195, 0.001));
    expect(overlay.duration, closeTo(200, 0.001));
  });

  test('falls back for the whole book if a track cannot be measured', () async {
    final overlay = (await api(secondMs: 0).readAlongTimingsFor('1'))!;
    expect(overlay.tracks.last.start, closeTo(95 * 200 / 195, 0.001));
  });

  test('rejects measured lengths that do not match the standalone recording', () async {
    final overlay = (await api(secondMs: 110000).readAlongTimingsFor('1'))!;
    expect(overlay.tracks.last.start, closeTo(95 * 200 / 195, 0.001));
  });

  test('skips header requests when clip timings already match', () async {
    final overlay = (await api(audio: 195).readAlongTimingsFor('1'))!;
    expect(overlay.tracks.last.start, 95);
    expect(requests, isEmpty);
  });

  test('reuses measured track lengths after clearing all in-memory BookOrbit caches', () async {
    await api().readAlongTimingsFor('1');
    expect(requests, hasLength(2));
    BookOrbitApiService.clearCaches();
    await (await SharedPreferences.getInstance()).reload();
    final reopened = (await api().readAlongTimingsFor('1'))!;
    expect(requests, isEmpty);
    expect(reopened.tracks.last.start, 100);
    expect(reopened.clips.first.end, 95);
  });

  test('replacing an EPUB under the same ID invalidates memory and saved lengths', () async {
    await api().readAlongTimingsFor('1');
    final changed = api(hash: 'replacement');
    await changed.getLibraryItem('1'); // Refresh book details without clearing the timing cache.
    await changed.readAlongTimingsFor('1');
    expect(requests, hasLength(2));
    BookOrbitApiService.clearCaches();
    await api(hash: 'replacement').readAlongTimingsFor('1');
    expect(requests, isEmpty);
  });

  test('uses contentVersion without a hash, and never persists an unversioned measurement', () async {
    for (final (version, probes) in [('a', 2), ('a', 0), ('b', 2), (null, 2), (null, 2)]) {
      BookOrbitApiService.clearCaches();
      await api(hash: null, contentVersion: version).readAlongTimingsFor('1');
      expect(requests, hasLength(probes));
    }
  });

  test('replaces a damaged cache entry with fresh measurements', () async {
    await api().readAlongTimingsFor('1');
    final prefs = await SharedPreferences.getInstance();
    final key = prefs.getKeys().singleWhere((k) => k.endsWith('bo_read_along_lengths_1'));
    await prefs.setString(key, '{');
    BookOrbitApiService.clearCaches();
    final reopened = (await api().readAlongTimingsFor('1'))!;
    expect(requests, hasLength(2));
    expect(reopened.tracks.last.start, 100);
    BookOrbitApiService.clearCaches();
    await api().readAlongTimingsFor('1');
    expect(requests, isEmpty);
  });

  test('retries unavailable measurements after a restart', () async {
    await api(ranges: false).readAlongTimingsFor('1');
    BookOrbitApiService.clearCaches();
    final reopened = (await api().readAlongTimingsFor('1'))!;
    expect(requests, hasLength(2));
    expect(reopened.tracks.last.start, 100);
  });
}
