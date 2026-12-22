import 'dart:js_interop';

import 'package:web/web.dart' as web;

bool get webFullScreenSupported {
  try {
    return web.document.fullscreenEnabled;
  } catch (_) {
    return false;
  }
}

bool get webFullScreenOn => web.document.fullscreenElement != null;

/// The browser leaves full screen by itself, on Esc for one, so the app hears
/// about every change rather than keeping its own count.
void webFullScreenListen(void Function(bool on) changed) {
  web.document.addEventListener(
    'fullscreenchange',
    ((web.Event _) => changed(webFullScreenOn)).toJS,
  );
}

Future<bool> webFullScreenEnter() async {
  try {
    await web.document.documentElement?.requestFullscreen().toDart;
    return webFullScreenOn;
  } catch (_) {
    return false;
  }
}

Future<void> webFullScreenExit() async {
  if (!webFullScreenOn) return;
  try {
    await web.document.exitFullscreen().toDart;
  } catch (_) {}
}
