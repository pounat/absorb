import 'package:flutter/services.dart';

import '../utils/app_platform.dart';

/// Whether the Windows app opens when the user signs in to the computer.
/// Windows keeps the answer, so it is asked each time and never saved here.
class StartAtLogin {
  StartAtLogin._();

  static const _channel = MethodChannel('com.barnabas.absorb/startup');

  static bool get supported => AppPlatform.isWindows;

  static Future<bool> isOn() async {
    if (!supported) return false;
    try {
      return await _channel.invokeMethod<bool>('isOn') ?? false;
    } catch (_) {
      return false;
    }
  }

  /// What Windows holds afterwards, or null when it refused the change.
  static Future<bool?> set(bool on) async {
    if (!supported) return null;
    try {
      return await _channel.invokeMethod<bool>('set', on);
    } catch (_) {
      return null;
    }
  }
}
