import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../services/player_settings.dart';
import '../utils/reader_frame_stub.dart' if (dart.library.js_interop) '../utils/reader_frame_web.dart';

/// A panel floating over the book, in the page's own colors a step off the
/// page, like the app's floating tabs. E-ink gets a plain outlined box.
class ReaderPanel extends StatelessWidget {
  final Color bg;
  final Color fg;
  final Widget child;

  const ReaderPanel({super.key, required this.bg, required this.fg, required this.child});

  static const radius = 28.0;

  static Color fill(Color bg, Color fg) =>
      PlayerSettings.einkMode ? bg : Color.alphaBlend(fg.withValues(alpha: 0.085), bg);

  @override
  Widget build(BuildContext context) {
    final eink = PlayerSettings.einkMode;
    return ClickShield(
      child: Material(
        color: fill(bg, fg),
        elevation: eink ? 0 : 6,
        shadowColor: Colors.black,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: fg.withValues(alpha: eink ? 0.8 : 0.12)),
        ),
        child: child,
      ),
    );
  }
}

/// What the reader's bottom panel is showing: nothing, the wave in the
/// corner, the small player while reading along, or every control.
enum ReaderDockMode { hidden, wave, pill, full }

/// The reader's bottom panel. One panel that grows and shrinks between its
/// sizes, by a drag or by the buttons on it.
class ReaderDock extends StatefulWidget {
  final ReaderDockMode mode;
  final Color bg;
  final Color fg;
  final WidgetBuilder wave;

  /// The pill is as wide as it needs to be, up to the width handed to it.
  final Widget Function(BuildContext context, double maxWidth) pill;
  final WidgetBuilder full;

  /// Sits just above the panel.
  final Widget? above;

  final double waveWidth;

  /// The widest the panel gets with every control on it.
  final double fullWidth;

  /// The wave was tapped.
  final VoidCallback onWaveTap;

  /// Dragged up (true) or down, to the next size.
  final ValueChanged<bool> onResize;

  /// The pill was swiped right (true) or left.
  final ValueChanged<bool> onSkip;

  const ReaderDock({
    super.key,
    required this.mode,
    required this.bg,
    required this.fg,
    required this.wave,
    required this.pill,
    required this.full,
    required this.onWaveTap,
    required this.onResize,
    required this.onSkip,
    this.above,
    this.waveWidth = 48,
    this.fullWidth = 520,
  });

  static const pillHeight = 56.0;
  static const gap = 8.0;

  /// What the page gives up at the bottom so the pill never covers text.
  static const pillRoom = pillHeight + gap * 2;

  @override
  State<ReaderDock> createState() => _ReaderDockState();
}

class _ReaderDockState extends State<ReaderDock> {
  // Going away, the panel fades as what it was instead of changing first.
  late ReaderDockMode _shown =
      widget.mode == ReaderDockMode.hidden ? ReaderDockMode.full : widget.mode;
  Offset _drag = Offset.zero;
  bool _dragging = false;

  @override
  void didUpdateWidget(ReaderDock old) {
    super.didUpdateWidget(old);
    if (widget.mode != ReaderDockMode.hidden) _shown = widget.mode;
  }

  void _dragBy(Offset delta) => setState(() {
        _dragging = true;
        _drag += delta;
      });

  void _dragDone(DragEndDetails d, {required bool sideways}) {
    final moved = sideways ? _drag.dx : _drag.dy;
    final speed = d.primaryVelocity ?? 0;
    setState(() {
      _dragging = false;
      _drag = Offset.zero;
    });
    // A flick back the other way takes the drag back.
    if (moved.abs() < 28 || (speed.abs() > 200 && speed.sign != moved.sign)) return;
    if (sideways) {
      HapticFeedback.lightImpact();
      widget.onSkip(moved > 0);
    } else {
      widget.onResize(moved < 0);
    }
  }

