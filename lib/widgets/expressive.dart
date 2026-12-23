import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart' show kTouchSlop;
import 'package:flutter/rendering.dart';
import '../services/player_settings.dart';
import 'reduce_motion.dart';

/// Material 3 Expressive look (Android): shaped highlights that roll, squash
/// and morph. Off by default; driven by the setting of the same name.
final ValueNotifier<bool> expressiveNotifier = ValueNotifier(false);

bool _expressivePicked = false;

/// Whether the Expressive look is the one picked. E-ink lies over the look
/// and shows none of it, so the notifier stays off while E-ink is on.
void setExpressiveLook(bool picked) {
  _expressivePicked = picked;
  syncExpressiveLook();
}

void syncExpressiveLook() =>
    expressiveNotifier.value = _expressivePicked && !PlayerSettings.einkMode;

/// A round shape with soft bumps around its edge, the family the Material
/// "cookie", "clover" and "sunny" shapes come from. [lobes] is how many bumps
/// and [depth] how deep the dips between them go (0 is a plain circle).
class WavyShape {
  final int lobes;
  final double depth;
  const WavyShape(this.lobes, this.depth);

  static const circle = WavyShape(1, 0);
  static const cookie9 = WavyShape(9, 0.07);
  static const clover = WavyShape(4, 0.14);
  static const cookie6 = WavyShape(6, 0.1);
  static const sunny = WavyShape(12, 0.05);
  static const softSquare = WavyShape(4, 0.045);
  static const playCookie = WavyShape(8, 0.055);

  /// The shapes the nav highlight cycles through, one per tab change.
  static const rolling = [cookie9, clover, cookie6, sunny];

  double radiusAt(double angle) =>
      1 - depth + depth * math.cos(lobes * angle);
}

const int _samples = 144;

/// The outline of [a] morphed toward [b] by [t], centred on the origin with
/// a radius of 1 at its widest.
Path wavyPath(WavyShape a, [WavyShape? b, double t = 0]) {
  final path = Path();
  for (var i = 0; i < _samples; i++) {
    final angle = i / _samples * math.pi * 2;
    var r = a.radiusAt(angle);
    if (b != null) r += (b.radiusAt(angle) - r) * t;
    final x = r * math.cos(angle);
    final y = r * math.sin(angle);
    if (i == 0) {
      path.moveTo(x, y);
    } else {
      path.lineTo(x, y);
    }
  }
  return path..close();
}

double _span(double t, double from, double to) =>
    ((t - from) / (to - from)).clamp(0.0, 1.0);

double _lerp(double a, double b, double t) => a + (b - a) * t;

/// Draws the nav bar's highlight behind [child]. When the selected tab
/// changes, the pill pops into a bumpy shape, rolls over to the new tab,
/// squashes as it lands and settles flat again.
class ExpressiveNavHighlight extends StatefulWidget {
  final int selectedIndex;
  final int count;
  final Color background;
  final Color pillColor;
  final Color shapeColor;
  final Widget child;

  /// How far down the middle of the icons sits. The Material 3 nav bar puts
  /// it 28 down, with or without labels.
  final double centerY;

  /// The Material 3 nav bar's own measurements, unless given others.
  final Size pillSize;

  const ExpressiveNavHighlight({
    super.key,
    required this.selectedIndex,
    required this.count,
    this.centerY = 28,
    this.pillSize = const Size(64, 32),
    required this.background,
    required this.pillColor,
    required this.shapeColor,
    required this.child,
  });

  @override
  State<ExpressiveNavHighlight> createState() => _ExpressiveNavHighlightState();
}

