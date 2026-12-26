import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import '../services/native_tab_bar.dart';
import '../utils/tonal_scheme.dart' show readableColor;
import 'expressive.dart';

/// True while the iOS Liquid Glass look is on.
bool get glassLook => NativeTabBar.active.value;

/// The player card's corners are rounder in the Expressive look.
bool get softCardCorners => expressiveNotifier.value;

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

/// Every colour of a card on the Tonal background, all out of the one cover
/// colour so nothing on it comes from somewhere else. The surfaces are the
/// background's own shades; the rest is a vivid set made from the cover:
/// Play and the bars in the main colour, the round buttons a step off the
/// background, and the chapter pill and the button bar a deep tone of it.
/// A cover with no real colour stays gray.
ColorScheme tonalCardScheme(Color cover, {required bool dark}) {
  final brightness = dark ? Brightness.dark : Brightness.light;
  final hsl = HSLColor.fromColor(cover);
  final gray = (math.max(cover.r, math.max(cover.g, cover.b)) - math.min(cover.r, math.min(cover.g, cover.b))) < 0.08;
  final vivid = ColorScheme.fromSeed(
    seedColor: cover,
    brightness: brightness,
    dynamicSchemeVariant: gray ? DynamicSchemeVariant.monochrome : DynamicSchemeVariant.vibrant,
  );
  final background = tonalCoverBackground(cover, dark: dark);
  final buttons = tonalButtonFill(cover, dark: dark);
  final strong = hsl.withSaturation(hsl.saturation.clamp(0.0, dark ? 0.7 : 0.85));
  final deep = dark
      ? strong.withLightness(0.11).toColor()
      : hsl.withSaturation(hsl.saturation.clamp(0.0, 0.55)).withLightness(0.65).toColor();
  // Light text reads worst on the lighter end of the background and dark
  // text on the darker end.
  final hardest = dark ? background.first : background.last;
  final onSurface = readableColor(vivid.onSurface, hardest, lighten: dark, least: 7);
  final primary = readableColor(
    readableColor(vivid.primary, background.first, lighten: dark, least: 3),
    buttons,
    lighten: dark,
    least: 3,
  );
  return vivid.copyWith(
    surface: background.last,
    surfaceDim: background.last,
    surfaceBright: background.first,
    surfaceContainerLowest: deep,
    surfaceContainerLow: background.last,
    surfaceContainer: background.first,
    surfaceContainerHigh: buttons,
    surfaceContainerHighest: deep,
    onSurface: onSurface,
    onSurfaceVariant: readableColor(vivid.onSurfaceVariant, hardest, lighten: dark, least: 5.5),
    tertiary: readableColor(vivid.tertiary, hardest, lighten: dark),
    primary: primary,
    onPrimary: readableColor(vivid.onPrimary, primary, lighten: !dark),
    surfaceTint: primary,
    primaryContainer: deep,
    onPrimaryContainer: readableColor(vivid.onPrimaryContainer, deep, lighten: dark),
    secondaryContainer: buttons,
    onSecondaryContainer: readableColor(vivid.onSecondaryContainer, buttons, lighten: dark),
    outlineVariant: buttons,
  );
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

/// The shade laid over a card background [kind] from top to bottom, so text
/// reads on it. The blurred cover needs the heaviest; Solid and Tonal none.
List<Color> cardScrimColors(String kind, {required bool dark}) {
  if (kind == 'blurred') {
    return dark
        ? [
            Colors.black.withValues(alpha: 0.3),
            Colors.black.withValues(alpha: 0.6),
            Colors.black.withValues(alpha: 0.85),
          ]
        : [
            Colors.white.withValues(alpha: 0.4),
            Colors.white.withValues(alpha: 0.7),
            Colors.white.withValues(alpha: 0.9),
          ];
  }
  if (kind == 'solid' || kind == 'tonal') {
    return const [Colors.transparent, Colors.transparent, Colors.transparent];
  }
  return dark
      ? [
          Colors.black.withValues(alpha: 0.15),
          Colors.black.withValues(alpha: 0.4),
          Colors.black.withValues(alpha: 0.68),
        ]
      : [
          Colors.white.withValues(alpha: 0.25),
          Colors.white.withValues(alpha: 0.55),
          Colors.white.withValues(alpha: 0.8),
        ];
}

/// [cover] drawn [width] pixels across and blurred, for the blurred card
/// background. Small, as the blur hides the detail anyway.
Future<ui.Image> blurCoverImage(ui.Image cover, {int width = 200}) async {
  final height = math.max(1, (width * cover.height / cover.width).round());
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder, Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()));
  final paint = Paint()..imageFilter = ui.ImageFilter.blur(sigmaX: 30, sigmaY: 30, tileMode: TileMode.decal);
  canvas.drawImageRect(
    cover,
    Rect.fromLTWH(0, 0, cover.width.toDouble(), cover.height.toDouble()),
    Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
    paint,
  );
  final picture = recorder.endRecording();
  try {
    return await picture.toImage(width, height);
  } finally {
    picture.dispose();
  }
}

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
