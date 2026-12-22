import 'dart:math' as math;

import 'package:flutter/material.dart';

/// [base] with every surface a shade of [seed], for the Tonal background:
/// the page deepest and cards, sheets and fills each a step off it, so
/// nothing in the app is neutral gray. [soft] calms the color the way Soft
/// cover does. A seed with no real color leaves the surfaces gray.
///
/// [amount] is the Tonal strength setting, 0 to 1: how much of the color
/// gets into the surfaces. 0 is barely tinted, [tonalStrengthDefault] the
/// shades as they were designed, and 1 as much color as a shade can hold.
///
/// The accent stays the one [base] came with, and is only moved toward white
/// (or black, in light) when it would not read on a surface of its own color.
ColorScheme tonalScheme(
  ColorScheme base,
  Color seed, {
  bool soft = false,
  double amount = tonalStrengthDefault,
}) {
  final dark = base.brightness == Brightness.dark;
  final raw = HSLColor.fromColor(seed);
  final a = amount.clamp(0.0, 1.0);
  // Below the default the color is thinned out; above it the color is made
  // stronger and each shade's limit on it is lifted.
  final thin = a >= tonalStrengthDefault ? 1.0 : 0.15 + 0.85 * a / tonalStrengthDefault;
  final extra = a <= tonalStrengthDefault
      ? 0.0
      : (a - tonalStrengthDefault) / (1 - tonalStrengthDefault);
  final seedSaturation = math.min(1.0, raw.saturation * (soft ? 0.7 : 1.0) * (1 + 0.6 * extra));
  final hsl = raw.withSaturation(seedSaturation);
  Color shade(double lightness, double maxSaturation, {bool lift = true}) {
    final limit = lift ? maxSaturation + (1 - maxSaturation) * extra : maxSaturation;
    var c = hsl.withSaturation(math.min(hsl.saturation, limit) * thin).withLightness(lightness);
    if (!dark) return c.toColor();
    // Yellow, green and cyan are far brighter to the eye than red or blue at
    // the same lightness, so a dark shade of them is brought down until it
    // is not much brighter than the gray it replaces. Text reads the same on
    // every cover's color, and a yellow book does not light up the app.
    final ceiling = 1.5 * HSLColor.fromAHSL(1, 0, 0, lightness).toColor().computeLuminance();
    while (c.toColor().computeLuminance() > ceiling && c.lightness > 0.02) {
      c = c.withLightness(c.lightness - 0.005);
    }
    return c.toColor();
  }

  final highest = dark ? shade(0.23, 0.55) : shade(0.84, 0.7);
  final primaryContainer = dark ? shade(0.34, 0.6) : shade(0.76, 0.8);
  final secondaryContainer = dark ? shade(0.32, 0.5) : shade(0.78, 0.7);
  // The accent has to read on a plain surface and on a control that is on,
  // which is filled with the second of these.
  final primary = _readable(
    _readable(base.primary, highest, lighten: dark),
    secondaryContainer,
    lighten: dark,
  );
  final primaryMoved = primary != base.primary;

  return base.copyWith(
    surface: dark ? shade(0.10, 0.6) : shade(0.94, 0.7),
    surfaceDim: dark ? shade(0.08, 0.6) : shade(0.84, 0.7),
    surfaceBright: dark ? shade(0.26, 0.55) : shade(0.97, 0.7),
    surfaceContainerLowest: dark ? shade(0.08, 0.6) : shade(0.97, 0.7),
    surfaceContainerLow: dark ? shade(0.13, 0.6) : shade(0.92, 0.7),
    surfaceContainer: dark ? shade(0.155, 0.6) : shade(0.90, 0.7),
    surfaceContainerHigh: dark ? shade(0.19, 0.55) : shade(0.87, 0.7),
    surfaceContainerHighest: highest,
    primary: primary,
    onPrimary: primaryMoved ? _inkOn(primary) : base.onPrimary,
    surfaceTint: primary,
    primaryContainer: primaryContainer,
    onPrimaryContainer: _readableOn(primaryContainer, base.onPrimaryContainer),
    secondaryContainer: secondaryContainer,
    onSecondaryContainer: _readableOn(secondaryContainer, base.onSecondaryContainer),
    outline: dark ? shade(0.50, 0.3, lift: false) : shade(0.50, 0.35, lift: false),
    outlineVariant: dark ? shade(0.30, 0.4, lift: false) : shade(0.76, 0.5, lift: false),
  );
}

/// Where the Tonal strength setting starts.
const double tonalStrengthDefault = 0.5;

/// [cs] with its accent moved lighter (or darker, in light) until it reads
/// on [fill], for an accent that is drawn on a fill of its own color. An
/// accent that already reads is left as it is. On a dark yellow or green
/// fill even white falls a little short, and the accent ends up near white.
ColorScheme readableAccentOn(ColorScheme cs, Color fill) {
  final primary = _readable(cs.primary, fill, lighten: cs.brightness == Brightness.dark);
  if (primary == cs.primary) return cs;
  return cs.copyWith(primary: primary, onPrimary: _inkOn(primary), surfaceTint: primary);
}

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

Color _inkOn(Color fill) =>
    _contrast(Colors.black, fill) >= _contrast(Colors.white, fill) ? Colors.black : Colors.white;

Color _readableOn(Color fill, Color preferred) =>
    _contrast(preferred, fill) >= 4.5 ? preferred : _inkOn(fill);

/// [color] moved lighter or darker, a little at a time, until it stands out
/// from [surface] by [least]: 4.5 for text, 3 for icons and large labels.
Color readableColor(Color color, Color surface, {required bool lighten, double least = 4.5}) =>
    _readable(color, surface, lighten: lighten, least: least);

Color _readable(Color color, Color surface, {required bool lighten, double least = 4.5}) {
  if (_contrast(color, surface) >= least) return color;
  var hsl = HSLColor.fromColor(color);
  while (_contrast(hsl.toColor(), surface) < least) {
    final next = hsl.lightness + (lighten ? 0.02 : -0.02);
    if (next <= 0 || next >= 1) break;
    hsl = hsl.withLightness(next);
  }
  return hsl.toColor();
}
