import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../utils/app_platform.dart';
import '../utils/web_full_screen_stub.dart'
    if (dart.library.js_interop) '../utils/web_full_screen_web.dart';

/// The app filling the whole screen, with no title bar, taskbar or browser
/// bars. F11 goes in and out, and Esc comes out.
class FullScreen {
  FullScreen._();

  static const _channel = MethodChannel('com.barnabas.absorb/full_screen');

  static final ValueNotifier<bool> active = ValueNotifier(false);

  static bool get supported => AppPlatform.isWindows || (kIsWeb && webFullScreenSupported);

  static bool _busy = false;
  static bool _listening = false;

  /// Starts listening for F11 and Esc, and in a browser for the tab leaving
  /// full screen by itself.
  static void start() {
    if (!supported) return;
    if (kIsWeb && !_listening) {
      _listening = true;
      webFullScreenListen((on) => active.value = on);
    }
    HardwareKeyboard.instance.removeHandler(_onKey);
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  static bool _onKey(KeyEvent event) {
    if (event is! KeyDownEvent) return false;
    if (event.logicalKey == LogicalKeyboardKey.f11) {
      toggle();
      return true;
    }
    // A browser leaves full screen on Esc before the page hears it. In the
    // Windows app, Esc still closes whatever pop-up is open first.
    if (event.logicalKey == LogicalKeyboardKey.escape && active.value && !kIsWeb && !closesSomething()) {
      exit();
      return true;
    }
    return false;
  }

  /// Whether Esc has a pop-up or page to close. Set by the app.
  static bool Function() closesSomething = () => false;

  static Future<void> toggle() => active.value ? exit() : enter();

  static Future<void> enter() async {
    if (!supported || active.value || _busy) return;
    _busy = true;
    try {
      if (kIsWeb) {
        active.value = await webFullScreenEnter();
      } else {
        active.value = await _channel.invokeMethod<bool>('enter') ?? false;
      }
    } catch (_) {
      active.value = false;
    }
    _busy = false;
  }

  static Future<void> exit() async {
    if (!active.value || _busy) return;
    _busy = true;
    try {
      if (kIsWeb) {
        await webFullScreenExit();
        active.value = webFullScreenOn;
      } else {
        await _channel.invokeMethod<bool>('exit');
        active.value = false;
      }
    } catch (_) {}
    _busy = false;
  }
}
