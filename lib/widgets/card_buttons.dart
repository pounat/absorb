import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import '../tv/tv_focus_ring.dart';
import 'remote_ok.dart';
import 'remote_tap.dart';
import 'expressive.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../services/wording.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../screens/app_shell.dart';
import '../screens/car_mode_screen.dart';
import '../screens/stats_screen.dart';
import '../services/api_service.dart';
import '../services/audio_player_service.dart';
import '../services/bookmark_service.dart';
import '../services/chromecast_service.dart';
import '../services/jump_undo.dart';
import '../services/download_service.dart';
import '../services/ebook_annotation_service.dart';
import '../services/lyrics_service.dart';
import '../services/transcription_service.dart';
import '../services/equalizer_service.dart';
import '../services/playback_history_service.dart';
import '../services/narrated_books.dart';
import '../services/narration_service.dart';
import '../services/transcript_line_store.dart';
import '../services/scoped_prefs.dart';
import '../services/screen_wake.dart';
import '../services/sleep_timer_service.dart';
import '../utils/app_platform.dart';
import '../utils/episode_key.dart';
import 'absorb_slider.dart';
import 'absorbing_card.dart';
import 'absorbing_shared.dart';
import 'adaptive_modal.dart';
import 'book_detail_sheet.dart';
import '../tv/tv_book_screen.dart' show openTvBook;
import '../tv/tv_night_mode.dart';
import 'bookmark_detail_dialog.dart';
import 'card_button_config.dart';
import 'card_chapters_sheet.dart';
import 'chromecast_button.dart';
import 'ebook_router.dart';
import 'episode_detail_sheet.dart';
import 'episode_list_sheet.dart';
import 'equalizer_sheet.dart';
import 'feature_hint.dart';
import 'listening_session_card.dart';
import 'notes_sheet.dart';
import 'overlay_toast.dart';
import 'sleep_timer_sheet.dart';
import 'transcription_download_prompt.dart';
import 'remote_text_field.dart';
import 'tints.dart';
import 'tonal_book_theme.dart';
import 'timeline.dart';
import '../utils/haptics.dart';

/// E-ink screens dither faint greys and cover-colored accents into noise, so
/// the card controls bump to near-black when e-ink mode is on. Disabled stays
/// visibly lighter than enabled, just dark enough to survive the panel.
Color _inkAccent(Color accent) =>
    PlayerSettings.einkMode ? Colors.black : accent;
double _inkAlpha(double normal, double eink) =>
    PlayerSettings.einkMode ? eink : normal;

/// A card button's fill under the Button background setting. Subtle is the
/// tint at the given strength; Solid lays it over an opaque surface. On a
/// card drawn in the cover's tones the button takes that tone instead, with
/// the tint laid over it when the button is lit.
/// What the bar of card buttons is filled with: a deep tone of the card's
/// color, the one the chapter pill has on the Tonal card.
Color cardBarFill(BuildContext context, Color accent) {
  final cs = Theme.of(context).colorScheme;
  if (PlayerSettings.einkMode) return cs.surfaceContainerHighest;
  if (CardTones.tonalOf(context)) return cs.primaryContainer;
  final dark = cs.brightness == Brightness.dark;
  final hsl = HSLColor.fromColor(accent);
  return hsl
      .withSaturation(hsl.saturation.clamp(0.0, dark ? 0.55 : 0.6))
      .withLightness(dark ? 0.13 : 0.84)
      .toColor();
}

Color _buttonFill(BuildContext context, ColorScheme cs, Color tint, double normal, double eink,
    {bool neutral = false}) {
  final tone = CardTones.fillOf(context);
  if (tone != null) {
    return neutral ? tone : Color.alphaBlend(tint.withValues(alpha: 0.3), tone);
  }
  return switch (PlayerSettings.cardButtonFill) {
    'clear' => Colors.transparent,
    'solid' => neutral
        ? cs.surfaceContainerHighest
        : Color.alphaBlend(tint.withValues(alpha: 0.2), cs.surfaceContainerHighest),
    _ => tint.withValues(alpha: _inkAlpha(normal, eink)),
  };
}

/// A card button's edge; Clear drops it with the fill, and so does a button
/// filled with the cover's tone.
Color _buttonEdge(BuildContext context, Color tint, double normal, double eink) =>
    PlayerSettings.cardButtonFill == 'clear' || CardTones.fillOf(context) != null
        ? Colors.transparent
        : tint.withValues(alpha: _inkAlpha(normal, eink));

/// Wrapper that gives any child a press-down opacity+scale effect.
class Pressable extends StatefulWidget {
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final HitTestBehavior? behavior;
  final Widget child;

  /// On a TV, the remote's focus lands here; the card hands the play button
  /// one so the full player opens with it picked.
  final FocusNode? focusNode;

  /// A round button: the remote's outline is a circle.
  final bool focusCircle;
  const Pressable({super.key, this.onTap, this.onLongPress, this.behavior, this.focusNode, this.focusCircle = false, required this.child});
  @override State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _pressed = false;
  bool _focused = false;
  DateTime? _pressedAt;

  @override
  Widget build(BuildContext context) {
    final body = _body(context);
    if (!AppPlatform.isTv) return body;
    final onTap = widget.onTap;
    final edge = BorderSide(color: Theme.of(context).colorScheme.onSurface, width: 3);
    final ShapeBorder outline = widget.focusCircle
        ? CircleBorder(side: edge)
        : RoundedRectangleBorder(borderRadius: cardButtonCorners(context, 14), side: edge);
    return RemoteOk(
      onPress: onTap,
      onHold: widget.onLongPress,
      onDown: onTap == null ? null : _press,
      onUp: onTap == null ? null : _release,
      child: TvDrawsOwnFocus(
      child: FocusableActionDetector(
      focusNode: widget.focusNode,
      enabled: onTap != null,
      onShowFocusHighlight: (v) => setState(() => _focused = v),
      child: AnimatedScale(
        scale: _focused ? 1.06 : 1.0,
        duration: const Duration(milliseconds: 140),
        child: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: ShapeDecoration(
            shape: _focused ? outline : const RoundedRectangleBorder(),
            color: _focused ? Colors.white.withValues(alpha: 0.08) : null,
          ),
          child: body,
        ),
      ),
      ),
      ),
    );
  }

  void _press() {
    _pressedAt = DateTime.now();
    setState(() => _pressed = true);
  }

  // A quick tap lets go before the squish has shown, so the Expressive look
  // holds it for a moment first.
  void _release() {
    final since = _pressedAt == null
        ? const Duration(seconds: 1)
        : DateTime.now().difference(_pressedAt!);
    const hold = Duration(milliseconds: 90);
    if (!expressiveNotifier.value || since >= hold) {
      setState(() => _pressed = false);
      return;
    }
    Future.delayed(hold - since, () {
      if (mounted) setState(() => _pressed = false);
    });
  }

  Widget _body(BuildContext context) {
    if (expressiveNotifier.value && !MediaQuery.disableAnimationsOf(context)) {
      // Squashes flat and wide under the finger, then springs back past its
      // resting size before settling.
      return GestureDetector(
        behavior: widget.behavior,
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        onTapDown: (_) => _press(),
        onTapUp: (_) => _release(),
        onTapCancel: _release,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: _pressed ? 1.0 : 0.0),
          duration: Duration(milliseconds: _pressed ? 90 : 520),
          curve: _pressed ? Curves.easeOut : Curves.elasticOut,
          builder: (context, t, child) => Transform(
            alignment: Alignment.center,
            transform: Matrix4.diagonal3Values(1 + 0.08 * t, 1 - 0.14 * t, 1),
            child: Opacity(opacity: (1 - 0.25 * t).clamp(0.0, 1.0), child: child),
          ),
          child: widget.child,
        ),
      );
    }
    return GestureDetector(
      behavior: widget.behavior,
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.90 : 1.0,
        duration: Duration(milliseconds: _pressed ? 0 : 150),
        child: AnimatedOpacity(
          opacity: _pressed ? 0.4 : 1.0,
          duration: Duration(milliseconds: _pressed ? 0 : 150),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Show a toast when the user taps a button that requires active playback.
/// The card's Keep screen on button: holds the screen while the player is up,
/// until the app is closed. With the Settings switch on, the button switches
/// it off for this run only; the next launch follows Settings again.
void toggleKeepScreenOn(BuildContext context) {
  final l = AppLocalizations.of(context)!;
  if (PlayerScreenWake.always) {
    final off = !PlayerScreenWake.sessionOff.value;
    PlayerScreenWake.sessionOff.value = off;
    showOverlayToast(context,
        off ? l.keepScreenOnOffUntilRestart : l.keepScreenOnUntilClosed,
        icon: off ? Icons.lightbulb_outline_rounded : Icons.lightbulb_rounded);
    return;
  }
  final on = !PlayerScreenWake.sessionOn.value;
  PlayerScreenWake.sessionOn.value = on;
  showOverlayToast(context, on ? l.keepScreenOnUntilClosed : l.keepScreenOnOff,
      icon: on ? Icons.lightbulb_rounded : Icons.lightbulb_outline_rounded);
}

void showInactiveToast(BuildContext context) {
  final l = AppLocalizations.of(context)!;
  showOverlayToast(context, l.startPlayingSomethingFirst,
      icon: Icons.play_disabled_rounded);
}

/// Show an error message to the user.
void showErrorToast(BuildContext context, String message) {
  showOverlayToast(context, message, icon: Icons.error_outline_rounded);
}

/// A connected row of card buttons under the Expressive look, where the
/// sleep timer button grows into a pill while a timer is running.
class _TimerGrowRow extends StatefulWidget {
  final List<Widget> children;
  final int sleepIndex;

  /// Whether this card is the one playing: a timer belongs to that card only.
  final bool cardActive;

  const _TimerGrowRow({required this.children, required this.sleepIndex, required this.cardActive});

  @override
  State<_TimerGrowRow> createState() => _TimerGrowRowState();
}

class _TimerGrowRowState extends State<_TimerGrowRow> {
  final _sleep = SleepTimerService();
  late bool _running = _isRunning;

  bool get _isRunning => widget.cardActive && _sleep.isActive;

  // The timer counts down every second; the row only cares when it starts
  // and stops.
  void _onTimer() {
    final running = _isRunning;
    if (running != _running && mounted) setState(() => _running = running);
  }

  @override
  void initState() {
    super.initState();
    _sleep.addListener(_onTimer);
  }

  @override
  void didUpdateWidget(_TimerGrowRow old) {
    super.didUpdateWidget(old);
    _running = _isRunning;
  }

  @override
  void dispose() {
    _sleep.removeListener(_onTimer);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ExpressiveButtonRow(
        grown: _running ? widget.sleepIndex : null,
        children: widget.children,
      );
}

// ─── WIDE GLASS BUTTON (for 2-column grid) ─────────────────

/// Marks a card button drawn round. What a pill says by filling up or
/// changing color (a timer running down, a download coming in, being on)
/// goes on a ring around the round one. [names] is whether its name is
/// written under it, where a countdown or a percent can go.
/// Marks a button as one in the bar, where it has the bar's height and its
/// icon is centered in that, with nothing above or below it.
class _CardBarSlot extends InheritedWidget {
  const _CardBarSlot({required super.child});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_CardBarSlot>() != null;

  @override
  bool updateShouldNotify(_CardBarSlot old) => false;
}

class RoundButtonSlot extends InheritedWidget {
  final bool names;
  const RoundButtonSlot({super.key, required this.names, required super.child});

  static RoundButtonSlot? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<RoundButtonSlot>();

  @override
  bool updateShouldNotify(RoundButtonSlot old) => old.names != names;
}

/// A ring just inside a round button's edge, [progress] of the way around
/// from the top.
class _RingDecoration extends Decoration {
  final double progress;
  final Color color;
  const _RingDecoration(this.progress, this.color);

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) => _RingBoxPainter(this);

  @override
  bool operator ==(Object other) =>
      other is _RingDecoration && other.progress == progress && other.color == color;

  @override
  int get hashCode => Object.hash(progress, color);
}

class _RingBoxPainter extends BoxPainter {
  final _RingDecoration ring;
  _RingBoxPainter(this.ring);

  static const _width = 2.5;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final size = configuration.size;
    if (size == null || ring.progress <= 0) return;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _width
      ..strokeCap = StrokeCap.round
      ..color = ring.color;
    // A button wider than tall, as in the bar, has the ring around its whole
    // pill, still starting at the top.
    if (size.width > size.height + 0.5) {
      final box = (offset & size).deflate(_width / 2);
      final r = box.height / 2;
      final pill = Path()
        ..moveTo(box.center.dx, box.top)
        ..lineTo(box.right - r, box.top)
        ..arcTo(Rect.fromLTRB(box.right - 2 * r, box.top, box.right, box.bottom), -math.pi / 2, math.pi, false)
        ..lineTo(box.left + r, box.bottom)
        ..arcTo(Rect.fromLTRB(box.left, box.top, box.left + 2 * r, box.bottom), math.pi / 2, math.pi, false)
        ..close();
      if (ring.progress >= 1) {
        canvas.drawPath(pill, paint);
      } else {
        final whole = pill.computeMetrics().first;
        canvas.drawPath(whole.extractPath(0, whole.length * ring.progress), paint);
      }
      return;
    }
    final rect = Rect.fromCircle(
      center: offset + size.center(Offset.zero),
      radius: math.min(size.width, size.height) / 2 - _width / 2,
    );
    if (ring.progress >= 1) {
      canvas.drawOval(rect, paint);
    } else {
      canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * ring.progress, false, paint);
    }
  }
}

class CardWideButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color accent;
  final bool isActive;
  final bool alwaysEnabled;
  final bool large;
  final bool compact;
  final bool iconsOnly;
  final bool highlighted;
  final VoidCallback? onTap;
  final Widget? child;

  const CardWideButton({
    super.key,
    required this.icon, required this.label,
    required this.accent, required this.isActive,
    this.alwaysEnabled = false, this.large = false, this.compact = false,
    this.iconsOnly = false, this.highlighted = false, this.onTap, this.child,
  });

  @override Widget build(BuildContext context) {
    if (child != null) return child!;
    final cs = Theme.of(context).colorScheme;
    final enabled = isActive || alwaysEnabled;
    final iconSize = compact ? 13.0 : (large ? 20.0 : 16.0);
    final fontSize = compact ? 10.0 : (large ? 13.0 : 11.0);
    final vPad = compact ? 8.0 : (large ? 14.0 : 10.0);
    final radius = compact ? 10.0 : (large ? 14.0 : 12.0);
    final showIconOnly = compact || iconsOnly;
    final fgColor = highlighted
        ? _inkAccent(accent)
        : (enabled
            ? cs.onSurfaceVariant
            : cs.onSurface.withValues(alpha: _inkAlpha(0.24, 0.85)));
    final round = RoundButtonSlot.maybeOf(context) != null;
    return Pressable(
      onTap: enabled ? onTap : () => showInactiveToast(context),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: _CardBarSlot.of(context) ? 0 : vPad),
        foregroundDecoration: round && highlighted ? _RingDecoration(1, _inkAccent(accent)) : null,
        decoration: BoxDecoration(
          color: highlighted
              ? _buttonFill(context, cs, _inkAccent(accent), 0.1, 0.12)
              : _buttonFill(context, cs, cs.onSurface, 0.06, 0.03, neutral: true),
          borderRadius: cardButtonCorners(context, radius),
          border: Border.all(
              color: highlighted
                  ? _buttonEdge(context, _inkAccent(accent), 0.3, 1.0)
                  : _buttonEdge(context, cs.onSurface, 0.08, 0.55)),
        ),
        child: showIconOnly
          ? Center(child: Icon(icon, size: iconSize, color: fgColor))
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: iconSize, color: fgColor),
                const SizedBox(width: 6),
                Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(
                  color: fgColor,
                  fontSize: fontSize, fontWeight: FontWeight.w500))),
              ],
            ),
      ),
    );
  }
}

/// Menu item for the More bottom sheet
class MoreMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color accent;
  final bool enabled;
  // A toggle that is currently on: the pill lights up in the accent so the
  // state shows before you press it.
  final bool active;
  final VoidCallback onTap;

  const MoreMenuItem({
    super.key,
    required this.icon, required this.label,
    required this.accent, required this.onTap,
    this.enabled = true,
    this.active = false,
  });

  @override Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ink = _inkAccent(accent);
    // In a connected grid the pill takes its corners from its place in it,
    // drops its outline, and rounds right off while it is switched on.
    final cell = ExpressiveCell.cornersOf(context);
    // Grid pill: centered icon over a short label, fills its (fixed-height)
    // grid cell. Matches the book menu's quick-actions pills. The loose
    // Flexible lets a long label ellipsise inside the cell at big font scales.
    return Pressable(
      onTap: enabled ? onTap : () => showInactiveToast(context),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        decoration: popupControl(
          context,
          fill: active ? ink.withValues(alpha: _inkAlpha(0.18, 0.0)) : cs.surfaceContainerHigh,
          outline: active
              ? ink.withValues(alpha: _inkAlpha(0.6, 1.0))
              : cell != null
                  ? Colors.transparent
                  : cs.onSurface.withValues(alpha: _inkAlpha(0.08, 0.55)),
          outlineWidth: active ? 1.5 : 1,
          on: active,
          borderRadius: cell == null ? BorderRadius.circular(16) : (active ? BorderRadius.circular(40) : cell),
        ),
        child: Column(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 22, color: enabled
              ? ink.withValues(alpha: _inkAlpha(active ? 1.0 : 0.85, 1.0))
              : cs.onSurface.withValues(alpha: _inkAlpha(0.24, 0.85))),
          const SizedBox(height: 7),
          Flexible(child: Text(label, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: !enabled
                  ? cs.onSurface.withValues(alpha: _inkAlpha(0.24, 0.85))
                  : active
                      ? ink
                      : cs.onSurface.withValues(alpha: _inkAlpha(0.85, 1.0)),
              fontSize: 11, fontWeight: active ? FontWeight.w700 : FontWeight.w500, height: 1.15))),
        ]),
      ),
    );
  }
}

