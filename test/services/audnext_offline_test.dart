import 'dart:async';
import 'dart:io';

import 'package:absorb/services/audnext/client.dart';
import 'package:absorb/services/audnext/mapper.dart';
import 'package:absorb/services/audnext/offline.dart';
import 'package:absorb/services/audnext/offline_source.dart';
import 'package:absorb/services/audnext/sync.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

const _audio = 'a small audio file';
const _timeline = {
  'duration_ms': 5000,
  'media_version_id': 'abc',
  'tracks': [
    {'track_id': 'def', 'offset_ms': 0, 'duration_ms': 5000, 'ordinal': 1},
  ],
};
const _info = {
  'item_id': 'item',
  'title': 'Book',
  'media_version_id': 'abc',
  'timeline': _timeline,
  'duration_ms': 5000,
  'availability': 'available',
  'permissions': {'download': true, 'play': true},
};
final _file = {
  'resource_id': 'def',
  'track_ids': ['def'],
  'length_bytes': _audio.length,
  'content_type': 'audio/mpeg',
  'sha256': digest(_audio),
  'etag': '"${digest('validator')}"',
  'url': '/api/v1/media/abc/downloads/def',
};
Json _manifest({Json? file}) => {
  'item_id': 'item',
  'timeline': _timeline,
  'media_version_id': 'abc',
  'files': [file ?? _file],
  'offline_valid_until': DateTime.now()
      .toUtc()
      .add(const Duration(days: 29))
      .toIso8601String(),
};

class _Site extends Fake implements AudnextClient {
  @override
  final String scope;
  @override
  bool closed = false;
  @override
  final deviceId = 'device';
  int response = 206;
  bool interrupt = false,
      reject = false,
      corrupt = false,
      badOffset = false,
      badTag = false,
      unavailable = false;
  int reads = 0, starts = 0, closes = 0;
  final requests = <Map<String, String>>[];
  final firstChunk = Completer<void>();
  Completer<void>? pause;

  _Site([this.scope = 'a']);

  @override
  Future<void> ready() async {}

  @override
  Future<Json> get(String path, [Map<String, String>? query]) async {
    reads++;
    if (unavailable) throw const SocketException('no network');
    if (path == '/items/item') return _info;
    if (path == '/items/item/completion') {
      return {'item_id': 'item', 'revision': 0, 'completed': false};
    }
    if (path == '/items/item/progress') return {'revision': 4};
    if (path != '/items/item/media-versions/abc/download')
      throw StateError(path);
    if (reject) throw const AudnextError(403, 'FORBIDDEN', 'download revoked');
    return _manifest();
  }

  @override
  Future<Json> request(
    String method,
    String path, {
    Json? body,
    Map<String, String>? query,
    String? key,
  }) async {
    if (method == 'POST' && path == '/playback/sessions') {
      starts++;
      return {
        'session': {
          'session_id': 's$starts',
          'branch_id': 'b$starts',
          'media_version_id': 'abc',
          'device_id': 'device',
          'item_id': 'item',
          'initial_base_revision': 4,
          'start_position': positionAt(_timeline, 0),
          'sync_deadline_at': DateTime.now()
              .toUtc()
              .add(const Duration(days: 30))
              .toIso8601String(),
        },
        'timeline': _timeline,
      };
    }
    if (path == '/playback/sessions/s$starts/close') {
      closes++;
      return {};
    }
    throw StateError(path);
  }

