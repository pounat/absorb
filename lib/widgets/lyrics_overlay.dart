import 'expressive.dart';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/audio_player_service.dart';
import '../services/lyrics_service.dart';
import '../services/transcript_line_store.dart';

/// Live transcript in place of the cover on the workspace player. The phone
/// card gives the words more room than that, in CardWords.
///
/// It reads like a page of a book: sentences fill downwards, the spoken one
/// lights up as the narration walks down them, and only when it reaches the
/// bottom does the next page come up. Sentences are measured before they are
/// drawn, so a page holds what fits whole - a long sentence takes the room it
/// needs instead of being cut off.
///
/// The player hides its artwork for it, and the transcript sits straight on
/// the background - blur, gradient or flat, whatever the user has it set to.
class LyricsOverlay extends StatefulWidget {
  /// When set, renders only while lyrics run for this store key - card lists
  /// show several books, and the line belongs to the playing one alone.
  final String? forKey;
  final bool compact;
  /// The card's ink color, so the transcript reads like the rest of the card
  /// on whatever background it has. Defaults to white-on-artwork.
  final Color? onSurface;
  /// The card's base color, used to keep the read-along highlight readable.
  final Color? surface;
  const LyricsOverlay({
    super.key,
    this.forKey,
    this.compact = false,
    this.onSurface,
    this.surface,
  });

  @override
  State<LyricsOverlay> createState() => _LyricsOverlayState();
}

/// [color], nudged toward the background's opposite until it can actually be
/// read on it - a pale amber on a pale cover is a picked color nobody can see.
/// Stops at a 3:1 ratio, the readable threshold for text this size.
Color readableOn(Color color, Color background) {
  final bg = background.computeLuminance();
  var c = color;
  for (var i = 0; i < 8; i++) {
    final lum = c.computeLuminance();
    final contrast = (math.max(lum, bg) + 0.05) / (math.min(lum, bg) + 0.05);
    if (contrast >= 3) break;
    c = Color.lerp(c, bg > 0.5 ? Colors.black : Colors.white, 0.2)!;
  }
  return c;
}

class _LyricsOverlayState extends State<LyricsOverlay> {
  /// Start time of the first sentence on the page being shown. Kept here so
  /// the page holds still while the narration moves down it, instead of
  /// re-centring on every sentence.
  double? _pageStart;

  static const _linePad = 6.0;

  Color get _ink => widget.onSurface ?? Colors.white;
  Color get _inkQuiet => _ink.withValues(alpha: 0.4);

  /// The transcript can sit on blurred artwork, so it always carries a halo -
  /// dark behind light text, light behind dark text.
  Color get _halo => _ink.computeLuminance() > 0.5
      ? Colors.black.withValues(alpha: 0.7)
      : Colors.white.withValues(alpha: 0.7);

  TextStyle _base(double size) => TextStyle(
        fontSize: size,
        height: 1.35,
        fontWeight: FontWeight.w600,
        shadows: [Shadow(blurRadius: 6, color: _halo)],
      );


  /// Must match how the page's Text widgets actually render, or _fit packs
  /// more lines than the page can hold and the bottom one gets clipped -
  /// which is why this applies the ambient text scale the widgets will get.
  TextScaler _scaler = TextScaler.noScaling;

