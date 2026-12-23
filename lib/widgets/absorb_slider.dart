import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Absorb-style slider matching design style 4:
/// - Rounded track with subtle background
/// - Tall vertical thumb handle
/// - Small endpoint dots
/// - Filled active segment
class AbsorbSlider extends StatelessWidget {
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final Color? activeColor;
  final Color? inactiveColor;
  final ValueChanged<double>? onChanged;
  final ValueChanged<double>? onChangeEnd;
  final String? label;

  const AbsorbSlider({
    super.key,
    required this.value,
    this.min = 0.0,
    this.max = 1.0,
    this.divisions,
    this.activeColor,
    this.inactiveColor,
    this.onChanged,
    this.onChangeEnd,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final accent = activeColor ?? cs.primary;
    final inactive = inactiveColor ?? accent.withValues(alpha: 0.15);

    return SliderTheme(
      data: SliderThemeData(
        trackHeight: 8,
        activeTrackColor: accent,
        inactiveTrackColor: inactive,
        thumbColor: accent,
        overlayColor: accent.withValues(alpha: 0.12),
        thumbShape: _AbsorbThumbShape(thumbColor: accent),
        trackShape: _AbsorbTrackShape(),
        tickMarkShape: SliderTickMarkShape.noTickMark,
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
      ),
      child: Slider(
        value: value.clamp(min, max),
        min: min,
        max: max,
        divisions: divisions,
        label: label,
        onChanged: onChanged,
        onChangeEnd: onChangeEnd,
      ),
    );
  }
}

/// Tall vertical thumb handle (style 4)
class _AbsorbThumbShape extends SliderComponentShape {
  final Color thumbColor;
  const _AbsorbThumbShape({required this.thumbColor});

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) =>
      const Size(6, 28);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final canvas = context.canvas;

    // Tall rounded rectangle thumb
    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: 6, height: 28),
      const Radius.circular(3),
    );

    // Shadow
    canvas.drawRRect(
      rect.shift(const Offset(0, 1)),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );

    // Thumb
    canvas.drawRRect(rect, Paint()..color = thumbColor);
  }
}

/// Track with rounded ends and small endpoint dots
class _AbsorbTrackShape extends SliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 8;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final trackLeft = offset.dx + 14; // padding for endpoint dots
    final trackWidth = parentBox.size.width - 28;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isEnabled = false,
    bool isDiscrete = false,
    required TextDirection textDirection,
  }) {
    final canvas = context.canvas;
    final trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
    );

    final trackHeight = trackRect.height;
    final radius = Radius.circular(trackHeight / 2);

    // Inactive track (full background)
    canvas.drawRRect(
      RRect.fromRectAndRadius(trackRect, radius),
      Paint()..color = sliderTheme.inactiveTrackColor ?? Colors.white10,
    );

    // Active track (from start to thumb)
    final activeRect = Rect.fromLTRB(
      trackRect.left,
      trackRect.top,
      thumbCenter.dx,
      trackRect.bottom,
    );
    if (activeRect.width > 0) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(activeRect, radius),
        Paint()..color = sliderTheme.activeTrackColor ?? Colors.blue,
      );
    }

    // Endpoint dots
    const dotRadius = 3.0;
    final dotColor = sliderTheme.activeTrackColor?.withValues(alpha: 0.5) ??
        Colors.white.withValues(alpha: 0.3);
    final centerY = trackRect.center.dy;

    // Left dot
    canvas.drawCircle(
      Offset(trackRect.left + dotRadius + 2, centerY),
      dotRadius,
      Paint()..color = const Color(0xB3FFFFFF),
    );

    // Right dot
    canvas.drawCircle(
      Offset(trackRect.right - dotRadius - 2, centerY),
      dotRadius,
      Paint()..color = dotColor,
    );
  }
}

/// Custom painter for the player progress bar (style 4 with optional squiggly wave)
/// Used for the chapter scrubber and optional book progress bar
class AbsorbProgressPainter extends CustomPainter {
  final double progress;
  final Color accent;
  final bool isDragging;
  final bool showEndDots;
  final bool squiggly;
  final bool isPlaying;
  final double wavePhase;

  /// How tall the wave stands, 0 flat to 1 full, for a wave that eases in
  /// and out. Unset, it is full while playing or dragging.
  final double? waveStrength;

  /// Where chapters end along the bar, 0 to 1, drawn as thin cuts in it.
  final List<double> marks;

