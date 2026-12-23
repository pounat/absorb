import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// How much height a [FoldAway] is holding back right now, for a layout that
/// wants to know what it would be unfolded.
class FoldedHeight {
  double value = 0;
}

/// Gives up its child's room as [folded] goes from 0 to 1, so what is around
/// it closes up (or is pushed apart) instead of jumping. Up and down the
/// child is covered over as it fades; sideways it shrinks away.
class FoldAway extends SingleChildRenderObjectWidget {
  final Animation<double> folded;

  /// Folded at 0 and open at 1 instead.
  final bool reverse;
  final Axis axis;
  final FoldedHeight? held;

  const FoldAway({
    super.key,
    required this.folded,
    this.reverse = false,
    this.axis = Axis.vertical,
    this.held,
    required Widget super.child,
  });

  @override
  RenderFoldAway createRenderObject(BuildContext context) => RenderFoldAway(folded, reverse, axis, held);

  @override
  void updateRenderObject(BuildContext context, RenderFoldAway renderObject) {
    renderObject
      ..folded = folded
      ..reverse = reverse
      ..axis = axis
      ..held = held;
  }
}

class RenderFoldAway extends RenderProxyBox {
  RenderFoldAway(this._folded, this._reverse, this._axis, this.held);

  FoldedHeight? held;

  Animation<double> _folded;
  set folded(Animation<double> v) {
    if (identical(v, _folded)) return;
    if (attached) {
      _folded.removeListener(markNeedsLayout);
      v.addListener(markNeedsLayout);
    }
    _folded = v;
    markNeedsLayout();
  }

  bool _reverse;
  set reverse(bool v) {
    if (v == _reverse) return;
    _reverse = v;
    markNeedsLayout();
  }

  Axis _axis;
  set axis(Axis v) {
    if (v == _axis) return;
    _axis = v;
    markNeedsLayout();
  }

  double get _open => (_reverse ? _folded.value : 1 - _folded.value).clamp(0.0, 1.0);

  // Half open before any of it shows, so nothing is seen cut in half.
  double get _opacity => ((_open - 0.5) / 0.5).clamp(0.0, 1.0);

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _folded.addListener(markNeedsLayout);
  }

  @override
  void detach() {
    _folded.removeListener(markNeedsLayout);
    super.detach();
  }

  Size _sized(Size c) => _axis == Axis.vertical ? Size(c.width, c.height * _open) : Size(c.width * _open, c.height);

  @override
  Size computeDryLayout(BoxConstraints constraints) =>
      constraints.constrain(_sized(child?.getDryLayout(constraints.loosen()) ?? Size.zero));

  @override
  void performLayout() {
    final c = child!;
    c.layout(constraints.loosen(), parentUsesSize: true);
    size = constraints.constrain(_sized(c.size));
    held?.value = _axis == Axis.vertical ? c.size.height - size.height : 0;
  }

  Matrix4 get _shrunk => Matrix4.identity()
    ..translateByDouble(0, size.height * (1 - _open) / 2, 0, 1)
    ..scaleByDouble(_open, _open, 1, 1);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    if (_open < 0.9) return false;
    return super.hitTestChildren(result, position: position);
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    if (_axis == Axis.horizontal) transform.multiply(_shrunk);
  }

  @override
  void visitChildrenForSemantics(RenderObjectVisitor visitor) {
    if (_open >= 0.9) super.visitChildrenForSemantics(visitor);
  }

  @override
  bool get alwaysNeedsCompositing => true;

  final LayerHandle<ClipRectLayer> _clip = LayerHandle();

  @override
  void paint(PaintingContext context, Offset offset) {
    final opacity = _opacity;
    if (opacity == 0 || _open == 1) {
      _clip.layer = null;
      if (_open == 1) context.paintChild(child!, offset);
      return;
    }
    if (_axis == Axis.horizontal) {
      _clip.layer = null;
      context.pushTransform(
        needsCompositing,
        offset,
        _shrunk,
        (context, offset) => context.pushOpacity(
          offset,
          (opacity * 255).round(),
          (context, offset) => context.paintChild(child!, offset),
        ),
      );
      return;
    }
    _clip.layer = context.pushClipRect(
      needsCompositing,
      offset,
      Offset.zero & size,
      (context, offset) => context.pushOpacity(
        offset,
        (opacity * 255).round(),
        (context, offset) => context.paintChild(child!, offset),
      ),
      oldLayer: _clip.layer,
    );
  }

  @override
  void dispose() {
    _clip.layer = null;
    super.dispose();
  }
}
