import 'dart:js_interop';

import 'package:flutter/foundation.dart';
import 'package:just_audio_web/just_audio_web.dart' as player;
import 'package:web/web.dart' as web;

/// Has the browser's player ask [resolve] for a track's real address just
/// before it loads the track.
void setTrackResolver(Future<Uri> Function(Uri uri)? resolve) => player.resolveTrackUri = resolve;

bool get _workersAllowed {
  try {
    return web.window.isSecureContext;
  } catch (_) {
    return false;
  }
}

/// Starts narration_sw.js, which plays audio straight out of an EPUB on the
/// server. Browsers only allow it on https and localhost. [signIn] gives it
/// the headers the server wants, renewed when asked.
Future<void> startTrackWorker(Future<Map<String, String>> Function(bool renew) signIn) async {
  if (!_workersAllowed) return;
  try {
    final workers = web.window.navigator.serviceWorker;
    workers.addEventListener(
      'message',
      (web.MessageEvent e) {
        final data = e.data.dartify();
        if (data is! Map || data['type'] != 'absorb-narration-auth') return;
        final ports = e.ports.toDart;
        if (ports.isEmpty) return;
        signIn(data['renew'] == true).then(
          (headers) => ports.first.postMessage(headers.jsify()),
          onError: (Object _) => ports.first.postMessage(<String, String>{}.jsify()),
        );
      }.toJS,
    );
    await workers.register('narration_sw.js'.toJS).toDart;
  } catch (e) {
    debugPrint('[NarrationStream] the browser would not start the streaming helper: $e');
  }
}

/// Whether narration_sw.js is answering for this page.
bool get trackWorkerReady {
  if (!_workersAllowed) return false;
  try {
    return web.window.navigator.serviceWorker.controller != null;
  } catch (_) {
    return false;
  }
}

/// Fetches [count] bytes of [url] from [start] and keeps them in the browser,
/// unpacked when [deflated], as an address the player can play. The bytes
/// never pass through the app's own memory. A status other than 206 comes
/// back with no address.
Future<({int status, String? address, int size})> fetchBlobUrl(
  Uri url,
  Map<String, String> headers,
  int start,
  int count,
  String mime, {
  required bool deflated,
}) async {
  final res = await web.window
      .fetch(
        url.toString().toJS,
        web.RequestInit(
          headers: {...headers, 'Range': 'bytes=$start-${start + count - 1}'}.jsify()! as web.HeadersInit,
          cache: 'no-store',
        ),
      )
      .toDart;
  if (res.status != 206) {
    try {
      await res.body?.cancel().toDart;
    } catch (_) {}
    return (status: res.status, address: null, size: 0);
  }
  final web.Blob blob;
  final body = res.body;
  if (deflated && body != null) {
    final unpacked = body.pipeThrough(web.DecompressionStream('deflate-raw') as web.ReadableWritablePair);
    blob = await web.Response(unpacked).blob().toDart;
  } else {
    blob = await res.blob().toDart;
  }
  final typed = blob.slice(0, blob.size, mime);
  return (status: 206, address: web.URL.createObjectURL(typed), size: blob.size);
}

void dropBlobUrl(String url) => web.URL.revokeObjectURL(url);