  AbsorbProgressPainter({
    required this.progress,
    required this.accent,
    this.isDragging = false,
    this.showEndDots = true,
    this.squiggly = false,
    this.isPlaying = false,
    this.wavePhase = 0,
    this.waveStrength,
    this.marks = const [],
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerY = size.height / 2;
    const trackHeight = 8.0;
    final trackTop = centerY - trackHeight / 2;
    const padding = 14.0;
    final trackLeft = padding;
    final trackWidth = size.width - padding * 2;
    final trackRight = trackLeft + trackWidth;
    final radius = Radius.circular(trackHeight / 2);
    final progressX = trackLeft + (progress.clamp(0.0, 1.0) * trackWidth);
    final strength = waveStrength ?? (isPlaying || isDragging ? 1.0 : 0.0);
    final cuts = chapterCuts(marks, trackWidth);
    if (cuts.isNotEmpty) {
      canvas.saveLayer(Rect.fromLTWH(0, centerY - 8, size.width, 16), Paint());
    }

    // Full track background
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight),
        radius,
      ),
      Paint()..color = accent.withValues(alpha: 0.15),
    );

    // Active track
    if (squiggly && strength > 0 && progressX > trackLeft + 10) {
      // Subtle squiggly wave for active portion
      final path = Path();
      final waveAmplitude = (isDragging ? 1.5 : 2.5) * strength;
      const waveFrequency = 0.06;
      const pi2 = 3.14159265 * 2;
      final phaseOffset = wavePhase * pi2;

      path.moveTo(trackLeft, centerY);
      for (double x = trackLeft; x <= progressX; x += 1) {
        final dampStart = ((x - trackLeft) / 25).clamp(0.0, 1.0);
        final dampEnd = ((progressX - x) / 25).clamp(0.0, 1.0);
        final damp = dampStart * dampEnd;
        // Use a simple polynomial approximation of sin that's smooth
        final angle = (x * waveFrequency + phaseOffset) % pi2;
        final norm = angle / pi2; // 0..1
        final sinApprox = _sinApprox(norm * pi2);
        final y = centerY + sinApprox * waveAmplitude * damp;
        path.lineTo(x, y);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = accent
          ..style = PaintingStyle.stroke
          // Full height while flat, so easing the wave out ends on the bar.
          ..strokeWidth = trackHeight * (1 - 0.35 * strength)
          ..strokeCap = StrokeCap.round,
      );
    } else if (progressX > trackLeft) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(trackLeft, trackTop, progressX - trackLeft, trackHeight),
          radius,
        ),
        Paint()..color = accent,
      );
    }

    if (cuts.isNotEmpty) {
      final clear = Paint()..blendMode = BlendMode.clear;
      for (final (at, width) in cuts) {
        canvas.drawRect(
          Rect.fromLTWH(trackLeft + at - width / 2, centerY - 8, width, 16),
          clear,
        );
      }
      canvas.restore();
    }

    // Endpoint dots
    if (showEndDots) {
      canvas.drawCircle(
        Offset(trackLeft + 5, centerY),
        3,
        Paint()..color = const Color(0xB3FFFFFF),
      );
      canvas.drawCircle(
        Offset(trackRight - 5, centerY),
        3,
        Paint()..color = accent.withValues(alpha: 0.5),
      );
    }

    // Thumb handle (tall rounded rect — style 4)
    final thumbWidth = isDragging ? 10.0 : 5.0;
    final thumbHeight = isDragging ? 34.0 : 26.0;
    final thumbRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(progressX, centerY),
        width: thumbWidth,
        height: thumbHeight,
      ),
      Radius.circular(thumbWidth / 2),
    );

    // Shadow
    canvas.drawRRect(
      thumbRect.shift(const Offset(0, 1)),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    // White border when dragging for contrast
    if (isDragging) {
      canvas.drawRRect(
        thumbRect.inflate(1.5),
        Paint()..color = Colors.white,
      );
    }
    canvas.drawRRect(thumbRect, Paint()..color = accent);
  }

  // Attempt at smooth sin without dart:math — Bhaskara I approximation
  static double _sinApprox(double x) {
    const pi = 3.14159265;
    // Normalize to 0..2pi
    var a = x % (2 * pi);
    if (a < 0) a += 2 * pi;
    // Map to 0..pi range, track sign
    double sign = 1;
    if (a > pi) {
      a -= pi;
      sign = -1;
    }
    // Bhaskara I: sin(x) ≈ 16x(π−x) / (5π²−4x(π−x))
    final num = 16 * a * (pi - a);
    final den = 5 * pi * pi - 4 * a * (pi - a);
    return sign * num / den;
  }

  @override
  bool shouldRepaint(covariant AbsorbProgressPainter old) =>
      progress != old.progress || isDragging != old.isDragging ||
      accent != old.accent || squiggly != old.squiggly ||
      isPlaying != old.isPlaying || wavePhase != old.wavePhase ||
      waveStrength != old.waveStrength || !identical(marks, old.marks);
}

/// Where each chapter but the last ends along a book, 0 to 1. Keeps the last
/// answer, since the bars ask again on every tick.
class ChapterMarks {
  List<dynamic>? _chapters;
  double _total = 0;
  List<double> _marks = const [];

