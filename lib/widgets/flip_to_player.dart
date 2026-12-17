import 'dart:async';

import 'package:flutter/material.dart';

import '../screens/absorbing_screen.dart';
import 'absorbing_card.dart';
import 'book_details_card.dart';
import 'stackable_sheet.dart';

/// Turns an open details card over into the Absorbing card of what was just
/// started, once that card is in place behind it.
class FlipToPlayer {
  FlipToPlayer._(this._nav, this._route, this._itemId, this._episodeId);

  final NavigatorState _nav;
  final BookDetailsCardRoute<dynamic> _route;
  final String _itemId;
  final String? _episodeId;
  final _done = Completer<void>();
  final _since = Stopwatch()..start();
  Rect? _lastSeen;
  bool _called = false;

  static FlipToPlayer? _running;

  /// When no card is turning into the player any more.
  static Future<void> get finished => _running?._done.future ?? Future.value();

  /// Null when [context] isn't on a card that can do it, for the caller to
  /// close what is open itself.
  static FlipToPlayer? begin(BuildContext context, String itemId, {String? episodeId}) {
    final route = context.getInheritedWidgetOfExactType<BookDetailsCardScope>()?.route;
    if (route == null || route.still || route.face != null || !route.isCurrent) return null;
    final flip = _running = FlipToPlayer._(route.navigator!, route, itemId, episodeId);
    flip._watch();
    return flip;
  }

  /// Nothing is going to play after all.
  void giveUp() => _called = true;

  void _watch() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_done.isCompleted) return;
      if (!_route.isActive) return _finish();
      if (_called || !_route.isCurrent || _since.elapsed > const Duration(seconds: 5)) {
        _nav.popUntil((r) => r.isFirst);
        return _finish();
      }
      AbsorbingScreen.landFront();
      final card = AbsorbingCard.facing(_itemId, _episodeId);
      final rect = card?.faceRect;
      final screen = MediaQuery.sizeOf(_nav.context);
      final still = rect != null && rect == _lastSeen && (Offset.zero & screen).contains(rect.center);
      final slot = PlayerCardSlot.measure?.call();
      final inPlace = card != null &&
          still &&
          (card.faceIsBare || slot == null || (rect.center.dx - slot.center.dx).abs() < 3);
      _lastSeen = rect;
      if (!inPlace) return _watch();
      dropSheetsUnder(_route);
      _route.turnInto(card);
      _route.completed.whenComplete(_finish);
      // Never left waiting on, whatever becomes of the card.
      Timer(const Duration(milliseconds: 900), _finish);
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  void _finish() {
    if (_done.isCompleted) return;
    _done.complete();
    if (identical(_running, this)) _running = null;
  }
}
