import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../services/native_tab_bar.dart';
import 'app_platform.dart';

/// A phone turned on its side. The tabs stay at the charger end of the phone
/// and the player card runs on under the camera at the other end.
abstract final class PhoneSideways {
  static const _channel = MethodChannel('com.barnabas.absorb/turn');

  /// Which side of the screen the charger end is on.
  static final ValueNotifier<bool> chargerOnLeft = ValueNotifier(false);

  /// A browser or a computer, read from the target platform so a test can
  /// stand in for one.
  static bool get onComputer =>
      kIsWeb ||
      switch (defaultTargetPlatform) {
        TargetPlatform.windows || TargetPlatform.macOS || TargetPlatform.linux => true,
        _ => false,
      };

  /// A computer has no charger end, so its tabs go down the left as the
  /// workspace sidebar does.
  static bool get tabsOnLeft => onComputer || chargerOnLeft.value;

  static bool _listening = false;

  static void listen() {
    if (_listening || AppPlatform.lacksPhonePlugins || AppPlatform.isTv) return;
    _listening = true;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'turned') _take(call.arguments);
    });
    unawaited(_ask());
  }

  static Future<void> _ask() async {
    try {
      _take(await _channel.invokeMethod<String>('chargerSide'));
    } on MissingPluginException {
      debugPrint('[Sideways] not built into this app');
    } on PlatformException catch (e) {
      debugPrint('[Sideways] could not tell which way round: ${e.code} ${e.message}');
    }
  }

  // Upright says nothing about a side, so the last one stands.
  static void _take(Object? side) {
    if (side == 'left') chargerOnLeft.value = true;
    if (side == 'right') chargerOnLeft.value = false;
  }

  /// A split-screen window can be wider than tall on a phone held upright,
  /// and has no room for the tabs beside the page. The system's own tab bar
  /// on iOS stays along the bottom, as it does in the system's apps.
  static bool of(BuildContext context) => fits(MediaQuery.sizeOf(context));

  static bool fits(Size screen) =>
      !AppPlatform.isTv &&
      !NativeTabBar.active.value &&
      screen.width > screen.height &&
      screen.height < 600 &&
      screen.width >= 560;

  // As thick as the tab pill on a phone held upright.
  static const _barWidth = 64.0;

  /// The strip the tabs take, from the edge of the screen. An iPhone leaves
  /// that end empty to match the camera's, so the tabs go in there. On
  /// Android anything there is the system's own buttons.
  static double tabStrip(EdgeInsets padding) {
    final end = tabsOnLeft ? padding.left : padding.right;
    return AppPlatform.isIOS ? math.max(end, _barWidth + 12) : end + _barWidth + 12;
  }

  static double _tabsFromEdge(EdgeInsets padding) =>
      AppPlatform.isIOS ? (tabStrip(padding) - _barWidth) / 2 : tabStrip(padding) - _barWidth - 6;

  /// The same bar as on the phone held upright, so nearly as long as the
  /// phone is wide.
  static Rect tabBar(Size screen, EdgeInsets padding) {
    final top = padding.top > 0 ? padding.top + 4 : 12.0;
    final height = screen.height - top - 12;
    final from = _tabsFromEdge(padding);
    return Rect.fromLTWH(
      tabsOnLeft ? from : screen.width - from - _barWidth,
      top,
      _barWidth,
      height,
    );
  }

  /// What a page has to keep its words and buttons clear of.
  static EdgeInsets pagePadding(EdgeInsets padding) => tabsOnLeft
      ? padding.copyWith(left: tabStrip(padding))
      : padding.copyWith(right: tabStrip(padding));

  /// Only what really covers something: the camera, and on Android the
  /// system's buttons.
  static EdgeInsets covered(EdgeInsets padding) {
    if (!AppPlatform.isIOS) return padding;
    return tabsOnLeft ? padding.copyWith(left: 0) : padding.copyWith(right: 0);
  }

  static const _cardEdge = 8.0;

  /// Where the player card sits: from beside the tabs out under the camera.
  static Rect card(Size screen, EdgeInsets padding) {
    final strip = tabStrip(padding);
    return Rect.fromLTRB(
      tabsOnLeft ? strip : _cardEdge,
      padding.top > 0 ? padding.top + 2 : _cardEdge,
      screen.width - (tabsOnLeft ? _cardEdge : strip),
      screen.height - (padding.bottom > 0 ? 16 : _cardEdge),
    );
  }

  /// How much of [padding] reaches into [place].
  static EdgeInsets into(EdgeInsets padding, Rect place, Size screen) => EdgeInsets.fromLTRB(
        math.max(0, padding.left - place.left),
        math.max(0, padding.top - place.top),
        math.max(0, padding.right - (screen.width - place.right)),
        math.max(0, padding.bottom - (screen.height - place.bottom)),
      );
}

/// What the pages beside the standing tabs can't read off their own padding,
/// which has the tabs in it.
class SidewaysScope extends InheritedWidget {
  const SidewaysScope({super.key, required this.padding, required super.child});

  /// The screen's own.
  final EdgeInsets padding;

  static SidewaysScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SidewaysScope>();

  static EdgeInsets paddingOf(BuildContext context) =>
      maybeOf(context)?.padding ?? MediaQuery.paddingOf(context);

  @override
  bool updateShouldNotify(SidewaysScope old) => old.padding != padding;
}
