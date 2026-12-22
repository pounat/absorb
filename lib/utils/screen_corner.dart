import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'app_platform.dart';

/// How round the corners of the phone's screen are, so a card growing to
/// fill the screen ends with the screen's own corners rather than square
/// ones the glass cuts off.
abstract final class ScreenCorner {
  static const _channel = MethodChannel('com.barnabas.absorb/turn');

  // In the screen's own pixels; zero when the app doesn't reach all four
  // corners, as in split screen.
  static double _pixels = 0;

  static void ask() {
    if (!AppPlatform.isAndroid || AppPlatform.isTv) return;
    unawaited(() async {
      try {
        _pixels = (await _channel.invokeMethod<num>('screenCorner'))?.toDouble() ?? 0;
      } on MissingPluginException {
        _pixels = 0;
      } on PlatformException catch (e) {
        debugPrint('[Corner] could not read the screen corners: ${e.code} ${e.message}');
      }
    }());
  }

  @visibleForTesting
  static double? debugRadius;

  static double of(BuildContext context) {
    if (debugRadius case final radius?) return radius;
    if (AppPlatform.isAndroid) return _pixels / MediaQuery.devicePixelRatioOf(context);
    // iOS has no way to ask. Phones and iPads without a home button have
    // rounded screens, near enough these sizes.
    if (!AppPlatform.isIOS || MediaQuery.viewPaddingOf(context).bottom <= 0) return 0;
    return MediaQuery.sizeOf(context).shortestSide < 600 ? 47 : 18;
  }
}
