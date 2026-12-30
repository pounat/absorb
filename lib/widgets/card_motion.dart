import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// What can move on a player card while its book plays, over whichever
/// background the card has.
const cardMotionKinds = {'glow', 'fireflies'};

// Covers that are nearly gray stay gray instead of turning a loud hue.
Color _grayKept(Color cover) {
  final hsl = HSLColor.fromColor(cover);
  final t = ((hsl.saturation - 0.1) / 0.25).clamp(0.0, 1.0);
  return hsl.withSaturation(hsl.saturation * t * t * (3 - 2 * t)).toColor();
}

/// The shade for small bright things, which have to stand out from the card:
/// pale on a dark card, deep on a light one.
Color cardMotionInk(Color cover, {required bool dark}) {
  final hsl = HSLColor.fromColor(_grayKept(cover));
  return hsl.withSaturation(hsl.saturation.clamp(0.0, 0.8)).withLightness(dark ? 0.8 : 0.4).toColor();
}

/// The glow's shades from the cover outward. On a dark card it is the cover
/// color lit up. On a light card anything deeper than the card reads as a
/// shadow, so it is light itself: near white by the cover, a clear pale tint
/// further out.
List<Color> cardGlowColors(Color cover, {required bool dark}) {
  final hsl = HSLColor.fromColor(_grayKept(cover));
  if (dark) {
    final base = hsl.withSaturation(hsl.saturation.clamp(0.0, 0.9)).withLightness(0.58).toColor();
    final lit = Color.lerp(base, cardMotionInk(cover, dark: true), 0.4)!;
    return [
      lit.withValues(alpha: 0.85),
      lit.withValues(alpha: 0.5),
      lit.withValues(alpha: 0.14),
      lit.withValues(alpha: 0),
    ];
  }
  final near = hsl.withLightness(0.97).toColor();
  final tint = hsl.withSaturation(hsl.saturation < 0.08 ? hsl.saturation : 1).withLightness(0.88).toColor();
  return [
    near.withValues(alpha: 0.95),
    Color.lerp(near, tint, 0.6)!.withValues(alpha: 0.8),
    tint.withValues(alpha: 0.3),
    tint.withValues(alpha: 0),
  ];
}

/// Something on a card that shows its book is playing. It comes in when the
/// book starts and settles when it stops, and stays settled where animations
/// are turned off.
class CardMotion extends StatefulWidget {
  final String kind;
  final bool playing;
  final Color color;
  final bool dark;

  /// The card's cover, which the glow spreads out from.
  final GlobalKey? coverKey;

  const CardMotion({
    super.key,
    required this.kind,
    required this.playing,
    required this.color,
    required this.dark,
    this.coverKey,
  });

  @override
  State<CardMotion> createState() => _CardMotionState();
}

class _CardMotionState extends State<CardMotion> with SingleTickerProviderStateMixin {
  // Seconds to come in and to settle.
  static const _settle = 1.1;
  // Nothing here moves fast enough to need more than half the screen's frames.
  static const _frameGap = Duration(milliseconds: 33);

  late final Ticker _ticker = createTicker(_tick);
  final ValueNotifier<int> _frame = ValueNotifier(0);
  Duration _last = Duration.zero;
  Duration _painted = Duration.zero;
  double _time = 0;
  double _life = 0;
  bool _moving = false;

  double get _shown => Curves.easeInOut.transform(_life);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(CardMotion old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    _moving = widget.playing && !MediaQuery.disableAnimationsOf(context);
    if (_moving && !_ticker.isActive) {
      _last = Duration.zero;
      _painted = Duration.zero;
      _ticker.start();
    }
  }

  void _tick(Duration elapsed) {
    final dt = ((elapsed - _last).inMicroseconds / 1e6).clamp(0.0, 0.1);
    _last = elapsed;
    _life = _moving ? math.min(1, _life + dt / _settle) : math.max(0, _life - dt / _settle);
    _time += dt * _shown;
    final atRest = !_moving && _life <= 0;
    if (atRest) _ticker.stop();
    if (atRest || elapsed - _painted >= _frameGap) {
      _painted = elapsed;
      _frame.value++;
    }
  }

  /// Where [key]'s box sits on this card, or null while it isn't laid out.
  Rect? _placeOf(GlobalKey? key) {
    final box = key?.currentContext?.findRenderObject();
    final mine = context.findRenderObject();
    if (box is! RenderBox || mine is! RenderBox) return null;
    if (!box.attached || !box.hasSize || !mine.attached || !mine.hasSize) return null;
    return Rect.fromPoints(
      mine.globalToLocal(box.localToGlobal(Offset.zero)),
      mine.globalToLocal(box.localToGlobal(box.size.bottomRight(Offset.zero))),
    );
  }

