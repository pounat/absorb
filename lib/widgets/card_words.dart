import 'dart:async';

import 'package:flutter/material.dart';

import '../services/lyrics_service.dart';
import '../services/player_settings.dart';
import '../services/transcript_line_store.dart';
import 'lyrics_overlay.dart';

/// The words being read, on the player card where the cover was: the line
/// being spoken lit near the top, the next ones under it, the whole page
/// gliding up as the voice moves on.
class CardWords extends StatefulWidget {
  final String forKey;
  final Color ink;

  /// The card's base color, to keep the highlight readable on it.
  final Color surface;
  final VoidCallback? onTap;

  const CardWords({super.key, required this.forKey, required this.ink, required this.surface, this.onTap});

  @override
  State<CardWords> createState() => _CardWordsState();
}

/// Where one unbroken run of lines has scrolled to. A jump elsewhere in the
/// book starts another, and this one stays put while it fades away.
class _Run {
  final int id;
  double from = 0, to = 0;
  bool held = true;
  Map<double, double> tops = {};
  _Run(this.id);

  double at(double t) => held ? from : from + (to - from) * Curves.easeInOutCubic.transform(t);
}

class _CardWordsState extends State<CardWords> with SingleTickerProviderStateMixin {
  static const _gap = 14.0;

  late final AnimationController _glide =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 620));
  _Run _run = _Run(0);

  // What was last shown, kept so the words are still there to fade out once
  // the transcript is off.
  List<TranscriptLine> _lines = const [];
  TranscriptLine? _current;
  int _word = -1;
  bool _waiting = true;

  final Map<String, double> _heights = {};
  TextStyle? _measuredStyle;
  TextScaler _scaler = TextScaler.noScaling;
  double _width = 0, _height = 0;

  bool _nudging = false;
  Timer? _nudgeTimer;

  @override
  void dispose() {
    _nudgeTimer?.cancel();
    _glide.dispose();
    super.dispose();
  }

  void _showNudge() {
    _nudgeTimer?.cancel();
    if (mounted && !_nudging) setState(() => _nudging = true);
    _nudgeTimer = Timer(const Duration(seconds: 6), () {
      if (mounted) setState(() => _nudging = false);
    });
  }

  void _read() {
    final svc = LyricsService.instance;
    if (!svc.isOn || svc.readerOwns || svc.activeKey != widget.forKey) return;
    final now = svc.current;
    if (now == null) {
      _waiting = _current == null || svc.findingWords || svc.buffering || svc.gateProgress != null;
      return;
    }
    _waiting = false;
    _current = now;
    _word = svc.currentWordIndex;
    final around = svc.linesAround(now.start, before: 6, after: 14);
    _lines = around.isEmpty ? [now] : around;
  }

  double _tall(String text, TextStyle style) => _heights.putIfAbsent(text, () {
        final tp = TextPainter(
          text: TextSpan(text: text, style: style),
          textDirection: TextDirection.ltr,
          textScaler: _scaler,
        )..layout(maxWidth: _width);
        final h = tp.height;
        tp.dispose();
        return h;
      });

  /// Places the lines and works out where the page should be scrolled to.
  void _place(Size size, TextStyle style, TextScaler scaler, bool still) {
    final now = _current;
    if (now == null) return;
    var snap = still;
    if (size.width != _width || style != _measuredStyle || scaler != _scaler) {
      _heights.clear();
      _width = size.width;
      _measuredStyle = style;
      _scaler = scaler;
      snap = true;
    }
    if (size.height != _height) {
      _height = size.height;
      snap = true;
    }
    if (_heights.length > 400) _heights.clear();

    final at = _lines.indexWhere((l) => l.start == now.start);
    if (at < 0) return;
    var pin = _run.tops.containsKey(now.start) ? at : _lines.indexWhere((l) => _run.tops.containsKey(l.start));
    if (pin < 0) {
      _run
        ..from = _run.at(_glide.value)
        ..held = true;
      _run = _Run(_run.id + 1);
      _run.tops[now.start] = 0;
      pin = at;
      snap = true;
    }
    final tops = <double, double>{_lines[pin].start: _run.tops[_lines[pin].start]!};
    for (var i = pin + 1; i < _lines.length; i++) {
      tops[_lines[i].start] = tops[_lines[i - 1].start]! + _tall(_lines[i - 1].text.trim(), style) + _gap;
    }
    for (var i = pin - 1; i >= 0; i--) {
      tops[_lines[i].start] = tops[_lines[i + 1].start]! - _tall(_lines[i].text.trim(), style) - _gap;
    }
    _run.tops = tops;

    final top = tops[now.start]!;
    final height = _tall(now.text.trim(), style);
    final lead = _height * 0.24;
    final room = _height * 0.82 - lead;
    final double to;
    if (height > room) {
      // Too long to show whole: it moves up as it is read.
      to = top - lead + (height - room) * LyricsService.instance.currentFraction;
    } else if (still) {
      // With no motion the page stays until the line runs off it.
      final shown = _run.to;
      final onPage = top >= shown + 4 && top + height <= shown + _height * 0.82;
      to = onPage ? shown : top - _height * 0.07;
    } else {
      to = top - lead;
    }
    if (snap) {
      _run
        ..from = to
        ..to = to
        ..held = false;
      return;
    }
    if ((to - _run.to).abs() < 0.5) return;
    final run = _run;
    final from = run.at(_glide.value);
    run
      ..from = from
      ..to = to
      ..held = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !run.held || run != _run) return;
      run.held = false;
      _glide.forward(from: 0);
    });
  }

  Widget _page(TextStyle style, bool still) {
    final run = _run;
    final now = _current;
    final svc = LyricsService.instance;
    final accent = readableOn(Color(svc.readAlongColor), widget.surface);
    return AnimatedBuilder(
      key: ValueKey(run.id),
      animation: _glide,
      builder: (context, lines) => Transform.translate(offset: Offset(0, -run.at(_glide.value)), child: lines),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (final l in _lines)
            if (run.tops[l.start] case final top?)
              Positioned(
                key: ValueKey(l.start),
                top: top,
                left: 0,
                right: 0,
                child: RepaintBoundary(
                  child: _WordLine(
                    line: l,
                    // Estimated lines only half light up: their timing is a guess.
                    lit: l.start != now?.start ? 0 : (l.approx ? 0.5 : 1),
                    word: l.start == now?.start ? _word : null,
                    byWord: svc.readAlongMode == 'word' && !PlayerSettings.einkMode,
                    style: style,
                    ink: widget.ink,
                    accent: accent,
                    scaler: _scaler,
                    still: still,
                  ),
                ),
              ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
    return ListenableBuilder(
      listenable: LyricsService.instance,
      builder: (context, _) {
        _read();
        final svc = LyricsService.instance;
        final halo = widget.ink.computeLuminance() > 0.5 ? Colors.black : Colors.white;
        final style = DefaultTextStyle.of(context).style.merge(TextStyle(
              fontSize: svc.fontSize * 1.4,
              height: 1.32,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.1,
              shadows: [Shadow(blurRadius: 6, color: halo.withValues(alpha: 0.35))],
            ));
        final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.5);
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          onLongPress: _showNudge,
          child: Stack(children: [
            Positioned.fill(
              child: ClipRect(
                child: ShaderMask(
                  blendMode: BlendMode.dstIn,
                  shaderCallback: (rect) => const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.white, Colors.white, Colors.transparent],
                    stops: [0, 0.07, 0.8, 1],
                  ).createShader(rect),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: LayoutBuilder(builder: (context, box) {
                      if (!_waiting) _place(box.biggest, style, scaler, still);
                      return AnimatedSwitcher(
                        duration: Duration(milliseconds: still ? 0 : 420),
                        // One goes before the other comes, so they never lie
                        // on top of each other.
                        switchInCurve: const Interval(0.5, 1, curve: Curves.easeOut),
                        switchOutCurve: const Interval(0.5, 1, curve: Curves.easeIn),
                        layoutBuilder: (now, before) =>
                            Stack(fit: StackFit.expand, children: [...before, if (now != null) now]),
                        child: _waiting || _current == null
                            ? Center(
                                key: const ValueKey('waiting'),
                                // A book that opens right away never says it
                                // is opening.
                                child: TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0, end: 1),
                                  duration: Duration(milliseconds: still ? 0 : 1100),
                                  curve: const Interval(0.7, 1),
                                  builder: (_, v, child) => Opacity(opacity: v, child: child),
                                  child: TranscriptWaiting(ink: widget.ink),
                                ),
                              )
                            : _page(style, still),
                      );
                    }),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 6,
              child: Center(
                child: IgnorePointer(
                  ignoring: !_nudging,
                  child: AnimatedScale(
                    scale: _nudging ? 1 : 0.8,
                    duration: Duration(milliseconds: still ? 0 : 220),
                    curve: Curves.easeOutCubic,
                    child: AnimatedOpacity(
                      opacity: _nudging ? 1 : 0,
                      duration: Duration(milliseconds: still ? 0 : 220),
                      child: _nudge(svc),
                    ),
                  ),
                ),
              ),
            ),
          ]),
        );
      },
    );
  }

  /// Shifts the words against the audio. Only judgeable while listening, so
  /// it is here, behind a long press, and not on a settings page. Bluetooth
  /// runs a little behind the playhead, and every pair is different.
  Widget _nudge(LyricsService svc) {
    final ms = svc.offsetMs;
    final label = ms == 0 ? '0' : '${ms > 0 ? '+' : '-'}${(ms.abs() / 1000).toStringAsFixed(2)}s';
    final ink = widget.ink.withValues(alpha: 0.8);
    Widget button(IconData icon, int delta) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            svc.nudgeOffset(delta);
            _showNudge();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            child: Icon(icon, size: 18, color: ink),
          ),
        );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Color.alphaBlend(widget.ink.withValues(alpha: 0.12), widget.surface),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Padding(
          padding: const EdgeInsets.only(left: 12, right: 2),
          child: Icon(svc.onBluetooth ? Icons.bluetooth_rounded : Icons.volume_up_rounded, size: 14, color: ink),
        ),
        button(Icons.remove_rounded, -50),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onLongPress: () {
            svc.clearOffset();
            _showNudge();
          },
          child: SizedBox(
            width: 52,
            child: Text(label,
                textAlign: TextAlign.center, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: ink)),
          ),
        ),
        button(Icons.add_rounded, 50),
      ]),
    );
  }
}

