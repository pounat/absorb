import 'package:flutter/material.dart';

import '../services/player_settings.dart';
import 'reduce_motion.dart';

/// Opens [child] by growing it into its place and fading it up, and closes
/// it the same way, so a part of a page that comes and goes never pops in.
/// E-ink and animations switched off get it at once.
class GrowIn extends StatelessWidget {
  final bool show;
  final Widget child;

  /// Which way it makes room for itself: down, or across for one in a row.
  final Axis axis;

  const GrowIn({super.key, required this.show, required this.child, this.axis = Axis.vertical});

  @override
  Widget build(BuildContext context) {
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
    return AnimatedSwitcher(
      duration: still ? Duration.zero : paced(const Duration(milliseconds: 240)),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SizeTransition(sizeFactor: animation, axis: axis, axisAlignment: -1, child: child),
      ),
      layoutBuilder: (current, previous) => Flex(
        direction: axis,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: axis == Axis.vertical ? CrossAxisAlignment.stretch : CrossAxisAlignment.center,
        children: [...previous, if (current != null) current],
      ),
      child: show ? KeyedSubtree(key: const ValueKey(true), child: child) : const SizedBox.shrink(key: ValueKey(false)),
    );
  }
}
