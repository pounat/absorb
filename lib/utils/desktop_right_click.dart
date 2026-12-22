import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'app_platform.dart';

/// What a right click at [position] should run on desktop: the hold action
/// of the innermost thing under the mouse that has one, found through the
/// same hook a screen reader uses, so widgets with a hold need no changes.
/// Null over a text field, which has its own menu, and over a bar that is
/// scrubbed by holding.
VoidCallback? desktopHoldActionAt(Offset position, int viewId) {
  final result = HitTestResult();
  WidgetsBinding.instance.hitTestInView(result, position, viewId);
  for (final entry in result.path) {
    final target = entry.target;
    if (target is RenderEditable) return null;
    if (target is RenderSemanticsGestureHandler) {
      if (target.onLongPress == null) continue;
      if (target.onHorizontalDragUpdate != null) return null;
      return target.onLongPress;
    }
    if (target is RenderSemanticsAnnotations) {
      final hold = target.properties.onLongPress;
      if (hold != null) return hold;
    }
  }
  return null;
}

/// Gives [child] a right click action on a computer. For the covers and rows
/// whose hold is switched off there in favor of hover buttons.
class RightClickAction extends StatelessWidget {
  final VoidCallback? onRightClick;
  final Widget child;

  const RightClickAction({super.key, required this.onRightClick, required this.child});

  @override
  Widget build(BuildContext context) {
    if (onRightClick == null || !AppPlatform.lacksPhonePlugins) return child;
    return Semantics(onLongPress: onRightClick, child: child);
  }
}