  @override
  void dispose() {
    _ticker.dispose();
    _frame.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: RepaintBoundary(
          child: CustomPaint(
            size: Size.infinite,
            painter: _MotionPainter(
              kind: widget.kind,
              ink: cardMotionInk(widget.color, dark: widget.dark),
              glow: cardGlowColors(widget.color, dark: widget.dark),
              state: this,
            ),
          ),
        ),
      );
}

/// One moment of a kind in full swing, drawn still: what its tile shows.
class CardMotionStill extends StatelessWidget {
  final String kind;
  final Color color;
  final bool dark;

  const CardMotionStill({super.key, required this.kind, required this.color, required this.dark});

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: Size.infinite,
        painter: _MotionPainter(
          kind: kind,
          ink: cardMotionInk(color, dark: dark),
          glow: cardGlowColors(color, dark: dark),
        ),
      );
}

typedef _Seed = ({double a, double b, double c, double d});

final List<_Seed> _seeds = () {
  final random = math.Random(7);
  return [
    for (var i = 0; i < 24; i++)
      (a: random.nextDouble(), b: random.nextDouble(), c: random.nextDouble(), d: random.nextDouble()),
  ];
}();

class _MotionPainter extends CustomPainter {
  final String kind;
  final Color ink;
  final List<Color> glow;

  /// Null for a still picture of the kind in full swing.
  final _CardMotionState? state;

  _MotionPainter({
    required this.kind,
    required this.ink,
    required this.glow,
    this.state,
  }) : super(repaint: state?._frame);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty || !size.isFinite) return;
    final t = state?._time ?? 7.3;
    final k = state?._shown ?? 1.0;
    if (k <= 0) return;
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    switch (kind) {
      case 'glow':
        _glow(canvas, size, k);
      case 'fireflies':
        _fireflies(canvas, size, t, k);
    }
    canvas.restore();
  }

  // One wide glow held for as long as the book plays, spreading from the
  // cover out to the card's edges.
  void _glow(Canvas canvas, Size size, double k) {
    final cover = state?._placeOf(state?.widget.coverKey);
    final center = cover?.center ?? Offset(size.width / 2, size.height * 0.3);
    final reach = [
      center.distance,
      (center - size.topRight(Offset.zero)).distance,
      (center - size.bottomLeft(Offset.zero)).distance,
      (center - size.bottomRight(Offset.zero)).distance,
    ].reduce(math.max);
    if (reach <= 0) return;
    canvas.drawCircle(
      center,
      reach,
      Paint()
        ..shader = RadialGradient(
          colors: [for (final shade in glow) shade.withValues(alpha: shade.a * k)],
          stops: const [0, 0.4, 0.75, 1],
        ).createShader(Rect.fromCircle(center: center, radius: reach)),
    );
  }

  // Each one wanders its own loop around the card and blinks on and off.
  void _fireflies(Canvas canvas, Size size, double t, double k) {
    final paint = Paint();
    for (final seed in _seeds) {
      final center = Offset(
        size.width *
            (0.1 +
                0.8 * seed.c +
                0.14 * math.sin(t * (0.23 + 0.3 * seed.d) + seed.a * 6.28) +
                0.07 * math.sin(t * (0.61 + 0.4 * seed.b) + seed.c * 9)),
        size.height *
            (0.08 +
                0.84 * seed.a +
                0.12 * math.cos(t * (0.19 + 0.27 * seed.b) + seed.d * 6.28) +
                0.06 * math.sin(t * (0.53 + 0.35 * seed.c) + seed.b * 7)),
      );
      final lit = ((math.sin(t * (0.5 + 0.9 * seed.d) + seed.b * 6.28) + 0.35) / 1.1).clamp(0.0, 1.0);
      final glow = k * lit * lit * (3 - 2 * lit);
      if (glow <= 0.01) continue;
      final radius = 2.2 + 3 * seed.d;
      canvas.drawCircle(center, radius * 4.5, paint..color = ink.withValues(alpha: 0.16 * glow));
      canvas.drawCircle(center, radius * 2.2, paint..color = ink.withValues(alpha: 0.28 * glow));
      canvas.drawCircle(center, radius, paint..color = ink.withValues(alpha: 0.95 * glow));
    }
  }

  // The cover can have moved since the last picture, but nothing is drawn
  // at rest, so a card that rebuilds then has nothing to redo.
  @override
  bool shouldRepaint(_MotionPainter old) =>
      old.kind != kind || old.ink != ink || !listEquals(old.glow, glow) || (state?._shown ?? 1) > 0;
}
