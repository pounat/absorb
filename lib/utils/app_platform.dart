import 'dart:io';

import 'package:flutter/foundation.dart';

abstract final class AppPlatform {
  static bool get isWeb => kIsWeb;
  static bool get isAndroid => !kIsWeb && Platform.isAndroid;
  static bool get isIOS => !kIsWeb && Platform.isIOS;
  static bool get isMacOS => !kIsWeb && Platform.isMacOS;
  static bool get isWindows => !kIsWeb && Platform.isWindows;
  static bool get isLinux => !kIsWeb && Platform.isLinux;

  static bool get isDesktop => isMacOS || isWindows || isLinux;

  /// What sits between folders in a path. A browser has no real files; the
  /// ones kept in memory there use a slash.
  static String get pathSeparator => kIsWeb ? '/' : Platform.pathSeparator;
  static bool get isMobile => isAndroid || isIOS;

  /// Whether a reorder list lets a row be held and dragged. Elsewhere Flutter
  /// adds its own grab bar, which doubles the one the rows already have.
  static bool get reorderByHold => switch (defaultTargetPlatform) {
    TargetPlatform.android ||
    TargetPlatform.iOS ||
    TargetPlatform.fuchsia => true,
    _ => false,
  };

  /// An Android TV or Google TV, driven by a remote. Set at startup from the
  /// device's features, before the first screen is chosen.
  static bool isTv = false;

  /// The phone's plugins - audio engine, downloads, widgets, car, cast,
  /// notifications - exist on Android and iOS only. The browser and, for now,
  /// the desktop OSes run without them and take the web code paths.
  static bool get lacksPhonePlugins => isWeb || isDesktop;

  /// No downloads and no offline mode: the browser, and the computers the
  /// download code has not been tried on. Phones and Windows have both.
  static bool get lacksDownloads => isWeb || (isDesktop && !isWindows);
}