/// What a running sleep timer shows: the time left, or the chapters left.
String sleepTimerRunningLabel(AppLocalizations l, SleepTimerService sleep) {
  if (sleep.mode == SleepTimerMode.time) {
    final r = sleep.timeRemaining;
    return '${r.inMinutes.toString().padLeft(2, '0')}:${(r.inSeconds % 60).toString().padLeft(2, '0')}';
  }
  return l.chaptersLeftCount(sleep.chaptersRemaining);
}

const sleepTimerIcon = Icons.nightlight_round_outlined;

/// Sleep button as wide card with countdown and fill bar
class CardSleepButtonInline extends StatelessWidget {
  final Color accent;
  final bool isActive;
  final bool large;
  final bool compact;
  final bool iconsOnly;
  const CardSleepButtonInline({super.key, required this.accent, required this.isActive, this.large = false, this.compact = false, this.iconsOnly = false});

  @override Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: SleepTimerService(),
      builder: (_, __) {
        final cs = Theme.of(context).colorScheme;
        final l = AppLocalizations.of(context)!;
        final sleep = SleepTimerService();
        // Only show timer state on the card that's actually playing
        final active = isActive && sleep.isActive;
        final isTime = sleep.mode == SleepTimerMode.time;

        final label = active ? sleepTimerRunningLabel(l, sleep) : l.timer;

        // Same height as the other buttons: icon, padding and border.
        final h = compact ? 31.0 : (large ? 50.0 : 38.0);
        final iconSz = compact ? 13.0 : (large ? 20.0 : 16.0);
        final fontSize = compact ? 10.0 : (large ? (active && isTime ? 15.0 : 13.0) : (active && isTime ? 13.0 : 11.0));
        final radius = compact ? 10.0 : (large ? 14.0 : 12.0);
        // Grown into a pill by its row, there is room for the icon as well.
        final pill = ExpressiveGroupSlot.maybeOf(context)?.pill ?? false;
        // Round, the time left runs down a ring and the countdown is the
        // name under the button, or sits inside it when names are off.
        final round = RoundButtonSlot.maybeOf(context);
        final countdownInside = round == null || !round.names;
        final roundFont = h < 46 ? 11.0 : 12.5;

        return Pressable(
          onTap: isActive ? () {
            showSleepTimerSheet(context, accent);
          } : () => showInactiveToast(context),
          child: Container(
            height: h,
            clipBehavior: Clip.antiAlias,
            foregroundDecoration: round != null && active
                ? _RingDecoration(isTime ? sleep.timeProgress.clamp(0.0, 1.0) : 1, _inkAccent(accent))
                : null,
            decoration: BoxDecoration(
              color: active
                  ? _buttonFill(context, cs, _inkAccent(accent), 0.1, 0.12)
                  : _buttonFill(context, cs, cs.onSurface, 0.06, 0.03, neutral: true),
              borderRadius: cardButtonCorners(context, radius),
              border: Border.all(color: active
                  ? _buttonEdge(context, _inkAccent(accent), 0.3, 1.0)
                  : _buttonEdge(context, cs.onSurface, 0.08, 0.55)),
            ),
            child: Stack(children: [
              if (active && isTime && round == null)
                FractionallySizedBox(
                  widthFactor: sleep.timeProgress.clamp(0.0, 1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: _inkAccent(accent).withValues(alpha: 0.15),
                    ),
                  ),
                ),
              Center(child: ((compact || iconsOnly) && !active) || (active && !countdownInside)
                ? Icon(Icons.nightlight_round_outlined, size: iconSz,
                    color: active
                        ? _inkAccent(accent)
                        : isActive ? cs.onSurfaceVariant : cs.onSurface.withValues(alpha: _inkAlpha(0.24, 0.85)))
                : iconsOnly && active && !pill
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: round != null ? 5 : 0),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        // A round button has no room for "left" at a size that reads.
                        child: Text(round != null && !isTime ? l.chaptersShortCount(sleep.chaptersRemaining) : label, maxLines: 1, style: TextStyle(
                          color: _inkAccent(accent),
                          fontSize: round != null ? roundFont : fontSize,
                          fontWeight: FontWeight.w700,
                          fontFeatures: isTime ? const [FontFeature.tabularFigures()] : null,
                        )),
                      ),
                    )
                  : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.nightlight_round_outlined, size: iconSz,
                        color: active ? _inkAccent(accent) : (isActive ? cs.onSurfaceVariant : cs.onSurface.withValues(alpha: _inkAlpha(0.24, 0.85)))),
                      SizedBox(width: compact ? 4 : 6),
                      Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(
                        color: active ? _inkAccent(accent) : (isActive ? cs.onSurfaceVariant : cs.onSurface.withValues(alpha: _inkAlpha(0.24, 0.85))),
                        fontSize: fontSize,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        fontFeatures: active && isTime ? const [FontFeature.tabularFigures()] : null,
                      ))),
                    ],
                  )),
            ]),
          ),
        );
      },
    );
  }
}

/// Download button as wide card
class CardDownloadButtonInline extends StatelessWidget {
  final String itemId;
  final String? episodeId;
  final String title;
  final String? author;
  final String? coverUrl;
  final Color accent;
  final bool large;
  final bool compact;
  final bool iconsOnly;
  const CardDownloadButtonInline({super.key, required this.itemId, this.episodeId, required this.title, this.author, this.coverUrl, required this.accent, this.large = false, this.compact = false, this.iconsOnly = false});

  // Podcast downloads are keyed 'parentId-episodeId'; books use the plain itemId.
  String get _key => episodeId != null ? '$itemId-$episodeId' : itemId;

  @override Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: DownloadService(),
      builder: (_, __) {
        final cs = Theme.of(context).colorScheme;
        final l = AppLocalizations.of(context)!;
        final dl = DownloadService();
        final downloading = dl.isDownloading(_key);
        final downloaded = dl.isDownloaded(_key);
        final progress = dl.downloadProgress(_key);

        final isDark = Theme.of(context).brightness == Brightness.dark;
        final dlGreen = isDark ? Colors.greenAccent.withValues(alpha: 0.7) : Colors.green.shade700;

        final IconData icon;
        final String label;
        final Color color;
        if (downloaded) {
          icon = Icons.download_done_rounded;
          label = l.saved;
          color = dlGreen;
        } else if (downloading) {
          icon = Icons.downloading_rounded;
          label = '${(progress * 100).toStringAsFixed(0)}%';
          color = accent;
        } else {
          icon = Icons.download_outlined;
          label = l.download;
          color = cs.onSurfaceVariant;
        }

        // Same height as the other buttons: icon, padding and border.
        final h = compact ? 31.0 : (large ? 50.0 : 38.0);
        final iconSz = compact ? 13.0 : (large ? 20.0 : 16.0);
        final fontSize = compact ? 10.0 : (large ? 13.0 : 11.0);
        final radius = compact ? 10.0 : (large ? 14.0 : 12.0);
        // Round, a download fills a ring and a saved book has the whole one.
        final round = RoundButtonSlot.maybeOf(context) != null;

        return Pressable(
          onTap: () => _handleTap(context, dl),
          child: Container(
            height: h,
            clipBehavior: Clip.antiAlias,
            foregroundDecoration: round && (downloaded || downloading)
                ? _RingDecoration(downloaded ? 1 : progress.clamp(0.0, 1.0), downloaded ? dlGreen : accent)
                : null,
            decoration: BoxDecoration(
              color: downloaded
                  ? _buttonFill(context, cs, dlGreen, 0.1, 0.12)
                  : _buttonFill(context, cs, cs.onSurface, 0.06, 0.03, neutral: true),
              borderRadius: cardButtonCorners(context, radius),
              border: Border.all(color: downloaded
                  ? _buttonEdge(context, dlGreen, 0.3, 0.9)
                  : _buttonEdge(context, cs.onSurface, 0.08, 0.55)),
            ),
            child: Stack(children: [
              if (downloading && !round)
                FractionallySizedBox(
                  widthFactor: progress.clamp(0.0, 1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.15),
                    ),
                  ),
                ),
              Center(child: iconsOnly || (compact && !downloaded && !downloading)
                ? Icon(icon, size: iconSz, color: color)
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, size: iconSz, color: color),
                      SizedBox(width: compact ? 4 : 6),
                      Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(
                        color: color, fontSize: fontSize,
                        fontWeight: downloaded || downloading ? FontWeight.w700 : FontWeight.w500,
                      ))),
                    ],
                  )),
            ]),
          ),
        );
      },
    );
  }

  void _handleTap(BuildContext context, DownloadService dl) async {
    final l = AppLocalizations.of(context)!;
    if (dl.isDownloaded(_key)) {
      showDialog(context: context, builder: (ctx) => AlertDialog(
        title: Text(l.removeDownloadQuestion),
        content: Text(l.removeDownloadContent),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          TextButton(onPressed: () {
            dl.deleteDownload(_key, byUser: true);
            Navigator.pop(ctx);
            showOverlayToast(context, l.downloadRemoved, icon: Icons.delete_outline_rounded);
          }, child: Text(l.remove, style: const TextStyle(color: Colors.redAccent))),
        ],
      ));
    } else if (dl.isDownloading(_key)) {
      dl.cancelDownload(_key);
    } else {
      final auth = context.read<AuthProvider>();
      final api = auth.apiService;
      if (api == null) return;
      final error = await dl.downloadItem(api: api, itemId: _key, episodeId: episodeId, title: title, author: author, coverUrl: coverUrl, libraryId: context.read<LibraryProvider>().selectedLibraryId);
      if (error != null && context.mounted) {
        showOverlayToast(context, error, icon: Icons.error_outline_rounded);
      }
    }
  }
}

/// Bookmark button as wide card
class CardBookmarkButtonInline extends StatefulWidget {
  final AudioPlayerService player;
  final Color accent;
  final bool isActive;
  final String itemId;
  final String? episodeId;
  final bool large;
  final bool compact;
  final bool short;
  final bool iconsOnly;
  const CardBookmarkButtonInline({super.key, required this.player, required this.accent, required this.isActive, required this.itemId, this.episodeId, this.large = false, this.compact = false, this.short = false, this.iconsOnly = false});

  // Podcast bookmarks are keyed 'showId-episodeId' so each episode keeps its
  // own; books use the plain itemId.
  String get _key => episodeKeyFor(itemId, episodeId);

  @override State<CardBookmarkButtonInline> createState() => _CardBookmarkButtonInlineState();
}

class _CardBookmarkButtonInlineState extends State<CardBookmarkButtonInline> {
  int _count = 0;
  @override void initState() { super.initState(); _syncThenLoadCount(); }

  Future<void> _syncThenLoadCount() async {
    // Show local count immediately
    _loadCount();
    // Then sync with server and update. The player's api is null when no book
    // is loaded (browsing a not-playing book), so fall back to the signed-in
    // one - server bookmarks should appear either way. Episode bookmarks only
    // reach a server on BookOrbit, where the companion keeps them.
    final api = AudioPlayerService().currentApi ??
        (mounted ? context.read<AuthProvider>().apiService : null);
    if (widget.episodeId != null && api?.isBookOrbit != true) return;
    if (api != null) {
      await BookmarkService().syncBookmarks(widget._key, api);
      _loadCount();
    }
  }

  Future<void> _loadCount() async {
    final c = await BookmarkService().getCount(widget._key);
    if (mounted) setState(() => _count = c);
  }

  @override Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    final cp = widget.compact;
    final lg = widget.large;
    final active = widget.isActive || _isCasting;
    final iconSz = cp ? 13.0 : (lg ? 20.0 : 16.0);
    final fontSize = cp ? 10.0 : (lg ? 13.0 : 11.0);
    // Same height as the other buttons: it came out a little shorter when it
    // sized itself from its own icon and padding.
    final h = cp ? 31.0 : (lg ? 50.0 : 38.0);
    final radius = cp ? 10.0 : (lg ? 14.0 : 12.0);
    final sh = widget.short;
    final label = cp ? (_count > 0 ? '$_count' : l.bookmark) : sh ? l.bookmarks : (_count > 0 ? l.bookmarksWithCount(_count) : l.bookmark);
    return Pressable(
      onTap: () => _showBookmarks(context),
      onLongPress: active ? () => _quickAdd(context) : null,
      child: Container(
        height: h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _buttonFill(context, cs, cs.onSurface, 0.06, 0.03, neutral: true),
          borderRadius: cardButtonCorners(context, radius),
          border: Border.all(color: _buttonEdge(context, cs.onSurface, 0.08, 0.55)),
        ),
        child: cp || widget.iconsOnly
          ? Center(child: Icon(Icons.bookmark_outline_rounded, size: iconSz, color: cs.onSurfaceVariant))
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.bookmark_outline_rounded, size: iconSz, color: cs.onSurfaceVariant),
                const SizedBox(width: 6),
                Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(
                  color: cs.onSurfaceVariant, fontSize: fontSize, fontWeight: FontWeight.w500))),
              ],
            ),
      ),
    );
  }

  bool get _isCasting {
    final cast = ChromecastService();
    return cast.isCasting && cast.castingItemId == widget.itemId;
  }

  void _quickAdd(BuildContext ctx) async {
    final l = AppLocalizations.of(ctx)!;
    final cast = ChromecastService();
    final pos = _isCasting
        ? cast.castPosition.inMilliseconds / 1000.0
        : widget.player.position.inMilliseconds / 1000.0;
    final chapters = _isCasting ? cast.castingChapters : widget.player.chapters;
    String? chTitle;
    for (final ch in chapters) {
      final m = ch as Map<String, dynamic>;
      final s = (m['start'] as num?)?.toDouble() ?? 0;
      final e = (m['end'] as num?)?.toDouble() ?? 0;
      if (pos >= s && pos < e) { chTitle = m['title'] as String?; break; }
    }
    await BookmarkService().addBookmark(itemId: widget._key, positionSeconds: pos, title: chTitle ?? l.bookmark, api: AudioPlayerService().currentApi ?? (mounted ? context.read<AuthProvider>().apiService : null));
    _loadCount();
    if (ctx.mounted) {
      showOverlayToast(ctx, l.bookmarkAdded,
          icon: Icons.bookmark_added_rounded);
    }
  }

  void _showBookmarks(BuildContext context) {
    showAdaptiveSheetDialog(
      context: context, widthClass: DialogWidthClass.action, backgroundColor: Colors.transparent, useSafeArea: true,
      initialChildSize: 0.6, minChildSize: 0.05, snap: true, maxChildSize: 0.9, expand: false,
      builder: (ctx, sc) => SimpleBookmarkSheet(itemId: widget.itemId, episodeId: widget.episodeId, player: widget.player, accent: widget.accent, scrollController: sc, onChanged: _loadCount),
    );
  }
}

/// Speed button as wide card — opens the full speed sheet with slider
class CardSpeedButtonInline extends StatefulWidget {
  final AudioPlayerService player;
  final Color accent;
  final bool isActive;
  final bool large;
  final bool compact;
  final bool iconsOnly;
  final String? itemId;
  final String? libraryId;
  const CardSpeedButtonInline({super.key, required this.player, required this.accent, required this.isActive, this.large = false, this.compact = false, this.iconsOnly = false, this.itemId, this.libraryId});

  @override State<CardSpeedButtonInline> createState() => _CardSpeedButtonInlineState();
}

class _CardSpeedButtonInlineState extends State<CardSpeedButtonInline> {
  double _savedSpeed = 1.0;

  @override
  void initState() {
    super.initState();
    _loadSavedSpeed();
    PlayerSettings.settingsChanged.addListener(_loadSavedSpeed);
  }

  @override
  void dispose() {
    PlayerSettings.settingsChanged.removeListener(_loadSavedSpeed);
    super.dispose();
  }

  Future<void> _loadSavedSpeed() async {
    if (widget.itemId == null) return;
    final bookSpeed = await PlayerSettings.getBookSpeed(widget.itemId!);
    final speed = bookSpeed ?? await PlayerSettings.defaultSpeedFor(libraryId: widget.libraryId);
    if (mounted && speed != _savedSpeed) setState(() => _savedSpeed = speed);
  }

  @override Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final cast = ChromecastService();
    // Same height as the other buttons: icon, padding and border.
    final h = widget.compact ? 31.0 : (widget.large ? 50.0 : 38.0);
    final iconSz = widget.compact ? 13.0 : (widget.large ? 20.0 : 16.0);
    final fontSize = widget.compact ? 10.0 : (widget.large ? 15.0 : 13.0);
    final radius = widget.compact ? 10.0 : (widget.large ? 14.0 : 12.0);
    return ListenableBuilder(
      listenable: Listenable.merge([cast, widget.player]),
      builder: (context, _) {
        final castNow = widget.itemId != null && cast.isCasting && cast.castingItemId == widget.itemId;
        final speedNow = castNow ? cast.castSpeed : (widget.isActive ? widget.player.speed : _savedSpeed);
        final isDefaultSpeed = (speedNow - 1.0).abs() < 0.01;
        final Widget content;
        if (widget.compact) {
          content = Center(child: Text('${speedNow.toStringAsFixed(1)}x', style: TextStyle(
            color: widget.accent, fontSize: fontSize, fontWeight: FontWeight.w700)));
        } else if (widget.iconsOnly && isDefaultSpeed) {
          content = Center(child: Icon(Icons.speed_rounded, size: iconSz, color: cs.onSurfaceVariant));
        } else if (widget.iconsOnly) {
          content = Center(child: Text(speedNow.toStringAsFixed(2), style: TextStyle(
            color: widget.accent, fontSize: fontSize, fontWeight: FontWeight.w700)));
        } else {
          content = Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.speed_rounded, size: iconSz, color: widget.accent),
              const SizedBox(width: 8),
              Text('${speedNow.toStringAsFixed(2)}x', style: TextStyle(
                color: widget.accent, fontSize: fontSize, fontWeight: FontWeight.w700)),
            ],
          );
        }
        return Pressable(
          onTap: () {
            showAdaptiveActionMenu(context: context, backgroundColor: Colors.transparent,
              useSafeArea: true,
              builder: (ctx) => CardSpeedSheet(player: widget.player, accent: widget.accent, itemId: widget.itemId, libraryId: widget.libraryId));
          },
          child: Container(
            height: h,
            decoration: BoxDecoration(
              color: _buttonFill(context, cs, cs.onSurface, 0.06, 0.03, neutral: true),
              borderRadius: cardButtonCorners(context, radius),
              border: Border.all(color: _buttonEdge(context, cs.onSurface, 0.08, 0.55)),
            ),
            child: content,
          ),
        );
      },
    );
  }
}