class _ExpressiveNavHighlightState extends State<ExpressiveNavHighlight>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 640),
    value: 1,
  );
  late int _from = widget.selectedIndex;
  int _shapeAt = 0;
  WavyShape _shape = WavyShape.rolling.first;

  @override
  void didUpdateWidget(ExpressiveNavHighlight old) {
    super.didUpdateWidget(old);
    if (old.selectedIndex == widget.selectedIndex) return;
    // A tab added or removed shifts every slot, so there is nothing sensible
    // to roll from.
    if (old.count != widget.count || MediaQuery.disableAnimationsOf(context)) {
      _from = widget.selectedIndex;
      _controller.value = 1;
      return;
    }
    _from = old.selectedIndex;
    _shape = WavyShape.rolling[_shapeAt++ % WavyShape.rolling.length];
    _controller.duration = paced(const Duration(milliseconds: 640));
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The bar keeps its tabs inside the safe area, so in landscape they sit
    // clear of the camera cutout; the highlight has to measure the same span
    // or it drifts further off with every tab.
    final inset = MediaQuery.paddingOf(context);
    return Stack(
      children: [
        Positioned.fill(child: ColoredBox(color: widget.background)),
        Positioned(
          left: inset.left,
          right: inset.right,
          top: 0,
          bottom: 0,
          child: RepaintBoundary(
            child: CustomPaint(
              painter: _NavHighlightPainter(
                progress: _controller,
                from: _from,
                to: widget.selectedIndex,
                count: widget.count,
                shape: _shape,
                centerY: widget.centerY,
                pillSize: widget.pillSize,
                pillColor: widget.pillColor,
                shapeColor: widget.shapeColor,
                rtl: Directionality.of(context) == TextDirection.rtl,
              ),
            ),
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _NavHighlightPainter extends CustomPainter {
  final Animation<double> progress;
  final int from;
  final int to;
  final int count;
  final WavyShape shape;
  final double centerY;
  final Size pillSize;
  final Color pillColor;
  final Color shapeColor;
  final bool rtl;

  _NavHighlightPainter({
    required this.centerY,
    required this.pillSize,
    required this.progress,
    required this.from,
    required this.to,
    required this.count,
    required this.shape,
    required this.pillColor,
    required this.shapeColor,
    required this.rtl,
  }) : super(repaint: progress);

  Size get _dot => Size.square(pillSize.shortestSide);
  static const _shapeSize = 38.0;
  static const _travel = Cubic(0.45, 0, 0.25, 1);

  double _centerX(int index, double width) {
    final slot = width / count;
    final x = (index.clamp(0, count - 1) + 0.5) * slot;
    return rtl ? width - x : x;
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (count <= 0) return;
    final t = progress.value;
    final x1 = _centerX(from, size.width);
    final x2 = _centerX(to, size.width);

    if (t >= 1 || from == to) {
      _paintPill(canvas, x2, pillSize, 1);
      return;
    }

    // The pill: shrinks to a dot where it was, hides while the shape rolls,
    // then grows back out of a dot where it lands.
    if (t < 0.22) {
      final shrink = _span(t, 0, 0.16);
      _paintPill(
        canvas,
        x1,
        Size.lerp(pillSize, _dot, shrink)!,
        1 - _span(t, 0.16, 0.22),
      );
    } else if (t > 0.8) {
      final grow = _span(t, 0.86, 1);
      _paintPill(
        canvas,
        x2,
        Size.lerp(_dot, pillSize, grow)!,
        _span(t, 0.8, 0.86),
      );
    }

    // The shape: swells in, rolls across, then squashes flat as it lands.
    final roll = _travel.transform(_span(t, 0.24, 0.76));
    final x = _lerp(x1, x2, roll);
    final turn = (x2 - x1) / (math.pi * _shapeSize) * math.pi * 2;
    double scaleX;
    double scaleY;
    double opacity;
    if (t < 0.14) {
      scaleX = scaleY = _lerp(0.6, 0.8, _span(t, 0, 0.14));
      opacity = 0;
    } else if (t < 0.24) {
      final s = _span(t, 0.14, 0.24);
      scaleX = scaleY = _lerp(0.8, 1.12, s);
      opacity = s;
    } else if (t < 0.76) {
      scaleX = scaleY = 1.12;
      opacity = 1;
    } else if (t < 0.86) {
      final s = _span(t, 0.76, 0.86);
      scaleX = _lerp(1.12, 1.3, s);
      scaleY = _lerp(1.12, 0.7, s);
      opacity = _lerp(1, 0.6, s);
    } else {
      final s = _span(t, 0.86, 0.94);
      scaleX = _lerp(1.3, 1.4, s);
      scaleY = _lerp(0.7, 0.6, s);
      opacity = _lerp(0.6, 0, s);
    }
    if (opacity <= 0) return;
    canvas.save();
    canvas.translate(x, centerY);
    canvas.scale(scaleX * _shapeSize / 2, scaleY * _shapeSize / 2);
    canvas.rotate(turn * roll);
    canvas.drawPath(
      wavyPath(shape),
      Paint()..color = shapeColor.withValues(alpha: shapeColor.a * opacity),
    );
    canvas.restore();
  }

  void _paintPill(Canvas canvas, double centerX, Size size, double opacity) {
    if (opacity <= 0) return;
    final rect = Rect.fromCenter(
      center: Offset(centerX, centerY),
      width: size.width,
      height: size.height,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(size.shortestSide / 2)),
      Paint()..color = pillColor.withValues(alpha: pillColor.a * opacity),
    );
  }

  @override
  bool shouldRepaint(_NavHighlightPainter old) =>
      old.from != from ||
      old.to != to ||
      old.count != count ||
      old.shape != shape ||
      old.centerY != centerY ||
      old.pillSize != pillSize ||
      old.pillColor != pillColor ||
      old.shapeColor != shapeColor ||
      old.rtl != rtl;
}

/// The play button's body: a bumpy cookie while paused that turns and morphs
/// into a soft square while playing.
const _playMorphTime = Duration(milliseconds: 520);
const _playMorphCurve = Curves.easeOutBack;

const _gatherTime = Duration(milliseconds: 340);

/// The play and pause icon as one shape that changes: the two bars turn a
/// quarter and close into the two halves of the triangle, in step with the
/// [ExpressivePlayShape] around it. While [loading] it gathers into a small
/// block that [loader] grows out of, and opens out of it again afterwards.
class PlayPauseGlyph extends StatelessWidget {
  final bool playing;
  final bool loading;
  final double size;
  final Color color;
  final Widget? loader;

  const PlayPauseGlyph({
    super.key,
    required this.playing,
    required this.size,
    required this.color,
    this.loading = false,
    this.loader,
  });

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: loading && loader != null ? 1 : 0),
      duration: still ? Duration.zero : paced(_gatherTime),
      curve: Curves.easeInOutCubic,
      child: loader,
      builder: (context, gather, loader) {
        final grown = _span(gather, 0.3, 0.9);
        return Stack(
          alignment: Alignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(end: playing ? 1 : 0),
              duration: still ? Duration.zero : paced(_playMorphTime),
              curve: _playMorphCurve,
              builder: (context, t, _) => CustomPaint(
                size: Size.square(size),
                painter: PlayPauseGlyphPainter(t: t, gather: gather, color: color),
              ),
            ),
            if (gather > 0 && loader != null)
              Opacity(
                opacity: grown,
                child: Transform.scale(scale: 0.5 + 0.5 * grown, child: loader),
              ),
          ],
        );
      },
    );
  }
}

