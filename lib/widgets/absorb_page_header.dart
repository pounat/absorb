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

  static const _gap = 12.0;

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
          // The letters sit below the middle of their line, by an amount
          // that depends on the font, so what is beside the title centers
          // on the letters and not on the line.
          final fontSize = MediaQuery.textScalerOf(context)
              .scale(titleStyle?.fontSize ?? 28);
          final lettersMiddle = (titleLine - painter.height) / 2 +
              painter.computeDistanceToActualBaseline(TextBaseline.alphabetic) -
              fontSize * 0.33;
          final drop = (lettersMiddle - titleLine / 2).clamp(-4.0, 6.0);
          painter.dispose();
          // An icon beside the title carries 8 of padding on each side, so
          // these leave the same space either side of it as between two
          // actions when the line is full.
          final beside = trailing != null ? _gap - 8 + 36.0 : 0.0;
          final leastGap = trailing != null ? _gap - 8 : _gap;
          final titleRoom = math.max(
            0.0,
            hasEnd ? constraints.maxWidth * 0.6 : constraints.maxWidth - beside,
          );
          final titleBox = math.min(titleWidth, titleRoom);
          final endRoom =
              math.max(0.0, constraints.maxWidth - titleBox - beside - leastGap);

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
                const SizedBox(width: _gap - 8),
                _OnTitleLine(lineHeight: titleLine, drop: drop, child: trailing!),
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
                          drop: drop,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerRight,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: _gap,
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

/// Centers its child on a line of [lineHeight] that starts at its own top,
/// [drop] lower than the line's middle. A taller child spills above the top
/// and adds only what hangs under the line to the height, so the line stays
/// where it is.
class _OnTitleLine extends SingleChildRenderObjectWidget {
  const _OnTitleLine({
    required this.lineHeight,
    required this.drop,
    required Widget super.child,
  });

  final double lineHeight;
  final double drop;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderOnTitleLine(lineHeight, drop);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderOnTitleLine renderObject,
  ) {
    renderObject
      ..lineHeight = lineHeight
      ..drop = drop;
  }
}

class _RenderOnTitleLine extends RenderShiftedBox {
  _RenderOnTitleLine(this._lineHeight, this._drop) : super(null);

  double _drop;
  set drop(double value) {
    if (value == _drop) return;
    _drop = value;
    markNeedsLayout();
  }

  double _lineHeight;
  set lineHeight(double value) {
    if (value == _lineHeight) return;
    _lineHeight = value;
    markNeedsLayout();
  }

  BoxConstraints _childConstraints(BoxConstraints constraints) =>
      BoxConstraints(maxWidth: constraints.maxWidth);

  Size _sizeFor(BoxConstraints constraints, Size child) {
    final bottom = (_lineHeight + child.height) / 2 + _drop;
    return constraints.constrain(Size(child.width, math.max(_lineHeight, bottom)));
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
      (_lineHeight - box.size.height) / 2 + _drop,
    );
  }
}
