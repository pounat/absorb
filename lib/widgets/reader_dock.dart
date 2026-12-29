import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../services/player_settings.dart';
import '../utils/desktop_workspace.dart';
import '../utils/phone_sideways.dart';
import '../utils/reader_frame_stub.dart' if (dart.library.js_interop) '../utils/reader_frame_web.dart';
import '../utils/haptics.dart';
import 'tints.dart';
import 'reduce_motion.dart';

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
      Haptics.light();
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
    final time = still ? Duration.zero : paced(const Duration(milliseconds: 280));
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
              duration: still ? Duration.zero : paced(const Duration(milliseconds: 200)),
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
      duration: still ? Duration.zero : paced(const Duration(milliseconds: 420)),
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

  /// The point it grows out of.
  final Alignment alignment;

  const ReaderPopIn({super.key, required this.child, this.alignment = Alignment.center});

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
        duration: PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : paced(const Duration(milliseconds: 220)),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (w, animation) => FadeTransition(
          opacity: animation,
          child: ScaleTransition(
              scale: Tween(begin: 0.85, end: 1.0).animate(animation), alignment: alignment, child: w),
        ),
        child: child,
      );
}

/// A bar along the top or bottom edge of a reader that has no panels of its
/// own: it comes and goes with the controls and fades into the page. E-ink
/// gets a solid bar closed off by a line, there and gone at once.
class ReaderEdgeBar extends StatelessWidget {
  final bool top;
  final bool shown;

  /// The bar at the edge of the screen, and what is drawn on it.
  final Color bg;
  final Color fg;
  final EdgeInsetsGeometry padding;
  final Widget child;

  const ReaderEdgeBar({
    super.key,
    required this.top,
    required this.shown,
    required this.bg,
    required this.fg,
    required this.padding,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final eink = PlayerSettings.einkMode;
    final line = BorderSide(color: fg.withValues(alpha: 0.8));
    return AnimatedOpacity(
      opacity: shown ? 1 : 0,
      duration: eink || MediaQuery.disableAnimationsOf(context) ? Duration.zero : paced(const Duration(milliseconds: 200)),
      child: IgnorePointer(
        ignoring: !shown,
        child: DecoratedBox(
          decoration: eink
              ? BoxDecoration(
                  color: bg.withValues(alpha: 1),
                  border: top ? Border(bottom: line) : Border(top: line),
                )
              : BoxDecoration(
                  gradient: LinearGradient(
                    begin: top ? Alignment.topCenter : Alignment.bottomCenter,
                    end: top ? Alignment.bottomCenter : Alignment.topCenter,
                    colors: [bg, bg.withValues(alpha: 0)],
                  ),
                ),
          child: SafeArea(top: top, bottom: !top, child: Padding(padding: padding, child: child)),
        ),
      ),
    );
  }
}

/// The top of a reader with no narration, in the same panel as the EPUB
/// reader's: the book, the buttons that belong up there, and how far in.
/// It comes and goes with the controls.
class ReaderTopBar extends StatelessWidget {
  final bool shown;
  final Color bg;
  final Color fg;
  final Color accent;
  final String title;
  final VoidCallback onClose;

  /// Built with [ReaderTopBar.button].
  final List<Widget> actions;
  final double progress;

  /// Under the line: where you are, the part you are in, and the percent.
  final String? place;
  final String? section;
  final String? percent;

  const ReaderTopBar({
    super.key,
    required this.shown,
    required this.bg,
    required this.fg,
    required this.accent,
    required this.title,
    required this.onClose,
    required this.progress,
    this.actions = const [],
    this.place,
    this.section,
    this.percent,
  });

  static Widget button({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
    required Color color,
  }) =>
      SizedBox(
        width: 40,
        height: 36,
        child: IconButton(
          padding: EdgeInsets.zero,
          iconSize: 22,
          tooltip: tooltip,
          icon: Icon(icon, color: color),
          onPressed: onPressed,
        ),
      );

