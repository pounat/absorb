import 'dart:html' as html;

/// Only static classification leaves the owner. No session/book/capability data.
void playbackDiagnostic(String action, {String? reason, int? status}) {
  html.window.postMessage({'type':'absorb-playback-diagnostic', 'action':action,
    'reason':reason, 'status':status, 'atMs':html.window.performance.now()}, html.window.location.origin);
}