  List<double> of(List<dynamic> chapters, double total) {
    if (identical(chapters, _chapters) && total == _total) return _marks;
    _chapters = chapters;
    _total = total;
    final out = <double>[];
    if (total > 0) {
      for (var i = 0; i < chapters.length - 1; i++) {
        final chapter = chapters[i];
        final end = chapter is Map ? (chapter['end'] as num?)?.toDouble() : null;
        if (end == null) continue;
        final at = end / total;
        if (at > 0 && at < 1) out.add(at);
      }
    }
    return _marks = out;
  }
}

/// Whether a drag along a whole-book bar from [was] to [now] (both 0 to 1)
/// passes a spot that should tick: a chapter end in [marks], or in a book
/// with no chapters, a round time out of [total] seconds.
bool scrubPassesTick(double was, double now, List<double> marks, double total) {
  if (marks.isNotEmpty) return marks.any((e) => (e - was) * (e - now) < 0);
  if (total <= 0) return false;
  final step = scrubTickStep(total) / total;
  return (was / step).floor() != (now / step).floor();
}

/// How many seconds of something [length] long go by between ticks while
/// it is dragged: round numbers, no more than about 30 across it.
double scrubTickStep(double length) {
  for (final s in const [10.0, 15.0, 30.0, 60.0, 120.0, 300.0, 600.0, 900.0, 1800.0]) {
    if (length / s <= 30) return s;
  }
  return 3600;
}

/// Where to cut a bar [width] wide for the chapter ends in [marks], each as
/// (offset, cut width). The cuts thin out as chapters crowd together, drop
/// any that would sit on top of the one before, and stop altogether once
/// there is no room left to tell chapters apart.
List<(double, double)> chapterCuts(List<double> marks, double width) {
  if (marks.isEmpty || width <= 0) return const [];
  final room = width / (marks.length + 1);
  if (room < 4) return const [];
  final cut = room >= 8 ? 2.0 : 1.5;
  final out = <(double, double)>[];
  var last = -double.infinity;
  for (final m in marks) {
    final at = m * width;
    if (at < cut + 2 || at > width - cut - 2 || at - last < cut + 2) continue;
    out.add((at, cut));
    last = at;
  }
  return out;
}

/// The thin book progress line: the played part in [color] over [track],
/// cut at [marks] and rippling by [strength] (0 is flat).
class BookLinePainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color track;
  final double thickness;
  final double strength;
  final double phase;
  final List<double> marks;

  BookLinePainter({
    required this.progress,
    required this.color,
    required this.track,
    this.thickness = 3,
    this.strength = 0,
    this.phase = 0,
    this.marks = const [],
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final cy = size.height / 2;
    final x = progress.clamp(0.0, 1.0) * w;
    final r = Radius.circular(thickness / 2);
    final cuts = chapterCuts(marks, w);
    if (cuts.isNotEmpty) canvas.saveLayer(Offset.zero & size, Paint());

    // The wave stands clear of the track ahead of it.
    final gap = 3.0 * strength;
    final waving = strength > 0 && x > 12;
    final restFrom = waving ? (x + gap).clamp(0.0, w) : 0.0;
    if (w - restFrom > 0) {
      canvas.drawRRect(
        RRect.fromLTRBR(restFrom, cy - thickness / 2, w, cy + thickness / 2, r),
        Paint()..color = track,
      );
    }
    if (waving) {
      const length = 22.0;
      final amplitude = (size.height - thickness) / 2 * strength;
      final path = Path()..moveTo(thickness / 2, cy);
      for (double px = thickness / 2; px <= x; px += 1.5) {
        final ease = (px / length).clamp(0.0, 1.0) * ((x - px) / (length / 2)).clamp(0.0, 1.0);
        path.lineTo(px, cy + math.sin(px / length * 2 * math.pi - phase) * amplitude * ease);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = thickness
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    } else if (x > 0) {
      canvas.drawRRect(
        RRect.fromLTRBR(0, cy - thickness / 2, x, cy + thickness / 2, r),
        Paint()..color = color,
      );
    }

    if (cuts.isNotEmpty) {
      final clear = Paint()..blendMode = BlendMode.clear;
      for (final (at, width) in cuts) {
        canvas.drawRect(Rect.fromLTWH(at - width / 2, 0, width, size.height), clear);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant BookLinePainter old) =>
      progress != old.progress || color != old.color || track != old.track ||
      thickness != old.thickness || strength != old.strength || phase != old.phase ||
      !identical(marks, old.marks);
}

/// Runs the ripple for a progress bar: the wave travels while [playing] and
/// eases flat when it stops. With [enabled] off nothing animates and the
/// builder gets a strength of 0.
class PlayingWave extends StatefulWidget {
  final bool enabled;
  final bool playing;
  final Widget Function(BuildContext context, double strength, double phase) builder;

  const PlayingWave({super.key, required this.enabled, required this.playing, required this.builder});

  @override
  State<PlayingWave> createState() => _PlayingWaveState();
}

class _PlayingWaveState extends State<PlayingWave> with TickerProviderStateMixin {
  late final AnimationController _travel =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));
  late final AnimationController _rise =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 420));

  bool get _on => widget.enabled && widget.playing;

  void _sync() {
    if (_on) {
      _rise.forward();
      if (!_travel.isAnimating) _travel.repeat();
    } else {
      _rise.reverse();
    }
  }

  @override
  void initState() {
    super.initState();
    // Once it has settled flat there is nothing left to move.
    _rise.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) _travel.stop();
    });
    if (_on) {
      _rise.value = 1;
      _travel.repeat();
    }
  }

  @override
  void didUpdateWidget(PlayingWave old) {
    super.didUpdateWidget(old);
    if (old.enabled != widget.enabled || old.playing != widget.playing) _sync();
  }

  @override
  void dispose() {
    _travel.dispose();
    _rise.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.builder(context, 0, 0);
    return AnimatedBuilder(
      animation: Listenable.merge([_travel, _rise]),
      builder: (context, _) => widget.builder(
        context,
        Curves.easeOut.transform(_rise.value),
        _travel.value * 2 * math.pi,
      ),
    );
  }
}

