import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../services/audio_player_service.dart';
import '../services/chromecast_service.dart';
import '../services/home_widget_service.dart';
import '../services/jump_undo.dart';
import '../utils/haptics.dart';
import 'card_buttons.dart';
import 'expressive.dart';
import 'reduce_motion.dart';

/// A previous or next chapter button for the end of the chapter bar: as tall
/// as the bar, round on the outside and tight on the side facing it, so the
/// three read as one group.
class CardChapterStepButton extends StatelessWidget {
  final bool next;
  final VoidCallback? onTap;

  /// The same button at the end of the bar for something other than a
  /// chapter step: its own icon and what a screen reader calls it.
  final IconData? icon;
  final String? label;

  const CardChapterStepButton({super.key, required this.next, required this.onTap, this.icon, this.label});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return LayoutBuilder(builder: (context, constraints) {
      final height = constraints.maxHeight.isFinite ? constraints.maxHeight : 30.0;
      final outer = Radius.circular(height / 2);
      const inner = Radius.circular(7);
      return Semantics(
        button: true,
        label: label ??
            (next
                ? AppLocalizations.of(context)!.nextChapterTooltip
                : AppLocalizations.of(context)!.previousChapterTooltip),
        child: Pressable(
          onTap: onTap,
          child: Container(
            width: height * 1.5,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: CardTones.fillOf(context) ?? cs.onSurface.withValues(alpha: 0.08),
              borderRadius: BorderRadiusDirectional.horizontal(
                start: next ? inner : outer,
                end: next ? outer : inner,
              ).resolve(Directionality.of(context)),
            ),
            child: Icon(
              icon ?? (next ? Icons.skip_next_rounded : Icons.skip_previous_rounded),
              size: height * 0.74,
              color: onTap != null ? cs.onSurfaceVariant : cs.onSurface.withValues(alpha: 0.24),
            ),
          ),
        ),
      );
    });
  }
}

// ─── PLAYBACK CONTROLS (card version) ───────────────────────

class CardPlaybackControls extends StatefulWidget {
  final AudioPlayerService player;
  final Color accent;
  final bool isActive;
  final bool isStarting;
  final VoidCallback onStart;
  final String? itemId;
  final bool showPlayButton;
  /// How much of the play button is there, 0 to 1, as it squeezes in between
  /// the skips or back out from them.
  final double playShown;
  final double playButtonSize;
  final String? libraryId;
  final FocusNode? playFocusNode;
  /// 0 as the card, rising to 1 as it grows into the full player, where the
  /// buttons get bigger to use the wider row.
  final double grow;
  /// Off when the chapter buttons sit at the ends of the chapter bar instead.
  final bool showChapterButtons;
  const CardPlaybackControls({super.key, required this.player, required this.accent, required this.isActive, required this.isStarting, required this.onStart, this.itemId, this.showPlayButton = false, this.playShown = 1, this.playButtonSize = 65, this.libraryId, this.playFocusNode, this.grow = 0, this.showChapterButtons = true});
  @override State<CardPlaybackControls> createState() => _CardPlaybackControlsState();
}

class _CardPlaybackControlsState extends State<CardPlaybackControls> {
  int _backSkip = 10;
  int _forwardSkip = 30;
  bool _longSkip = false;
  int _longBackSkip = 60;
  int _longForwardSkip = 60;
  bool _shapes = PlayerSettings.cardControlShapes;

  @override void initState() {
    super.initState();
    _loadSkipSettings();
    PlayerSettings.settingsChanged.addListener(_loadSkipSettings);
  }

  void _loadSkipSettings() {
    if (mounted && PlayerSettings.cardControlShapes != _shapes) {
      setState(() => _shapes = PlayerSettings.cardControlShapes);
    }
    PlayerSettings.getEffectiveBackSkip(libraryId: widget.libraryId).then((v) { if (mounted && v != _backSkip) setState(() => _backSkip = v); });
    PlayerSettings.getEffectiveForwardSkip(libraryId: widget.libraryId).then((v) { if (mounted && v != _forwardSkip) setState(() => _forwardSkip = v); });
    PlayerSettings.getLongSkipButtons().then((v) { if (mounted && v != _longSkip) setState(() => _longSkip = v); });
    PlayerSettings.getLongBackSkip().then((v) { if (mounted && v != _longBackSkip) setState(() => _longBackSkip = v); });
    PlayerSettings.getLongForwardSkip().then((v) { if (mounted && v != _longForwardSkip) setState(() => _longForwardSkip = v); });
  }