  @override
  Future<http.StreamedResponse> media(
    String method,
    String path,
    Map<String, String> headers,
  ) async {
    expect(method, 'GET');
    expect(path, _file['url']);
    requests.add(headers);
    final range = RegExp('bytes=([0-9]+)-').firstMatch(headers['Range']!);
    final start = response == 200 ? 0 : int.parse(range![1]!);
    final body = _audio.codeUnits.skip(start).toList();
    Stream<List<int>> bytes() async* {
      if (pause != null) {
        yield body.take(5).toList();
        firstChunk.complete();
        await pause!.future;
        yield body.skip(5).toList();
        return;
      }
      if (interrupt) {
        yield body.take(5).toList();
        throw const SocketException('disconnected');
      }
      if (corrupt) body[0] ^= 1;
      yield body;
    }

    return http.StreamedResponse(
      bytes(),
      response,
      contentLength: body.length,
      headers: {
        'etag': badTag ? '"wrong"' : _file['etag'] as String,
        'content-range':
            'bytes ${badOffset ? 1 : start}-${_audio.length - 1}/${_audio.length}',
      },
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  late _Site site;
  late AudnextDownloads downloads;
  AudnextDownloads create(_Site s) => AudnextDownloads(
    s,
    AudnextSync(s),
    android: true,
    storage: () async => dir,
  );
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    dir = await Directory.systemTemp.createTemp('absorb-download-');
    site = _Site();
    downloads = create(site);
  });
  tearDown(() async => dir.delete(recursive: true));

  test(
    'reject a changed edition, track mapping, URL or validator before writing',
    () {
      for (final data in [
        {..._manifest(), 'media_version_id': 'other'},
        {
          ..._manifest(),
          'timeline': {..._timeline, 'duration_ms': 1},
        },
        for (final field in [
          {'url': 'https://other.example/audio'},
          {
            'track_ids': ['other'],
          },
          {'etag': 'W/"weak"'},
          {'sha256': '../file'},
          {'length_bytes': 0},
        ])
          _manifest(file: {..._file, ...field}),
      ]) {
        expect(
          () => OfflineBook(dir, _info, data, DateTime.now()),
          throwsA(isA<AudnextError>()),
        );
      }
    },
  );

  test(
    'large file verification also rejects a same-length replacement',
    () async {
      final content = List.filled(65536, 'audnext audiobook').join();
      final file = File('${dir.path}/large');
      await file.writeAsString(content);
      final meta = {'length_bytes': content.length, 'sha256': digest(content)};
      expect(await verifiedFile(file, meta), true);
      await file.writeAsString(content.toUpperCase());
      expect(await verifiedFile(file, meta), false);
    },
  );

  test(
    'the Wi-Fi setting stops an active transfer and leaves a removable partial file',
    () async {
      var wifi = true;
      site.pause = Completer<void>();
      final result = downloads.download(
        'item',
        checkNetwork: () {
          if (!wifi)
            throw const AudnextError(0, 'WIFI_ONLY', 'Wifi unavailable');
        },
      );
      await site.firstChunk.future;
      wifi = false;
      site.pause!.complete();
      await expectLater(result, throwsA(isA<AudnextError>()));
      expect(downloads.partial['item']!.partialBytes, 5);
      await downloads.delete('item');
      final restored = create(site);
      await restored.init();
      expect(restored.partial, isEmpty);
      expect(restored.available('item'), false);
    },
  );

  test(
    'cancel an active or queued book without leaving a playable copy',
    () async {
      site.pause = Completer<void>();
      final result = downloads.download('item');
      await site.firstChunk.future;
      final waiting = downloads.download('other', title: 'Next');
      await Future<void>.delayed(Duration.zero);
      expect(downloads.active.keys, ['item']);
      expect(downloads.waiting.keys, ['other']);
      expect(downloads.titles['other'], 'Next');
      downloads.cancel('other');
      await waiting;
      downloads.cancel('item');
      site.pause!.complete();
      await result;
      expect(site.requests, hasLength(1));
      expect(downloads.books, isEmpty);
      expect(downloads.waiting, isEmpty);
      expect(downloads.active, isEmpty);
      expect(downloads.partial, isEmpty);
      expect(site.starts, 0);
    },
  );

  for (final code in [206, 200]) {
    test(
      'resume using If-Range, ${code == 200 ? 'truncate the partial on 200' : 'append only the matching 206'}',
      () async {
        site.interrupt = true;
        await expectLater(
          downloads.download('item'),
          throwsA(isA<SocketException>()),
        );
        expect(downloads.books, isEmpty);
        expect(downloads.active, isEmpty);
        expect(site.starts, 0);
        site
          ..interrupt = false
          ..response = code;
        final restored = create(site);
        await restored.init();
        expect(restored.partial['item']!.partialBytes, 5);
        expect(restored.available('item'), false);
        await restored.download('item');
        expect(restored.partial, isEmpty);
        expect(site.requests.last, {
          'Range': 'bytes=5-',
          'If-Range': _file['etag'],
        });
        expect(
          await restored.books['item']!.data(_file).readAsString(),
          _audio,
        );
        expect(restored.available('item'), true);
        expect(site.closes, 1);
      },
    );
  }