/// [t] is 0 for play and 1 for pause, and may run a little past either end.
/// [gather] is how far the icon has closed into the block the loader takes
/// over from, fading out over the second half.
class PlayPauseGlyphPainter extends CustomPainter {
  final double t;
  final double gather;
  final Color color;

  PlayPauseGlyphPainter({required this.t, required this.color, this.gather = 0});

  // Corners on the 24 unit icon grid, pulled in by the rounding the outline
  // adds back. The pause bars are listed lying down, and the quarter turn in
  // [paint] stands them up.
  static const _playTop = [Offset(9, 6.82), Offset(9, 12), Offset(17.14, 12), Offset(17.14, 12)];
  static const _playBottom = [Offset(9, 12), Offset(9, 17.18), Offset(17.14, 12), Offset(17.14, 12)];
  static const _pauseTop = [Offset(7, 8), Offset(7, 8), Offset(17, 8), Offset(17, 8)];
  static const _pauseBottom = [Offset(7, 16), Offset(7, 16), Offset(17, 16), Offset(17, 16)];
  static const _blockTop = [Offset(8.75, 9.75), Offset(8.75, 12), Offset(15.25, 12), Offset(15.25, 9.75)];
  static const _blockBottom = [Offset(8.75, 14.25), Offset(8.75, 12), Offset(15.25, 12), Offset(15.25, 14.25)];

  @override
  void paint(Canvas canvas, Size size) {
    final morph = t.clamp(0.0, 1.0);
    final closed = gather.clamp(0.0, 1.0);
    final alpha = color.a * (1 - _span(closed, 0.5, 1));
    if (alpha <= 0) return;
    final path = Path();
    for (final (play, pause, block) in const [
      (_playTop, _pauseTop, _blockTop),
      (_playBottom, _pauseBottom, _blockBottom),
    ]) {
      for (var i = 0; i < play.length; i++) {
        final at = Offset.lerp(Offset.lerp(play[i], pause[i], morph), block[i], closed)!;
        i == 0 ? path.moveTo(at.dx, at.dy) : path.lineTo(at.dx, at.dy);
      }
      path.close();
    }
    final ink = color.withValues(alpha: 1);
    final see = alpha < 1;
    // Fill and outline overlap, so a see-through color goes on in one piece.
    if (see) canvas.saveLayer(Offset.zero & size, Paint()..color = Colors.white.withValues(alpha: alpha));
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate((closed - t) * math.pi / 2);
    canvas.scale(size.shortestSide / 24);
    canvas.translate(-12, -12);
    canvas.drawPath(path, Paint()..color = ink);
    canvas.drawPath(
      path,
      Paint()
        ..color = ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = (2 + 2 * morph) * (1 - closed) + 4 * closed
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
    canvas.restore();
    if (see) canvas.restore();
  }

  @override
  bool shouldRepaint(PlayPauseGlyphPainter old) => old.t != t || old.gather != gather || old.color != color;
}

class ExpressivePlayShape extends StatelessWidget {
  final double size;
  final bool playing;
  final Color color;
  final Widget child;

