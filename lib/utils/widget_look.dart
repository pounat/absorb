import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../main.dart' show manualColorScheme;
import '../services/player_settings.dart';
import '../widgets/cover_pattern.dart';
import '../widgets/glass_look.dart';
import 'cover_accent.dart' show shownCoverColor, trueCoverScheme;

/// The size the home screen widget's background is drawn at. The widget
/// crops it to its own shape, square or wide.
const widgetLookWidth = 180;
const widgetLookHeight = 320;

/// The background the playing card really shows, by the same rule the card
/// follows: E-ink is plain, the Tonal style is always Tonal, and otherwise
/// the one picked.
String effectiveWidgetBackground({
  required String picked,
  required bool eink,
  required bool tonal,
  required bool flat,
}) {
  if (eink) return 'off';
  if (tonal && !flat) return 'tonal';
  return PlayerSettings.cardBackgrounds.contains(picked) ? picked : 'blurred';
}

/// Which theme the widget is drawn for: `dark`, `light` or `system` for both.
String widgetLookThemes(ThemeMode mode, {required bool eink}) {
  if (eink) return 'light';
  return switch (mode) {
    ThemeMode.system => 'system',
    ThemeMode.light => 'light',
    ThemeMode.dark => 'dark',
  };
}

/// Whether each brightness is drawn for [themes], dark first.
List<bool> widgetLookDarks(String themes) => switch (themes) {
      'light' => const [false],
      'system' => const [true, false],
      _ => const [true],
    };

/// Everything the widget's look is made from, apart from light or dark.
class WidgetLookStyle {
  final String kind;

  /// The color picked from the playing cover, null when it has none yet.
  final Color? cover;

  /// The app's own color, for a cover with no color of its own.
  final Color appColor;

  /// The picked color, when it is used on every card.
  final Color? picked;
  final bool trueColors;
  final bool flat;
  final bool eink;

  /// The Tonal style is on, which changes how much cover color shows.
  final bool tonalStyle;
  final double tonalStrength;

  /// The Button background setting of the Tonal card.
  final String buttonFill;

  const WidgetLookStyle({
    required this.kind,
    this.cover,
    this.appColor = const Color(0xFF7C6FBF),
    this.picked,
    this.trueColors = false,
    this.flat = false,
    this.eink = false,
    this.tonalStyle = false,
    this.tonalStrength = 0.5,
    this.buttonFill = 'subtle',
  });

  bool get usesImage => kind == 'blurred' || coverPatternKinds.contains(kind);
}

/// The colors the widget draws its text, bar and buttons in.
class WidgetLookColors {
  final Color surface;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color accent;
  final Color playFill;
  final Color playInk;
  final Color skipFill;
  final Color skipInk;
  final Color track;

  const WidgetLookColors({
    required this.surface,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.accent,
    required this.playFill,
    required this.playInk,
    required this.skipFill,
    required this.skipInk,
    required this.track,
  });

  List<Color> get all => [surface, onSurface, onSurfaceVariant, accent, playFill, playInk, skipFill, skipInk, track];

  static WidgetLookColors? fromList(List<Color> c) => c.length != 9
      ? null
      : WidgetLookColors(
          surface: c[0],
          onSurface: c[1],
          onSurfaceVariant: c[2],
          accent: c[3],
          playFill: c[4],
          playInk: c[5],
          skipFill: c[6],
          skipInk: c[7],
          track: c[8],
        );
}

String _hex(Color c) => c.toARGB32().toRadixString(16).padLeft(8, '0');

/// The colors as nine 8-digit ARGB hex values, comma separated.
String encodeWidgetColors(WidgetLookColors colors) => colors.all.map(_hex).join(',');

/// The colors back from [encodeWidgetColors], or null when it is not that.
WidgetLookColors? decodeWidgetColors(String? text) {
  if (text == null || text.isEmpty) return null;
  final parts = text.split(',');
  if (parts.length != 9) return null;
  final colors = <Color>[];
  for (final p in parts) {
    final v = p.trim();
    if (v.length != 8) return null;
    final n = int.tryParse(v, radix: 16);
    if (n == null) return null;
    colors.add(Color(n));
  }
  return WidgetLookColors.fromList(colors);
}

/// The color the card's background is made from.
Color widgetBackdropColor(WidgetLookStyle style, {required bool dark}) {
  if (style.picked != null) return style.picked!;
  final cover = style.cover;
  if (cover == null) return _plainScheme(style, style.appColor, dark: dark).primary;
  return shownCoverColor(
    cover,
    tonal: style.tonalStyle,
    tonalStrength: style.tonalStrength,
    trueColors: style.trueColors,
  );
}

DynamicSchemeVariant _variant(WidgetLookStyle style) =>
    style.flat || style.eink ? DynamicSchemeVariant.vibrant : DynamicSchemeVariant.tonalSpot;

ColorScheme _plainScheme(WidgetLookStyle style, Color seed, {required bool dark}) => ColorScheme.fromSeed(
      seedColor: seed,
      brightness: dark ? Brightness.dark : Brightness.light,
      dynamicSchemeVariant: _variant(style),
    );

/// The card's colors for [style], as the card builds them.
ColorScheme widgetLookScheme(WidgetLookStyle style, {required bool dark}) {
  final brightness = dark ? Brightness.dark : Brightness.light;
  // E-ink is always light.
  if (style.eink) {
    return ColorScheme.fromSeed(
      seedColor: Colors.grey,
      brightness: Brightness.light,
      dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
    );
  }
  if (style.kind == 'tonal') return tonalCardScheme(widgetBackdropColor(style, dark: dark), dark: dark);
  if (style.picked != null) return manualColorScheme(style.picked!, brightness);
  final cover = style.cover;
  if (cover == null) return _plainScheme(style, style.appColor, dark: dark);
  return style.trueColors
      ? trueCoverScheme(cover, ColorScheme.fromSeed(seedColor: cover, brightness: brightness))
      : _plainScheme(style, cover, dark: dark);
}

