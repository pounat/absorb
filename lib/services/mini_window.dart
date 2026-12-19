import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../utils/app_platform.dart';
import '../utils/web_mini_stub.dart'
    if (dart.library.js_interop) '../utils/web_mini_web.dart';
import 'full_screen.dart';

/// The book on screen in the full player, for the mini player to show and
/// start while nothing is loaded yet.
abstract interface class MiniStandby {
  String get miniItemId;
  String get miniTitle;
  String get miniAuthor;

  /// Starts the book. Gives back what went wrong, if anything did.
  Future<String?> miniStart();
}

/// The small player that stays on top of other windows. On Windows the app's
/// own window shrinks down to it and goes back to where it was afterwards.
/// In a browser it is a small window of its own beside the tab, where the
/// browser has one to give (Chrome and Edge).
class MiniWindow {
  MiniWindow._();

  static const _channel = MethodChannel('com.barnabas.absorb/mini_window');

  static const double width = 300;
  static const double height = 424;

  /// True while the window is the mini player.
  static final ValueNotifier<bool> active = ValueNotifier(false);

  static bool get supported =>
      AppPlatform.isWindows || (kIsWeb && webMiniSupported);

  static MiniStandby? standby;

  /// Gets the buttons pressed in the browser's small window.
  static void Function(String action)? onWebAction;

  static bool _busy = false;

  /// The mini player is drawn first and the window shrunk around it, so the
  /// full app is never squeezed into the small window.
  static Future<void> enter() async {
    if (!supported || active.value || _busy) return;
    _busy = true;
    await FullScreen.exit();
    if (kIsWeb) {
      active.value = await webMiniShow(
        width: width,
        height: height,
        onAction: (action) => onWebAction?.call(action),
        onClosed: () => active.value = false,
      );
      _busy = false;
      return;
    }
    active.value = true;
    var shrunk = false;
    try {
      shrunk = await _channel.invokeMethod<bool>(
            'enter',
            {'width': width, 'height': height},
          ) ??
          false;
    } catch (_) {
      shrunk = false;
    }
    if (!shrunk) active.value = false;
    _busy = false;
  }

  static Future<void> exit() async {
    if (!active.value || _busy) return;
    if (kIsWeb) {
      webMiniClose();
      active.value = false;
      return;
    }
    _busy = true;
    try {
      await _channel.invokeMethod<bool>('exit');
    } catch (_) {}
    active.value = false;
    _busy = false;
  }
}
