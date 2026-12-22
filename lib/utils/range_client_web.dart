import 'dart:js_interop';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:web/web.dart' as web;

/// The client used to read pieces of a file on the server. In a browser these
/// requests have to skip the browser's cache: Chrome's cache turns away
/// overlapping partial requests for one address
/// (net::ERR_CACHE_OPERATION_NOT_SUPPORTED), which shows up as a failed fetch.
http.Client rangeClient() => _UncachedClient();

class _UncachedClient extends http.BaseClient {
  static const _passedOn = ['content-range', 'content-length', 'content-type', 'accept-ranges'];

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final body = await request.finalize().toBytes();
    final web.Response res;
    try {
      res = await web.window
          .fetch(
            request.url.toString().toJS,
            web.RequestInit(
              method: request.method,
              headers: request.headers.jsify()! as web.HeadersInit,
              body: body.isEmpty ? null : body.toJS,
              cache: 'no-store',
            ),
          )
          .toDart;
    } catch (e) {
      throw http.ClientException('$e', request.url);
    }
    final headers = <String, String>{};
    for (final name in _passedOn) {
      final value = res.headers.get(name);
      if (value != null) headers[name] = value;
    }
    return http.StreamedResponse(_body(res, request.url), res.status, headers: headers, request: request);
  }

  Stream<List<int>> _body(web.Response res, Uri url) async* {
    final reader = res.body?.getReader() as web.ReadableStreamDefaultReader?;
    if (reader == null) return;
    var finished = false;
    try {
      while (true) {
        final web.ReadableStreamReadResult chunk;
        try {
          chunk = await reader.read().toDart;
        } catch (e) {
          throw http.ClientException('$e', url);
        }
        if (chunk.done) {
          finished = true;
          break;
        }
        final Uint8List bytes = (chunk.value as JSUint8Array).toDart;
        yield bytes;
      }
    } finally {
      if (!finished) {
        try {
          await reader.cancel().toDart;
        } catch (_) {}
      }
    }
  }
}
