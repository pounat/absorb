import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Shows the hand cursor over anything that takes a tap. Material buttons
/// bring their own, but most of the app's buttons are plain tap areas, which
/// kept the arrow and did not look clickable with a mouse.
class ClickCursorHost extends StatefulWidget {
  const ClickCursorHost({super.key, required this.child});

  final Widget child;

  @override
  State<ClickCursorHost> createState() => _ClickCursorHostState();
}

class _ClickCursorHostState extends State<ClickCursorHost> {
  bool _hand = false;

  void _check(PointerEvent event) {
    final result = HitTestResult();
    WidgetsBinding.instance.hitTestInView(result, event.position, event.viewId);
    var hand = false;
    // The nearest thing under the pointer that listens for gestures decides:
    // a list that only scrolls sits in front of whatever is behind it.
    for (final entry in result.path) {
      final target = entry.target;
      if (target is RenderSemanticsGestureHandler) {
        hand = target.onTap != null && !_coversThePage(target);
        break;
      }
    }
    if (hand != _hand && mounted) setState(() => _hand = hand);
  }

  /// A tap area as big as the page is there to put something away, not to
  /// be pressed as a button.
  bool _coversThePage(RenderBox box) {
    if (!box.hasSize) return false;
    final page = MediaQuery.sizeOf(context);
    return box.size.width * box.size.height >= page.width * page.height * 0.4;
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerHover: _check,
      onPointerUp: _check,
      child: MouseRegion(
        cursor: _hand ? SystemMouseCursors.click : MouseCursor.defer,
        child: widget.child,
      ),
    );
  }
}
