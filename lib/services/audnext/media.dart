import 'dart:async';
import 'dart:io';

import 'client.dart';
import 'playback.dart';

/// ExoPlayer, AVPlayer and the image cache can keep loading long after the
/// cookie attached to an AudioSource would have expired. Resolve it per GET.
/// One random, loopback-only namespace per login. No cookies in player URLs.
class AudnextMedia {
  final AudnextClient client;
  final Future<String?> Function(String itemId) cover;
  final String _secret = newId();
  HttpServer? _server;
  Future<void>? _starting;
  final _sources = <String, AudnextSource>{};
  final String? Function(String itemId)? localCover;
  AudnextMedia(this.client, this.cover, {this.localCover});

  Future<void> start() {
    if (_server != null) return Future.value();
    return _starting ??= _bind().whenComplete(() => _starting = null);
  }

  Future<void> _bind() async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    if (client.closed) {
      await server.close(force: true);
      return;
    }
    _server = server;
    server.listen(
      _handle,
      onDone: () {
        if (identical(server, _server)) _server = null;
      },
    );
  }

  String get _prefix => 'http://127.0.0.1:${_server?.port}/$_secret';

  String coverUrl(String id, int? width, String? version) {
    if (_server == null) return '';
    final size = width == null
        ? 0
        : width <= 120
        ? 120
        : width <= 240
        ? 240
        : width <= 360
        ? 360
        : 480;
    return '$_prefix/cover/$id/$size?v=${Uri.encodeQueryComponent(version ?? '')}';
  }

  String trackUrl(AudnextSource source, String track) {
    _sources[source.id] = source;
    return '$_prefix/stream/${source.id}/$track';
  }

  void release(String session) => _sources.remove(session)?.release();

  Future<void> close() async {
    for (final source in _sources.values) {
      source.release();
    }
    _sources.clear();
    final old = _server;
    _server = null;
    await old?.close(force: true);
  }

  Future<void> _handle(HttpRequest req) async {
    final res = req.response;
    try {
      final p = req.uri.pathSegments;
      if (p.length != 4 ||
          p.first != _secret ||
          client.closed ||
          (req.method != 'GET' && req.method != 'HEAD')) {
        res.statusCode = 404;
        return;
      }
      String? path;
      AudnextSource? source;
      if (p[1] == 'cover' && RegExp(r'^[a-f0-9-]{36}$').hasMatch(p[2])) {
        final file = localCover?.call(p[2]);
        if (file != null && await File(file).exists()) {
          res.headers.contentType = ContentType('image', 'jpeg');
          res.contentLength = await File(file).length();
          if (req.method == 'GET') await res.addStream(File(file).openRead());
          return;
        }
        final root = await cover(p[2]);
        if (root != null) path = p[3] == '0' ? root : '$root/${p[3]}';
      } else if (p[1] == 'stream') {
        source = _sources[p[2]];
      }
      if (path == null && source == null) {
        res.statusCode = 404;
        return;
      }
      final headers = <String, String>{};
      for (final key in [
        'range',
        'if-range',
        'if-none-match',
        'if-modified-since',
      ]) {
        final v = req.headers.value(key);
        if (v != null) headers[key] = v;
      }
      final data = source == null
          ? await client.media(req.method, path!, headers)
          : await source.open(p[3], req.method, headers);
      res.statusCode = data.statusCode;
      for (final key in [
        'content-type',
        'content-length',
        'content-range',
        'accept-ranges',
        'etag',
        'last-modified',
        'cache-control',
      ]) {
        final v = data.headers[key];
        if (v != null) res.headers.set(key, v);
      }
      if (req.method == 'HEAD') {
        await data.stream.drain<void>();
      } else {
        await res.addStream(data.stream);
      }
    } catch (_) {
      // The player may close a range request mid-stream on a seek.
      try {
        res.statusCode = 502;
      } catch (_) {}
    } finally {
      try {
        await res.close();
      } catch (_) {}
    }
  }
}
