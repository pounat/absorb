import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// How far across a star each quarter is drawn. A star is narrow at its
/// sides, so a plain quarter of its width would be a sliver nobody can read:
/// the quarter and three-quarter marks are pulled in toward the middle.
const _fillEdges = [0.0, 0.36, 0.5, 0.64, 1.0];

/// How a rating is written: 4.0, 4.5, 4.25.
String ratingText(double value) {
  final quarters = (value * 4).round();
  return quarters.isOdd ? value.toStringAsFixed(2) : value.toStringAsFixed(1);
}

/// How an average is written: to two places, without a trailing zero.
/// 3.63, 3.5, 4.0.
String averageText(double value) {
  final text = value.toStringAsFixed(2);
  return text.endsWith('0') ? text.substring(0, text.length - 1) : text;
}

/// The rating a touch at [x] means, for [count] stars of [size] set [gap]
/// apart. The star under the touch fills to the quarter mark drawn nearest
/// to it, or to the half mark with a [step] of 0.5. Left of the first star is
/// no rating at all.
double ratingAt(double x, {required double size, required double gap, int count = 5, double step = 0.25}) {
  if (x < 0) return 0;
  final pitch = size + gap;
  final star = (x / pitch).floor().clamp(0, count - 1);
  final within = ((x - star * pitch) / size).clamp(0.0, 1.0);
  final stride = (step * 4).round().clamp(1, 4);
  var nearest = 0;
  for (var i = stride; i < _fillEdges.length; i += stride) {
    if ((within - _fillEdges[i]).abs() < (within - _fillEdges[nearest]).abs()) nearest = i;
  }
  return star + nearest / 4;
}

/// Five stars filled to [value], in quarters. Only shows a rating.
class StarRating extends StatelessWidget {
  final double value;
  final double size;
  final double gap;
  final Color color;
  final Color? emptyColor;

  const StarRating({
    super.key,
    required this.value,
    required this.color,
    this.size = 16,
    this.gap = 0,
    this.emptyColor,
  });

  @override
  Widget build(BuildContext context) {
    final empty = emptyColor ?? Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.2);
    final stepped = (value * 4).round() / 4;
    return ExcludeSemantics(
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        for (var i = 0; i < 5; i++) ...[
          if (i > 0 && gap > 0) SizedBox(width: gap),
          _Star(
            fill: _fillEdges[((stepped - i).clamp(0.0, 1.0) * 4).round()],
            size: size,
            color: color,
            empty: empty,
          ),
        ],
      ]),
    );
  }
}

class _Star extends StatelessWidget {
  final double fill;
  final double size;
  final Color color;
  final Color empty;

  const _Star({required this.fill, required this.size, required this.color, required this.empty});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(children: [
        Icon(Icons.star_rounded, size: size, color: empty),
        if (fill > 0)
          ClipRect(
            clipper: _LeftPart(fill, Directionality.of(context)),
            child: Icon(Icons.star_rounded, size: size, color: color),
          ),
      ]),
    );
  }
}

class _LeftPart extends CustomClipper<Rect> {
  final double part;
  final TextDirection direction;

  const _LeftPart(this.part, this.direction);

  @override
  Rect getClip(Size size) => direction == TextDirection.rtl
      ? Rect.fromLTWH(size.width * (1 - part), 0, size.width * part, size.height)
      : Rect.fromLTWH(0, 0, size.width * part, size.height);

  @override
  bool shouldReclip(_LeftPart old) => old.part != part || old.direction != direction;
}

/// Five stars to rate with. A tap sets the rating to the quarter nearest the
/// spot touched. Dragging across them works like a slider, stepping a quarter
/// at a time, and dragging off the left end takes the rating away.
///
/// [onChanged] follows the finger; [onChangeEnd] is the rating it was left
/// at, with 0 for none. [onChangeCancel] says the finger left without
/// choosing, because a scroll took the touch over.
class StarRatingInput extends StatefulWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final ValueChanged<double>? onChangeEnd;
  final VoidCallback? onChangeCancel;
  final bool enabled;
  final double size;
  final double gap;
  final Color color;
  final String? semanticLabel;

  /// The smallest change: a quarter, or a half for a server that keeps half stars.
  final double step;

  const StarRatingInput({
    super.key,
    required this.value,
    required this.color,
    this.onChanged,
    this.onChangeEnd,
    this.onChangeCancel,
    this.enabled = true,
    this.size = 38,
    this.gap = 4,
    this.semanticLabel,
    this.step = 0.25,
  });

  @override
  State<StarRatingInput> createState() => _StarRatingInputState();
}

class _StarRatingInputState extends State<StarRatingInput> {
  // The rating under the finger while it is down, before it is handed back.
  double? _held;

  double get _shown => _held ?? widget.value;

  double _at(Offset local) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final width = widget.size * 5 + widget.gap * 4;
    final x = rtl ? width - local.dx : local.dx;
    // Only a drag well past the first star means none, so a touch on its
    // edge does not wipe a rating.
    if (x < -widget.size * 0.4) return 0;
    final value = ratingAt(x.clamp(0.0, width), size: widget.size, gap: widget.gap, step: widget.step);
    return value == 0 ? widget.step : value;
  }

  void _letGo() {
    if (_held == null) return;
    setState(() => _held = null);
    widget.onChangeCancel?.call();
  }

  void _hold(double value) {
    if (value == _held) return;
    if (_held != null || value != widget.value) HapticFeedback.selectionClick();
    setState(() => _held = value);
    widget.onChanged?.call(value);
  }

  void _release() {
    final value = _held;
    if (value == null) return;
    setState(() => _held = null);
    widget.onChangeEnd?.call(value);
  }

  void _step(double by) {
    final next = (widget.value + by).clamp(0.0, 5.0);
    if (next == widget.value) return;
    widget.onChanged?.call(next);
    widget.onChangeEnd?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    final stars = StarRating(value: _shown, size: widget.size, gap: widget.gap, color: widget.color);
    if (!widget.enabled) return Opacity(opacity: 0.5, child: stars);
    return Semantics(
      slider: true,
      label: widget.semanticLabel,
      value: ratingText(_shown),
      increasedValue: ratingText((_shown + widget.step).clamp(0.0, 5.0)),
      decreasedValue: ratingText((_shown - widget.step).clamp(0.0, 5.0)),
      onIncrease: () => _step(widget.step),
      onDecrease: () => _step(-widget.step),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (d) => _hold(_at(d.localPosition)),
          onTapUp: (_) => _release(),
          // A tap that turns into a drag is picked up again just below.
          onTapCancel: _letGo,
          onHorizontalDragStart: (d) => _hold(_at(d.localPosition)),
          onHorizontalDragUpdate: (d) => _hold(_at(d.localPosition)),
          onHorizontalDragEnd: (_) => _release(),
          onHorizontalDragCancel: _letGo,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: stars,
          ),
        ),
      ),
    );
  }
}