/// One line, easing between waiting and lit. It is set in the same letters
/// either way, so lighting up never moves a word.
class _WordLine extends StatelessWidget {
  final TranscriptLine line;
  final double lit;

  /// The word being spoken, or null when this isn't the line being read.
  final int? word;
  final bool byWord;
  final TextStyle style;
  final Color ink, accent;
  final TextScaler scaler;
  final bool still;

  const _WordLine({
    required this.line,
    required this.lit,
    required this.word,
    required this.byWord,
    required this.style,
    required this.ink,
    required this.accent,
    required this.scaler,
    required this.still,
  });

  @override
  Widget build(BuildContext context) {
    final quiet = ink.withValues(alpha: 0.38);
    final text = line.text.trim();
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: scaler),
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: lit),
        duration: Duration(milliseconds: still ? 0 : 380),
        curve: Curves.easeOut,
        builder: (context, t, _) {
          final words = byWord && t > 0 && !line.approx && line.wordStarts.isNotEmpty ? line.words : const <String>[];
          // A line just finished keeps its last word while it dims.
          final at = word ?? words.length - 1;
          if (words.isEmpty) return Text(text, style: style.copyWith(color: Color.lerp(quiet, ink, t)));
          final rest = Color.lerp(quiet, ink.withValues(alpha: 0.85), t)!;
          if (at < 0 || at >= words.length) return Text(text, style: style.copyWith(color: rest));
          return Align(
            alignment: Alignment.topLeft,
            heightFactor: 1,
            child: RollingLine(
              words: words,
              index: at,
              accent: Color.lerp(quiet, accent, t)!,
              rest: rest,
              style: style,
              textAlign: TextAlign.start,
            ),
          );
        },
      ),
    );
  }
}
