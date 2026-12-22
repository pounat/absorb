import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'reader_frame.dart';

/// Leaves swipes from the bottom edge to the phone. Android only takes a
/// swipe home or to recent apps for itself once it is sure of it, and until
/// then the page under it would scroll along. Taps there still go through.
class EdgeSwipeGuard extends StatelessWidget {
  const EdgeSwipeGuard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final edge = MediaQuery.systemGestureInsetsOf(context).bottom;
    // A phone's own nudge before a drag counts is often smaller than the
    // default, and lists go by it, so this must too to hear of it first.
    final settings = MediaQuery.gestureSettingsOf(context);
    return Stack(
      fit: StackFit.expand,
      children: [
        child,
        // On top, so it hears of a swipe before anything that scrolls does.
        ValueListenableBuilder<bool>(
          valueListenable: ReaderBars.instance.away,
          builder: (context, reading, _) => reading || edge <= 0
              ? const SizedBox.shrink()
              : Align(
                  alignment: Alignment.bottomCenter,
                  child: SizedBox(
                    width: double.infinity,
                    height: edge,
                    child: RawGestureDetector(
                      behavior: HitTestBehavior.translucent,
                      excludeFromSemantics: true,
                      gestures: {
                        _EdgeSwipe: GestureRecognizerFactoryWithHandlers<_EdgeSwipe>(
                          _EdgeSwipe.new,
                          (swipe) => swipe
                            ..gestureSettings = settings
                            ..onUpdate = (_) {},
                        ),
                      },
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

class _EdgeSwipe extends PanGestureRecognizer {
  _EdgeSwipe() : super(supportedDevices: const {PointerDeviceKind.touch});

  /// As soon as a list would start to scroll, which is sooner than a pan
  /// usually starts.
  @override
  bool hasSufficientGlobalDistanceToAccept(PointerDeviceKind pointerDeviceKind, double? deviceTouchSlop) =>
      globalDistanceMoved.abs() > math.min(deviceTouchSlop ?? kTouchSlop, kTouchSlop);
}
