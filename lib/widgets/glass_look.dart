import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/native_tab_bar.dart';
import '../services/player_settings.dart';
import 'expressive.dart';

/// True while the iOS Liquid Glass look is on.
bool get glassLook => NativeTabBar.active.value;

/// The player card's corners are rounder under either of the two looks.
bool get softCardCorners => expressiveNotifier.value || glassLook;

/// The cover's own colour as a card background, pulled down to a calm shade
/// so a bright cover (a yellow one, say) doesn't flood the card. Dark themes
/// get a deep tone of it and light themes a pale one.
Color solidCoverBackground(Color cover, {required bool dark}) {
  final hsl = HSLColor.fromColor(cover);
  return hsl
      .withSaturation(hsl.saturation.clamp(0.0, dark ? 0.5 : 0.45))
      .withLightness(dark ? 0.16 : 0.87)
      .toColor();
}

/// The Tonal card background: the cover's colour kept rich, a little lighter
/// at the top than at the bottom. A cover with no real colour stays gray.
List<Color> tonalCoverBackground(Color cover, {required bool dark}) {
  final hsl = HSLColor.fromColor(cover);
  final strong = hsl.withSaturation(hsl.saturation.clamp(0.0, dark ? 0.7 : 0.85));
  return [
    strong.withLightness(dark ? 0.26 : 0.87).toColor(),
    strong.withLightness(dark ? 0.16 : 0.78).toColor(),
  ];
}

/// What a button is filled with on the Tonal background: the same colour a
/// step away from the background, so it stands off it without a border.
Color tonalButtonFill(Color cover, {required bool dark}) {
  final hsl = HSLColor.fromColor(cover);
  return hsl
      .withSaturation(hsl.saturation.clamp(0.0, dark ? 0.55 : 0.8))
      .withLightness(dark ? 0.34 : 0.68)
      .toColor();
}

/// Where a gradient card background starts: the cover's colour at a softer
/// strength, fading to the surface.
Color gradientCoverStart(Color cover, {required bool dark}) {
  final hsl = HSLColor.fromColor(cover);
  return hsl
      .withSaturation(hsl.saturation.clamp(0.0, dark ? 0.55 : 0.5))
      .withLightness(dark ? 0.24 : 0.8)
      .toColor();
}

/// The play or pause icon, with the one morphing into the other, the way
/// iOS animates the control.
class MorphingPlayIcon extends StatefulWidget {
  final bool playing;
  final double size;
  final Color color;

  const MorphingPlayIcon({
    super.key,
    required this.playing,
    required this.size,
    required this.color,
  });

  @override
  State<MorphingPlayIcon> createState() => _MorphingPlayIconState();
}

class _MorphingPlayIconState extends State<MorphingPlayIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
    value: widget.playing ? 1 : 0,
  );

  @override
  void didUpdateWidget(MorphingPlayIcon old) {
    super.didUpdateWidget(old);
    if (old.playing == widget.playing) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = widget.playing ? 1 : 0;
    } else if (widget.playing) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedIcon(
        icon: AnimatedIcons.play_pause,
        progress: _controller,
        size: widget.size,
        color: widget.color,
      );
}

/// True while the player card is drawn in the iOS glass look: glass circles
/// for the controls and one glass bar for its buttons.
bool get glassCard => glassLook && !PlayerSettings.einkMode;

/// A glass surface on the player card: a pale see-through fill, brighter
/// along the top, with a thin bright edge. The card behind is flat color or
/// already blurred, so nothing is blurred again here.
ShapeDecoration glassDecoration(BuildContext context, {double? radius, double strength = 1}) {
  final dark = Theme.of(context).brightness == Brightness.dark;
  final top = (dark ? 0.17 : 0.6) * strength;
  final bottom = (dark ? 0.09 : 0.42) * strength;
  final edge = BorderSide(color: Colors.white.withValues(alpha: dark ? 0.2 : 0.75));
  return ShapeDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Colors.white.withValues(alpha: top.clamp(0.0, 1.0)),
        Colors.white.withValues(alpha: bottom.clamp(0.0, 1.0)),
      ],
    ),
    shape: radius == null
        ? StadiumBorder(side: edge)
        : RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius), side: edge),
  );
}

/// A round piece of glass over a picture, such as the play button on a
/// cover. The picture behind it is blurred, then the glass drawn over that.
class GlassDisc extends StatelessWidget {
  final double size;

  /// How solid the glass is, from 0 (only a faint ring) to 1.
  final double strength;
  final Widget child;