// ─── SPEED SHEET ─────────────────────────────────────────────

class CardSpeedSheet extends StatefulWidget {
  final AudioPlayerService player; final Color accent; final String? itemId; final String? libraryId;
  const CardSpeedSheet({super.key, required this.player, required this.accent, this.itemId, this.libraryId});
  @override State<CardSpeedSheet> createState() => _CardSpeedSheetState();
}

class _CardSpeedSheetState extends State<CardSpeedSheet> {
  // Under the Tonal background the accent is the one made to read on
  // the pop-up's color.
  Color get _accent => popupAccent(context, widget.accent);

  late double _speed;
  List<double> _presets = List<double>.from(PlayerSettings.defaultSpeedPresets);

  bool get _isCasting {
    final cast = ChromecastService();
    return widget.itemId != null && cast.isCasting && cast.castingItemId == widget.itemId;
  }

  @override void initState() {
    super.initState();
    final initialSpeed = _isCasting ? ChromecastService().castSpeed : widget.player.speed;
    _speed = (initialSpeed * 20).round() / 20.0;
    if (!widget.player.hasBook && !_isCasting) _loadSavedSpeed();
    _loadPresets();
    PlayerSettings.settingsChanged.addListener(_loadPresets);
  }

  @override void dispose() {
    PlayerSettings.settingsChanged.removeListener(_loadPresets);
    super.dispose();
  }

  Future<void> _loadPresets() async {
    final presets = await PlayerSettings.getSpeedPresets();
    if (mounted) setState(() => _presets = presets);
  }

  Future<void> _addCurrentAsPreset() async {
    if (_presets.any((p) => (p - _speed).abs() < 0.01)) return;
    final next = [..._presets, _speed];
    await PlayerSettings.setSpeedPresets(next);
  }

  Future<void> _removePreset(double value) async {
    if (_presets.length <= 1) return;
    final next = _presets.where((p) => (p - value).abs() >= 0.01).toList();
    await PlayerSettings.setSpeedPresets(next);
  }

  Future<void> _loadSavedSpeed() async {
    if (widget.itemId == null) return;
    final bookSpeed = await PlayerSettings.getBookSpeed(widget.itemId!);
    final speed = bookSpeed ?? await PlayerSettings.defaultSpeedFor(libraryId: widget.libraryId);
    if (mounted) setState(() => _speed = (speed * 20).round() / 20.0);
  }
  void _setSpeed(double v) {
    final s = (v * 20).round() / 20.0;
    final before = _speed;
    setState(() => _speed = s.clamp(0.5, 5.0));
    if (_speed != before) Haptics.selection();
    if (_isCasting) {
      ChromecastService().setSpeed(_speed);
    } else if (widget.player.hasBook) {
      widget.player.setSpeed(_speed);
    }
    // Always save per-book speed so inactive cards pick it up
    if (widget.itemId != null) {
      PlayerSettings.setBookSpeed(widget.itemId!, _speed);
      PlayerSettings.notifySettingsChanged();
    }
  }

  @override Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final navBarPad = MediaQuery.of(context).viewPadding.bottom;
    return Container(
      padding: EdgeInsets.fromLTRB(24, 16, 24, 24 + navBarPad),
      decoration: BoxDecoration(color: Theme.of(context).bottomSheetTheme.backgroundColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.2), width: 1))),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 40, height: 4, decoration: BoxDecoration(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.24), borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 20),
        Text(l.playbackSpeed, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text('${_speed.toStringAsFixed(2)}x', style: tt.headlineMedium?.copyWith(fontWeight: FontWeight.w700, color: Theme.of(context).colorScheme.onSurface)),
        const SizedBox(height: 12),
        // About taps and long presses, so not on a TV.
        if (!AppPlatform.isTv)
        const FeatureHint(
          prefKey: 'hint_speed_presets',
          message: 'Tap + to save the current speed as a preset. Long-press a chip to remove it.',
          padding: EdgeInsets.fromLTRB(0, 0, 0, 12),
        ),
        Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
          ..._presets.map((s) {
            final a = (_speed - s).abs() < 0.01;
            final canRemove = _presets.length > 1;
            return RemoteTap(
              onTap: () => _setSpeed(s),
              onLongPress: canRemove ? () => _removePreset(s) : null,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: popupControl(
                  context,
                  fill: a ? _accent : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08),
                  outline: a ? _accent : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.12),
                  on: a,
                  keepFill: a,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('${s}x', style: TextStyle(color: a ? Theme.of(context).colorScheme.surface : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7), fontSize: 13, fontWeight: a ? FontWeight.w700 : FontWeight.w500)),
              ),
            );
          }),
          RemoteTap(
            onTap: _addCurrentAsPreset,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: popupControl(
                context,
                fill: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.04),
                outline: _accent.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.add_rounded, size: 16, color: _accent),
            ),
          ),
        ]),
        const SizedBox(height: 16),
        Row(children: [
          RemoteTap(
            onTap: () => _setSpeed(_speed - 0.05),
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08)),
              child: Icon(Icons.remove_rounded, size: 20, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7)),
            ),
          ),
          Expanded(child: AbsorbSlider(value: _speed, min: 0.5, max: 5.0, divisions: 90, activeColor: _accent, onChanged: _setSpeed)),
          RemoteTap(
            onTap: () => _setSpeed(_speed + 0.05),
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08)),
              child: Icon(Icons.add_rounded, size: 20, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7)),
            ),
          ),
        ]),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 36), child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('0.5x', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.3), fontSize: 11)),
            Text('5.0x', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.3), fontSize: 11)),
          ],
        )),
      ]),
    );
  }
}

// ─── BOOKMARK SHEET ──────────────────────────────────────────

class SimpleBookmarkSheet extends StatefulWidget {
  final String itemId; final String? episodeId; final AudioPlayerService player; final Color accent; final ScrollController scrollController; final VoidCallback onChanged;
  /// Off inside the reader, which lists its own highlights.
  final bool showHighlights;
  const SimpleBookmarkSheet({super.key, required this.itemId, this.episodeId, required this.player, required this.accent, required this.scrollController, required this.onChanged, this.showHighlights = true});

  /// Storage key: 'showId-episodeId' for a podcast episode, the item id for a
  /// book. [itemId] stays the library item for anything the server answers.
  String get _key => episodeKeyFor(itemId, episodeId);
  @override State<SimpleBookmarkSheet> createState() => _SimpleBookmarkSheetState();
}

class _SimpleBookmarkSheetState extends State<SimpleBookmarkSheet> {
  // Under the Tonal background the accent is the one made to read on
  // the pop-up's color.
  Color get _accent => popupAccent(context, widget.accent);

  List<Bookmark>? _bookmarks;
  // The book's ebook highlights, for a book with an ebook beside its audio or
  // one that reads itself aloud.
  List<EbookAnnotation> _highlights = const [];
  bool _onHighlights = false;
  String _sort = 'newest';
  bool _speedAdjustedTime = true;
  double _savedSpeed = 1.0;
  @override void initState() {
    super.initState();
    _loadSort();
    if (widget.showHighlights && widget.episodeId == null) _loadHighlights();
    PlayerSettings.getSpeedAdjustedTime().then((v) {
      if (mounted && v != _speedAdjustedTime) setState(() => _speedAdjustedTime = v);
    });
    PlayerSettings.getBookSpeed(widget.itemId).then((s) async {
      final speed = s ??
          await PlayerSettings.defaultSpeedFor(
              libraryId: context.read<LibraryProvider>().libraryIdOf(widget.itemId, episodeId: widget.episodeId));
      if (mounted && speed != _savedSpeed) setState(() => _savedSpeed = speed);
    });
  }

  double get _displaySpeed {
    if (!_speedAdjustedTime) return 1.0;
    if (_isCasting) return ChromecastService().castSpeed;
    return widget.player.currentItemId == widget.itemId
        ? widget.player.speed
        : _savedSpeed;
  }
  Future<void> _loadSort() async {
    _sort = await PlayerSettings.getBookmarkSort();
    // Show the local bookmarks first so the sheet never hangs on a slow or
    // unreachable server (it used to await the sync before loading anything,
    // which spun forever if the server didn't respond). Then sync in the
    // background and refresh with whatever it pulled in. The player's api is
    // null when this book isn't loaded - fall back to the signed-in one.
    await _load();
    final api = AudioPlayerService().currentApi ??
        (mounted ? context.read<AuthProvider>().apiService : null);
    // Episode bookmarks only reach a server on BookOrbit's companion.
    if (widget.episodeId != null && api?.isBookOrbit != true) return;
    if (api != null) {
      try {
        await BookmarkService()
            .syncBookmarks(widget._key, api)
            .timeout(const Duration(seconds: 12));
      } catch (_) {}
      await _load();
    }
  }
  Future<void> _load() async {
    final bm = await BookmarkService().getBookmarks(widget._key, sort: _sort);
    if (mounted) setState(() => _bookmarks = bm);
    widget.onChanged();
  }

  Future<void> _loadHighlights() async {
    final all = await EbookAnnotationService().getAnnotations(widget.itemId);
    final highlights = all.where((a) => a.type == AnnotationType.highlight).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    if (!mounted) return;
    setState(() {
      _highlights = highlights;
      if (highlights.isEmpty) _onHighlights = false;
    });
  }

  Future<void> _openHighlight(EbookAnnotation highlight) async {
    await openHighlightInReader(context, itemId: widget.itemId, cfi: highlight.cfi);
    // Highlights added, recolored or removed while reading.
    if (mounted) await _loadHighlights();
  }

  Widget _tab(String label, bool selected, VoidCallback onTap) {
    final cs = Theme.of(context).colorScheme;
    return RemoteTap(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: popupControl(
          context,
          fill: selected ? _accent.withValues(alpha: Tints.soft) : Colors.transparent,
          on: selected,
          keepFill: !selected,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(label, style: Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: selected ? _accent : cs.onSurfaceVariant,
        )),
      ),
    );
  }

  Widget _highlightList(TextTheme tt, ColorScheme cs, AppLocalizations l) => ListView.builder(
    controller: widget.scrollController, padding: const EdgeInsets.only(bottom: 24), itemCount: _highlights.length,
    itemBuilder: (ctx, i) {
      final h = _highlights[i];
      final hex = (h.color ?? HighlightColor.yellow).hex;
      final created = h.createdAt;
      final date = l.backupDateFormat(created.month, created.day, created.year);
      final chapter = h.chapter;
      final meta = chapter != null && chapter.isNotEmpty ? l.highlightsMeta(chapter, date) : date;
      final hasNote = h.note != null && h.note!.isNotEmpty;
      return ExpressiveListItem(index: i, count: _highlights.length, child: InkWell(
        onTap: () => _openHighlight(h),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Container(
            padding: const EdgeInsets.only(left: 10),
            decoration: BoxDecoration(
              border: Border(left: BorderSide(color: Color(int.parse('FF${hex.substring(1)}', radix: 16)), width: 3)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(h.selectedText ?? '', maxLines: 4, overflow: TextOverflow.ellipsis, style: tt.bodyMedium),
              if (hasNote) ...[
                const SizedBox(height: 4),
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.sticky_note_2_outlined, size: 14, color: cs.onSurfaceVariant.withValues(alpha: 0.7)),
                  const SizedBox(width: 4),
                  Expanded(child: Text(h.note!, maxLines: 2, overflow: TextOverflow.ellipsis,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant))),
                ]),
              ],
              const SizedBox(height: 4),
              Text(meta, style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
            ]),
          ),
        ),
      ));
    },
  );

  @override Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).bottomSheetTheme.backgroundColor,
        borderRadius: sheetCorners(context),
        border: Border(top: BorderSide(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.2), width: 1)),
      ),
      child: Column(children: [
        SheetHandle(child: Padding(padding: const EdgeInsets.symmetric(vertical: 12),
          child: Container(width: 40, height: 4, decoration: BoxDecoration(color: cs.onSurface.withValues(alpha: 0.24), borderRadius: BorderRadius.circular(2))))),
        SheetHeader(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Row(children: [
          if (_onHighlights) const SizedBox(width: 36) else RemoteTap(
            onTap: () {
              final next = _sort == 'newest' ? 'position'
                  : _sort == 'position' ? 'position_desc'
                  : 'newest';
              setState(() => _sort = next);
              PlayerSettings.setBookmarkSort(next);
              _load();
            },
            child: Tooltip(
              message: _sort == 'newest' ? l.bookmarksSortedByNewest
                  : _sort == 'position' ? l.bookmarksSortedByPosition
                  : l.bookmarksSortedByPositionReversed,
              child: Container(
                width: 36, height: 36,
                decoration: BoxDecoration(color: cs.onSurface.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(10)),
                child: Icon(
                  _sort == 'newest' ? Icons.schedule_rounded
                      : _sort == 'position' ? Icons.arrow_upward_rounded
                      : Icons.arrow_downward_rounded,
                  color: cs.onSurfaceVariant, size: 20,
                ),
              ),
            ),
          ),
          const Spacer(),
          if (_highlights.isEmpty)
            Text(l.bookmarks, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600))
          else ...[
            _tab(l.bookmarksTabBookmarks, !_onHighlights, () => setState(() => _onHighlights = false)),
            const SizedBox(width: 6),
            _tab(l.bookmarksTabHighlights, _onHighlights, () => setState(() => _onHighlights = true)),
          ],
          const Spacer(),
          if (_onHighlights) const SizedBox(width: 36) else RemoteTap(onTap: () => _addBookmark(), child: Container(
            width: 36, height: 36,
            decoration: popupControl(context, fill: _accent.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(10)),
            child: Icon(Icons.add_rounded, color: _accent, size: 20),
          )),
        ]))),
        const SizedBox(height: 8),
        Expanded(child: _onHighlights
            ? _highlightList(tt, cs, l)
            : _bookmarks == null
            ? const Center(child: AdaptiveSpinner(strokeWidth: 2))
            : _bookmarks!.isEmpty
                ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.bookmark_outline_rounded, size: 48, color: cs.onSurface.withValues(alpha: 0.1)),
                    const SizedBox(height: 12),
                    Text(l.noBookmarksYet, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                    // A remote has the Bookmark button's hold instead.
                    if (!AppPlatform.isTv) ...[
                      const SizedBox(height: 4),
                      Text(l.longPressBookmarkHint, style: tt.bodySmall?.copyWith(color: cs.onSurface.withValues(alpha: 0.24), fontSize: 11)),
                    ],
                  ]))
                : ListView.builder(
                    controller: widget.scrollController, padding: const EdgeInsets.only(bottom: 24), itemCount: _bookmarks!.length,
                    itemBuilder: (ctx, i) {
                      final bm = _bookmarks![i];
                      final hasNote = bm.note != null && bm.note!.isNotEmpty;
                      return ExpressiveListItem(index: i, count: _bookmarks!.length, child: InkWell(
                        onTap: () async {
                          final result = await showAdaptiveActionMenu<BookmarkDetailResult>(
                            context: ctx,
                            isScrollControlled: true,
                            showDragHandle: true,
                            backgroundColor:
                                Theme.of(ctx).bottomSheetTheme.backgroundColor,
                            shape: const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.vertical(top: Radius.circular(24)),
                            ),
                            builder: (_) => BookmarkDetailSheet(
                              itemId: widget.itemId,
                              episodeId: widget.episodeId,
                              bookmark: bm,
                              api: context.read<AuthProvider>().apiService,
                            ),
                          );
                          if (!ctx.mounted) return;
                          if (result == null || result.action != 'jump') {
                            _load(); // reflect any saved title/note/time edits
                            return;
                          }
                          final position = result.position;
                          final isActive = widget.player.currentItemId == widget.itemId &&
                              (widget.episodeId == null ||
                                  widget.player.currentEpisodeId == widget.episodeId);
                          Navigator.pop(ctx); // Close bookmark sheet first
                          if (isActive || _isCasting) {
                            final seekDur = Duration(seconds: position.round());
                            if (_isCasting) {
                              JumpUndo.around(() => ChromecastService().seekTo(seekDur), casting: true);
                            } else {
                              await JumpUndo.around(() => widget.player.seekTo(seekDur));
                              if (!widget.player.isPlaying) widget.player.play();
                            }
                          } else {
                            await _startPlaybackAt(position);
                          }
                        },
                        onLongPress: () => _editBookmark(bm),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Icon(Icons.bookmark_rounded, size: 20, color: Theme.of(context).colorScheme.onSurfaceVariant),
                            ),
                            const SizedBox(width: 12),
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(bm.title, maxLines: 1, overflow: TextOverflow.ellipsis,
                                style: tt.bodyMedium?.copyWith(color: cs.onSurface.withValues(alpha: 0.7))),
                              const SizedBox(height: 2),
                              Text(bm.formattedAt(_displaySpeed), style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                              if (hasNote) ...[
                                const SizedBox(height: 4),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: cs.onSurface.withValues(alpha: 0.04),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(bm.note!, maxLines: 3, overflow: TextOverflow.ellipsis,
                                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, fontSize: 11, height: 1.4)),
                                ),
                              ],
                            ])),
                            const SizedBox(width: 8),
                            IconButton(
                              key: ValueKey('bookmark-delete-${bm.id}'),
                              tooltip: l.delete,
                              onPressed: () => _confirmDeleteBookmark(bm),
                              padding: const EdgeInsets.all(12),
                              constraints: const BoxConstraints.tightFor(
                                width: 48,
                                height: 48,
                              ),
                              icon: Icon(
                                Icons.delete_outline_rounded,
                                size: 22,
                                color: cs.onSurface.withValues(alpha: 0.35),
                              ),
                            ),
                          ]),
                        ),
                      ));
                    })),
      ]),
    );
  }

  Future<void> _confirmDeleteBookmark(Bookmark bookmark) async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.deleteBookmarkQuestion),
        content: Text(l.bookmarksJumpShortContent(
          bookmark.title,
          bookmark.formattedAt(_displaySpeed),
        )),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l.delete, style: TextStyle(color: Colors.red.shade300)),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;
    await BookmarkService().deleteBookmark(
      itemId: widget._key,
      bookmarkId: bookmark.id,
      api: AudioPlayerService().currentApi,
    );
    if (mounted) await _load();
  }

  bool get _isCasting {
    final cast = ChromecastService();
    return cast.isCasting && cast.castingItemId == widget.itemId;
  }

  Future<void> _startPlaybackAt(double positionSeconds) async {
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return;
    final lib = context.read<LibraryProvider>();
    final player = widget.player;
    final fullItem = await api.getLibraryItem(widget.itemId);
    if (fullItem == null) return;
    final media = fullItem['media'] as Map<String, dynamic>? ?? {};
    final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
    final title = metadata['title'] as String? ?? '';
    var author = metadata['authorName'] as String? ?? '';
    final coverUrl = lib.getCoverUrl(widget._key);
    var duration = (media['duration'] is num) ? (media['duration'] as num).toDouble() : 0.0;
    var chapters = (media['chapters'] as List<dynamic>?) ?? [];
    // A podcast bookmark belongs to one episode, so play that episode - its
    // own duration and chapters, not the show's.
    String? episodeTitle;
    final epId = widget.episodeId;
    if (epId != null) {
      final ep = ((media['episodes'] as List<dynamic>?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .where((e) => e['id'] == epId)
          .firstOrNull;
      if (ep == null) return;
      episodeTitle = ep['title'] as String?;
      if (author.isEmpty) author = title; // the show stands in for the author
      duration = (ep['duration'] as num?)?.toDouble() ??
          ((ep['audioFile'] as Map<String, dynamic>?)?['duration'] as num?)?.toDouble() ??
          0.0;
      chapters = (ep['chapters'] as List<dynamic>?) ?? const [];
    }
    await player.playItem(
      api: api, itemId: widget.itemId,
      title: episodeTitle ?? title, author: author, coverUrl: coverUrl,
      totalDuration: duration, chapters: chapters,
      episodeId: epId, episodeTitle: episodeTitle,
      startTime: positionSeconds, forceStartTime: true,
      libraryId: fullItem['libraryId'] as String?,
    );
    AppShell.goToAbsorbingGlobal();
  }

  Future<void> _addBookmark() async {
    final l = AppLocalizations.of(context)!;
    final cast = ChromecastService();
    final pos = _isCasting
        ? cast.castPosition.inMilliseconds / 1000.0
        : widget.player.position.inMilliseconds / 1000.0;

    // Default title is the current chapter name, or a plain "Bookmark". No
    // timestamp in the title: the stored raw time would disagree with the
    // speed-adjusted display here, and an adjusted one would disagree with the
    // ABS web UI, which only knows raw times.
    final chapters = _isCasting ? cast.castingChapters : widget.player.chapters;
    String defaultTitle = l.bookmark;
    for (final ch in chapters) {
      final cm = ch as Map<String, dynamic>;
      final cs = (cm['start'] as num?)?.toDouble() ?? 0;
      final ce = (cm['end'] as num?)?.toDouble() ?? 0;
      if (pos >= cs && pos < ce) { defaultTitle = cm['title'] as String? ?? defaultTitle; break; }
    }

    final titleC = TextEditingController(text: defaultTitle);
    final noteC = TextEditingController();
    final result = await showDialog<Map<String, String>>(context: context, builder: (ctx) => AlertDialog(
      scrollable: true,
      title: Text(l.addBookmark),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          RemoteTextField(controller: titleC, autofocus: true, decoration: InputDecoration(labelText: l.titleLabel, border: const OutlineInputBorder())),
          const SizedBox(height: 12),
          RemoteTextField(
            controller: noteC,
            minLines: 3,
            maxLines: 8,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l.noteOptionalLabel, border: const OutlineInputBorder(), alignLabelWithHint: true),
          ),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, {'title': titleC.text, 'note': noteC.text}), child: Text(l.save)),
      ],
    ));
    if (result != null && result['title']!.isNotEmpty) {
      final note = result['note']?.isNotEmpty == true ? result['note'] : null;
      await BookmarkService().addBookmark(itemId: widget._key, positionSeconds: pos, title: result['title']!, note: note, api: AudioPlayerService().currentApi ?? (mounted ? context.read<AuthProvider>().apiService : null));
      _load();
    }
  }

  Future<void> _editBookmark(Bookmark bm) async {
    final l = AppLocalizations.of(context)!;
    final titleC = TextEditingController(text: bm.title);
    final noteC = TextEditingController(text: bm.note ?? '');
    final result = await showDialog<Map<String, String>>(context: context, builder: (ctx) => AlertDialog(
      scrollable: true,
      title: Text(l.editBookmark),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: titleC, decoration: InputDecoration(labelText: l.titleLabel, border: const OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(
            controller: noteC,
            minLines: 4,
            maxLines: 10,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l.noteOptionalLabel, border: const OutlineInputBorder(), alignLabelWithHint: true),
          ),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, {'title': titleC.text, 'note': noteC.text}), child: Text(l.save)),
      ],
    ));
    if (result != null && result['title']!.isNotEmpty) {
      await BookmarkService().updateBookmark(
        itemId: widget._key, bookmarkId: bm.id,
        title: result['title']!, note: result['note']?.isNotEmpty == true ? result['note'] : null,
        api: AudioPlayerService().currentApi,
      );
      _load();
    }
  }
}