  const ExpressivePlayShape({
    super.key,
    required this.size,
    required this.playing,
    required this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: playing ? 1 : 0),
      duration: still ? Duration.zero : paced(_playMorphTime),
      curve: _playMorphCurve,
      builder: (context, t, child) => CustomPaint(
        painter: _PlayShapePainter(t: t, color: color),
        child: child,
      ),
      child: SizedBox(width: size, height: size, child: Center(child: child)),
    );
  }
}

class _PlayShapePainter extends CustomPainter {
  final double t;
  final Color color;

  _PlayShapePainter({required this.t, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.shortestSide / 2;
    // easeOutBack overshoots past 1, which gives the morph its little bounce
    // in size and turn; the outline itself stays between the two shapes.
    final morph = t.clamp(0.0, 1.0);
    final path = wavyPath(WavyShape.playCookie, WavyShape.softSquare, morph);
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(t * math.pi / 4);
    final scale = radius * (1 + 0.06 * (t - morph).abs());
    canvas.scale(scale, scale);
    canvas.drawPath(path, Paint()..color = color);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PlayShapePainter old) =>
      old.t != t || old.color != color;
}

/// The play button drawn over the cover: a dark circle with the accent icon,
/// or the morphing shape when the Expressive look is on.
class CoverPlayButton extends StatelessWidget {
  final double size;
  final double iconSize;
  final bool playing;
  final Color accent;

  const CoverPlayButton({
    super.key,
    required this.size,
    required this.iconSize,
    required this.playing,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final Widget icon = Icon(
      playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
      size: iconSize,
      color: accent,
    );
    final fill = Colors.black.withValues(alpha: 0.45);
    return ValueListenableBuilder<bool>(
      valueListenable: expressiveNotifier,
      builder: (context, expressive, _) => expressive
          ? ExpressivePlayShape(
              size: size,
              playing: playing,
              color: fill,
              child: PlayPauseGlyph(playing: playing, size: iconSize, color: accent),
            )
          : Container(
              width: size,
              height: size,
              decoration: BoxDecoration(shape: BoxShape.circle, color: fill),
              child: icon,
            ),
    );
  }
}

/// How the loader moves from one shape to the next: it turns slowly and swells
/// a little, then springs over to the next shape, shrinking slightly as it
/// settles there.
abstract final class LoaderMotion {
  static const stepMs = 1500;

  static const _snapFrom = 0.38;
  static const _driftTurn = 54.0;
  static const _snapTurn = 90.0;

  /// Degrees turned per step. A whole run of shapes has to add up to full
  /// turns, or the loader jumps each time it starts over.
  static const stepTurn = _driftTurn + _snapTurn;

  // Softer than Material's own loader spring (stiffness 200, damping ratio
  // 0.6), which turns too far between two frames to look smooth.
  static const _damping = 0.7;
  static final double _omega = math.sqrt(90);
  static final double _rest = _spring(1);

  static double _spring(double t) {
    final seconds = t * (1 - _snapFrom) * stepMs / 1000;
    final ring = _omega * math.sqrt(1 - _damping * _damping);
    final decay = math.exp(-_damping * _omega * seconds);
    return 1 - decay * (math.cos(ring * seconds) + _damping * _omega / ring * math.sin(ring * seconds));
  }

  /// How far into the next shape, [t] being how far through the step. Passes 1
  /// for a moment on the way.
  static double morph(double t) =>
      t <= _snapFrom ? 0 : _spring(_span(t, _snapFrom, 1)) / _rest;

  /// How big it is next to its largest. Settled on a shape it is smallest.
  static double size(double t) {
    final swell = Curves.easeInOutSine.transform(_span(t, 0, _snapFrom));
    final settle = Curves.easeInOutSine.transform(_span(t, _snapFrom, 0.85));
    return _settled + (1 - _settled) * (swell - settle);
  }

  static const _settled = 0.86;

  /// Radians turned since the step began.
  static double turn(double t) => (_driftTurn * t + _snapTurn * morph(t)) * math.pi / 180;
}

/// The Expressive loading indicator: one filled shape that drifts round, then
/// snaps into the next outline.
class ExpressiveLoader extends StatefulWidget {
  final Color? color;
  const ExpressiveLoader({super.key, this.color});

