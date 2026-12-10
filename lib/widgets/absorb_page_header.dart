import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Consistent page header used across all screens.
///
/// Shows the page title, left-aligned, with optional actions at the far end
/// of the same line. Designed to be placed inside scrollable content
/// (CustomScrollView slivers, ListView children, etc.) so it scrolls away
/// with the page.
class AbsorbPageHeader extends StatelessWidget {
  final String title;
  final Color? titleColor;
  final List<Widget>? actions;
  final Widget? trailing;
  final EdgeInsetsGeometry padding;

  /// A small line tucked under the actions, inside the title's own height,
  /// so the page below stays put when its text comes and goes.
  final Widget? actionsCaption;

  const AbsorbPageHeader({
    super.key,
    required this.title,
    this.titleColor,
    this.actions,
    this.trailing,
    this.padding = const EdgeInsets.fromLTRB(20, 12, 20, 0),
    this.actionsCaption,
  });

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final headerActions = actions;
    final hasActions = headerActions != null && headerActions.isNotEmpty;
    final caption = actionsCaption;
    final hasEnd = hasActions || caption != null;
    final titleStyle = tt.headlineMedium?.copyWith(
      fontWeight: FontWeight.w700,
      color: titleColor ?? cs.onSurface,
      letterSpacing: -0.5,
    );

    return Padding(
      padding: padding,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // The title keeps its own width, up to most of the line, and the
          // actions shrink to fit in what is left.
          final painter = TextPainter(
            text: TextSpan(text: title, style: titleStyle),
            maxLines: 1,
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
          )..layout();
          final titleWidth = painter.width;
          final titleLine = math.max(painter.height, 32.0);
          painter.dispose();
          final beside = trailing != null ? 36.0 : 0.0;
          final titleRoom = math.max(
            0.0,
            hasEnd ? constraints.maxWidth * 0.6 : constraints.maxWidth - beside,
          );
          final titleBox = math.min(titleWidth, titleRoom);
          final endRoom =
              math.max(0.0, constraints.maxWidth - titleBox - beside - 12);

          // The title's line sits at the top of the header on every page.
          // Whatever is beside it centers on that line, and anything taller
          // spills above and below it without moving the title.
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ConstrainedBox(
                constraints: BoxConstraints.tightFor(height: titleLine)
                    .copyWith(maxWidth: titleRoom),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(title, maxLines: 1, style: titleStyle),
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 8),
                _OnTitleLine(lineHeight: titleLine, child: trailing!),
              ],
              const Spacer(),
              if (hasEnd)
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: endRoom),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (hasActions)
                        _OnTitleLine(
                          lineHeight: titleLine,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerRight,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 8,
                              children: headerActions,
                            ),
                          ),
                        )
                      else
                        SizedBox(height: titleLine),
                      if (caption != null) caption,
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Centers its child on a line of [lineHeight] that starts at its own top.
/// A taller child spills above the top and adds only its lower half to the
/// height, so the line stays where it is.
class _OnTitleLine extends SingleChildRenderObjectWidget {
  const _OnTitleLine({required this.lineHeight, required Widget super.child});

  final double lineHeight;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderOnTitleLine(lineHeight);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderOnTitleLine renderObject,
  ) {
    renderObject.lineHeight = lineHeight;
  }
}

class _RenderOnTitleLine extends RenderShiftedBox {
  _RenderOnTitleLine(this._lineHeight) : super(null);

  double _lineHeight;
  set lineHeight(double value) {
    if (value == _lineHeight) return;
    _lineHeight = value;
    markNeedsLayout();
  }

  BoxConstraints _childConstraints(BoxConstraints constraints) =>
      BoxConstraints(maxWidth: constraints.maxWidth);

  Size _sizeFor(BoxConstraints constraints, Size child) {
    final spill = math.max(0.0, (child.height - _lineHeight) / 2);
    return constraints.constrain(Size(child.width, _lineHeight + spill));
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final box = child;
    if (box == null) return constraints.constrain(Size(0, _lineHeight));
    return _sizeFor(constraints, box.getDryLayout(_childConstraints(constraints)));
  }

  @override
  void performLayout() {
    final box = child;
    if (box == null) {
      size = constraints.constrain(Size(0, _lineHeight));
      return;
    }
    box.layout(_childConstraints(constraints), parentUsesSize: true);
    size = _sizeFor(constraints, box.size);
    (box.parentData! as BoxParentData).offset = Offset(
      size.width - box.size.width,
      (_lineHeight - box.size.height) / 2,
    );
  }
}