// ─── MORE MENU SHEET (with edit/reorder mode) ────────────────

class MoreMenuSheet extends StatefulWidget {
  /// How many buttons the card can show: seven in the bar with More, nine
  /// otherwise.
  final int limit;
  // Opened from the bar, which always ends with More.
  final bool bar;
  final List<String> overflowIds;
  final List<String> allIds;
  final int visibleCount;
  final Color accent;
  final Widget Function(String id) buildItem;
  final void Function(List<String>, int) onReorder;
  // The transcript slot reads Read along on a card whose book has an epub.
  final bool readAlongLabel;
  // Opened from the desktop player, whose row always has icons with names
  // under them and More in it.
  final bool desktopRow;
  const MoreMenuSheet({super.key, required this.overflowIds, required this.allIds, this.visibleCount = 4, required this.accent, required this.buildItem, required this.onReorder, this.readAlongLabel = false, this.desktopRow = false, this.limit = 9, this.bar = false});
  @override State<MoreMenuSheet> createState() => _MoreMenuSheetState();
}

class _MoreMenuSheetState extends State<MoreMenuSheet> {
  // Under the Tonal background the accent is the one made to read on
  // the pop-up's color.
  Color get _accent => popupAccent(context, widget.accent);

  bool _editing = false;
  late List<String> _order;
  late int _visibleCount;
  bool _iconsOnly = false;
  bool _moreInline = false;
  // The saved setting; the bar has More whatever it says.
  bool _moreSaved = false;

  @override
  void initState() {
    super.initState();
    _order = List.from(widget.allIds);
    _visibleCount = math.min(widget.visibleCount, widget.limit);
    _loadToggles();
  }

  void _loadToggles() async {
    final io = await PlayerSettings.getCardIconsOnly();
    final saved = await PlayerSettings.getCardMoreInline();
    final mi = widget.desktopRow || widget.bar || saved;
    if (mounted) setState(() {
      _iconsOnly = io; _moreInline = mi; _moreSaved = saved;
      if (widget.bar) {
        _moreLastShown();
      } else if (mi && !_order.contains('_more')) {
        final insertAt = (_visibleCount >= widget.limit ? widget.limit - 1 : _visibleCount).clamp(0, _order.length);
        _order.insert(insertAt, '_more');
        _visibleCount = (_visibleCount < widget.limit ? _visibleCount + 1 : widget.limit);
      }
    });
  }

  /// The bar always ends with More, so it is the last one shown here too.
  void _moreLastShown() {
    final at = _order.indexOf('_more');
    if (at >= 0) {
      _order.removeAt(at);
      if (at < _visibleCount) _visibleCount--;
    }
    _visibleCount = _visibleCount.clamp(1, math.min(widget.limit - 1, _order.length));
    _order.insert(_visibleCount, '_more');
    _visibleCount++;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    if (_editing) return _buildEditMode(cs, tt);
    return _buildNormalMode(cs, tt);
  }

  Widget _buildNormalMode(ColorScheme cs, TextTheme tt) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).bottomSheetTheme.backgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.2), width: 1)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SheetHandle(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: cs.onSurface.withValues(alpha: 0.24), borderRadius: BorderRadius.circular(2)))),
                  Align(
                    alignment: Alignment.centerRight,
                    child: RemoteTap(
                      onTap: () => setState(() => _editing = true),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Icon(Icons.edit_rounded, size: 18, color: cs.onSurface.withValues(alpha: 0.5)),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              // Overflow actions as a responsive pill grid (matches the book
              // menu): 3 across normally, 2 on a narrow screen or large font
              // scale, with cell height that tracks the text scale.
              LayoutBuilder(builder: (ctx, constraints) {
                final connected = ExpressiveListItem.on;
                final gap = connected ? connectedGap : 10.0;
                final textScale = MediaQuery.textScalerOf(context).scale(1.0);
                final cols = (constraints.maxWidth < 340 || textScale >= 1.3) ? 2 : 3;
                // A hair under an even share, so rounding never wraps a row early.
                final cellW = (constraints.maxWidth - gap * (cols - 1)) / cols - 0.01;
                final cellH = (cols == 2 ? 72.0 : 80.0) * textScale.clamp(1.0, 1.7) + 8;
                final ids = widget.overflowIds;
                return Wrap(spacing: gap, runSpacing: gap, children: [
                  for (var i = 0; i < ids.length; i++)
                    SizedBox(
                      width: cellW,
                      height: cellH,
                      child: connected
                          ? ExpressiveCell(
                              corners: connectedCorners(i, ids.length, columns: cols)
                                  .resolve(Directionality.of(context)),
                              child: widget.buildItem(ids[i]),
                            )
                          : widget.buildItem(ids[i]),
                    ),
                ]);
              }),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEditMode(ColorScheme cs, TextTheme tt) {
    final l = AppLocalizations.of(context)!;
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.75),
      decoration: BoxDecoration(
        color: Theme.of(context).bottomSheetTheme.backgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.2), width: 1)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 0),
              child: Row(children: [
                Text(l.editLayout, style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.check_rounded, color: _accent),
                  onPressed: () {
                    // Ensure _more stays in visible zone
                    final moreIdx = _order.indexOf('_more');
                    if (moreIdx >= 0 && moreIdx >= _visibleCount) {
                      _order.remove('_more');
                      final insertAt = (_visibleCount >= widget.limit ? widget.limit - 1 : _visibleCount - 1).clamp(0, _order.length);
                      _order.insert(insertAt, '_more');
                    }
                    if (widget.desktopRow) PlayerSettings.setCardMoreInline(true);
                    final order = List<String>.from(_order);
                    var shown = _visibleCount;
                    // The bar's More is its own: the other shapes keep theirs
                    // switched off.
                    final barMore = widget.bar && !_moreSaved ? order.indexOf('_more') : -1;
                    if (barMore >= 0) {
                      order.removeAt(barMore);
                      if (barMore < shown) shown--;
                    }
                    widget.onReorder(order, shown);
                    Navigator.pop(context);
                  },
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  widget.bar ? l.cardLayoutLimitBar(widget.limit) : l.cardLayoutLimit(widget.limit),
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
              child: Wrap(spacing: 8, runSpacing: 4, children: [
                // The bar is icons only already.
                if (!widget.bar)
                FilterChip(
                  label: Text(l.cardIconsOnlyChip, style: const TextStyle(fontSize: 12)),
                  selected: _iconsOnly,
                  onSelected: (v) { setState(() => _iconsOnly = v); PlayerSettings.setCardIconsOnly(v); },
                  selectedColor: _accent.withValues(alpha: Tints.strong),
                  checkmarkColor: _accent,
                  visualDensity: VisualDensity.compact,
                ),
                // The bar always has More in it.
                if (!widget.desktopRow && !widget.bar)
                FilterChip(
                  label: Text(l.cardMoreInGridChip, style: const TextStyle(fontSize: 12)),
                  selected: _moreInline,
                  onSelected: (v) {
                    setState(() {
                      _moreInline = v;
                      if (v && !_order.contains('_more')) {
                        // Insert _more as last visible slot, pushing that button to hidden if at cap
                        final insertAt = (_visibleCount >= widget.limit ? widget.limit - 1 : _visibleCount).clamp(0, _order.length);
                        _order.insert(insertAt, '_more');
                        _visibleCount = (_visibleCount < widget.limit ? _visibleCount + 1 : widget.limit);
                      } else if (!v && _order.contains('_more')) {
                        final idx = _order.indexOf('_more');
                        _order.remove('_more');
                        if (idx < _visibleCount) _visibleCount--;
                        if (_visibleCount < 1) _visibleCount = 1;
                      }
                    });
                    PlayerSettings.setCardMoreInline(v);
                  },
                  selectedColor: _accent.withValues(alpha: Tints.strong),
                  checkmarkColor: _accent,
                  visualDensity: VisualDensity.compact,
                ),
              ]),
            ),
            if (AppPlatform.isTv)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                child: Text(l.tvLayoutHint, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ),
            const SizedBox(height: 4),
            Flexible(
              child: ReorderableListView.builder(
                shrinkWrap: true,
                buildDefaultDragHandles: false,
                onReorderStart: (_) => Haptics.medium(),
                proxyDecorator: (child, index, animation) {
                  return AnimatedBuilder(
                    animation: animation,
                    builder: (context, child) => Material(
                      elevation: 4,
                      borderRadius: BorderRadius.circular(12),
                      color: cs.surfaceContainer,
                      child: child,
                    ),
                    child: child,
                  );
                },
                // +1 slot for the section divider, rendered as its own non-draggable item
                // at index == _visibleCount. Giving the divider its own slot lets users drop
                // at the top of hidden / bottom of visible without the `newIdx--` adjustment
                // swallowing the drop zone, and keeps the section header from dragging along
                // with the first hidden item.
                itemCount: _order.length + 1,
                onReorder: _reorder,
                itemBuilder: (context, i) => _editRow(context, i, cs, tt, l),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // On a TV, where nothing can be dragged: OK picks a button up, up and down
  // move it a place at a time (across the line into or out of the menu
  // too), and OK puts it down.
  final _rowFocus = <String, FocusNode>{};
  String? _carrying;
  // The hold that picked a button up ends with a release; that one doesn't
  // put it straight back down.
  String? _justPicked;

  @override
  void dispose() {
    for (final n in _rowFocus.values) {
      n.dispose();
    }
    super.dispose();
  }

  void _step(int i, int dir) {
    final id = _carrying;
    if (id == null) return;
    final last = _order.length; // the divider adds one slot
    if (dir < 0 && i == 0) return;
    if (dir > 0 && i >= last) return;
    _reorder(i, dir < 0 ? i - 1 : i + 2);
    WidgetsBinding.instance.addPostFrameCallback((_) => _rowFocus[id]?.requestFocus());
  }

  void _reorder(int oldIdx, int newIdx) {
                  // Divider is not draggable, so oldIdx should never equal _visibleCount.
                  if (oldIdx == _visibleCount) return;
                  if (newIdx > oldIdx) newIdx--;
                  setState(() {
                    // Build a combined list with a sentinel at the divider position,
                    // simulate the move, then derive new _order and _visibleCount
                    // from where the sentinel lands.
                    const div = '__DIV__';
                    final combined = <String>[];
                    for (int i = 0; i <= _order.length; i++) {
                      if (i == _visibleCount) combined.add(div);
                      if (i < _order.length) combined.add(_order[i]);
                    }
                    final moved = combined.removeAt(oldIdx);
                    final insertAt = newIdx.clamp(0, combined.length);
                    combined.insert(insertAt, moved);

                    final newDivIdx = combined.indexOf(div);
                    combined.removeAt(newDivIdx);

                    // At least one shown, More among the shown ones, and no more than fit.
                    int newVisible = newDivIdx;
                    if (newVisible < (widget.bar ? 2 : 1)) return;
                    if (newVisible > widget.limit) return;
                    if (newVisible > combined.length) newVisible = combined.length;
                    final moreIdx = combined.indexOf('_more');
                    if (moreIdx != -1 && moreIdx >= newVisible) return;

                    _order
                      ..clear()
                      ..addAll(combined);
                    _visibleCount = newVisible;
                    if (widget.bar) {
                      _order.remove('_more');
                      _order.insert(_visibleCount - 1, '_more');
                    }
                  });
  }

  Widget _editRow(BuildContext context, int i, ColorScheme cs, TextTheme tt, AppLocalizations l) {
                  // Divider slot - rendered as its own non-draggable list item.
                  if (i == _visibleCount) {
                    return Padding(
                      key: const ValueKey('__DIV__'),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      child: Row(children: [
                        Expanded(child: Divider(color: cs.onSurface.withValues(alpha: 0.12))),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(_moreInline ? l.cardLayoutHidden : l.inMenu,
                            style: tt.labelSmall?.copyWith(color: cs.onSurface.withValues(alpha: 0.4))),
                        ),
                        Expanded(child: Divider(color: cs.onSurface.withValues(alpha: 0.12))),
                      ]),
                    );
                  }

                  final orderIdx = i < _visibleCount ? i : i - 1;
                  final id = _order[orderIdx];
                  final isMore = id == '_more';
                  final def = isMore ? null : buttonDefById(id);
                  if (def == null && !isMore) return SizedBox.shrink(key: ValueKey(id));

                  final isOnCard = orderIdx < _visibleCount;
                  final carried = _carrying == id;

                  final row = Padding(
                    key: AppPlatform.isTv ? null : ValueKey(id),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: carried
                            ? _accent.withValues(alpha: 0.3)
                            : isOnCard ? _accent.withValues(alpha: 0.08) : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: AppPlatform.isTv && (_rowFocus[id]?.hasFocus ?? false)
                            ? Border.all(color: cs.onSurface, width: 2)
                            : null,
                      ),
                      child: Row(children: [
                        Icon(
                          isMore
                              ? Icons.more_horiz_rounded
                              : (id == 'lyrics' && widget.readAlongLabel ? Icons.auto_stories_rounded : def!.icon),
                          size: 20,
                          color: id == 'remove' ? Colors.red.shade300 : cs.onSurface.withValues(alpha: 0.7)),
                        const SizedBox(width: 12),
                        Expanded(child: Text(
                          isMore
                              ? l.more
                              : (id == 'lyrics' && widget.readAlongLabel ? l.readAlong : localizedCardButtonLabel(l, def!)),
                          style: tt.bodyMedium)),
                        if (isOnCard)
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Text('${orderIdx + 1}', style: tt.labelSmall?.copyWith(color: _accent, fontWeight: FontWeight.w700)),
                          ),
                        if (AppPlatform.isTv)
                          Icon(carried ? Icons.unfold_more_rounded : Icons.drag_handle_rounded,
                              size: 20, color: carried ? _accent : cs.onSurface.withValues(alpha: 0.3))
                        else
                          ReorderableDragStartListener(
                            index: i,
                            child: Icon(Icons.drag_handle_rounded, size: 20, color: cs.onSurface.withValues(alpha: 0.3)),
                          ),
                      ]),
                    ),
                  );
                  if (!AppPlatform.isTv) return row;
                  return Focus(
                    key: ValueKey(id),
                    focusNode: _rowFocus.putIfAbsent(id, () => FocusNode(debugLabel: 'layout $id')),
                    onFocusChange: (has) => setState(() {
                      if (!has && _carrying == id) _carrying = null;
                    }),
                    onKeyEvent: (_, event) {
                      final k = event.logicalKey;
                      if (RemoteOk.isOk(k)) {
                        // Hold picks it up; a press puts it down.
                        if (event is KeyRepeatEvent && !carried && _carrying == null) {
                          setState(() => _carrying = id);
                        } else if (event is KeyUpEvent && carried && _justPicked != id) {
                          setState(() => _carrying = null);
                        }
                        if (event is KeyRepeatEvent) _justPicked = id;
                        if (event is KeyUpEvent) _justPicked = null;
                        return KeyEventResult.handled;
                      }
                      if (event is! KeyDownEvent && event is! KeyRepeatEvent) return KeyEventResult.ignored;
                      if (carried && (k == LogicalKeyboardKey.arrowUp || k == LogicalKeyboardKey.arrowDown)) {
                        _step(i, k == LogicalKeyboardKey.arrowUp ? -1 : 1);
                        return KeyEventResult.handled;
                      }
                      return KeyEventResult.ignored;
                    },
                    child: row,
                  );
  }
}

