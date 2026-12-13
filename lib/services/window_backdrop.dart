import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/app_platform.dart';

enum WindowBackdropStyle { solid, mica, frosted }

/// What Windows 11 draws behind the window: Mica or a frosted blur of the
/// desktop, showing through the title bar and anything the app leaves clear.
/// It also keeps the title bar on the app's light or dark theme.
class WindowBackdrop {
  WindowBackdrop._();

  static const _channel = MethodChannel('com.barnabas.absorb/window_backdrop');
  static const _prefKey = 'windows_window_backdrop';

  /// What the window shows right now. It only leaves solid once Windows has
  /// put the material there, so nothing in the app goes clear over nothing.
  static final ValueNotifier<WindowBackdropStyle> style =
      ValueNotifier(WindowBackdropStyle.solid);

  /// Pop-ups and panels that sit over the page blur what is behind them.
  /// On with a window material, and on the web when Frosted is picked: a
  /// browser tab has nothing behind it to show, so there only the things
  /// that hang over the page go frosted and the window itself stays solid.
  static final ValueNotifier<bool> frost = ValueNotifier(false);

  static bool supported = false;
  static WindowBackdropStyle _chosen = WindowBackdropStyle.solid;
  static bool? _dark;

  static bool get active => style.value != WindowBackdropStyle.solid;
  static WindowBackdropStyle get chosen => _chosen;

  static Future<void> load() async {
    if (!AppPlatform.isWindows && !AppPlatform.isWeb) return;
    if (AppPlatform.isWeb) {
      supported = true;
    } else {
      try {
        supported = await _channel.invokeMethod<bool>('isSupported') ?? false;
      } catch (_) {
        supported = false;
      }
    }
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefKey);
    _chosen = WindowBackdropStyle.values.firstWhere(
      (s) => s.name == saved,
      orElse: () => WindowBackdropStyle.solid,
    );
    await _apply();
  }

  static Future<void> choose(WindowBackdropStyle value) async {
    _chosen = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, value.name);
    await _apply();
  }

  static void setDark(bool dark) {
    if (!AppPlatform.isWindows || _dark == dark) return;
    _dark = dark;
    _apply();
  }

  static Future<void> _apply() async {
    if (AppPlatform.isWeb) {
      frost.value = _chosen == WindowBackdropStyle.frosted;
      return;
    }
    final dark = _dark;
    if (dark == null) return;
    final want = supported ? _chosen : WindowBackdropStyle.solid;
    var shown = false;
    try {
      shown = await _channel.invokeMethod<bool>(
            'set',
            {'style': want.name, 'dark': dark},
          ) ??
          false;
    } catch (_) {
      shown = false;
    }
    style.value = shown ? want : WindowBackdropStyle.solid;
    frost.value = active;
  }
}

/// Tells the window which theme the app is in, from under the app's theme.
class WindowBackdropHost extends StatelessWidget {
  const WindowBackdropHost({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    WindowBackdrop.setDark(Theme.of(context).brightness == Brightness.dark);
    return child;
  }
}