  @override
  State<ExpressiveLoader> createState() => _ExpressiveLoaderState();
}

class _ExpressiveLoaderState extends State<ExpressiveLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: LoaderMotion.stepMs * _LoaderPainter._shapes.length),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? Theme.of(context).colorScheme.primary;
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 42, minHeight: 42),
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _LoaderPainter(progress: _controller, color: color),
        ),
      ),
    );
  }
}

class _LoaderPainter extends CustomPainter {
  final Animation<double> progress;
  final Color color;

  _LoaderPainter({required this.progress, required this.color})
      : super(repaint: progress);

  static const _shapes = [
    WavyShape.cookie9,
    WavyShape.softSquare,
    WavyShape.clover,
    WavyShape.cookie6,
    WavyShape.sunny,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final at = progress.value * _shapes.length;
    final step = at.floor();
    final t = at - step;
    final index = step % _shapes.length;
    final morph = LoaderMotion.morph(t);
    final path = wavyPath(
      _shapes[index],
      _shapes[(index + 1) % _shapes.length],
      morph,
    );
    final radius = size.shortestSide / 2 * LoaderMotion.size(t);
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(step * LoaderMotion.stepTurn * math.pi / 180 + LoaderMotion.turn(t));
    canvas.scale(radius, radius);
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_LoaderPainter old) => old.color != color;
}

/// A spinner that is the usual ring, or the shape loader when the Expressive
/// look is on. Takes the same two settings the ring is given around the app.
class AdaptiveSpinner extends StatelessWidget {
  final double? strokeWidth;
  final Color? color;
  const AdaptiveSpinner({super.key, this.strokeWidth, this.color});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: expressiveNotifier,
      builder: (context, expressive, _) =>
          expressive && !MediaQuery.disableAnimationsOf(context)
              ? ExpressiveLoader(color: color)
              : CircularProgressIndicator(
                  strokeWidth: strokeWidth,
                  color: color,
                ),
    );
  }
}

/// Gives [child] a springy pop each time [active] turns on, when the
/// Expressive look is on. Otherwise it is just [child].
class ExpressivePop extends StatefulWidget {
  final bool active;
  final Widget child;
  const ExpressivePop({super.key, required this.active, required this.child});

  @override
  State<ExpressivePop> createState() => _ExpressivePopState();
}

class _ExpressivePopState extends State<ExpressivePop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 620),
    value: 1,
  );

  // Squash and stretch: swells wide and flat, rebounds tall and narrow, then
  // settles. Width and height move opposite ways so it reads as jelly, not
  // as a plain grow and shrink.
  static final _wide = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween(begin: 1.0, end: 1.24)
          .chain(CurveTween(curve: Curves.easeOutCubic)),
      weight: 22,
    ),
    TweenSequenceItem(
      tween: Tween(begin: 1.24, end: 0.93)
          .chain(CurveTween(curve: Curves.easeInOut)),
      weight: 30,
    ),
    TweenSequenceItem(
      tween: Tween(begin: 0.93, end: 1.0)
          .chain(CurveTween(curve: Curves.easeOutBack)),
      weight: 48,
    ),
  ]);
  static final _tall = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween(begin: 1.0, end: 0.8)
          .chain(CurveTween(curve: Curves.easeOutCubic)),
      weight: 22,
    ),
    TweenSequenceItem(
      tween: Tween(begin: 0.8, end: 1.12)
          .chain(CurveTween(curve: Curves.easeInOut)),
      weight: 30,
    ),
    TweenSequenceItem(
      tween: Tween(begin: 1.12, end: 1.0)
          .chain(CurveTween(curve: Curves.easeOutBack)),
      weight: 48,
    ),
  ]);

  @override
  void didUpdateWidget(ExpressivePop old) {
    super.didUpdateWidget(old);
    if (widget.active &&
        !old.active &&
        expressiveNotifier.value &&
        !MediaQuery.disableAnimationsOf(context)) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _controller,
        builder: (context, child) => Transform(
          alignment: Alignment.center,
          transform: Matrix4.diagonal3Values(
            _wide.transform(_controller.value),
            _tall.transform(_controller.value),
            1,
          ),
          child: child,
        ),
        child: widget.child,
      );
}

/// Where a button sits in a connected row, so it can round its outer corners
/// and keep the ones facing its neighbours tight.
class ExpressiveGroupSlot extends InheritedWidget {
  final bool first;
  final bool last;
  final double outer;

  /// The button the row has grown: round all the way, a pill among the rest.
  final bool pill;

  const ExpressiveGroupSlot({
    super.key,
    required this.first,
    required this.last,
    this.outer = 24,
    this.pill = false,
    required super.child,
  });

  static ExpressiveGroupSlot? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ExpressiveGroupSlot>();