// ═══════════════════════════════════════════════════════════════
// Shared action delegate for absorbing card & expanded card
// Eliminates duplicated button/sheet logic between the two.
// ═══════════════════════════════════════════════════════════════

class CardActionDelegate {
  final BuildContext context;
  final AudioPlayerService player;
  final Map<String, dynamic> item;
  final String itemId;
  final String? episodeId;
  final String? libraryId;
  final bool isPodcastEpisode;
  final String title;
  final String? author;
  final String? coverUrl;
  final double duration;
  final double effectiveDuration;
  final List<dynamic> chapters;
  final Map<String, dynamic>? recentEpisode;
  final bool isActive;
  final bool isPlaybackActive;
  final bool isCastingThis;
  final bool speedAdjustedTime;
  final double savedSpeed;
  final int visibleCount;
  final bool iconsOnly;
  final bool moreInline;
  final List<String> buttonOrder;
  /// Off on the desktop player, which has the chapters in its side panel.
  final bool showChaptersAction;
  /// The desktop player, which always carries More among its buttons.
  final bool desktopRow;
  /// Round buttons with their names under them in place of the pill grid.
  final bool roundButtons;
  /// One bar of icons, five at most, in place of the pill grid.
  final bool barButtons;
  final VoidCallback removeFromAbsorbing;
  final VoidCallback? onRemoveExtra;
  final void Function(List<String>, int) onReorder;
  final bool isEbookPdf;
  // An epub beside the audio turns the live transcript button into Read
  // along: the reader lights the book's own words instead of a card overlay.
  final bool isEbookEpub;
  final VoidCallback? onEbookTap;
  final VoidCallback? onFindInEbookTap;
  final VoidCallback? onReadAlongTap;

  /// The words of a narrated book's EPUB, from the book's details, for the
  /// card to show. Null leaves Read along to the reader.
  final Future<List<TranscriptLine>?> Function(Map<String, dynamic> item)? bookWords;

  /// The card has the words up, with its buttons folded away: More lists
  /// every one of them.
  final bool allInMore;

  CardActionDelegate({
    required this.context,
    required this.player,
    required this.item,
    required this.itemId,
    this.episodeId,
    this.libraryId,
    this.isPodcastEpisode = false,
    required this.title,
    this.author,
    this.coverUrl,
    required this.duration,
    required this.effectiveDuration,
    required this.chapters,
    this.recentEpisode,
    required this.isActive,
    required this.isPlaybackActive,
    required this.isCastingThis,
    required this.speedAdjustedTime,
    required this.savedSpeed,
    required this.visibleCount,
    this.iconsOnly = false,
    this.moreInline = false,
    required this.buttonOrder,
    this.showChaptersAction = true,
    this.desktopRow = false,
    this.roundButtons = false,
    this.barButtons = false,
    required this.removeFromAbsorbing,
    this.onRemoveExtra,
    required this.onReorder,
    this.isEbookPdf = false,
    this.isEbookEpub = false,
    this.onEbookTap,
    this.onFindInEbookTap,
    this.onReadAlongTap,
    this.bookWords,
    this.allInMore = false,
  });

  String get _wordsKey => episodeId != null ? '$itemId-$episodeId' : itemId;

  bool get _wordsShowing => LyricsService.instance.isOn && LyricsService.instance.activeKey == _wordsKey;

  // TV has only the reader for this. The workspace player shows the words
  // over its cover.
  bool get _wordsOnCard => !AppPlatform.isTv && bookWords != null;

  /// Read along: the words on the card itself. A book that reads itself aloud
  /// has them ready, any other book's are transcribed.
  Future<void> _tapReadAlong() async {
    if (!_wordsOnCard) {
      onReadAlongTap?.call();
      return;
    }
    if (!_wordsShowing && await PlayerSettings.getReadAlongInReader()) {
      onReadAlongTap?.call();
      return;
    }
    if (!context.mounted) return;
    await _followOrTranscribe();
  }

  static bool _lookingForWords = false;

  /// The words from the book's narrated EPUB when it has one that goes with
  /// its audio, and a transcript for any other book.
  Future<void> _followOrTranscribe() async {
    if (_wordsShowing || episodeId != null || !_wordsOnCard) return _toggleLyrics();
    // Still looking from a tap before. Turned off since, a new tap starts
    // again rather than doing nothing until that one gives up.
    if (_lookingForWords && LyricsService.instance.isOn) return;
    _lookingForWords = true;
    final l = AppLocalizations.of(context)!;
    final narrated = _narratedEbook;
    final api = context.read<AuthProvider>().apiService;
    Future<Map<String, dynamic>?> look() => NarrationService.instance.itemToFollow(api, itemId);
    try {
      // A book known to have one starts at once and looks while it does.
      final known = narrated || hasReadAlongEbook(item) || NarrationService.readAlongBesideAudio(item);
      final book = known ? null : await look();
      if (!context.mounted) return;
      if (known || book != null) {
        if (!await _loadHere()) return;
        Future<List<TranscriptLine>?> words() async {
          final from = book ?? await look() ?? (narrated ? item : null);
          return from == null ? null : bookWords!(from);
        }

        if (await LyricsService.instance.followBook(words) || !context.mounted) return;
        if (narrated) {
          showOverlayToast(context, l.lyricsNoWords, icon: Icons.auto_stories_rounded);
          return;
        }
      }
    } finally {
      _lookingForWords = false;
    }
    // A browser can't transcribe, so a book with no words of its own opens
    // in the reader there.
    if (kIsWeb) {
      onReadAlongTap?.call();
      return;
    }
    return _toggleLyrics();
  }

  /// Has this card's book loaded in the player, paused when it wasn't.
  Future<bool> _loadHere() async {
    if (LyricsService.playerKey() == _wordsKey) return true;
    if (!context.mounted) return false;
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return false;
    final error = await player.playItem(
      api: api,
      itemId: itemId,
      episodeId: episodeId,
      title: title,
      author: author ?? '',
      coverUrl: coverUrl,
      totalDuration: duration,
      chapters: chapters,
      libraryId: item['libraryId'] as String?,
      loadOnly: true,
    );
    if (error == null) return true;
    if (context.mounted) showOverlayToast(context, error, icon: Icons.error_outline_rounded);
    return false;
  }

  bool get _readAlongInstead =>
      isEbookEpub && episodeId == null && onReadAlongTap != null;

  Map<String, dynamic> get _media => item['media'] as Map<String, dynamic>? ?? {};

  /// A book whose audio is its EPUB's narration: Read already opens on the
  /// sentence being heard, so Find in ebook would be the same button twice.
  bool get _narratedEbook {
    if (episodeId != null) return false;
    if (NarratedBooks.contains(itemId) || _media['narration'] != null) return true;
    // A BookOrbit card's book can arrive without its files; the narration
    // looked up when it played or opened says so either way.
    final api = context.read<AuthProvider>().apiService;
    return api is BookOrbitApiService && api.knownNarrated(itemId);
  }

  /// The saved button order, less what this book has no use for.
  List<String> get _shownOrder {
    final narrated = _narratedEbook;
    final audnext = context.read<AuthProvider>().isAudnext;
    return buttonOrder.where((id) {
      if (audnext && const {'cast', 'download', 'lyrics', 'findinebook'}.contains(id)) return false;
      if (!showChaptersAction && id == 'chapters') return false;
      if (narrated && id == 'findinebook') return false;
      // A TV can't make a transcript, so read along shows only for a book
      // whose EPUB carries its own narration timings.
      if (AppPlatform.isTv && id == 'lyrics') return narrated && _readAlongInstead;
      return true;
    }).toList();
  }

  /// Which episode the bookmark surfaces belong to. A card that knows its own
  /// episode wins; an active podcast card falls back to what is playing.
  String? get _bookmarkEpisodeId =>
      episodeId ?? (isPodcastEpisode ? player.currentEpisodeId : null);

  int get visibleButtonCount => visibleCount;

  /// Whether [id] is one of the buttons on the card, not one in More.
  bool showsOnCard(String id) {
    if (allInMore) return false;
    return barButtons ? _barIds.contains(id) : _shownOrder.take(visibleCount).contains(id);
  }