  @override void didUpdateWidget(CardPlaybackControls old) {
    super.didUpdateWidget(old);
    if (old.libraryId != widget.libraryId) _loadSkipSettings();
  }

  @override void dispose() {
    PlayerSettings.settingsChanged.removeListener(_loadSkipSettings);
    super.dispose();
  }

  Widget _skipIcon(int seconds, bool isForward, {bool active = true, double size = 42}) {
    final cs = Theme.of(context).colorScheme;
    final ink = cs.onSurface.withValues(alpha: !active ? 0.24 : 0.7);
    final hasBuiltIn = [5, 10, 30].contains(seconds);
    if (hasBuiltIn) {
      IconData icon;
      if (isForward) { icon = seconds == 5 ? Icons.forward_5_rounded : seconds == 10 ? Icons.forward_10_rounded : Icons.forward_30_rounded; }
      else { icon = seconds == 5 ? Icons.replay_5_rounded : seconds == 10 ? Icons.replay_10_rounded : Icons.replay_30_rounded; }
      return Icon(icon, size: size, color: ink);
    }
    return Stack(alignment: Alignment.center, children: [
      Icon(isForward ? Icons.rotate_right_rounded : Icons.rotate_left_rounded, size: size, color: ink),
      Padding(padding: const EdgeInsets.only(top: 2), child: Text('$seconds', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: active ? cs.onSurface : cs.onSurface.withValues(alpha: 0.24)))),
    ]);
  }

  // With the play circle plus the long pair the row holds seven controls, so
  // everything steps down a notch to keep it airy. The six-control cover-play
  // row keeps the regular sizes.
  double get _crowded => _longSkip && widget.showPlayButton && widget.showChapterButtons ? widget.playShown : 0;

  /// [roomy], or [tight] with seven controls in the row.
  double _fit(double roomy, double tight) => roomy + (tight - roomy) * _crowded;

  // Without the chapter buttons at its ends the row is spread evenly, or the
  // skips would sit out at the card's edges.
  MainAxisAlignment get _spread =>
      widget.showChapterButtons ? MainAxisAlignment.spaceBetween : MainAxisAlignment.spaceEvenly;

  /// The optional bigger jump (GH #242): same rotate glyph as the custom
  /// short-skip fallback but smaller, with a minutes label so the two pairs
  /// read differently at a glance.
  Widget _longSkipIcon(int seconds, bool isForward, {bool active = true}) {
    final cs = Theme.of(context).colorScheme;
    final label = seconds % 60 == 0 ? '${seconds ~/ 60}m' : '$seconds';
    return Stack(alignment: Alignment.center, children: [
      Icon(isForward ? Icons.rotate_right_rounded : Icons.rotate_left_rounded, size: 34, color: active ? cs.onSurface.withValues(alpha: 0.55) : cs.onSurface.withValues(alpha: 0.24)),
      Padding(padding: const EdgeInsets.only(top: 2), child: Text(label, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: active ? cs.onSurface.withValues(alpha: 0.8) : cs.onSurface.withValues(alpha: 0.24)))),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final cast = ChromecastService();

    return ListenableBuilder(
      listenable: Listenable.merge([cast, widget.player, expressiveNotifier]),
      builder: (context, _) {
        // Check if we're casting this specific book
        final castItemId = widget.itemId ?? widget.player.currentItemId;
        final isCastingThis = cast.isCasting && cast.castingItemId == castItemId;

        return _grown(isCastingThis ? _buildCastControls(cast) : _buildLocalControls());
      },
    );
  }

  /// The row drawn bigger for the full player: up to a quarter larger, less
  /// when that would leave the buttons touching.
  Widget _grown(Widget row) {
    if (widget.grow <= 0) return row;
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      if (!width.isFinite) return row;
      final chBox = _fit(52.0, 46.0);
      final skBox = _fit(60.0, 54.0);
      final play = !widget.showPlayButton ? 0.0 : _fit(widget.playButtonSize, 56.0) * widget.playShown;
      final chapterButtons = widget.showChapterButtons ? 2 : 0;
      final buttons = chapterButtons * chBox + 2 * skBox + play + (_longSkip ? 96.0 : 0.0);
      final count = 2 + chapterButtons + (widget.showPlayButton ? 1 : 0) + (_longSkip ? 2 : 0);
      const leastGap = 16.0;
      final most = (width - leastGap * (count - 1)) / buttons;
      final scale = math.min(1 + 0.25 * widget.grow, most);
      if (scale <= 1.01) return row;
      return FittedBox(
        fit: BoxFit.fitWidth,
        child: SizedBox(width: width / scale, child: row),
      );
    });
  }

  Widget _playPauseButton(ColorScheme cs, {required bool playing, required bool loading, required VoidCallback? onTap}) {
    final shown = widget.playShown.clamp(0.0, 1.0);
    final button = _playPause(cs, playing: playing, loading: loading, onTap: onTap == null ? null : () {
      Haptics.light();
      onTap();
    });
    if (shown >= 1) return button;
    final s = _fit(widget.playButtonSize, 56.0);
    return SizedBox(
      width: s * shown,
      height: s * shown,
      child: FittedBox(child: Opacity(opacity: shown, child: button)),
    );
  }

  // The same soft cover color as the played part of the chapter bar, made
  // solid, with the icon in whichever of black or white reads on it. On the
  // Tonal card it is the cover's main color with its own ink.
  ({Color fill, Color onFill}) _playColors(ColorScheme cs) {
    final tonal = CardTones.tonalOf(context);
    final fill = tonal ? cs.primary : Color.alphaBlend(widget.accent.withValues(alpha: 0.38), cs.surface);
    final onFill = tonal
        ? cs.onPrimary
        : ThemeData.estimateBrightnessForColor(fill) == Brightness.dark
            ? Colors.white
            : Colors.black;
    return (fill: fill, onFill: onFill);
  }

  // The home screen widget draws its buttons in the playing card's colors.
  void _reportWidgetColors(ColorScheme cs) {
    final play = _playColors(cs);
    HomeWidgetService().reportControlColors(
      playFill: play.fill,
      playInk: play.onFill,
      skipFill: Color.alphaBlend(CardTones.fillOf(context) ?? cs.onSurface.withValues(alpha: 0.08), cs.surface),
      skipInk: cs.onSurface,
    );
  }

  Widget _playPause(ColorScheme cs, {required bool playing, required bool loading, required VoidCallback? onTap}) {
    final s = _fit(widget.playButtonSize, 56.0);
    final iconSize = s * 0.49;
    final spinnerSize = s * 0.4;
    final (:fill, :onFill) = _playColors(cs);
    if (expressiveNotifier.value) {
      return Pressable(focusCircle: true, 
        onTap: onTap,
        focusNode: widget.playFocusNode,
        child: ExpressivePlayShape(
          size: s,
          playing: playing,
          color: fill,
          child: PlayPauseGlyph(
            playing: playing,
            loading: loading,
            size: iconSize,
            color: onFill,
            loader: SizedBox(width: spinnerSize, height: spinnerSize, child: AdaptiveSpinner(strokeWidth: 2, color: onFill)),
          ),
        ),
      );
    }
    return Pressable(focusCircle: true, 
      onTap: onTap,
      focusNode: widget.playFocusNode,
      child: Container(
        width: s, height: s,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: fill,
        ),
        child: loading
            ? Center(child: SizedBox(width: spinnerSize, height: spinnerSize, child: AdaptiveSpinner(strokeWidth: 2, color: onFill)))
            : Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded, size: iconSize, color: onFill),
      ),
    );
  }

  /// The row, with the rest sliding over as the play button comes in between
  /// them: one more button changes every gap at once, which would be a jump.
  Widget _row(List<Widget> buttons) {
    return LayoutBuilder(builder: (context, constraints) {
      final shown = widget.showPlayButton ? widget.playShown.clamp(0.0, 1.0) : 1.0;
      final skip = _fit(60, 54), chapter = _fit(52, 46);
      final side = [if (widget.showChapterButtons) chapter, if (_longSkip) 48.0, skip];
      final rest = [...side, ...side.reversed];
      final all = [...side, if (widget.showPlayButton) _fit(widget.playButtonSize, 56) * shown, ...side.reversed];
      final from = _leftEdges(rest, constraints.maxWidth), to = _leftEdges(all, constraints.maxWidth);
      return Row(
        mainAxisAlignment: _spread,
        children: [
          for (final (i, b) in buttons.indexed)
            Flexible(
              child: Transform.translate(
                offset: Offset(
                  shown >= 1 || i == side.length
                      ? 0
                      : (from[i > side.length ? i - 1 : i] - to[i]) * (1 - shown),
                  0,
                ),
                child: (b as Flexible).child,
              ),
            ),
        ],
      );
    });
  }

  /// Where a row of buttons this wide starts each of them.
  List<double> _leftEdges(List<double> widths, double room) {
    final most = room / widths.length;
    final fitted = [for (final w in widths) math.min(w, most)];
    final spare = room - fitted.fold<double>(0, (a, b) => a + b);
    final gap = widget.showChapterButtons ? spare / (widths.length - 1) : spare / (widths.length + 1);
    var x = widget.showChapterButtons ? 0.0 : gap;
    return [
      for (final w in fitted)
        () {
          final at = x;
          x += w + gap;
          return at;
        }(),
    ];
  }

  /// Controls that route to ChromecastService
  Widget _buildCastControls(ChromecastService cast) {
    final cs = Theme.of(context).colorScheme;
    final chIcon = _fit(34.0, 30.0);
    final chBox = _fit(52.0, 46.0);
    final skIcon = _fit(42.0, 38.0);
    final skBox = _fit(60.0, 54.0);

    return _row([
        if (widget.showChapterButtons)
        Flexible(child: Pressable(focusCircle: true, 
          onTap: () { Haptics.light(); JumpUndo.around(cast.skipToPreviousChapter, casting: true); },
          child: ExpressiveControlBox(soft: false, width: chBox, height: chBox, child: Center(
            child: Icon(Icons.skip_previous_rounded, size: chIcon, color: cs.onSurfaceVariant),
          )),
        )),
        if (_longSkip)
          Flexible(child: _StackingSkip(seconds: _longBackSkip, forward: false,
            onTap: () => cast.skipBackward(_longBackSkip),
            child: ExpressiveControlBox(soft: true, width: 48, height: skBox, child: Center(child: _longSkipIcon(_longBackSkip, false))),
          )),
        Flexible(child: _StackingSkip(seconds: _backSkip, forward: false,
          onTap: () => cast.skipBackward(_backSkip),
          child: ExpressiveControlBox(soft: true, width: skBox, height: skBox, child: Center(child: _skipIcon(_backSkip, false, size: skIcon))),
        )),
        if (widget.showPlayButton)
          Flexible(child: _playPauseButton(cs, playing: cast.isReceiverActive, loading: false, onTap: cast.togglePlayPause)),
        Flexible(child: _StackingSkip(seconds: _forwardSkip, forward: true,
          onTap: () => cast.skipForward(_forwardSkip),
          child: ExpressiveControlBox(soft: true, width: skBox, height: skBox, child: Center(child: _skipIcon(_forwardSkip, true, size: skIcon))),
        )),
        if (_longSkip)
          Flexible(child: _StackingSkip(seconds: _longForwardSkip, forward: true,
            onTap: () => cast.skipForward(_longForwardSkip),
            child: ExpressiveControlBox(soft: true, width: 48, height: skBox, child: Center(child: _longSkipIcon(_longForwardSkip, true))),
          )),
        if (widget.showChapterButtons)
        Flexible(child: Pressable(focusCircle: true, 
          onTap: () { Haptics.light(); JumpUndo.around(cast.skipToNextChapter, casting: true); },
          child: ExpressiveControlBox(soft: false, width: chBox, height: chBox, child: Center(
            child: Icon(Icons.skip_next_rounded, size: chIcon, color: cs.onSurfaceVariant),
          )),
        )),
    ]);
  }

  /// Original local player controls
  Widget _buildLocalControls() {
    final cs = Theme.of(context).colorScheme;
    if (widget.isActive) _reportWidgetColors(cs);
    final loading = widget.isStarting || (widget.isActive && widget.player.isLoadingOrBuffering && !widget.player.isPlaying);
    final chIcon = _fit(34.0, 30.0);
    final chBox = _fit(52.0, 46.0);
    final skIcon = _fit(42.0, 38.0);
    final skBox = _fit(60.0, 54.0);

    return _row([
        if (widget.showChapterButtons)
        Flexible(child: Pressable(focusCircle: true, 
          onTap: widget.isActive ? () { Haptics.light(); JumpUndo.around(widget.player.skipToPreviousChapter); } : null,
          child: ExpressiveControlBox(soft: false, width: chBox, height: chBox, child: Center(
            child: Icon(Icons.skip_previous_rounded, size: chIcon, color: widget.isActive ? cs.onSurfaceVariant : cs.onSurface.withValues(alpha: 0.12)),
          )),
        )),
        if (_longSkip)
          Flexible(child: _StackingSkip(seconds: _longBackSkip, forward: false,
            onTap: widget.isActive ? () => widget.player.skipBackward(_longBackSkip) : null,
            child: ExpressiveControlBox(soft: true, width: 48, height: skBox, child: Center(child: _longSkipIcon(_longBackSkip, false, active: widget.isActive))),
          )),
        Flexible(child: _StackingSkip(seconds: _backSkip, forward: false,
          onTap: widget.isActive ? () => widget.player.skipBackward(_backSkip) : null,
          child: ExpressiveControlBox(soft: true, width: skBox, height: skBox, child: Center(child: _skipIcon(_backSkip, false, active: widget.isActive, size: skIcon))),
        )),
        if (widget.showPlayButton)
          Flexible(child: _playPauseButton(cs, playing: widget.isActive && widget.player.isPlaying, loading: loading,
            onTap: widget.isActive ? () => widget.player.togglePlayPause(fromUi: true) : widget.onStart)),
        Flexible(child: _StackingSkip(seconds: _forwardSkip, forward: true,
          onTap: widget.isActive ? () => widget.player.skipForward(_forwardSkip) : null,
          child: ExpressiveControlBox(soft: true, width: skBox, height: skBox, child: Center(child: _skipIcon(_forwardSkip, true, active: widget.isActive, size: skIcon))),
        )),
        if (_longSkip)
          Flexible(child: _StackingSkip(seconds: _longForwardSkip, forward: true,
            onTap: widget.isActive ? () => widget.player.skipForward(_longForwardSkip) : null,
            child: ExpressiveControlBox(soft: true, width: 48, height: skBox, child: Center(child: _longSkipIcon(_longForwardSkip, true, active: widget.isActive))),
          )),
        if (widget.showChapterButtons)
        Flexible(child: Pressable(focusCircle: true, 
          onTap: widget.isActive ? () { Haptics.light(); JumpUndo.around(widget.player.skipToNextChapter); } : null,
          child: ExpressiveControlBox(soft: false, width: chBox, height: chBox, child: Center(
            child: Icon(Icons.skip_next_rounded, size: chIcon, color: widget.isActive ? cs.onSurfaceVariant : cs.onSurface.withValues(alpha: 0.12)),
          )),
        )),
    ]);
  }
}