/// Absorb-style range slider with two thumbs (min/max).
/// Uses the same visual language as AbsorbSlider.
class AbsorbRangeSlider extends StatelessWidget {
  final RangeValues values;
  final double min;
  final double max;
  final int? divisions;
  final Color? activeColor;
  final ValueChanged<RangeValues>? onChanged;

  const AbsorbRangeSlider({
    super.key,
    required this.values,
    this.min = 0.0,
    this.max = 1.0,
    this.divisions,
    this.activeColor,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final accent = activeColor ?? cs.primary;

    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        rangeTrackShape: _AbsorbRangeTrackShape(),
        rangeThumbShape: _AbsorbRangeThumbShape(accent: accent),
        trackHeight: 8,
        activeTrackColor: accent,
        inactiveTrackColor: accent.withValues(alpha: 0.15),
        overlayColor: accent.withValues(alpha: 0.08),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
      ),
      child: RangeSlider(
        values: values,
        min: min,
        max: max,
        divisions: divisions,
        onChanged: onChanged,
      ),
    );
  }
}

class _AbsorbRangeTrackShape extends RangeSliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 8;
    final trackLeft = offset.dx + 14;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final trackWidth = parentBox.size.width - 28;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset startThumbCenter,
    required Offset endThumbCenter,
    bool isEnabled = false,
    bool isDiscrete = false,
    required TextDirection textDirection,
  }) {
    final canvas = context.canvas;
    final trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
    );
    final radius = Radius.circular(trackRect.height / 2);
    final activeColor = sliderTheme.activeTrackColor ?? Colors.blue;
    final inactiveColor = sliderTheme.inactiveTrackColor ?? Colors.grey;

    // Full background track
    canvas.drawRRect(
      RRect.fromRectAndRadius(trackRect, radius),
      Paint()..color = inactiveColor,
    );

    // Active segment between thumbs
    final activeRect = Rect.fromLTRB(
      startThumbCenter.dx, trackRect.top,
      endThumbCenter.dx, trackRect.bottom,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(activeRect, radius),
      Paint()..color = activeColor,
    );

    // Endpoint dots
    final centerY = trackRect.center.dy;
    canvas.drawCircle(
      Offset(trackRect.left + 5, centerY), 3,
      Paint()..color = const Color(0xB3FFFFFF),
    );
    canvas.drawCircle(
      Offset(trackRect.right - 5, centerY), 3,
      Paint()..color = activeColor.withValues(alpha: 0.5),
    );
  }
}

class _AbsorbRangeThumbShape extends RangeSliderThumbShape {
  final Color accent;

  _AbsorbRangeThumbShape({required this.accent});

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) =>
      const Size(6, 28);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    bool isDiscrete = false,
    bool isEnabled = false,
    bool? isOnTop,
    required SliderThemeData sliderTheme,
    TextDirection? textDirection,
    Thumb? thumb,
    bool? isPressed,
  }) {
    final canvas = context.canvas;
    final pressed = isPressed ?? false;
    final w = pressed ? 7.0 : 5.0;
    final h = pressed ? 32.0 : 26.0;

    final thumbRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: w, height: h),
      Radius.circular(w / 2),
    );

    // Shadow
    canvas.drawRRect(
      thumbRect.shift(const Offset(0, 1)),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    // Thumb
    canvas.drawRRect(thumbRect, Paint()..color = accent);
  }
}