  double _measure(String text, TextStyle style, double maxWidth) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
      textScaler: _scaler,
    )..layout(maxWidth: maxWidth);
    return tp.height;
  }

  /// The spoken line. Words already heard are in the read-along color, the
  /// one being spoken rolls into it from the left, the rest wait a shade
  /// back. Plain text when the line has no word timing (older cached lines)
  /// or word tracking is off.
  Widget _spoken(LyricsService svc, String text, double size, {int? maxLines}) {
    final style = _base(size).copyWith(color: _ink);
    final index = svc.currentWordIndex;
    final words = svc.current?.words ?? const <String>[];
    if (index < 0 || index >= words.length) {
      return Text(
        text,
        textAlign: TextAlign.center,
        maxLines: maxLines,
        overflow: maxLines == null ? TextOverflow.clip : TextOverflow.ellipsis,
        style: style,
      );
    }
    return RollingLine(
      key: ValueKey('roll-${svc.current?.start}'),
      words: words,
      index: index,
      accent: readableOn(Color(svc.readAlongColor), widget.surface ?? Colors.black),
      rest: _ink.withValues(alpha: 0.8),
      style: style,
      maxLines: maxLines,
    );
  }

  Widget _quiet(String text, double size) => Text(
        text,
        textAlign: TextAlign.center,
        style: _base(size).copyWith(
          color: _inkQuiet,
          fontWeight: FontWeight.w500,
        ),
      );

  /// A page of sentences starting at [anchor]: as many as fit whole in
  /// [maxHeight]. The first is always included even when it is taller than the
  /// page on its own - it gets scaled down rather than clipped.
  List<TranscriptLine> _fit(String key, double anchor, double maxWidth,
      double maxHeight, TextStyle style) {
    final candidates = LyricsService.instance.linesAround(anchor, after: 15);
    final out = <TranscriptLine>[];
    var used = 0.0;
    for (final l in candidates) {
      final h = _measure(l.text.trim(), style, maxWidth) + _linePad;
      if (out.isNotEmpty && used + h > maxHeight) break;
      out.add(l);
      used += h;
    }
    return out;
  }

  /// Fills downwards, turning a page only when the spoken sentence runs off
  /// the bottom of the current one.
  Widget _page(
      LyricsService svc, double maxWidth, double maxHeight, double size) {
    final key = svc.activeKey;
    final current = svc.current;
    final style = _base(size);
    if (key == null || current == null) {
      return _spoken(svc, current?.text.trim() ?? '', size, maxLines: 4);
    }
    var anchor = _pageStart;
    // A seek backwards, or a page we no longer have lines for, starts over at
    // whatever is being spoken now.
    if (anchor == null || current.start < anchor) anchor = current.start;
    var page = _fit(key, anchor, maxWidth, maxHeight, style);
    // The narration walked off the bottom of this page: turn to a new one
    // starting at the sentence being spoken.
    if (page.isEmpty || !page.any((l) => l.start == current.start)) {
      anchor = current.start;
      page = _fit(key, anchor, maxWidth, maxHeight, style);
    }
    _pageStart = anchor;
    if (page.isEmpty) {
      return current.approx
          ? _quiet(current.text.trim(), size)
          : _spoken(svc, current.text.trim(), size, maxLines: 4);
    }
    final tall = page.length == 1 &&
        _measure(page.first.text.trim(), style, maxWidth) > maxHeight;
    final column = Column(
      key: ValueKey('p$anchor'),
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final l in page)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: _linePad / 2),
            // Previews stay in the quiet style even while being "spoken" -
            // the dimming is what says their timing is estimated.
            child: l.start == current.start && !l.approx
                ? _spoken(svc, l.text.trim(), size)
                : _quiet(l.text.trim(), size),
          ),
      ],
    );
    // One sentence longer than the whole page: shrink it rather than hide
    // half of it.
    return tall ? FittedBox(fit: BoxFit.scaleDown, child: column) : column;
  }

  /// Fades between pages, not between sentences - inside a page the spoken
  /// line just moves down, which shouldn't animate the whole block.
  Widget _switcher(Widget child) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, anim) => FadeTransition(
          opacity: anim,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.25),
              end: Offset.zero,
            ).animate(anim),
            child: child,
          ),
        ),
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: LyricsService.instance,
      builder: (context, _) {
        final svc = LyricsService.instance;
        if (!svc.isOn || svc.readerOwns) return const SizedBox.shrink();
        if (widget.forKey != null && svc.activeKey != widget.forKey) {
          return const SizedBox.shrink();
        }
        _scaler = MediaQuery.textScalerOf(context);
        final line = svc.current?.text.trim() ?? '';
        // The initial runway build shows its progress even when the playhead
        // is inside saved coverage - lines are held back until the gate opens.
        final showBuffer =
            line.isEmpty && (svc.findingWords || svc.buffering || svc.gateProgress != null);
        if (line.isEmpty && !showBuffer) return const SizedBox.shrink();
        final size = widget.compact ? svc.fontSize * 0.8 : svc.fontSize;
        final padH = widget.compact ? 14.0 : 18.0;

        return Positioned.fill(
          child: IgnorePointer(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: padH, vertical: widget.compact ? 10 : 14),
              child: LayoutBuilder(
                builder: (context, box) => Align(
                  alignment: Alignment.topCenter,
                  child: _switcher(showBuffer
                      ? TranscriptWaiting(key: const ValueKey('_buffering'), ink: _ink)
                      : _page(svc, box.maxWidth, box.maxHeight.isFinite ? box.maxHeight : 260, size)),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Waiting on the transcript. Says what it is waiting for rather than
/// spinning forever: how far the initial runway has got, or - when this
/// device simply cannot transcribe as fast as you are listening - that it
/// cannot.
class TranscriptWaiting extends StatelessWidget {
  final Color ink;
  const TranscriptWaiting({super.key, required this.ink});

  @override
  Widget build(BuildContext context) {
    final svc = LyricsService.instance;
    final l = AppLocalizations.of(context)!;
    final quietInk = ink.withValues(alpha: 0.6);
    final quiet = TextStyle(color: quietInk, fontSize: 13);
    final progress = svc.gateProgress;
    final rows = <Widget>[];
    if (progress != null) {
      final percent = '${(progress * 100).round()}%';
      rows.add(Text(l.lyricsBuildingLead(percent),
          textAlign: TextAlign.center, style: quiet));
      rows.add(const SizedBox(height: 8));
      rows.add(SizedBox(
        width: 180,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 4,
            backgroundColor: ink.withValues(alpha: 0.15),
            valueColor: AlwaysStoppedAnimation(ink.withValues(alpha: 0.6)),
          ),
        ),
      ));
    } else if (svc.cannotKeepUp) {
      final speed = AudioPlayerService().speed;
      rows.add(Text(
          l.lyricsCantKeepUp('${speed.toStringAsFixed(speed % 1 == 0 ? 0 : 2)}x'),
          textAlign: TextAlign.center,
          style: quiet));
    } else {
      rows.add(Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 12,
            height: 12,
            child: AdaptiveSpinner(strokeWidth: 1.5, color: quietInk),
          ),
          const SizedBox(width: 8),
          Flexible(child: Text(svc.findingWords ? l.lyricsFindingWords : l.lyricsListeningAhead, style: quiet)),
        ],
      ));
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: rows,
    );
  }
}