  /// Toggle the live transcript (lyrics) overlay for whatever is loaded in
  /// the player. Guards mirror the other transcription entry points.
  Future<void> _toggleLyrics() async {
    final l = AppLocalizations.of(context)!;
    if (LyricsService.instance.isOn) {
      final here = _wordsShowing;
      LyricsService.instance.disable();
      if (here) return;
    }
    if (!await PlayerSettings.getTranscriptionEnabled()) {
      if (context.mounted) {
        showOverlayToast(context, l.transcriptionDisabledHint,
            icon: Icons.record_voice_over_rounded);
      }
      return;
    }
    if (!TranscriptionService.instance.canTranscribeBook(_wordsKey)) {
      if (context.mounted) {
        await promptDownloadForTranscription(context,
            itemId: itemId,
            episodeId: episodeId,
            title: title,
            author: author,
            coverUrl: coverUrl);
      }
      return;
    }
    // One-time expectation setting: what this does, why to let the head
    // start build before pressing play, and the battery cost.
    if (!await PlayerSettings.getLyricsIntroShown()) {
      if (!context.mounted) return;
      final go = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: const Icon(Icons.subtitles_rounded),
          title: Text(l.lyricsMode),
          content: Text(l.lyricsIntroBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l.lyricsTurnOn),
            ),
          ],
        ),
      );
      if (go != true) return;
      await PlayerSettings.setLyricsIntroShown();
    }
    // The transcript is for THIS card's book. When something else (or
    // nothing) is loaded, load it paused with no session - the runway builds
    // while it sits ready, and pressing play is still the user's move.
    if (!await _loadHere()) return;
    await LyricsService.instance.enableForCurrent();
  }

  // Predefined row groupings per button count.
  // Labels: max 3 per row. Icons: max 4 per row (5 allowed at count=5).
  static const _labelRows = <int, List<int>>{
    1: [1], 2: [2], 3: [3], 4: [2, 2], 5: [2, 3],
    6: [3, 3], 7: [2, 2, 3], 8: [2, 3, 3], 9: [3, 3, 3],
  };
  static const _iconRows = <int, List<int>>{
    1: [1], 2: [2], 3: [3], 4: [4], 5: [5], 6: [3, 3],
    7: [3, 4], 8: [4, 4], 9: [3, 3, 3],
  };

  static List<int> _balancedRows(int count, int maxPerRow) {
    final rowCount = (count / maxPerRow).ceil();
    final baseSize = count ~/ rowCount;
    final largerRows = count % rowCount;
    return <int>[
      for (int row = 0; row < rowCount; row++)
        row < rowCount - largerRows ? baseSize : baseSize + 1,
    ];
  }

  List<Widget> buildButtonGrid(
    Color accent,
    TextTheme tt, {
    bool showAll = false,
    double drawnScale = 1,
  }) {
    final count = visibleButtonCount;
    final order = _shownOrder;
    final ids = order
        .take(showAll ? order.length : count)
        .where((id) => !showAll || id != '_more')
        .where((id) => !showAll || buttonDefById(id) != null)
        .toList();
    if (!showAll && barButtons) return [buildBarActions(accent, tt)];
    if (!showAll && roundButtons) return [buildRoundActions(accent, tt, drawnScale: drawnScale)];
    if (desktopRow && !showAll && !ids.contains('_more')) ids.add('_more');
    final n = ids.length;
    if (n == 0) return [];

    final compact = false;
    final short = iconsOnly || n >= 3;

    final table = iconsOnly ? _iconRows : _labelRows;
    final rowSizes = showAll
        ? _balancedRows(n, iconsOnly ? 5 : 3)
        : table[n] ?? _labelRows[n] ?? [n];

    final rows = <Widget>[];
    int offset = 0;
    for (int r = 0; r < rowSizes.length; r++) {
      if (r > 0) rows.add(const SizedBox(height: 6));
      final rowLen = rowSizes[r];
      final rowSlots = ids.sublist(offset, (offset + rowLen).clamp(0, n));
      offset += rowLen;

      final slots = [
        for (int c = 0; c < rowSlots.length; c++)
          KeyedSubtree(
            key: ValueKey('card-action-${rowSlots[c]}'),
            child: rowSlots[c] == '_more'
                ? _buildInlineMoreButton(
                    accent,
                    compact: compact,
                    short: short,
                  )
                : buildCardButton(
                    rowSlots[c],
                    accent,
                    tt,
                    compact: compact,
                    short: short,
                    iconsOnly: iconsOnly,
                  ),
          ),
      ];
      // The row's buttons join up into one connected group, everywhere. Only
      // the Expressive look has the one under the finger widen.
      final sleepAt = rowSlots.indexOf('sleep');
      Widget row = slots.length > 1
          ? (expressiveNotifier.value && sleepAt >= 0
              ? _TimerGrowRow(sleepIndex: sleepAt, cardActive: isPlaybackActive, children: slots)
              : ExpressiveButtonRow(widen: expressiveNotifier.value, children: slots))
          : Row(children: [Expanded(child: slots.first)]);

      // Center single-button rows at 1/3 width
      if (rowSlots.length == 1 && n == 1) {
        row = FractionallySizedBox(widthFactor: 0.34, child: row);
      }

      rows.add(row);
    }
    return rows;
  }

  /// The name under a round button, where the long ones would be cut off.
  String _roundName(String id, AppLocalizations l) => switch (id) {
        'wake' => l.roundNameWake,
        'findinebook' => l.roundNameFind,
        'lyrics' when !_readAlongInstead => l.roundNameTranscript,
        _ => _shortLabel(id, l),
      };

  String _shortLabel(String id, AppLocalizations l) => switch (id) {
        'speed' => l.speed,
        'sleep' => l.timer,
        'bookmarks' => l.bookmarks,
        'details' => l.details,
        'equalizer' => l.equalizerShort,
        'cast' => l.cast,
        'airplay' => 'AirPlay',
        'history' => l.historyShort,
        'remove' => l.remove,
        'car' => l.carModeTitle,
        'notes' => l.notes,
        'wake' => l.keepScreenOn,
        'download' => l.download,
        'ebook' => l.readEbook,
        'findinebook' => l.findInEbook,
        'lyrics' => _readAlongInstead ? l.readAlong : l.lyricsMode,
        'night' => l.tvNightMode,
        'chapters' => l.chapters,
        _ => '',
      };

  /// The buttons chosen to show on the card, in their saved order, as round
  /// buttons with their names under them: up to five in a row, the rest on
  /// rows of their own. "Icons only" leaves the names off. More sits where
  /// it was put; the desktop player always has it, at the end if nowhere else.
  /// [drawnScale] is how much bigger the full player draws them, which it
  /// does by handing them that much less width.
  Widget buildRoundActions(Color accent, TextTheme tt, {double drawnScale = 1}) {
    final l = AppLocalizations.of(context)!;
    final ids = _shownOrder
        .take(visibleButtonCount)
        .where((id) => id == '_more' || buttonDefById(id) != null)
        .toList();
    if (desktopRow && !ids.contains('_more')) ids.add('_more');
    if (ids.isEmpty) return const SizedBox.shrink();
    final big = desktopRow || MediaQuery.sizeOf(context).height > 700;
    final fullSide = big ? 48.0 : 42.0;
    // The gray comes from where the name sits, which is inside the card's
    // own colors. This builder's context is above them.
    Widget name(String text, {Color? color}) => Builder(
          builder: (nameContext) => Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: big ? 12 : 11,
              fontWeight: color == null ? FontWeight.w500 : FontWeight.w700,
              color: color ?? Theme.of(nameContext).colorScheme.onSurfaceVariant,
              fontFeatures: color == null ? null : const [FontFeature.tabularFigures()],
            ),
          ),
        );
    // The timer's name is its countdown while it runs, and the download's
    // is how far along it is.
    Widget nameOf(String id, String label) => switch (id) {
          'sleep' => ListenableBuilder(
              listenable: SleepTimerService(),
              builder: (_, __) {
                final sleep = SleepTimerService();
                if (!isPlaybackActive || !sleep.isActive) return name(label);
                if (sleep.mode != SleepTimerMode.time) {
                  return name(l.chaptersLeftCount(sleep.chaptersRemaining), color: _inkAccent(accent));
                }
                final left = sleep.timeRemaining;
                return name(
                  '${left.inMinutes.toString().padLeft(2, '0')}:${(left.inSeconds % 60).toString().padLeft(2, '0')}',
                  color: _inkAccent(accent),
                );
              },
            ),
          'download' => ListenableBuilder(
              listenable: DownloadService(),
              builder: (_, __) {
                final dl = DownloadService();
                final key = episodeId != null ? '$itemId-$episodeId' : itemId;
                if (dl.isDownloaded(key)) return name(l.saved);
                if (!dl.isDownloading(key)) return name(label);
                return name('${(dl.downloadProgress(key) * 100).toStringAsFixed(0)}%', color: _inkAccent(accent));
              },
            ),
          _ => name(label),
        };
    Widget action(String id, Widget button, String label, double width, double side) => SizedBox(
          key: ValueKey('card-action-$id'),
          width: width,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: side,
                height: side,
                child: RoundButtonSlot(
                  names: !iconsOnly,
                  child: ExpressiveGroupSlot(first: true, last: true, outer: side / 2, child: button),
                ),
              ),
              if (!iconsOnly) ...[
                SizedBox(height: big ? 6 : 4),
                nameOf(id, label),
              ],
            ],
          ),
        );
    return LayoutBuilder(
      builder: (context, constraints) {
        // A phone puts as many in a row as fit, up to six, and spreads them
        // over the card's width, so six buttons are one row and not a block
        // of two short ones in the middle.
        // Counted on the width they fill once drawn bigger, not the
        // narrower room they are laid out in: counted on that, growing them
        // cost a row, the taller block undid the growing, and six buttons
        // went back and forth between one row and two.
        final room = constraints.maxWidth;
        final fits = room.isFinite
            ? ((room * drawnScale + 0.01) / (iconsOnly ? fullSide + 6 : 58)).floor()
            : 5;
        final perRow = desktopRow ? 5 : fits.clamp(3, 6);
        final layout = _balancedRows(ids.length, perRow);
        final widest = layout.reduce(math.max);
        final width = !room.isFinite
            ? 88.0
            : math.min(88.0, room / (desktopRow ? 5 : widest));
        // A full row drawn bigger has less room for each button than the
        // button is wide, so it gives a little and stays round.
        final side = math.min(fullSide, math.max(0.0, width - 4));
        final rows = <Widget>[];
        var at = 0;
        for (final count in layout) {
          if (rows.isNotEmpty) rows.add(SizedBox(height: big ? 12 : 8));
          rows.add(Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final id in ids.sublist(at, at + count))
                if (id == '_more')
                  action(id, _buildInlineMoreButton(accent, short: true, icons: true, forceLarge: big), l.more, width, side)
                else
                  action(
                    id,
                    buildCardButton(id, accent, tt, short: true, iconsOnly: true, forceLarge: big),
                    _roundName(id, l),
                    width,
                    side,
                  ),
            ],
          ));
          at += count;
        }
        return Column(mainAxisSize: MainAxisSize.min, children: rows);
      },
    );
  }

  static const barLimit = 7;

  /// The buttons the bar shows: seven at most, More always the last of them.
  List<String> get _barIds {
    final chosen = _shownOrder
        .take(visibleButtonCount)
        .where((id) => id == '_more' || buttonDefById(id) != null)
        .toList();
    return [
      ...chosen.where((id) => id != '_more').take(barLimit - 1),
      '_more',
    ];
  }

  /// The chosen buttons as icons in one bar, the way a toolbar is: a deep
  /// tone of the card's color, with only a button that is on lit up. A long
  /// press says what a button is. More is always the last one in it.
  Widget buildBarActions(Color accent, TextTheme tt) {
    final l = AppLocalizations.of(context)!;
    final ids = _barIds;
    if (ids.isEmpty) return const SizedBox.shrink();
    final big = desktopRow || MediaQuery.sizeOf(context).height > 700;
    // Slim and short: each button a little wider than tall, close to the
    // bar's edge, and narrower when five would not fit across the card.
    final height = big ? 40.0 : 36.0;
    final gap = 2.0;
    // The card's own colors are below the delegate's context, here.
    return Center(
      child: LayoutBuilder(builder: (context, constraints) {
        final room = constraints.maxWidth.isFinite ? constraints.maxWidth - 2 * (gap + 4) : double.infinity;
        final width = math.min(big ? 46.0 : 42.0, room / ids.length - 2 * gap).clamp(height, 46.0);
        return FittedBox(
        fit: BoxFit.scaleDown,
        child: Container(
        key: const ValueKey('card-action-bar'),
        padding: EdgeInsets.symmetric(horizontal: gap + 4, vertical: 4),
        decoration: ShapeDecoration(color: cardBarFill(context, accent), shape: const StadiumBorder()),
        child: CardTones(
          fill: Colors.transparent,
          tonal: CardTones.tonalOf(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final id in ids)
                Padding(
                  key: ValueKey('card-action-$id'),
                  padding: EdgeInsets.symmetric(horizontal: gap),
                  child: Tooltip(
                    message: id == '_more' ? l.more : _shortLabel(id, l),
                    child: SizedBox(
                      width: width,
                      height: height,
                      child: _CardBarSlot(
                        child: RoundButtonSlot(
                        names: false,
                        child: ExpressiveGroupSlot(
                          first: true,
                          last: true,
                          outer: height / 2,
                          child: id == '_more'
                              ? _buildInlineMoreButton(accent, short: true, icons: true, forceLarge: big)
                              : buildCardButton(id, accent, tt, short: true, iconsOnly: true, forceLarge: big),
                        ),
                      ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      );
      }),
    );
  }

  Widget _buildInlineMoreButton(Color accent, {bool compact = false, bool short = false, bool? icons, bool? forceLarge}) {
    final iconsOnly = icons ?? this.iconsOnly;
    final l = AppLocalizations.of(context)!;
    final large = forceLarge ?? MediaQuery.sizeOf(context).height > 700;
    // Same height as the other buttons: icon, padding and border.
    final h = compact ? 31.0 : (large ? 50.0 : 38.0);
    final iconSz = compact ? 13.0 : (large ? 20.0 : 16.0);
    final fontSize = compact ? 10.0 : (large ? 13.0 : 11.0);
    final vPad = compact ? 8.0 : (large ? 14.0 : 10.0);
    final radius = compact ? 10.0 : (large ? 14.0 : 12.0);
    return ListenableBuilder(
      listenable: ChromecastService(),
      // This builder's own context sits in the row's slot and inside the
      // card's own colors; the card's context doesn't, so More came out with
      // every corner rounded and in the playing book's color.
      builder: (slotContext, __) {
        final cs = Theme.of(slotContext).colorScheme;
        final castActive = ChromecastService().isCasting && !showsOnCard('cast');
        final iconColor = castActive ? accent : cs.onSurfaceVariant;
        final moreIcon = castActive ? Icons.cast_connected_rounded : Icons.more_horiz_rounded;
        return Pressable(
          onTap: () => showMoreMenu(accent, Theme.of(context).textTheme),
          child: Container(
            height: h,
            padding: EdgeInsets.symmetric(vertical: _CardBarSlot.of(slotContext) ? 0 : vPad),
            decoration: BoxDecoration(
              color: castActive
                  ? _buttonFill(slotContext, cs, _inkAccent(accent), 0.1, 0.12)
                  : _buttonFill(slotContext, cs, cs.onSurface, 0.06, 0.03, neutral: true),
              borderRadius: cardButtonCorners(slotContext, radius),
              border: Border.all(color: castActive
                  ? _buttonEdge(slotContext, _inkAccent(accent), 0.3, 1.0)
                  : _buttonEdge(slotContext, cs.onSurface, 0.08, 0.55)),
            ),
            child: iconsOnly
              ? Center(child: Icon(moreIcon, size: iconSz, color: iconColor))
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(moreIcon, size: iconSz, color: iconColor),
                    const SizedBox(width: 6),
                    Flexible(child: Text(castActive ? l.casting : l.more, maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: iconColor, fontSize: fontSize, fontWeight: FontWeight.w500))),
                  ],
                ),
          ),
        );
      },
    );
  }

  /// True when this card's EQ is actively shaping audio:
  /// - global EQ mode: any card glows when the single EQ is on
  /// - per-book mode: only cards whose book has saved EQ enabled
  Future<bool> _resolveEqHighlight(EqualizerService eq, String id) async {
    if (!eq.perItem) return eq.enabled;
    if (id == eq.currentItemId) return eq.enabled;
    final snap = await eq.loadItemSnapshot(id);
    return snap['enabled'] as bool;
  }

  Widget buildCardButton(String id, Color accent, TextTheme tt, {bool compact = false, bool short = false, bool iconsOnly = false, bool? forceLarge}) {
    final large = forceLarge ?? MediaQuery.sizeOf(context).height > 700;
    final l = AppLocalizations.of(context)!;
    switch (id) {
      case 'chapters':
        return CardWideButton(
          icon: Icons.list_rounded, label: l.chapters,
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          onTap: chapters.isEmpty
              ? _showNoChapters
              : () => showChapters(context, accent, tt),
        );
      case 'speed':
        return CardWideButton(
          icon: Icons.speed_rounded, label: l.speed,
          accent: accent, isActive: isPlaybackActive, large: large, compact: compact, iconsOnly: iconsOnly,
          child: CardSpeedButtonInline(player: player, accent: accent, isActive: isActive, large: large, compact: compact, iconsOnly: iconsOnly, itemId: itemId, libraryId: libraryId),
        );
      case 'sleep':
        return CardWideButton(
          icon: Icons.nightlight_round_outlined, label: l.timer,
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          child: CardSleepButtonInline(accent: accent, isActive: isPlaybackActive, large: large, compact: compact, iconsOnly: iconsOnly),
        );
      case 'bookmarks':
        return CardWideButton(
          icon: Icons.bookmark_outline_rounded, label: l.bookmarks,
          accent: accent, isActive: isPlaybackActive, large: large, compact: compact, iconsOnly: iconsOnly,
          child: CardBookmarkButtonInline(
            player: player, accent: accent,
            isActive: isActive, itemId: itemId, episodeId: _bookmarkEpisodeId,
            large: large, compact: compact, short: short, iconsOnly: iconsOnly,
          ),
        );
      case 'details':
        return CardWideButton(
          icon: (episodeId != null || isPodcastEpisode) ? Icons.podcasts_rounded : Icons.info_outline_rounded,
          label: short ? l.details : ((episodeId != null || isPodcastEpisode) ? l.episodeDetailsLabel : l.bookDetailsLabel),
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          onTap: () => _openDetails(),
        );
      case 'equalizer':
        return ListenableBuilder(
          listenable: EqualizerService(),
          builder: (_, __) {
            final eq = EqualizerService();
            return FutureBuilder<bool>(
              future: _resolveEqHighlight(eq, itemId),
              builder: (_, snap) {
                final highlighted = snap.data ?? false;
                return CardWideButton(
                  icon: Icons.equalizer_rounded, label: compact ? l.equalizerShort : l.equalizerLabel,
                  accent: accent, isActive: true, alwaysEnabled: true,
                  highlighted: highlighted,
                  large: large, compact: compact, iconsOnly: iconsOnly,
                  onTap: () => showEqualizerSheet(context, accent, itemId: itemId, itemTitle: title),
                );
              },
            );
          },
        );
      case 'cast':
        return ListenableBuilder(
          listenable: ChromecastService(),
          builder: (_, __) {
            final cast = ChromecastService();
            final String castLabel;
            if (compact || short) {
              castLabel = cast.isConnected ? l.casting : l.cast;
            } else if (cast.isCasting && cast.castingItemId == itemId) {
              castLabel = l.castingToDevice(cast.connectedDeviceName ?? 'device');
            } else if (cast.isConnected) {
              castLabel = l.castToDeviceNamed(cast.connectedDeviceName ?? 'device');
            } else {
              castLabel = l.castToDevice;
            }
            return CardWideButton(
              icon: cast.isConnected ? Icons.cast_connected_rounded : Icons.cast_rounded,
              label: castLabel, accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
              highlighted: cast.isCasting && cast.castingItemId == itemId,
              onTap: () => handleCastTap(context, accent),
            );
          },
        );
      case 'airplay':
        return CardWideButton(
          icon: Icons.airplay_rounded, label: 'AirPlay',
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          onTap: () => handleAirPlayTap(),
        );
      case 'history':
        return CardWideButton(
          icon: Icons.history_rounded, label: (compact || short) ? l.historyShort : l.playbackHistory,
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          onTap: () => showHistory(context, accent, tt),
        );
      case 'remove':
        return CardWideButton(
          icon: Icons.remove_circle_outline_rounded, label: (compact || short) ? l.remove : Wording.of(context).removeFromAbsorbing,
          accent: Colors.red.shade300, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          onTap: () { removeFromAbsorbing(); onRemoveExtra?.call(); },
        );
      case 'car':
        return CardWideButton(
          icon: Icons.directions_car_rounded, label: l.carModeTitle,
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          onTap: () => openCarMode(context),
        );
      case 'wake':
        return ValueListenableBuilder<bool>(
          valueListenable: PlayerScreenWake.wanted,
          builder: (_, on, __) => CardWideButton(
            icon: on ? Icons.lightbulb_rounded : Icons.lightbulb_outline_rounded,
            label: l.keepScreenOn,
            accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
            highlighted: on,
            onTap: () => toggleKeepScreenOn(context),
          ),
        );
      case 'night':
        return CardWideButton(
          icon: Icons.bedtime_rounded, label: l.tvNightMode,
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          onTap: TvNightMode.start,
        );
      case 'notes':
        return CardWideButton(
          icon: Icons.note_rounded, label: l.notes,
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          onTap: () => showNotes(context, accent),
        );
      case 'download':
        return CardWideButton(
          icon: Icons.download_outlined, label: l.download,
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          child: CardDownloadButtonInline(
            itemId: itemId, episodeId: episodeId,
            title: title, author: author, coverUrl: coverUrl,
            accent: accent, large: large, compact: compact, iconsOnly: iconsOnly,
          ),
        );
      case 'ebook':
        return CardWideButton(
          icon: isEbookPdf ? Icons.picture_as_pdf_rounded : Icons.menu_book_rounded,
          label: l.readEbook,
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          // The card handles the no-ebook case itself (it retries the item
          // fetch before toasting).
          onTap: () => onEbookTap?.call(),
        );
      case 'findinebook':
        return CardWideButton(
          icon: Icons.manage_search_rounded,
          label: l.findInEbook,
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          onTap: () => onFindInEbookTap?.call(),
        );
      case 'lyrics':
        if (_readAlongInstead) {
          return CardWideButton(
            icon: Icons.auto_stories_rounded,
            label: l.readAlong,
            accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
            highlighted: _wordsShowing,
            onTap: _tapReadAlong,
          );
        }
        // Usable with nothing playing: the handler hot-loads this card's
        // book paused so the runway can build before the user presses play.
        return CardWideButton(
          icon: Icons.subtitles_rounded,
          label: l.lyricsMode,
          accent: accent, isActive: true, alwaysEnabled: true, large: large, compact: compact, iconsOnly: iconsOnly,
          highlighted: _wordsShowing,
          onTap: _followOrTranscribe,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget buildMoreMenuItem(String id, Color accent, TextTheme tt, BuildContext ctx) {
    final l = AppLocalizations.of(context)!;
    switch (id) {
      case 'chapters':
        return MoreMenuItem(
          icon: Icons.list_rounded, label: l.chapters, accent: accent,
          enabled: true,
          onTap: () {
            Navigator.pop(ctx);
            if (chapters.isEmpty) { _showNoChapters(); return; }
            showChapters(context, accent, tt);
          },
        );
      case 'speed':
        return MoreMenuItem(
          icon: Icons.speed_rounded, label: l.speed, accent: accent,
          enabled: true,
          onTap: () {
            Navigator.pop(ctx);
            showAdaptiveActionMenu(context: context, backgroundColor: Colors.transparent, useSafeArea: true,
              builder: (_) => CardSpeedSheet(player: player, accent: accent, itemId: itemId, libraryId: libraryId));
          },
        );
      case 'sleep':
        return ListenableBuilder(
          listenable: SleepTimerService(),
          builder: (_, __) {
            final sleep = SleepTimerService();
            final running = isPlaybackActive && sleep.isActive;
            return MoreMenuItem(
              icon: sleepTimerIcon,
              label: running ? sleepTimerRunningLabel(l, sleep) : l.timer,
              accent: accent,
              enabled: isPlaybackActive,
              active: running,
              onTap: () {
                Navigator.pop(ctx);
                showSleepTimerSheet(context, accent);
              },
            );
          },
        );
      case 'bookmarks':
        return MoreMenuItem(
          icon: Icons.bookmark_outline_rounded, label: l.bookmarks, accent: accent,
          enabled: true,
          onTap: () {
            Navigator.pop(ctx);
            showAdaptiveSheetDialog(context: context, widthClass: DialogWidthClass.action, backgroundColor: Colors.transparent, useSafeArea: true,
              initialChildSize: 0.6, minChildSize: 0.05, snap: true, maxChildSize: 0.9, expand: false,
              builder: (_, sc) => SimpleBookmarkSheet(itemId: itemId, episodeId: _bookmarkEpisodeId, player: player, accent: accent, scrollController: sc, onChanged: () {}),
            );
          },
        );
      case 'details':
        return MoreMenuItem(
          icon: (episodeId != null || isPodcastEpisode) ? Icons.podcasts_rounded : Icons.info_outline_rounded,
          label: (episodeId != null || isPodcastEpisode) ? l.episodeDetailsLabel : l.bookDetailsLabel,
          accent: accent,
          onTap: () { Navigator.pop(ctx); _openDetails(); },
        );
      case 'equalizer':
        return ListenableBuilder(
          listenable: EqualizerService(),
          builder: (_, __) => FutureBuilder<bool>(
            future: _resolveEqHighlight(EqualizerService(), itemId),
            builder: (_, snap) => MoreMenuItem(
              icon: Icons.equalizer_rounded, label: l.equalizerLabel, accent: accent,
              active: snap.data ?? false,
              onTap: () { Navigator.pop(ctx); showEqualizerSheet(context, accent, itemId: itemId, itemTitle: title); },
            ),
          ),
        );
      case 'cast':
        return ListenableBuilder(
          listenable: ChromecastService(),
          builder: (_, __) {
            final cast = ChromecastService();
            final String castLabel;
            if (cast.isCasting && cast.castingItemId == itemId) {
              castLabel = l.castingToDevice(cast.connectedDeviceName ?? 'device');
            } else if (cast.isConnected) {
              castLabel = l.castToDeviceNamed(cast.connectedDeviceName ?? 'device');
            } else {
              castLabel = l.castToDevice;
            }
            return MoreMenuItem(
              icon: cast.isConnected ? Icons.cast_connected_rounded : Icons.cast_rounded,
              label: castLabel, accent: accent,
              active: cast.isCasting && cast.castingItemId == itemId,
              onTap: () { Navigator.pop(ctx); handleCastTap(context, accent); },
            );
          },
        );
      case 'airplay':
        return MoreMenuItem(
          icon: Icons.airplay_rounded, label: 'AirPlay', accent: accent,
          onTap: () { Navigator.pop(ctx); handleAirPlayTap(); },
        );
      case 'history':
        return MoreMenuItem(
          icon: Icons.history_rounded, label: l.playbackHistory, accent: accent,
          enabled: true,
          onTap: () { Navigator.pop(ctx); showHistory(context, accent, tt); },
        );
      case 'remove':
        return MoreMenuItem(
          icon: Icons.remove_circle_outline_rounded, label: Wording.of(context).removeFromAbsorbing,
          accent: Colors.red.shade300,
          onTap: () { Navigator.pop(ctx); removeFromAbsorbing(); onRemoveExtra?.call(); },
        );
      case 'car':
        return MoreMenuItem(
          icon: Icons.directions_car_rounded, label: l.carModeTitle, accent: accent,
          onTap: () { Navigator.pop(ctx); openCarMode(context); },
        );
      case 'wake':
        final wakeOn = PlayerScreenWake.wanted.value;
        return MoreMenuItem(
          icon: wakeOn ? Icons.lightbulb_rounded : Icons.lightbulb_outline_rounded,
          label: wakeOn ? l.keepScreenOnActive : l.keepScreenOn,
          accent: accent,
          active: wakeOn,
          onTap: () { Navigator.pop(ctx); toggleKeepScreenOn(context); },
        );
      case 'night':
        return MoreMenuItem(
          icon: Icons.bedtime_rounded, label: l.tvNightMode, accent: accent,
          onTap: () { Navigator.pop(ctx); TvNightMode.start(); },
        );
      case 'notes':
        return MoreMenuItem(
          icon: Icons.note_rounded, label: l.notes, accent: accent,
          onTap: () { Navigator.pop(ctx); showNotes(context, accent); },
        );
      case 'download':
        return ListenableBuilder(
          listenable: DownloadService(),
          builder: (_, __) {
            final dl = DownloadService();
            final dlKey = episodeId != null ? '$itemId-$episodeId' : itemId;
            final downloaded = dl.isDownloaded(dlKey);
            final downloading = dl.isDownloading(dlKey);
            final progress = dl.downloadProgress(dlKey);
            final isDark = Theme.of(context).brightness == Brightness.dark;
            final dlGreen = isDark ? Colors.greenAccent.withValues(alpha: 0.7) : Colors.green.shade700;
            final String dlLabel;
            final IconData dlIcon;
            final Color dlAccent;
            if (downloaded) {
              dlIcon = Icons.download_done_rounded; dlLabel = l.saved; dlAccent = dlGreen;
            } else if (downloading) {
              dlIcon = Icons.downloading_rounded; dlLabel = '${(progress * 100).toStringAsFixed(0)}%'; dlAccent = accent;
            } else {
              dlIcon = Icons.download_outlined; dlLabel = l.download; dlAccent = accent;
            }
            return MoreMenuItem(
              icon: dlIcon, label: dlLabel, accent: dlAccent,
              onTap: () {
                Navigator.pop(ctx);
                final dl = DownloadService();
                if (dl.isDownloaded(dlKey)) {
                  showDialog(context: context, builder: (dCtx) => AlertDialog(
                    title: Text(l.removeDownloadQuestion),
                    content: Text(l.removeDownloadContent),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(dCtx), child: Text(l.cancel)),
                      TextButton(onPressed: () {
                        dl.deleteDownload(dlKey, byUser: true);
                        Navigator.pop(dCtx);
                        showOverlayToast(context, l.downloadRemoved, icon: Icons.delete_outline_rounded);
                      }, child: Text(l.remove, style: const TextStyle(color: Colors.redAccent))),
                    ],
                  ));
                } else if (dl.isDownloading(dlKey)) {
                  dl.cancelDownload(dlKey);
                } else {
                  final auth = context.read<AuthProvider>();
                  final api = auth.apiService;
                  if (api == null) return;
                  dl.downloadItem(api: api, itemId: dlKey, episodeId: episodeId, title: title, author: author, coverUrl: coverUrl, libraryId: context.read<LibraryProvider>().selectedLibraryId).then((error) {
                    if (error != null && context.mounted) {
                      showOverlayToast(context, error, icon: Icons.error_outline_rounded);
                    }
                  });
                }
              },
            );
          },
        );
      case 'ebook':
        return MoreMenuItem(
          icon: isEbookPdf ? Icons.picture_as_pdf_rounded : Icons.menu_book_rounded,
          label: l.readEbook, accent: accent,
          onTap: () {
            Navigator.pop(ctx);
            onEbookTap?.call();
          },
        );
      case 'findinebook':
        return MoreMenuItem(
          icon: Icons.manage_search_rounded,
          label: l.findInEbook, accent: accent,
          onTap: () {
            Navigator.pop(ctx);
            onFindInEbookTap?.call();
          },
        );
      case 'lyrics':
        if (_readAlongInstead) {
          return MoreMenuItem(
            icon: Icons.auto_stories_rounded,
            label: l.readAlong, accent: accent,
            active: _wordsShowing,
            onTap: () {
              Navigator.pop(ctx);
              _tapReadAlong();
            },
          );
        }
        return MoreMenuItem(
          icon: Icons.subtitles_rounded,
          label: l.lyricsMode, accent: accent,
          active: _wordsShowing,
          onTap: () {
            Navigator.pop(ctx);
            _followOrTranscribe();
          },
        );
      default:
        return const SizedBox.shrink();
    }
  }

  /// Phones share this saved order, so a chapters button left out of the
  /// edit list here goes back to the place it had.
  List<String> _withHiddenChapters(List<String> edited) {
    final at = buttonOrder.indexOf('chapters');
    if (showChaptersAction || at < 0 || edited.contains('chapters')) return edited;
    return [...edited]..insert(at.clamp(0, edited.length), 'chapters');
  }

  void showMoreMenu(Color accent, TextTheme tt) {
    final count = visibleButtonCount;
    final inBar = barButtons && !allInMore ? _barIds : const <String>[];
    final overflowIds = _shownOrder
        .skip(allInMore || barButtons ? 0 : count)
        .where((id) => id != '_more' && !inBar.contains(id))
        .toList();
    showAdaptiveActionMenu(
      context: context,
      desktopWidth: 520,
      desktopScrollWrap: false,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => MoreMenuSheet(
        overflowIds: overflowIds,
        allIds: showChaptersAction ? buttonOrder : buttonOrder.where((id) => id != 'chapters').toList(),
        visibleCount: count,
        limit: barButtons ? barLimit : 9,
        bar: barButtons,
        accent: accent,
        buildItem: (id) => buildMoreMenuItem(id, popupAccent(ctx, accent), tt, ctx),
        onReorder: (order, newCount) => onReorder(_withHiddenChapters(order), newCount),
        readAlongLabel: _readAlongInstead,
        desktopRow: desktopRow,
      ),
    );
  }

  void showNotes(BuildContext ctx, Color accent) {
    NotesSheet.show(ctx, itemId: itemId, itemTitle: title, accent: accent);
  }

  void openCarMode(BuildContext ctx) {
    Navigator.of(ctx).push(MaterialPageRoute(
      builder: (_) => CarModeScreen(
        player: player,
        itemId: itemId,
        fallbackTitle: title,
        fallbackAuthor: author,
        fallbackCoverUrl: coverUrl,
        fallbackDuration: effectiveDuration,
        fallbackChapters: chapters,
        episodeId: episodeId,
        episodeTitle: recentEpisode?['title'] as String?,
      ),
    ));
  }

  /// iOS only: open the system AirPlay route picker. Routed through the native
  /// AVRoutePickerView (see AppDelegate's com.absorb.audio_output channel).
  static const MethodChannel _audioOutputChannel =
      MethodChannel('com.absorb.audio_output');
  void handleAirPlayTap() {
    _audioOutputChannel.invokeMethod('showRoutePicker').catchError((_) => null);
  }

  void handleCastTap(BuildContext ctx, Color accent) {
    final cast = ChromecastService();
    final auth = ctx.read<AuthProvider>();
    final api = auth.apiService;
    if (cast.isCasting && cast.castingItemId == itemId) {
      showAdaptiveActionMenu(
        context: ctx,
        backgroundColor: Theme.of(ctx).bottomSheetTheme.backgroundColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (_) => CastControlSheet(),
      );
    } else if (cast.isConnected) {
      if (api != null) {
        cast.castItem(
          api: api, itemId: itemId, title: title, author: author ?? '',
          coverUrl: coverUrl, totalDuration: duration, chapters: chapters,
          episodeId: episodeId ?? player.currentEpisodeId,
          libraryId: libraryId,
        );
      }
    } else {
      showCastDevicePicker(ctx,
        api: api, itemId: itemId, title: title, author: author ?? '',
        coverUrl: coverUrl, totalDuration: duration, chapters: chapters,
        episodeId: episodeId ?? player.currentEpisodeId);
    }
  }

  void showChapters(BuildContext ctx, Color accent, TextTheme tt) {
    final cast = ChromecastService();
    final chaps = isCastingThis ? cast.castingChapters : (isActive ? player.chapters : chapters);
    if (chaps.isEmpty) return;
    double pos = 0;
    if (isCastingThis) {
      pos = cast.castPosition.inMilliseconds / 1000.0;
    } else if (isActive) {
      pos = player.position.inMilliseconds / 1000.0;
    } else {
      final lib = ctx.read<LibraryProvider>();
      final pd = episodeId != null
          ? lib.getEpisodeProgressData(itemId, episodeId!)
          : lib.getProgressData(itemId);
      pos = (pd?['currentTime'] as num?)?.toDouble() ?? 0;
    }
    showChaptersSheet(
      context: ctx, accent: accent, tt: tt,
      chapters: chaps,
      totalDuration: isCastingThis ? cast.castingDuration : (isActive ? player.totalDuration : duration),
      currentPosition: pos,
      isPlaybackActive: isPlaybackActive,
      isCastingThis: isCastingThis,
      displaySpeed: speedAdjustedTime ? (isActive ? player.speed : savedSpeed) : 1.0,
      player: player,
      itemId: itemId,
    );
  }

  void _showNoChapters() {
    final l = AppLocalizations.of(context)!;
    showOverlayToast(
      context,
      episodeId != null ? l.noChaptersPodcast : l.noChaptersBook,
      icon: Icons.list_rounded,
    );
  }

  void showHistory(BuildContext ctx, Color accent, TextTheme tt) {
    final historyEpisodeId = episodeId ??
        (isPodcastEpisode ? player.currentEpisodeId : null);
    showPlaybackHistorySheet(
      ctx,
      itemId: itemId,
      episodeId: historyEpisodeId,
      accent: accent,
      textTheme: tt,
      player: player,
      isActive: isActive,
      chapters: chapters,
    );
  }

  Future<void> _openDetails() async {
    if (AppPlatform.isTv) {
      openTvBook(context, {...item, 'id': itemId});
      return;
    }
    // The buttons carry the card's own context, which a search of what is
    // above it would step right over.
    final at = context;
    final card = at is StatefulElement && at.state is AbsorbingCardState
        ? at.state as AbsorbingCardState
        : at.findAncestorStateOfType<AbsorbingCardState>();
    if (card != null && card.turnToDetails()) return;
    if (episodeId != null || isPodcastEpisode) {
      final (show, episode) = await _resolveEpisode();
      if (context.mounted) EpisodeDetailSheet.show(context, show, episode);
    } else {
      showBookDetailSheet(context, itemId);
    }
  }

  /// The show and episode the details pop-up opens on, the server's full
  /// copies when the card only has a thin one.
  Future<(Map<String, dynamic>, Map<String, dynamic>)> _resolveEpisode() async {
    final epId = episodeId ?? player.currentEpisodeId;
    final episodes = _media['episodes'] as List<dynamic>? ?? [];
    for (final ep in episodes) {
      if (ep is Map<String, dynamic> &&
          ep['id'] == epId &&
          '${ep['description'] ?? ''}'.trim().isNotEmpty) {
        return (item, ep);
      }
    }
    // A card's own copy of the episode is often thin (one built from a
    // download keeps only the title and length), so without a description
    // the server's full episode is worth the wait.
    final cachedEpisode = recentEpisode;
    if (cachedEpisode != null &&
        (epId == null || cachedEpisode['id'] == epId) &&
        '${cachedEpisode['description'] ?? ''}'.trim().isNotEmpty) {
      return (item, cachedEpisode);
    }
    final api = context.read<AuthProvider>().apiService;
    if (api != null) {
      try {
        final fullItem = await api.getLibraryItem(itemId);
        if (fullItem != null) {
          final media = fullItem['media'] as Map<String, dynamic>? ?? {};
          final eps = media['episodes'] as List<dynamic>? ?? [];
          for (final ep in eps) {
            if (ep is Map<String, dynamic> && ep['id'] == epId) {
              return ({...item, ...fullItem}, ep);
            }
          }
        }
      } catch (_) {}
    }
    for (final ep in episodes) {
      if (ep is Map<String, dynamic> && ep['id'] == epId) return (item, ep);
    }
    if (cachedEpisode != null) return (item, cachedEpisode);
    return (item, <String, dynamic>{
      'id': epId,
      'title': player.currentEpisodeTitle,
      'duration': player.totalDuration,
    });
  }
}

enum PlaybackHistoryTab { history, sessions }

void showPlaybackHistorySheet(
  BuildContext context, {
  required String itemId,
  String? episodeId,
  PlaybackHistoryTab initialTab = PlaybackHistoryTab.history,
  Color? accent,
  TextTheme? textTheme,
  AudioPlayerService? player,
  bool? isActive,
  List<dynamic>? chapters,
}) {
  final resolvedPlayer = player ?? AudioPlayerService();
  final resolvedIsActive = isActive ??
      (resolvedPlayer.currentItemId == itemId &&
          (episodeId == null ||
              resolvedPlayer.currentEpisodeId == episodeId));
  final theme = Theme.of(context);
  showAdaptiveSheetDialog(
    context: context,
    widthClass: DialogWidthClass.action,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    expand: false,
    initialChildSize: 0.6,
    minChildSize: 0.05,
    snap: true,
    maxChildSize: 0.9,
    builder: (_, scrollController) => _PlaybackHistoryBody(
      itemId: itemId,
      episodeId: episodeId,
      api: context.read<AuthProvider>().apiService,
      accent: accent ?? theme.colorScheme.primary,
      tt: textTheme ?? theme.textTheme,
      isActive: resolvedIsActive,
      player: resolvedPlayer,
      chapters: chapters ?? const [],
      parentCtx: context,
      scrollController: scrollController,
      initialTab: initialTab,
    ),
  );
}

const String _kAdvancedHistoryPrefKey = 'playback_history_advanced';

class _PlaybackHistoryBody extends StatefulWidget {
  final String itemId;
  final String? episodeId;
  final ApiService? api;
  final Color accent;
  final TextTheme tt;
  final bool isActive;
  final AudioPlayerService player;
  final List<dynamic> chapters;
  final BuildContext parentCtx;
  final ScrollController scrollController;
  final PlaybackHistoryTab initialTab;

  const _PlaybackHistoryBody({
    required this.itemId,
    this.episodeId,
    required this.api,
    required this.accent,
    required this.tt,
    required this.isActive,
    required this.player,
    required this.chapters,
    required this.parentCtx,
    required this.scrollController,
    required this.initialTab,
  });

  @override
  State<_PlaybackHistoryBody> createState() =>
      _PlaybackHistorySheetBodyState();
}

class _PlaybackHistorySheetBodyState extends State<_PlaybackHistoryBody>
    with SingleTickerProviderStateMixin {
  // Under the Tonal background the accent is the one made to read on
  // the pop-up's color.
  Color get _accent => popupAccent(context, widget.accent);

  bool _advanced = false;
  late int _selectedTab;
  late final TabController _tabController;
  late final Future<List<PlaybackEvent>> _localFuture;
  Future<List<Map<String, dynamic>>?>? _serverFuture;
  bool _speedAdjustedTime = true;
  double _savedSpeed = 1.0;

  double get _displaySpeed {
    if (!_speedAdjustedTime) return 1.0;
    return widget.isActive ? widget.player.speed : _savedSpeed;
  }

  @override
  void initState() {
    super.initState();
    PlayerSettings.getSpeedAdjustedTime().then((v) {
      if (mounted && v != _speedAdjustedTime) setState(() => _speedAdjustedTime = v);
    });
    PlayerSettings.getBookSpeed(widget.itemId).then((s) async {
      final speed = s ??
          await PlayerSettings.defaultSpeedFor(
              libraryId: context.read<LibraryProvider>().libraryIdOf(widget.itemId, episodeId: widget.episodeId));
      if (mounted && speed != _savedSpeed) setState(() => _savedSpeed = speed);
    });
    _selectedTab = widget.initialTab.index;
    _tabController = TabController(
      length: 2,
      initialIndex: _selectedTab,
      vsync: this,
    )
      ..addListener(_onTabChanged);
    _localFuture = PlaybackHistoryService().getHistory(widget.itemId);
    if (_selectedTab == PlaybackHistoryTab.sessions.index) {
      _serverFuture = _fetchServerSessions();
    }
    ScopedPrefs.getBool(_kAdvancedHistoryPrefKey).then((v) {
      if (!mounted) return;
      setState(() => _advanced = v ?? false);
    });
  }

  @override
  void dispose() {
    _tabController
      ..removeListener(_onTabChanged)
      ..dispose();
    super.dispose();
  }

  void _onTabChanged() {
    final selected = _tabController.index;
    if (selected == _selectedTab) return;
    final serverFuture = selected == 1 && _serverFuture == null
        ? _fetchServerSessions()
        : null;
    setState(() {
      _selectedTab = selected;
      if (serverFuture != null) _serverFuture = serverFuture;
    });
  }

  Future<List<Map<String, dynamic>>?> _fetchServerSessions() {
    final api = widget.api;
    if (api == null) return Future.value(null);
    return api.getItemListeningSessions(
      widget.itemId,
      episodeId: widget.episodeId,
    );
  }

  void _retryServerSessions() {
    setState(() => _serverFuture = _fetchServerSessions());
  }

  Future<void> _toggleAdvanced() async {
    final next = !_advanced;
    setState(() => _advanced = next);
    await ScopedPrefs.setBool(_kAdvancedHistoryPrefKey, next);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).bottomSheetTheme.backgroundColor,
        borderRadius: sheetCorners(context),
        border: Border(top: BorderSide(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.2), width: 1)),
      ),
      child: Column(children: [
        SheetHandle(child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Container(
            width: 40, height: 4,
            decoration: BoxDecoration(
              color: cs.onSurface.withValues(alpha: 0.24),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        )),
        SheetHeader(child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(children: [
            const SizedBox(width: 48),
            Expanded(
              child: Text(
                l.playbackHistory,
                textAlign: TextAlign.center,
                style: widget.tt.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox.square(
              dimension: 48,
              child: _selectedTab == 0
                  ? IconButton(
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        size: 20,
                        color: cs.onSurfaceVariant,
                      ),
                      onPressed: () async {
                        await PlaybackHistoryService()
                            .clearHistory(widget.itemId);
                        if (context.mounted) Navigator.maybePop(context);
                      },
                      tooltip: l.clearHistoryTooltip,
                    )
                  : null,
            ),
          ]),
        )),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TabBar(
            controller: _tabController,
            indicatorColor: _accent,
            labelColor: _accent,
            unselectedLabelColor: cs.onSurfaceVariant,
            dividerColor: cs.onSurface.withValues(alpha: 0.08),
            tabs: [
              Tab(
                key: const ValueKey('playback-history-local-tab'),
                text: l.historyLocalTab,
              ),
              Tab(
                key: const ValueKey('playback-history-server-tab'),
                text: l.historyServerTab,
              ),
            ],
          ),
        ),
        if (_selectedTab == 0) _buildLocalOptions(l, cs),
        Expanded(
          child: _selectedTab == 0
              ? _buildLocalHistory(l, cs)
              : _buildServerHistory(l, cs),
        ),
      ]),
    );
  }

  Widget _buildLocalOptions(AppLocalizations l, ColorScheme cs) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Row(children: [
        if (widget.isActive)
          Expanded(
            child: Text(
              l.tapEventToJump,
              style: widget.tt.bodySmall?.copyWith(
                color: cs.onSurfaceVariant.withValues(alpha: 0.6),
                fontStyle: FontStyle.italic,
              ),
            ),
          )
        else
          const Spacer(),
        Text(
          'Show more',
          style: widget.tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
        ),
        const SizedBox(width: 8),
        Transform.scale(
          scale: 0.8,
          child: Switch(
            value: _advanced,
            onChanged: (_) => _toggleAdvanced(),
            activeThumbColor: _accent,
          ),
        ),
      ]),
    );
  }

  Widget _buildLocalHistory(AppLocalizations l, ColorScheme cs) {
    return FutureBuilder<List<PlaybackEvent>>(
      future: _localFuture,
      builder: (futureContext, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: AdaptiveSpinner(strokeWidth: 2),
          );
        }
        final all = snapshot.data!;
        final events = _advanced
            ? all
            : all
                .where((event) =>
                    !kAdvancedHistoryEvents.contains(event.type))
                .toList();
        if (events.isEmpty) {
          return Center(
            child: Text(
              l.noHistoryYet,
              style: widget.tt.bodyMedium?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
          );
        }

        // Whether the book was left playing after each event, so the line
        // between two entries can show if that stretch was listened to.
        final leftPlaying = <PlaybackEvent, bool>{};
        var playing = false;
        for (final event in all.reversed) {
          switch (event.type) {
            case PlaybackEventType.play:
              playing = true;
            case PlaybackEventType.pause:
            case PlaybackEventType.bookFinished:
            case PlaybackEventType.sessionEnd:
              playing = false;
            default:
              break;
          }
          leftPlaying[event] = playing;
        }

        final chapters = widget.chapters.isNotEmpty
            ? widget.chapters
            : (widget.isActive ? widget.player.chapters : const <dynamic>[]);
        final days = <(String, List<Widget>)>[];
        for (var i = 0; i < events.length; i++) {
          final event = events[i];
          final day = dateLabel(event.timestamp, l);
          if (days.isEmpty || days.last.$1 != day) days.add((day, <Widget>[]));
          final newer = i > 0 && dateLabel(events[i - 1].timestamp, l) == day ? event : null;
          final older = i + 1 < events.length && dateLabel(events[i + 1].timestamp, l) == day
              ? events[i + 1]
              : null;
          TimelineLink link(PlaybackEvent? from) => from == null
              ? TimelineLink.none
              : (leftPlaying[from] == true ? TimelineLink.solid : TimelineLink.dotted);
          final positionLabel = fmtTime(event.positionSeconds / _displaySpeed);
          final minor = kAdvancedHistoryEvents.contains(event.type);
          days.last.$2.add(TimelineEntry(
            time: timeOfDay(event.timestamp, l),
            accent: _accent,
            mark: minor ? null : Icon(_timelineIcon(event.type)),
            filled: event.type == PlaybackEventType.play,
            minor: minor,
            title: minor ? '${event.label} · $positionLabel' : event.label,
            pillLead: minor ? null : _chapterTitleAt(chapters, event.positionSeconds),
            pill: minor ? null : positionLabel,
            above: link(newer),
            below: link(older),
            onTap: widget.isActive
                ? () {
                    JumpUndo.around(() => widget.player.seekTo(
                          Duration(seconds: event.positionSeconds.round()),
                        ));
                    Navigator.pop(futureContext);
                    showOverlayToast(
                      widget.parentCtx,
                      l.jumpedToPosition(positionLabel),
                      icon: Icons.my_location_rounded,
                    );
                  }
                : null,
          ));
        }

        return ListView.builder(
          controller: widget.scrollController,
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 24),
          itemCount: days.length,
          itemBuilder: (_, i) => TimelineDay(label: days[i].$1, entries: days[i].$2),
        );
      },
    );
  }

  static IconData _timelineIcon(PlaybackEventType type) => switch (type) {
        PlaybackEventType.skipForward => Icons.fast_forward_rounded,
        PlaybackEventType.skipBackward => Icons.fast_rewind_rounded,
        _ => historyIcon(type),
      };

  static String? _chapterTitleAt(List<dynamic> chapters, double position) {
    for (final chapter in chapters) {
      if (chapter is! Map) continue;
      final start = (chapter['start'] as num?)?.toDouble() ?? 0;
      final end = (chapter['end'] as num?)?.toDouble() ?? 0;
      if (position >= start && position < end) {
        final title = (chapter['title'] as String?)?.trim();
        return title == null || title.isEmpty ? null : title;
      }
    }
    return null;
  }

  Widget _buildServerHistory(AppLocalizations l, ColorScheme cs) {
    final future = _serverFuture;
    if (future == null) {
      return const Center(child: AdaptiveSpinner(strokeWidth: 2));
    }
    return FutureBuilder<List<Map<String, dynamic>>?>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(
            child: AdaptiveSpinner(strokeWidth: 2),
          );
        }
        final sessions = snapshot.data;
        if (snapshot.hasError || sessions == null) {
          return _serverMessage(
            widget.api == null
                ? l.bookmarksNotConnected
                : l.historyServerLoadFailed,
            l,
            cs,
            showRetry: widget.api != null,
          );
        }
        final add = widget.episodeId == null
            ? Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FilledButton.tonalIcon(
                    onPressed: _addSession,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: Text(l.sessionAdd),
                  ),
                ),
              )
            : null;
        if (sessions.isEmpty) {
          return Column(children: [
            if (add != null) Padding(padding: const EdgeInsets.fromLTRB(20, 12, 20, 0), child: add),
            Expanded(child: _serverMessage(l.historyNoServerSessions, l, cs)),
          ]);
        }

        final days = <(String, List<Widget>)>[];
        for (var i = 0; i < sessions.length; i++) {
          final session = sessions[i];
          final at = _sessionTime(session);
          final day = at == null ? '' : dateLabel(at, l);
          if (days.isEmpty || days.last.$1 != day) days.add((day, <Widget>[]));
          bool sameDay(int other) {
            if (other < 0 || other >= sessions.length) return false;
            final otherAt = _sessionTime(sessions[other]);
            return (otherAt == null ? '' : dateLabel(otherAt, l)) == day;
          }

          final seconds = (session['timeListening'] as num?)?.toDouble() ?? 0;
          final length = ListeningSessionCard.formatDuration(seconds, l);
          final reading = session['mediaPlayer'] == ApiService.readingMediaPlayer;
          final client = ListeningSessionCard.clientNameOf(session);
          final from = (session['startTime'] as num?)?.toDouble();
          final to = (session['currentTime'] as num?)?.toDouble();
          days.last.$2.add(TimelineEntry(
            time: at == null ? '' : timeOfDay(at, l),
            accent: _accent,
            mark: ListeningSessionCard.clientMark(session),
            title: [
              reading ? l.sessionReadFor(length) : l.sessionListenedFor(length),
              if (client.isNotEmpty) client,
            ].join(' · '),
            pill: reading || from == null || to == null || to <= 0
                ? null
                : '${fmtTime(from / _displaySpeed)} - ${fmtTime(to / _displaySpeed)}',
            above: sameDay(i - 1) ? TimelineLink.dotted : TimelineLink.none,
            below: sameDay(i + 1) ? TimelineLink.dotted : TimelineLink.none,
            onTap: () => _showServerSessionDetails(session),
          ));
        }

        return ListView(
          controller: widget.scrollController,
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
          children: [
            if (add != null) Padding(padding: const EdgeInsets.symmetric(horizontal: 6), child: add),
            for (final (label, entries) in days) TimelineDay(label: label, entries: entries),
          ],
        );
      },
    );
  }

  /// When a session started, or was last heard from when that is unknown.
  static DateTime? _sessionTime(Map<String, dynamic> session) {
    final at = session['startedAt'] is num ? session['startedAt'] : session['updatedAt'];
    return at is num ? DateTime.fromMillisecondsSinceEpoch(at.toInt()) : null;
  }

  /// Logs listening done away from the app, to catch a book's listening
  /// time up on the server.
  Future<void> _addSession() async {
    final api = widget.api;
    if (api == null) return;
    final l = AppLocalizations.of(context)!;
    final now = DateTime.now();
    var day = DateTime(now.year, now.month, now.day);
    var start = TimeOfDay.fromDateTime(now.subtract(const Duration(hours: 1)));
    final hoursCtrl = TextEditingController(text: '1');
    final minutesCtrl = TextEditingController(text: '0');
    String two(int v) => v.toString().padLeft(2, '0');

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialog) => AlertDialog(
          scrollable: true,
          title: Text(l.sessionAdd),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(l.statsScreenListened, style: Theme.of(dialogCtx).textTheme.labelLarge),
            ),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(
                child: TextField(
                  controller: hoursCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: l.statsHoursUnit, border: const OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: minutesCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: l.statsMinutesUnit, border: const OutlineInputBorder()),
                ),
              ),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              Text(l.sessionDayLabel, style: Theme.of(dialogCtx).textTheme.bodyMedium),
              const Spacer(),
              TextButton.icon(
                icon: const Icon(Icons.calendar_today_rounded, size: 16),
                label: Text('${day.year}-${two(day.month)}-${two(day.day)}'),
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: dialogCtx,
                    initialDate: day,
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) setDialog(() => day = DateTime(picked.year, picked.month, picked.day));
                },
              ),
            ]),
            Row(children: [
              Text(l.sessionStartLabel, style: Theme.of(dialogCtx).textTheme.bodyMedium),
              const Spacer(),
              TextButton.icon(
                icon: const Icon(Icons.schedule_rounded, size: 16),
                label: Text(start.format(dialogCtx)),
                onPressed: () async {
                  final picked = await showTimePicker(context: dialogCtx, initialTime: start);
                  if (picked != null) setDialog(() => start = picked);
                },
              ),
            ]),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx, false), child: Text(l.cancel)),
            FilledButton(onPressed: () => Navigator.pop(dialogCtx, true), child: Text(l.save)),
          ],
        ),
      ),
    );
    final h = int.tryParse(hoursCtrl.text.trim()) ?? 0;
    final m = int.tryParse(minutesCtrl.text.trim()) ?? 0;
    hoursCtrl.dispose();
    minutesCtrl.dispose();
    final seconds = (h < 0 ? 0 : h) * 3600 + (m < 0 ? 0 : m) * 60;
    if (saved != true || !mounted || seconds <= 0) return;

    var startedAt = DateTime(day.year, day.month, day.day, start.hour, start.minute);
    final latest = DateTime.now().subtract(Duration(seconds: seconds));
    if (startedAt.isAfter(latest)) startedAt = latest;
    final ok = await api.addListeningSession(itemId: widget.itemId, startedAt: startedAt, seconds: seconds);
    if (!mounted) return;
    showOverlayToast(
      context,
      ok ? l.sessionAdded : l.sessionAddFailed,
      icon: ok ? Icons.check_rounded : Icons.error_outline_rounded,
    );
    if (ok) setState(() => _serverFuture = _fetchServerSessions());
  }

  Future<void> _showServerSessionDetails(
    Map<String, dynamic> session,
  ) async {
    final changed = await showAdaptiveActionMenu<bool>(
      context: context,
      desktopWidth: 520,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => SessionDetailsSheet(
        session: session,
        onJumped: () {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) Navigator.maybePop(context);
          });
        },
      ),
    );
    if (changed == true && mounted) {
      setState(() => _serverFuture = _fetchServerSessions());
    }
  }

  Widget _serverMessage(
    String message,
    AppLocalizations l,
    ColorScheme cs, {
    bool showRetry = false,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_outlined,
              size: 36,
              color: cs.onSurface.withValues(alpha: 0.18),
            ),
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: widget.tt.bodyMedium?.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
            if (showRetry) ...[
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: _retryServerSessions,
                child: Text(l.retry),
              ),
            ],
          ],
        ),
      ),
    );
  }

}