/// A skip button that counts up while it is tapped in a row: three quick taps
/// on back show -30s over it, which fades once the taps stop. Each tap still
/// skips as it lands.
class _StackingSkip extends StatefulWidget {
  const _StackingSkip({required this.seconds, required this.forward, required this.onTap, required this.child});

  final int seconds;
  final bool forward;
  final VoidCallback? onTap;
  final Widget child;

  @override
  State<_StackingSkip> createState() => _StackingSkipState();
}

class _StackingSkipState extends State<_StackingSkip> {
  int _taps = 0;
  // What the bubble last said, kept while it fades.
  int _total = 0;
  // Built only from the second tap until it has faded, so a card that is
  // growing has nothing extra to lay out on every frame.
  bool _bubble = false;
  Timer? _rest;

  void _tap() {
    Haptics.light();
    widget.onTap?.call();
    _rest?.cancel();
    setState(() {
      _taps++;
      if (_taps > 1) {
        _total = widget.seconds * _taps;
        _bubble = true;
      }
    });
    _rest = Timer(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _taps = 0);
    });
  }

  @override
  void dispose() {
    _rest?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    final shown = _taps > 1;
    final still = MediaQuery.disableAnimationsOf(context);
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Pressable(focusCircle: true, onTap: widget.onTap == null ? null : _tap, child: widget.child),
        if (_bubble)
        Positioned(
          top: -28,
          child: IgnorePointer(
            child: AnimatedOpacity(
              opacity: shown ? 1 : 0,
              duration: paced(Duration(milliseconds: still ? 0 : (shown ? 140 : 260))),
              onEnd: () {
                if (mounted && !shown) setState(() => _bubble = false);
              },
              child: AnimatedSlide(
                offset: Offset(0, shown ? 0 : 0.3),
                duration: paced(Duration(milliseconds: still ? 0 : 200)),
                curve: Curves.easeOutCubic,
                child: Container(
                  key: const ValueKey('stacked-skip'),
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(
                    color: cs.inverseSurface.withValues(alpha: 0.88),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: AnimatedSwitcher(
                    duration: paced(Duration(milliseconds: still ? 0 : 160)),
                    transitionBuilder: (child, a) => FadeTransition(
                      opacity: a,
                      child: SlideTransition(
                        position: Tween(begin: const Offset(0, 0.4), end: Offset.zero).animate(a),
                        child: child,
                      ),
                    ),
                    child: Text(
                      '${widget.forward ? '+' : '-'}${l.secondsValue('$_total')}',
                      key: ValueKey(_total),
                      style: TextStyle(
                        color: cs.onInverseSurface,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
