import 'package:flutter/material.dart';

import 'expressive.dart';

/// The one main button on a details card, in the shape of a book's Absorb
/// button: as tall, with the same corners, and filled in from the left with
/// how far along the thing it plays is.
class MainActionButton extends StatelessWidget {
  final Widget icon;
  final String label;
  final Color color;
  final Color onColor;

  /// How far along, from 0 to 1. Null leaves the button plain.
  final double? progress;

  /// What is written at the end of the fill, when it is not [progress] itself.
  final String? percentLabel;

  /// A long label starts at the left, with room to run on, and is not
  /// centered.
  final bool fromStart;
  final VoidCallback? onTap;

  const MainActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onColor,
    this.progress,
    this.percentLabel,
    this.fromStart = false,
    this.onTap,
  });

  static const height = 52.0;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final fill = progress;
    return ExpressiveSquish(
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Material(
          color: color,
          borderRadius: BorderRadius.circular(expressiveNotifier.value ? height / 2 : 16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Stack(children: [
              if (fill != null)
                Positioned.fill(child: ButtonProgressFill(value: fill, color: onColor.withValues(alpha: 0.22))),
              Align(
                alignment: fromStart ? AlignmentDirectional.centerStart : Alignment.center,
                child: Padding(
                  padding: fromStart
                      ? EdgeInsetsDirectional.only(start: 14, end: fill != null ? 52 : 14)
                      : EdgeInsets.symmetric(horizontal: fill != null ? 52 : 16),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    SizedBox(width: 24, height: 24, child: icon),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: onColor),
                      ),
                    ),
                  ]),
                ),
              ),
              if (fill != null)
                Positioned(
                  right: 14,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: Text(
                      percentLabel ?? '${(fill * 100).toStringAsFixed(0)}%',
                      style: tt.labelMedium?.copyWith(fontWeight: FontWeight.w700, color: onColor.withValues(alpha: 0.85)),
                    ),
                  ),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}
