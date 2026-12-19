import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../services/player_settings.dart';

/// The small taps the phone gives back. All of them go through here, so the
/// Haptic feedback switch in General turns every one of them off.
abstract final class Haptics {
  static DateTime _lastTick = DateTime(0);

  @visibleForTesting
  static DateTime Function() clock = DateTime.now;

  static void light() {
    if (PlayerSettings.haptics) HapticFeedback.lightImpact();
  }

  static void medium() {
    if (PlayerSettings.haptics) HapticFeedback.mediumImpact();
  }

  /// A tick, as for each step a drag passes. A drag across many steps at
  /// once would buzz instead, so ticks come no closer than 35 ms.
  static void selection() {
    if (!PlayerSettings.haptics) return;
    final now = clock();
    if (now.difference(_lastTick).inMilliseconds < 35) return;
    _lastTick = now;
    HapticFeedback.selectionClick();
  }
}