Color _surface(WidgetLookStyle style, ColorScheme cs, {required bool dark}) {
  if (style.kind == 'tonal' && !style.eink) return cs.surface;
  if (style.eink) return Colors.white;
  if (style.flat) return dark ? Colors.black : Colors.white;
  return cs.surface;
}

/// The nine colors for the widget, from the same helpers the card uses.
WidgetLookColors widgetLookColors(WidgetLookStyle style, {required bool dark}) {
  final cs = widgetLookScheme(style, dark: dark);
  final surface = _surface(style, cs, dark: dark);
  final tonal = style.kind == 'tonal' && !style.eink;
  final Color playFill;
  final Color playInk;
  if (tonal) {
    playFill = cs.primary;
    playInk = cs.onPrimary;
  } else {
    playFill = Color.alphaBlend(cs.primary.withValues(alpha: 0.38), surface);
    playInk = ThemeData.estimateBrightnessForColor(playFill) == Brightness.dark ? Colors.white : Colors.black;
  }
  var skipFill = cs.onSurface.withValues(alpha: 0.08);
  if (tonal && style.buttonFill != 'clear') {
    final tone = tonalButtonFill(widgetBackdropColor(style, dark: dark), dark: dark);
    skipFill = style.buttonFill == 'solid' ? tone : tone.withValues(alpha: 0.55);
  }
  return WidgetLookColors(
    surface: surface,
    onSurface: cs.onSurface,
    onSurfaceVariant: cs.onSurfaceVariant,
    accent: cs.primary,
    playFill: playFill,
    playInk: playInk,
    skipFill: skipFill,
    skipInk: cs.onSurface,
    track: cs.onSurface.withValues(alpha: 0.24),
  );
}

/// What the widget's look was made from, so it is only drawn again when one
/// of the things it shows changed. [coverKey] names the cover picture.
String widgetLookSignature(
  WidgetLookStyle style, {
  required String coverKey,
  required String themes,
  required int soakStep,
  required bool expressive,
  required bool controlShapes,
}) {
  String argb(Color? c) => c == null ? '' : _hex(c);
  final usesAppColor = style.picked == null && style.cover == null;
  return [
    style.kind,
    style.usesImage ? coverKey : '',
    themes,
    style.trueColors,
    style.flat,
    style.eink,
    argb(style.picked),
    argb(style.cover),
    usesAppColor ? argb(style.appColor) : '',
    style.kind == coverSoakInKind ? soakStep : 0,
    style.tonalStyle ? style.tonalStrength.toStringAsFixed(3) : '',
    style.kind == 'tonal' ? style.buttonFill : '',
    expressive,
    controlShapes,
  ].join('|');
}

/// The card's background for [style] as a PNG, scrim and all, or null when
/// it could not be drawn. [cover] is the cover image for the blurred
/// background, [palette] the cover's main colors for the patterns.
Future<Uint8List?> drawWidgetBackground(
  WidgetLookStyle style, {
  required bool dark,
  ui.Image? cover,
  List<Color> palette = const [],
  int patternSeed = 0,
  int soakStep = 0,
}) async {
  const w = widgetLookWidth;
  const h = widgetLookHeight;
  final area = Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble());
  final cs = widgetLookScheme(style, dark: dark);
  final surface = _surface(style, cs, dark: dark);
  final backdrop = widgetBackdropColor(style, dark: dark);
  ui.Image? pattern;
  ui.Image? blurred;
  try {
    if (coverPatternKinds.contains(style.kind)) {
      final colors = style.picked != null ? [style.picked!] : palette;
      if (colors.isNotEmpty) {
        pattern = await buildCoverPattern(
          style.kind,
          colors,
          patternSeed,
          dark: dark,
          progress: soakStep / coverSoakSteps,
        );
      }
    } else if (style.kind == 'blurred' && cover != null) {
      blurred = await blurCoverImage(cover);
    }
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder, area);
    canvas.drawRect(area, Paint()..color = surface);
    switch (style.kind) {
      case 'off':
        break;
      case 'solid':
        canvas.drawRect(area, Paint()..color = solidCoverBackground(backdrop, dark: dark));
      case 'tonal':
        canvas.drawRect(
          area,
          Paint()
            ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: tonalCoverBackground(backdrop, dark: dark),
            ).createShader(area),
        );
      case 'blurred':
        if (blurred != null) {
          paintImage(canvas: canvas, rect: area, image: blurred, fit: BoxFit.cover, filterQuality: FilterQuality.medium);
        }
      default:
        if (pattern != null) {
          paintImage(canvas: canvas, rect: area, image: pattern, fit: BoxFit.cover, filterQuality: FilterQuality.medium);
        } else {
          canvas.drawRect(
            area,
            Paint()
              ..shader = LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [gradientCoverStart(backdrop, dark: dark), cs.surface],
              ).createShader(area),
          );
        }
    }
    canvas.drawRect(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: cardScrimColors(style.kind, dark: dark),
        ).createShader(area),
    );
    final picture = recorder.endRecording();
    final image = await picture.toImage(w, h);
    picture.dispose();
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      return data?.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  } catch (e) {
    debugPrint('[WidgetLook] ${style.kind} background failed: $e');
    return null;
  } finally {
    pattern?.dispose();
    blurred?.dispose();
  }
}