  void _dragCancel() => setState(() {
        _dragging = false;
        _drag = Offset.zero;
      });

  @override
  Widget build(BuildContext context) {
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
    final time = still ? Duration.zero : const Duration(milliseconds: 280);
    final hidden = widget.mode == ReaderDockMode.hidden;
    final sideways = _shown == ReaderDockMode.pill;
    // The panel gives a little under the finger without going along with it.
    final lean = still ? Offset.zero : Offset(_drag.dx.clamp(-60, 60) * 0.35, _drag.dy.clamp(-60, 60) * 0.35);
    return LayoutBuilder(builder: (context, box) {
      final width = switch (_shown) {
        ReaderDockMode.wave => widget.waveWidth,
        ReaderDockMode.pill => null,
        _ => (box.maxWidth - 24).clamp(0.0, widget.fullWidth),
      };
      Widget content = switch (_shown) {
        ReaderDockMode.wave => InkWell(
            onTap: widget.onWaveTap,
            onLongPress: () => widget.onResize(true),
            child: SizedBox(height: 48, child: Center(child: widget.wave(context))),
          ),
        ReaderDockMode.pill => SizedBox(
            height: ReaderDock.pillHeight,
            child: widget.pill(context, (box.maxWidth - 32).clamp(0.0, 340.0)),
          ),
        _ => widget.full(context),
      };
      content = AnimatedSwitcher(
        duration: time,
        // The size change is the animation; only what comes in fades.
        layoutBuilder: (current, _) => current ?? const SizedBox.shrink(),
        child: SizedBox(key: ValueKey(_shown), width: width, child: content),
      );
      return IgnorePointer(
        ignoring: hidden,
        child: ExcludeFocus(
          excluding: hidden,
          child: ExcludeSemantics(
            excluding: hidden,
            child: AnimatedOpacity(
              opacity: hidden ? 0 : 1,
              duration: still ? Duration.zero : const Duration(milliseconds: 200),
              child: AnimatedAlign(
                duration: time,
                curve: Curves.easeOutCubic,
                heightFactor: 1,
                alignment: _shown == ReaderDockMode.wave ? Alignment.bottomRight : Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    ?widget.above,
                    GestureDetector(
                      onVerticalDragUpdate: (d) => _dragBy(Offset(0, d.delta.dy)),
                      onVerticalDragEnd: (d) => _dragDone(d, sideways: false),
                      onVerticalDragCancel: _dragCancel,
                      onHorizontalDragUpdate: sideways ? (d) => _dragBy(Offset(d.delta.dx, 0)) : null,
                      onHorizontalDragEnd: sideways ? (d) => _dragDone(d, sideways: true) : null,
                      onHorizontalDragCancel: sideways ? _dragCancel : null,
                      child: AnimatedContainer(
                        duration: _dragging ? Duration.zero : time,
                        curve: Curves.easeOutCubic,
                        transform: Matrix4.translationValues(lean.dx, lean.dy, 0),
                        child: ReaderPanel(
                          bg: widget.bg,
                          fg: widget.fg,
                          // A zero-length resize trips over itself in layout.
                          child: still
                              ? content
                              : AnimatedSize(
                                  duration: time,
                                  curve: Curves.easeOutCubic,
                                  alignment: Alignment.bottomCenter,
                                  child: content,
                                ),
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}

/// The small player. Paged away from the narration it widens, and the way
/// back opens out of its left side while the other buttons fold away. Play
/// slides along and works the whole time.
class ReaderPill extends StatelessWidget {
  final double maxWidth;
  final bool away;
  final Widget play;

  /// The buttons on each side of play, and the room they take.
  final Widget left;
  final double leftWidth;
  final Widget right;
  final double rightWidth;

  /// Takes the place of [left] while [away].
  final Widget wayBack;

  /// A thin line along the bottom edge.
  final Widget? progress;

  const ReaderPill({
    super.key,
    required this.maxWidth,
    required this.away,
    required this.play,
    required this.left,
    required this.leftWidth,
    required this.right,
    required this.rightWidth,
    required this.wayBack,
    this.progress,
  });

  static const playWidth = 48.0;
  static const _edge = 8.0;

  Widget _side(Widget child, double width, double shown, Alignment alignment, {required bool live}) => IgnorePointer(
        ignoring: !live,
        child: ExcludeFocus(
          excluding: !live,
          child: ExcludeSemantics(
            excluding: !live,
            child: Opacity(
              opacity: shown.clamp(0.0, 1.0),
              // Laid out at its full size and uncovered, so nothing in it
              // squeezes or wraps on the way.
              child: OverflowBox(alignment: alignment, minWidth: width, maxWidth: width, child: child),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
    final backWidth = maxWidth - playWidth - _edge * 2 - 4;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: away ? 1 : 0),
      duration: still ? Duration.zero : const Duration(milliseconds: 420),
      curve: Curves.easeInOutCubic,
      builder: (context, t, _) {
        // The old buttons are out of the way before the new one shows.
        final restShown = 1 - t * 4;
        return SizedBox(
          width: _edge * 2 + playWidth + leftWidth + (backWidth + 4 - leftWidth) * t + rightWidth * (1 - t),
          child: Stack(children: [
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: _edge),
                child: Row(children: [
                  Expanded(
                    child: Stack(fit: StackFit.expand, children: [
                      if (t < 1) ClipRect(child: _side(left, leftWidth, restShown, Alignment.centerLeft, live: !away)),
                      if (t > 0)
                        Padding(
                          padding: EdgeInsets.only(right: 4 * t),
                          child: Center(
                            child: SizedBox(
                              height: 40,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: _side(wayBack, backWidth, (t - 0.2) * 2.5, Alignment.centerLeft, live: away),
                              ),
                            ),
                          ),
                        ),
                    ]),
                  ),
                  SizedBox(width: playWidth, child: play),
                  SizedBox(
                    width: rightWidth * (1 - t),
                    child: t < 1
                        ? ClipRect(child: _side(right, rightWidth, restShown, Alignment.centerRight, live: !away))
                        : null,
                  ),
                ]),
              ),
            ),
            if (progress != null && t < 1)
              Positioned(
                left: 28,
                right: 28,
                bottom: 0,
                child: Opacity(opacity: restShown.clamp(0.0, 1.0), child: progress),
              ),
          ]),
        );
      },
    );
  }
}

/// Shown over the small player the first time it comes up: what swipes on it
/// do. Gone for good after a skip, a tap on it, or once it had its time.
class ReaderSwipeHint extends StatefulWidget {
  /// The small player is up with nothing else going on.
  final bool wanted;

  /// Goes up with every skip.
  final int skips;
  final Color bg;
  final Color fg;

  const ReaderSwipeHint({super.key, required this.wanted, required this.skips, required this.bg, required this.fg});

  static const seenKey = 'ereader_pill_hint_seen';

  @override
  State<ReaderSwipeHint> createState() => _ReaderSwipeHintState();
}

class _ReaderSwipeHintState extends State<ReaderSwipeHint> with TickerProviderStateMixin {
  late final AnimationController _open =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 320));
  late final CurvedAnimation _shown =
      CurvedAnimation(parent: _open, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);
  late final AnimationController _sway =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 2400));
  bool _seen = true;
  Timer? _wait;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    _seen = prefs.getBool(ReaderSwipeHint.seenKey) ?? false;
    _sync();
  }

  @override
  void didUpdateWidget(ReaderSwipeHint old) {
    super.didUpdateWidget(old);
    if (widget.skips != old.skips && !_seen && !_open.isDismissed) {
      _done();
    } else if (widget.wanted != old.wanted) {
      _sync();
    }
  }

  @override
  void dispose() {
    _wait?.cancel();
    _shown.dispose();
    _open.dispose();
    _sway.dispose();
    super.dispose();
  }

  bool get _still => PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);

  void _sync() {
    if (_seen) return;
    _wait?.cancel();
    // Put away before its time was up, it comes back with the player.
    if (!widget.wanted) return _close();
    _wait = Timer(const Duration(milliseconds: 700), () {
      if (_still) {
        _open.value = 1;
      } else {
        _open.forward();
        _sway.forward(from: 0);
      }
      _wait = Timer(const Duration(seconds: 8), _done);
    });
  }

  void _close() => _still ? _open.value = 0 : _open.reverse();

  void _done() {
    _wait?.cancel();
    _seen = true;
    _close();
    unawaited(SharedPreferences.getInstance().then((p) => p.setBool(ReaderSwipeHint.seenKey, true)));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _open,
      builder: (context, child) => _open.isDismissed ? const SizedBox.shrink() : child!,
      child: FadeTransition(
        opacity: _shown,
        // Grows up out of the player under it.
        child: ScaleTransition(
          scale: Tween(begin: 0.7, end: 1.0).animate(_shown),
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 300),
              child: ReaderPanel(
                bg: widget.bg,
                fg: widget.fg,
                child: InkWell(
                  onTap: _done,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 12, 20, 12),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      AnimatedBuilder(
                        animation: _sway,
                        builder: (context, child) => Transform.translate(
                            offset: Offset(math.sin(_sway.value * math.pi * 6) * 7, 0), child: child),
                        child: Icon(Icons.swipe_rounded, size: 24, color: widget.fg.withValues(alpha: 0.8)),
                      ),
                      const SizedBox(width: 16),
                      Flexible(
                        child: Text(AppLocalizations.of(context)!.readerSwipeToSkip,
                            style: TextStyle(fontSize: 14, height: 1.3, color: widget.fg)),
                      ),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Fades and grows [child] in where it stands, and back out when it is null.
class ReaderPopIn extends StatelessWidget {
  final Widget? child;

  const ReaderPopIn({super.key, required this.child});

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
        duration: PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (w, animation) => FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: Tween(begin: 0.85, end: 1.0).animate(animation), child: w),
        ),
        child: child,
      );
}

/// The text size while it is being pinched or stepped, shown on the page.
class ReaderTextSizeBadge extends StatelessWidget {
  final int size;
  final Color bg;
  final Color fg;

  const ReaderTextSizeBadge({super.key, required this.size, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) => ReaderPanel(
        bg: bg,
        fg: fg,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            SizedBox(
              height: 44,
              child: Center(
                child: Text('Aa',
                    textScaler: TextScaler.noScaling,
                    style: TextStyle(fontSize: size.toDouble(), color: fg, height: 1.1)),
              ),
            ),
            const SizedBox(width: 14),
            Text('$size',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: fg)),
          ]),
        ),
      );
}

/// The text size a pinch asks for: the size it began at, grown or shrunk as
/// far as the fingers have spread.
int pinchedTextSize(int from, double startSpread, double spread) =>
    (from * spread / startSpread).round().clamp(10, 32);

/// [color] as it can be read on [page]: one too close to the page (yellow on
/// white or sepia) is taken darker, or lighter on a dark page.
Color readableOnPage(Color color, Color page) {
  double contrast(Color c) {
    final a = c.computeLuminance(), b = page.computeLuminance();
    return a > b ? (a + 0.05) / (b + 0.05) : (b + 0.05) / (a + 0.05);
  }

  var out = color;
  final darker = page.computeLuminance() > 0.4;
  for (var i = 0; i < 30 && contrast(out) < 3; i++) {
    final hsl = HSLColor.fromColor(out);
    out = hsl.withLightness((hsl.lightness + (darker ? -0.02 : 0.02)).clamp(0.0, 1.0)).toColor();
  }
  return out;
}
