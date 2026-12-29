import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The Animations setting: every move as designed, the same moves in about
/// half the time, or none.
enum MotionLevel {
  normal,
  faster,
  off;

  static MotionLevel fromName(String? name) =>
      values.firstWhere((v) => v.name == name, orElse: () => normal);
}

final ValueNotifier<MotionLevel> motionLevelNotifier = ValueNotifier(MotionLevel.normal);

/// [normal] as long as it should run now. Off is not handled here: it sets
/// the remove-animations flag, which the places that move already check.
Duration paced(Duration normal) =>
    motionLevelNotifier.value == MotionLevel.faster ? normal * 0.5 : normal;

/// A sheet's own motion at the current pace. [enter] and [exit] are what it
/// runs at when [style] leaves them out.
AnimationStyle? pacedStyle(AnimationStyle? style, {required Duration enter, required Duration exit}) {
  if (motionLevelNotifier.value != MotionLevel.faster) return style;
  return (style ?? const AnimationStyle()).copyWith(
    duration: paced(style?.duration ?? enter),
    reverseDuration: paced(style?.reverseDuration ?? exit),
  );
}

/// While [level] is off everything below sees the system's remove-animations
/// flag as set, so the checks already made for it follow the app's own setting.
class ReduceMotion extends StatelessWidget {
  final ValueListenable<MotionLevel> level;
  final Widget child;

  const ReduceMotion({super.key, required this.level, required this.child});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<MotionLevel>(
        valueListenable: level,
        child: child,
        builder: (context, level, child) {
          final media = MediaQuery.of(context);
          return MediaQuery(
            data: level == MotionLevel.off && !media.disableAnimations
                ? media.copyWith(disableAnimations: true)
                : media,
            child: child!,
          );
        },
      );
}