  const GlassDisc({super.key, required this.size, this.strength = 1, required this.child});

  @override
  Widget build(BuildContext context) {
    final s = strength.clamp(0.0, 1.0);
    return ClipOval(
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 14 * s, sigmaY: 14 * s),
        child: Container(
          width: size,
          height: size,
          color: Colors.black.withValues(alpha: 0.2 * s),
          foregroundDecoration: ShapeDecoration(
            shape: CircleBorder(
              side: BorderSide(color: Colors.white.withValues(alpha: 0.14 + 0.26 * s)),
            ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 0.3 * s),
                  Colors.white.withValues(alpha: 0.12 * s),
                ],
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// The play button over a cover as the system's own glass, so it follows
/// the phone's glass settings. Paused or loading it is glass; playing, it
/// thins to a faint pause mark. It never takes a touch: the cover under it
/// does.
class NativeGlassPlayButton extends StatefulWidget {
  final double size;
  final double iconSize;
  final bool playing;
  final bool loading;

  const NativeGlassPlayButton({
    super.key,
    required this.size,
    required this.iconSize,
    required this.playing,
    this.loading = false,
  });

  @override
  State<NativeGlassPlayButton> createState() => _NativeGlassPlayButtonState();
}

class _NativeGlassPlayButtonState extends State<NativeGlassPlayButton> {
  MethodChannel? _channel;

  Future<void> _send() async {
    try {
      await _channel?.invokeMethod('set', {'playing': widget.playing, 'loading': widget.loading});
    } catch (_) {
      // The view went away between the change and the call.
    }
  }

  @override
  void didUpdateWidget(NativeGlassPlayButton old) {
    super.didUpdateWidget(old);
    if (old.playing != widget.playing || old.loading != widget.loading) _send();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: widget.size,
      child: IgnorePointer(
        child: UiKitView(
          viewType: 'com.absorb/glass_play_button',
          creationParams: {
            'playing': widget.playing,
            'loading': widget.loading,
            'iconSize': widget.iconSize,
          },
          creationParamsCodec: const StandardMessageCodec(),
          onPlatformViewCreated: (id) {
            _channel = MethodChannel('com.absorb/glass_play_button_$id');
            _send();
          },
        ),
      ),
    );
  }
}

/// How a sheet comes up and leaves under the glass look: quick off the mark
/// and settling gently, the way iOS sheets move.
const AnimationStyle glassSheetMotion = AnimationStyle(
  duration: Duration(milliseconds: 520),
  reverseDuration: Duration(milliseconds: 360),
  curve: Cubic(0.32, 0.72, 0, 1),
  reverseCurve: Cubic(0.32, 0.72, 0, 1),
);

/// Marks content as sitting on a glass sheet, which has already drawn its
/// surface.
class GlassSheetScope extends InheritedWidget {
  const GlassSheetScope({super.key, required super.child});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<GlassSheetScope>() != null;

  @override
  bool updateShouldNotify(GlassSheetScope old) => false;
}

/// A sheet's glass panel: lifted off the screen's edges, rounded all the way
/// round, with the page behind it blurred. Sheet content that paints the
/// theme's sheet color finds it clear here, so the panel shows through.
class GlassSheetFrame extends StatelessWidget {
  /// What the sheet would have been filled with. The panel is tinted with it.
  final Color? fill;
  final bool handle;
  final Widget child;

  const GlassSheetFrame({super.key, this.fill, this.handle = false, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final themed = theme.bottomSheetTheme.backgroundColor ?? theme.colorScheme.surfaceContainerLow;
    final base = (fill == null || fill!.a == 0) ? themed : fill!;
    final tint = base.withValues(alpha: dark ? 0.62 : 0.72);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(34),
      side: BorderSide(color: Colors.white.withValues(alpha: dark ? 0.16 : 0.6)),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(34),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: DecoratedBox(
            decoration: ShapeDecoration(color: tint, shape: shape),
            child: Theme(
              data: theme.copyWith(
                bottomSheetTheme: theme.bottomSheetTheme.copyWith(backgroundColor: Colors.transparent),
              ),
              child: GlassSheetScope(
                child: Material(
                  type: MaterialType.transparency,
                  child: handle
                      ? Column(mainAxisSize: MainAxisSize.min, children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 8, bottom: 4),
                            child: Container(
                              width: 38,
                              height: 5,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.onSurface.withValues(alpha: 0.35),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ),
                          Flexible(child: child),
                        ])
                      : child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