  @override
  bool updateShouldNotify(ExpressiveGroupSlot old) =>
      old.first != first || old.last != last || old.outer != outer || old.pill != pill;
}

/// The space between surfaces that are drawn as one connected group.
const double connectedGap = 3;

/// The corners of the surface at [index] in a list or grid of [count]
/// connected ones, [columns] across: round where it is on the outside of
/// the group, tight where it meets another.
BorderRadiusDirectional connectedCorners(int index, int count,
    {int columns = 1, double outer = 22, double inner = 6}) {
  final col = index % columns;
  final firstRow = index < columns;
  final endOfRow = col == columns - 1 || index == count - 1;
  final below = index + columns < count;
  Radius corner(bool outside) => Radius.circular(outside ? outer : inner);
  return BorderRadiusDirectional.only(
    topStart: corner(firstRow && col == 0),
    topEnd: corner(firstRow && endOfRow),
    bottomStart: corner(col == 0 && !below),
    bottomEnd: corner(endOfRow && !below),
  );
}

/// Hands a surface the corners it has as part of a connected group.
class ExpressiveCell extends InheritedWidget {
  final BorderRadius corners;

  const ExpressiveCell({super.key, required this.corners, required super.child});

  static BorderRadius? cornersOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ExpressiveCell>()?.corners;

  @override
  bool updateShouldNotify(ExpressiveCell old) => old.corners != corners;
}

/// A list row in the Expressive look: its own soft surface, joined to the
/// rows around it, and a full pill when [selected]. With the look off it is
/// just [child].
class ExpressiveListItem extends StatelessWidget {
  final int index;
  final int count;
  final bool selected;
  final Color? accent;
  final Widget child;

  const ExpressiveListItem({
    super.key,
    required this.index,
    required this.count,
    required this.child,
    this.selected = false,
    this.accent,
  });

  static bool get on => expressiveNotifier.value && !PlayerSettings.einkMode;

  /// How much taller a row is drawn this way.
  static double get extraHeight => on ? connectedGap : 0;

  @override
  Widget build(BuildContext context) {
    if (!on) return child;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(12, 0, 12, connectedGap),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: selected
              ? (accent ?? cs.primary).withValues(alpha: 0.14)
              : cs.onSurface.withValues(alpha: 0.05),
          borderRadius: selected
              ? BorderRadius.circular(28)
              : connectedCorners(index, count).resolve(Directionality.of(context)),
        ),
        child: Material(type: MaterialType.transparency, child: child),
      ),
    );
  }
}

/// A card button's corners. Outside a connected row this is the plain
/// [radius] all round.
BorderRadius cardButtonCorners(BuildContext context, double radius) {
  final slot = ExpressiveGroupSlot.maybeOf(context);
  if (slot == null) return BorderRadius.circular(radius);
  if (slot.pill) return BorderRadius.circular(slot.outer);
  final outer = Radius.circular(slot.outer);
  const inner = Radius.circular(7);
  return BorderRadiusDirectional.horizontal(
    start: slot.first ? outer : inner,
    end: slot.last ? outer : inner,
  ).resolve(Directionality.of(context));
}

/// A row of buttons that act as one group: a thin gap between them and,
/// with [widen], the one under the finger widens while its neighbours give
/// way. The button at [grown] stays wider and turns into a pill, for one
/// that has something running to show.
class ExpressiveButtonRow extends StatefulWidget {
  final List<Widget> children;
  final bool widen;
  final double gap;
  final double outer;
  final int? grown;
  const ExpressiveButtonRow({
    super.key,
    required this.children,
    this.widen = true,
    this.gap = 3,
    this.outer = 24,
    this.grown,
  });

  @override
  State<ExpressiveButtonRow> createState() => _ExpressiveButtonRowState();
}