  Widget _details({required bool end}) {
    final style = TextStyle(color: fg.withValues(alpha: 0.87), fontSize: 14, fontWeight: FontWeight.w500);
    final middle = Padding(
      padding: EdgeInsets.symmetric(horizontal: end ? 14 : 8),
      child: Text(section ?? '', textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: style),
    );
    return Row(mainAxisAlignment: MainAxisAlignment.end, children: [
      if (place != null) Text(place!, style: style),
      end ? Flexible(child: middle) : Expanded(child: middle),
      if (percent != null) Text(percent!, style: style),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    // A wide window keeps the page in view around the panel.
    final wide = isDesktopWorkspace(context);
    final eink = PlayerSettings.einkMode;
    // Turned sideways the place in the book goes up beside the title.
    final oneLine = PhoneSideways.of(context);
    final content = Padding(
      padding: EdgeInsets.fromLTRB(8, oneLine ? 2 : 4, 8, oneLine ? 6 : 8),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Row(children: [
          button(
            icon: Icons.arrow_back_rounded,
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: onClose,
            color: fg,
          ),
          if (oneLine) const SizedBox(width: 6),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: oneLine ? TextAlign.start : TextAlign.center,
              style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 16),
            ),
          ),
          if (oneLine) Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: _details(end: true))),
          ...actions,
          // Keeps the title in the middle.
          if (!oneLine && actions.isEmpty) const SizedBox(width: 40),
        ]),
        SizedBox(height: oneLine ? 4 : 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                minHeight: 3,
                backgroundColor: fg.withValues(alpha: 0.1),
                valueColor: AlwaysStoppedAnimation(accent),
              ),
            ),
            if (!oneLine) ...[const SizedBox(height: 4), _details(end: false)],
          ]),
        ),
      ]),
    );
    return AnimatedOpacity(
      opacity: shown ? 1 : 0,
      duration: eink || MediaQuery.disableAnimationsOf(context) ? Duration.zero : paced(const Duration(milliseconds: 200)),
      child: IgnorePointer(
        ignoring: !shown,
        child: ExcludeFocus(
          excluding: !shown,
          child: ExcludeSemantics(
            excluding: !shown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  color: wide ? null : bg,
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 6, 12, 2),
                      child: Center(
                        heightFactor: 1,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: oneLine ? ReaderControls.sidewaysWidth : 720),
                          child: ReaderPanel(
                            bg: bg,
                            fg: fg,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                              child: content,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (!eink && !wide)
                  IgnorePointer(
                    child: Container(
                      height: 14,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [bg, bg.withValues(alpha: 0)],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The bottom panel of a reader with no narration: away while reading, and
/// every control at once on a tap in the middle of the page. A drag down
/// puts it away too.
class ReaderControls extends StatelessWidget {
  final bool shown;
  final Color bg;
  final Color fg;
  final VoidCallback onHide;

  /// A row above the tools, such as a page slider.
  final Widget? top;

  /// Built with [ReaderPanelTool].
  final List<Widget> tools;

  const ReaderControls({
    super.key,
    required this.shown,
    required this.bg,
    required this.fg,
    required this.onHide,
    this.top,
    this.tools = const [],
  });

  static const sidewaysWidth = 860.0;

  /// Whether there is anything to show.
  bool get hasControls => top != null || tools.isNotEmpty;

  Widget _controls(BuildContext context, bool sideways) {
    final top = this.top;
    if (sideways && top != null) {
      // Turned sideways a phone has width to spare and no height.
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Row(children: [
          Expanded(child: top),
          for (final t in tools) SizedBox(width: 76, child: t),
        ]),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ?top,
        if (tools.isNotEmpty)
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (final t in tools) Expanded(child: t),
          ]),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sideways = PhoneSideways.of(context);
    final eink = PlayerSettings.einkMode;
    final open = shown && hasControls;
    // Solid behind the panel on a phone, so the page does not show around
    // it. A wide window has room to keep the page in view.
    final backed = open && !isDesktopWorkspace(context);
    return Stack(children: [
      Positioned.fill(
        child: IgnorePointer(
          child: AnimatedOpacity(
            opacity: backed ? 1 : 0,
            duration: eink || MediaQuery.disableAnimationsOf(context) ? Duration.zero : paced(const Duration(milliseconds: 200)),
            child: DecoratedBox(
              decoration: eink
                  ? BoxDecoration(color: bg)
                  : BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [bg, bg, bg.withValues(alpha: 0)],
                        stops: const [0, 0.88, 1],
                      ),
                    ),
            ),
          ),
        ),
      ),
      Padding(
        padding: EdgeInsets.only(top: open ? (sideways ? 12 : 20) : 0),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.only(bottom: ReaderDock.gap),
            child: ReaderDock(
              mode: open ? ReaderDockMode.full : ReaderDockMode.hidden,
              bg: bg,
              fg: fg,
              wave: (_) => const SizedBox.shrink(),
              pill: (_, _) => const SizedBox.shrink(),
              full: (context) => _controls(context, sideways),
              fullWidth: sideways ? sidewaysWidth : 520,
              onWaveTap: () {},
              onResize: (up) {
                if (!up) onHide();
              },
              onSkip: (_) {},
            ),
          ),
        ),
      ),
    ]);
  }
}

/// One of a reader's tools in its bottom panel: the icon in a rounded box
/// with its name under it, tinted while it is on.
class ReaderPanelTool extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color fg;
  final Color accent;
  final bool on;

  const ReaderPanelTool({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    required this.fg,
    required this.accent,
    this.on = false,
  });

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: on,
        label: label,
        excludeSemantics: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                width: 52,
                height: 32,
                decoration: BoxDecoration(
                  color: on ? accent.withValues(alpha: Tints.strong) : null,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, size: 22, color: on ? accent : fg),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.2),
                style: TextStyle(
                  fontSize: 11.5,
                  color: on ? fg : fg.withValues(alpha: 0.62),
                  fontWeight: on ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ]),
          ),
        ),
      );
}

/// Esc closes the reader from anywhere in it that does not use the key
/// itself.
class ReaderEscapeCloses extends StatelessWidget {
  final Widget child;

  const ReaderEscapeCloses({super.key, required this.child});

  @override
  Widget build(BuildContext context) => Focus(
        autofocus: true,
        onKeyEvent: (_, event) {
          if (event is! KeyDownEvent || event.logicalKey != LogicalKeyboardKey.escape) {
            return KeyEventResult.ignored;
          }
          unawaited(Navigator.maybePop(context));
          return KeyEventResult.handled;
        },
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