/// A line of words as plain text runs - so it lays out exactly like the
/// quiet lines around it - with the color roll painted over the top: a
/// second copy of the line, transparent except for the current word, masked
/// to reveal left to right across that word's measured box.
class RollingLine extends StatefulWidget {
  const RollingLine({
    super.key,
    required this.words,
    required this.index,
    required this.accent,
    required this.rest,
    required this.style,
    this.maxLines,
    this.textAlign = TextAlign.center,
  });

  final TextAlign textAlign;
  final List<String> words;
  final int index;
  final Color accent;
  final Color rest;
  final TextStyle style;
  final int? maxLines;

  @override
  State<RollingLine> createState() => _RollingLineState();
}

class _RollingLineState extends State<RollingLine>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  )..forward();

  @override
  void didUpdateWidget(RollingLine old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index) _c.forward(from: 0);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  String _piece(int i) =>
      i == widget.words.length - 1 ? widget.words[i] : '${widget.words[i]} ';

  @override
  Widget build(BuildContext context) {
    final overflow =
        widget.maxLines == null ? TextOverflow.clip : TextOverflow.ellipsis;
    final under = Text.rich(
      TextSpan(children: [
        for (var i = 0; i < widget.words.length; i++)
          TextSpan(
            text: _piece(i),
            style: TextStyle(color: i < widget.index ? widget.accent : widget.rest),
          ),
      ]),
      textAlign: widget.textAlign,
      maxLines: widget.maxLines,
      overflow: overflow,
      style: widget.style,
    );
    final over = Text.rich(
      TextSpan(children: [
        for (var i = 0; i < widget.words.length; i++)
          TextSpan(
            text: _piece(i),
            style: TextStyle(
                color: i == widget.index ? widget.accent : Colors.transparent),
          ),
      ]),
      textAlign: widget.textAlign,
      maxLines: widget.maxLines,
      overflow: overflow,
      style: widget.style.copyWith(shadows: const []),
    );
    return LayoutBuilder(builder: (context, constraints) {
      // Where the current word sits, measured the same way the text lays out.
      var start = 0;
      for (var i = 0; i < widget.index; i++) {
        start += widget.words[i].length + 1;
      }
      final end = start + widget.words[widget.index].length;
      final tp = TextPainter(
        text: TextSpan(text: widget.words.join(' '), style: DefaultTextStyle.of(context).style.merge(widget.style)),
        textAlign: widget.textAlign,
        textDirection: TextDirection.ltr,
        maxLines: widget.maxLines,
        ellipsis: widget.maxLines == null ? null : '…',
        textScaler: MediaQuery.textScalerOf(context),
      )..layout(maxWidth: constraints.maxWidth);
      final boxes = tp.getBoxesForSelection(
          TextSelection(baseOffset: start, extentOffset: end));
      final box = boxes.isEmpty ? null : boxes.first;
      final width = tp.width <= 0 ? 1.0 : tp.width;
      return AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = Curves.easeOut.transform(_c.value);
          final left = box == null ? 0.0 : (box.left / width).clamp(0.0, 1.0);
          final right = box == null ? 1.0 : (box.right / width).clamp(0.0, 1.0);
          final reveal = box == null ? 1.0 : left + t * (right - left);
          return Stack(children: [
            under,
            ShaderMask(
              blendMode: BlendMode.dstIn,
              shaderCallback: (rect) => LinearGradient(
                colors: const [Colors.white, Colors.white, Colors.transparent, Colors.transparent],
                stops: [0, reveal, reveal, 1],
              ).createShader(rect),
              child: over,
            ),
          ]);
        },
      );
    });
  }
}