class _ExpressiveButtonRowState extends State<ExpressiveButtonRow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
    value: 1,
  );
  List<double> _from = const [];
  List<double> _to = const [];
  int? _pressed;

  List<double> _targets(int? pressed, [ExpressiveButtonRow? row]) {
    final of = row ?? widget;
    final n = of.children.length;
    final grown = n < 2 ? null : of.grown;
    final rest = [for (var i = 0; i < n; i++) i == grown ? 1.5 : 1.0];
    if (pressed == null || n < 2 || !of.widen) return rest;
    const grow = 0.2;
    return [
      for (var i = 0; i < n; i++) rest[i] * (i == pressed ? 1 + grow : 1 - grow / (n - 1)),
    ];
  }

  @override
  void didUpdateWidget(ExpressiveButtonRow old) {
    super.didUpdateWidget(old);
    if (old.grown == widget.grown && old.children.length == widget.children.length) return;
    // Nothing has moved yet in a row that was never pressed, so it starts
    // from where the row it was would have sat.
    _from = _from.length == old.children.length && _to.length == old.children.length
        ? _current()
        : _targets(_pressed, old);
    _to = _targets(_pressed);
    if (_from.length != _to.length || MediaQuery.disableAnimationsOf(context)) {
      _from = _to;
      _controller.value = 1;
    } else {
      _controller.forward(from: 0);
    }
  }

  List<double> _current() {
    final n = widget.children.length;
    if (_from.length != n || _to.length != n) return _targets(_pressed);
    final t = Curves.easeOutBack.transform(_controller.value);
    return [for (var i = 0; i < n; i++) _lerp(_from[i], _to[i], t)];
  }

  void _setPressed(int? index) {
    if (index == _pressed) return;
    _from = _current();
    _pressed = index;
    _to = _targets(index);
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.children.length;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final weights = _current();
        return Row(
          children: [
            for (var i = 0; i < n; i++) ...[
              if (i > 0) SizedBox(width: widget.gap),
              Expanded(
                flex: (weights[i] * 1000).round().clamp(1, 100000),
                child: Listener(
                  behavior: HitTestBehavior.translucent,
                  onPointerDown: (_) => _setPressed(i),
                  onPointerUp: (_) => _setPressed(null),
                  onPointerCancel: (_) => _setPressed(null),
                  child: ExpressiveGroupSlot(
                    first: i == 0,
                    last: i == n - 1,
                    outer: widget.outer,
                    pill: i == widget.grown && n > 1,
                    child: widget.children[i],
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

/// The fill the player card's buttons take when they are drawn in the cover's
/// own tones. Without one above them, buttons keep their usual fill.
/// [tonal] is set on the Tonal background, where the card's theme holds
/// nothing but its cover's colors and Play takes the main one.
class CardTones extends InheritedWidget {
  final Color? fill;
  final bool tonal;

  const CardTones({super.key, required this.fill, this.tonal = false, required super.child});

  static Color? fillOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CardTones>()?.fill;

  static bool tonalOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CardTones>()?.tonal ?? false;

  @override
  bool updateShouldNotify(CardTones old) => old.fill != fill || old.tonal != tonal;
}

/// Marks the desktop player's controls, which get a plain circle behind each
/// one in place of the Expressive shapes that only Android draws.
class PlainControlShapes extends InheritedWidget {
  const PlainControlShapes({super.key, required super.child});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PlainControlShapes>() != null;

  @override
  bool updateShouldNotify(PlainControlShapes old) => false;
}

/// A soft tonal shape drawn behind a player control, so the skip and chapter
/// buttons read as chunky controls next to the play button. Under the iOS
/// glass look it is a glass circle instead.
class ExpressiveControlBox extends StatelessWidget {
  final double width;
  final double height;
  final bool soft;

  /// The shape's color, for a page that isn't drawn in the theme's colors.
  final Color? color;
  final Widget child;

  const ExpressiveControlBox({
    super.key,
    required this.width,
    required this.height,
    required this.soft,
    this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    // The card's own controls can go without their shapes.
    if (this.color == null && !PlayerSettings.cardControlShapes) {
      return SizedBox(width: width, height: height, child: child);
    }
    if (!expressiveNotifier.value) {
      if (this.color == null && PlainControlShapes.of(context)) {
        final side = math.min(width, height) * 0.84;
        return SizedBox(
          width: width,
          height: height,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: side,
                height: side,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: CardTones.fillOf(context) ??
                      Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08),
                ),
              ),
              child,
            ],
          ),
        );
      }
      return SizedBox(width: width, height: height, child: child);
    }
    final color = this.color ??
        CardTones.fillOf(context) ??
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08);
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _ControlShapePainter(soft: soft, color: color),
        child: child,
      ),
    );
  }
}

