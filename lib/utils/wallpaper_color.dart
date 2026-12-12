import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';

import 'app_platform.dart';

/// The color the system takes from the wallpaper. Only Android 12 and up has
/// one; everywhere else this is null, and the Wallpaper choice under My color
/// stays hidden.
class WallpaperColor {
  static Color? _known;

  /// What [read] last found, for code that cannot wait for it.
  static Color? get known => _known;

  static Future<Color?> read() async {
    if (!AppPlatform.isAndroid) return _known = null;
    try {
      final palette = await DynamicColorPlugin.getCorePalette();
      // The middle of the system's main color, about as bright as the
      // swatches beside it, so it works as an accent in light and dark.
      return _known = palette == null ? null : Color(palette.primary.get(50));
    } catch (_) {
      return _known = null;
    }
  }
}
