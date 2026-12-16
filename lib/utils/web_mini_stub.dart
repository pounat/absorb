// The browser's small always-on-top window. There is none outside a browser.

bool get webMiniSupported => false;

bool get webMiniOpen => false;

Future<bool> webMiniShow({
  required double width,
  required double height,
  required void Function(String action) onAction,
  required void Function() onClosed,
}) async =>
    false;

void webMiniClose() {}

void webMiniUpdate({
  required String title,
  required String line,
  required double progress,
  required bool playing,
  required bool enabled,
  required bool canPlay,
  required int backSeconds,
  required int forwardSeconds,
  required String backLabel,
  required Map<String, String> colors,
}) {}

Future<void> webMiniSetCover(String? url, Map<String, String> headers) async {}