class _ControlShapePainter extends CustomPainter {
  final bool soft;
  final Color color;
  _ControlShapePainter({required this.soft, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.shortestSide / 2 * (soft ? 0.98 : 0.84);
    canvas.translate(size.width / 2, size.height / 2);
    if (soft) canvas.rotate(math.pi / 4);
    canvas.scale(radius, radius);
    canvas.drawPath(
      wavyPath(soft ? WavyShape.softSquare : WavyShape.circle),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_ControlShapePainter old) =>
      old.soft != soft || old.color != color;
}

/// Squashes [child] flat and wide under the finger and springs it back past
/// its resting size when let go, as the player's buttons do, in the
/// Expressive look. It only watches the finger, so whatever [child] does with
/// the tap is untouched, and a finger that moves off to scroll lets it go.
/// How far along a book is, filled in from the left of a button that plays
/// it. In the Expressive look the filled part is a rounded bar set a little
/// inside the button; otherwise it fills the button's height.
class ButtonProgressFill extends StatelessWidget {
  final double value;
  final Color color;
  const ButtonProgressFill({super.key, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    final v = value.clamp(0.0, 1.0);
    if (!expressiveNotifier.value || PlayerSettings.einkMode) {
      return FractionallySizedBox(alignment: Alignment.centerLeft, widthFactor: v, child: Container(color: color));
    }
    return Padding(
      padding: const EdgeInsets.all(4),
      child: LayoutBuilder(builder: (context, c) {
        final h = c.maxHeight;
        return Align(
          alignment: Alignment.centerLeft,
          child: Container(
            width: math.max(h, c.maxWidth * v),
            height: h,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(h / 2)),
          ),
        );
      }),
    );
  }
}

class ExpressiveSquish extends StatefulWidget {
  final Widget child;
  const ExpressiveSquish({super.key, required this.child});

  /// Each of [buttons] made to squish.
  static List<Widget> all(List<Widget> buttons) => [for (final b in buttons) ExpressiveSquish(child: b)];

  @override
  State<ExpressiveSquish> createState() => _ExpressiveSquishState();
}

class _ExpressiveSquishState extends State<ExpressiveSquish> {
  bool _pressed = false;
  Offset? _down;
  DateTime? _pressedAt;

  bool get _on => expressiveNotifier.value && !PlayerSettings.einkMode && !MediaQuery.disableAnimationsOf(context);

  void _press(PointerDownEvent e) {
    if (!_on) return;
    _down = e.position;
    _pressedAt = DateTime.now();
    setState(() => _pressed = true);
  }

  void _move(PointerMoveEvent e) {
    final down = _down;
    if (down != null && (e.position - down).distance > kTouchSlop) _release(now: true);
  }

  // A quick tap lets go before the squish has shown, so it is held a moment.
  void _release({bool now = false}) {
    _down = null;
    if (!_pressed) return;
    final since = _pressedAt == null ? const Duration(seconds: 1) : DateTime.now().difference(_pressedAt!);
    const hold = Duration(milliseconds: 90);
    if (now || since >= hold) {
      setState(() => _pressed = false);
      return;
    }
    Future.delayed(hold - since, () {
      if (mounted) setState(() => _pressed = false);
    });
  }

  @override
  Widget build(BuildContext context) => Listener(
        onPointerDown: _press,
        onPointerMove: _move,
        onPointerUp: (_) => _release(),
        onPointerCancel: (_) => _release(now: true),
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: _pressed ? 1.0 : 0.0),
          duration: Duration(milliseconds: _pressed ? 90 : 520),
          curve: _pressed ? Curves.easeOut : Curves.elasticOut,
          child: widget.child,
          builder: (context, t, child) => _Squashed(t: t, child: child),
        ),
      );
}

class _Squashed extends SingleChildRenderObjectWidget {
  const _Squashed({required this.t, super.child});
  final double t;

  @override
  _RenderSquashed createRenderObject(BuildContext context) => _RenderSquashed(t);

  @override
  void updateRenderObject(BuildContext context, _RenderSquashed renderObject) => renderObject.t = t;
}

class _RenderSquashed extends RenderProxyBox {
  _RenderSquashed(this._t);

  double _t;
  set t(double value) {
    if (value == _t) return;
    _t = value;
    markNeedsPaint();
  }

  // The same few pixels on a wide button as on a small one, so a full-width
  // one doesn't spill past the screen.
  Matrix4 get _matrix {
    final wide = math.min(0.08, 12 / math.max(1.0, size.width));
    final flat = math.min(0.14, 9 / math.max(1.0, size.height));
    final c = size.center(Offset.zero);
    return Matrix4.translationValues(c.dx, c.dy, 0)
      ..multiply(Matrix4.diagonal3Values(1 + wide * _t, 1 - flat * _t, 1))
      ..multiply(Matrix4.translationValues(-c.dx, -c.dy, 0));
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_t == 0 || child == null) {
      layer = null;
      return super.paint(context, offset);
    }
    layer = context.pushTransform(needsCompositing, offset, _matrix, super.paint, oldLayer: layer as TransformLayer?);
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    if (_t != 0) transform.multiply(_matrix);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    if (_t == 0) return super.hitTestChildren(result, position: position);
    return result.addWithPaintTransform(
      transform: _matrix,
      position: position,
      hitTest: (result, p) => super.hitTestChildren(result, position: p),
    );
  }
}