  test(
    'bad body, ETag or byte offsets never publish a playable download',
    () async {
      for (final configure in [
        (_Site s) => s.corrupt = true,
        (_Site s) => s.badTag = true,
        (_Site s) => s.badOffset = true,
      ]) {
        final broken = _Site();
        configure(broken);
        final bad = create(broken);
        await expectLater(bad.download('item'), throwsA(isA<AudnextError>()));
        expect(bad.books, isEmpty);
        expect(broken.starts, 0);
        final restored = create(site);
        await restored.init();
        expect(restored.books, isEmpty);
      }
    },
  );

  test(
    'local sources honor ranges, If-Range, file integrity and deletion',
    () async {
      await downloads.download('item');
      final book = downloads.books['item']!;
      final source = OfflineSource(downloads, book);
      final head = await source.open('def', 'HEAD', {});
      expect(head.contentLength, _audio.length);
      expect(await head.stream.toBytes(), isEmpty);
      final part = await source.open('def', 'GET', {'range': 'bytes=1-6'});
      expect(part.statusCode, 206);
      expect(part.headers['content-range'], 'bytes 1-6/${_audio.length}');
      expect(await part.stream.bytesToString(), _audio.substring(1, 7));
      final suffix = await source.open('def', 'GET', {'range': 'bytes=-4'});
      expect(await suffix.stream.bytesToString(), 'file');
      final full = await source.open('def', 'GET', {
        'range': 'bytes=5-',
        'if-range': '"stale"',
      });
      expect(full.statusCode, 200);
      expect(await full.stream.bytesToString(), _audio);
      for (final r in ['bytes=30-', 'bytes=-0', 'bytes=2-1', 'bytes=2-3,5-6']) {
        expect((await source.open('def', 'GET', {'range': r})).statusCode, 416);
      }
      await book.data(_file).writeAsString(_audio.toUpperCase());
      final check = OfflineSource(downloads, book);
      expect((await check.open('def', 'GET', {})).statusCode, 410);
      expect(downloads.available('item'), false);
      final repair = create(site);
      await repair.init();
      expect(repair.partial.keys, ['item']);
      await repair.download('item');
      expect(await repair.books['item']!.data(_file).readAsString(), _audio);
      await repair.delete('item');
      expect(source.valid, false);
      expect((await source.open('def', 'GET', {})).statusCode, 403);
      expect(await book.directory.exists(), false);
    },
  );

  test(
    'separate devices, expired grants, outages and persisted revocation',
    () async {
      await downloads.download('item');
      final other = create(_Site('another-device'));
      await other.init();
      expect(other.books, isEmpty);
      final reads = site.reads;
      final local = await downloads.open('item', offline: true);
      expect(site.reads, reads);
      final source = OfflineSource(downloads, local.book);
      expect(local.book.valid(local.book.expires), false);
      expect(
        local.book.valid(local.book.checked.subtract(const Duration(hours: 1))),
        false,
      );
      site.unavailable = true;
      expect(
        (await downloads.open('item', offline: false)).book.checked,
        local.book.checked,
      );
      site
        ..unavailable = false
        ..reject = true;
      await expectLater(
        downloads.open('item', offline: false),
        throwsA(isA<AudnextError>()),
      );
      expect(source.valid, false);
      final restored = create(site);
      await expectLater(
        restored.open('item', offline: true),
        throwsA(isA<AudnextError>()),
      );
      expect(restored.available('item'), false);
      site.reject = false;
      expect((await restored.open('item', offline: false)).book.blocked, false);
      expect(restored.available('item'), true);
    },
  );
}
