import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// The card backgrounds drawn from a cover's colors as a pattern.
const coverPatternKinds = {'hydrodip', 'soak', 'soakin'};

/// The soak that spreads as the book is listened to. The plain one is
/// always soaked through.
const coverSoakInKind = 'soakin';

/// How many sizes that soak is drawn at from the start of a book to its end.
const coverSoakSteps = 40;

/// Which of those sizes a book [progress] of the way through shows.
int coverSoakStep(double progress) => (progress.clamp(0.0, 1.0) * coverSoakSteps).round();

/// A number from [text] that is the same on every run, which hashCode is not.
int coverPatternSeed(String text) {
  var hash = 0x811c9dc5;
  for (final unit in text.codeUnits) {
    hash = ((hash ^ unit) * 0x01000193) & 0x7fffffff;
  }
  return hash;
}

bool _vivid(Color c) {
  final hsv = HSVColor.fromColor(c);
  return hsv.saturation * hsv.value >= 0.2;
}

Color _withLightnessIn(Color c, double low, double high) {
  final hsl = HSLColor.fromColor(c);
  return hsl.withLightness(hsl.lightness.clamp(low, high)).toColor();
}

/// A dark of the same family for the others to run into. Dark yellow is
/// olive and dark green is murky, so those lean to amber and to teal.
Color _deep(Color c) {
  final hsl = HSLColor.fromColor(c);
  var hue = hsl.hue;
  if (hue > 20 && hue < 100) {
    hue -= (hue - 20) * 0.55;
  } else if (hue >= 100 && hue < 200) {
    hue += (200 - hue) * 0.25;
  }
  // A gray has no family, and stays gray.
  final saturation = hsl.saturation < 0.12 ? hsl.saturation : math.max(hsl.saturation, 0.55);
  return HSLColor.fromAHSL(1, hue, saturation, 0.1).toColor();
}

Color _pale(Color c) {
  final hsl = HSLColor.fromColor(c);
  return hsl.withSaturation(math.min(hsl.saturation, 0.5)).withLightness(0.9).toColor();
}

/// The colors a pattern runs through, darkest first, empty when the cover
/// has none. They are the cover's own, changed only where one is too dark or
/// too pale to show, plus a deep shade of the first for them to run into (a
/// pale one in light themes). Pushed brighter and fading to black between,
/// they came out as muddy neon that did not match the cover beside them.
List<Color> coverMarbleColors(List<Color> cover, {required bool dark}) {
  if (cover.isEmpty) return const [];
  final (low, high) = dark ? (0.34, 0.62) : (0.5, 0.72);
  final vivid = cover.where(_vivid).take(3);
  final colors = [
    for (final c in vivid.isEmpty ? [cover.first] : vivid) _withLightnessIn(c, low, high),
  ];
  // One color alone gets a paler twin, or there would be nothing to marble.
  if (colors.length == 1) {
    final hsl = HSLColor.fromColor(colors.first);
    colors.add(hsl
        .withLightness(math.min(hsl.lightness + 0.14, high + 0.1))
        .withSaturation(hsl.saturation * 0.85)
        .toColor());
  }
  colors.add(dark ? _deep(colors.first) : _pale(colors.first));
  colors.sort((a, b) => _toOklab(a).$1.compareTo(_toOklab(b).$1));
  return colors;
}

/// The background [kind] drawn from a cover's main colors, null when it has
/// none. [seed] picks which of its many shapes it takes. [progress] is how
/// far through the book is, 0 to 1, which only the spreading soak shows.
Future<ui.Image?> buildCoverPattern(
  String kind,
  List<Color> cover,
  int seed, {
  required bool dark,
  double progress = 0,
}) async {
  final colors = coverMarbleColors(cover, dark: dark);
  if (colors.isEmpty) return null;
  final ramp = _Ramp(colors, dark: dark);
  final sharp = await switch (kind) {
    'soak' => _soak(ramp, seed, 1),
    coverSoakInKind => _soak(ramp, seed, progress.clamp(0.0, 1.0)),
    _ => _hydroDip(ramp, seed),
  };
  try {
    return await _soften(sharp);
  } finally {
    sharp.dispose();
  }
}

const _width = 180;
const _height = 320;

/// Takes the pixel edges off. Done once per cover, so nothing is blurred
/// while the card is on screen.
Future<ui.Image> _soften(ui.Image sharp) async {
  final area = Rect.fromLTWH(0, 0, _width.toDouble(), _height.toDouble());
  final recorder = ui.PictureRecorder();
  Canvas(recorder, area).drawImageRect(
    sharp,
    area,
    area,
    Paint()..imageFilter = ui.ImageFilter.blur(sigmaX: 2.5, sigmaY: 2.5, tileMode: TileMode.clamp),
  );
  final picture = recorder.endRecording();
  try {
    return await picture.toImage(_width, _height);
  } finally {
    picture.dispose();
  }
}

typedef _Lab = (double, double, double);

double _toLinear(double c) =>
    c <= 0.04045 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();

double _fromLinear(double c) {
  final v = c.clamp(0.0, 1.0);
  return v <= 0.0031308 ? v * 12.92 : 1.055 * math.pow(v, 1 / 2.4) - 0.055;
}

double _cubeRoot(double x) => x < 0 ? -math.pow(-x, 1 / 3).toDouble() : math.pow(x, 1 / 3).toDouble();

// Oklab: halfway between two colors in it is the color the eye expects, where
// halfway between their red, green and blue is a gray.
_Lab _toOklab(Color c) {
  final r = _toLinear(c.r), g = _toLinear(c.g), b = _toLinear(c.b);
  final l = _cubeRoot(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b);
  final m = _cubeRoot(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b);
  final s = _cubeRoot(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b);
  return (
    0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s,
    1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s,
    0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s,
  );
}

(int, int, int) _fromOklab(_Lab lab) {
  final l = lab.$1 + 0.3963377774 * lab.$2 + 0.2158037573 * lab.$3;
  final m = lab.$1 - 0.1055613458 * lab.$2 - 0.0638541728 * lab.$3;
  final s = lab.$1 - 0.0894841775 * lab.$2 - 1.2914855480 * lab.$3;
  final l3 = l * l * l, m3 = m * m * m, s3 = s * s * s;
  int byte(double linear) => (_fromLinear(linear) * 255).round();
  return (
    byte(4.0767416621 * l3 - 3.3077115913 * m3 + 0.2309699292 * s3),
    byte(-1.2684380046 * l3 + 2.6097574011 * m3 - 0.3413193965 * s3),
    byte(-0.0041960863 * l3 - 0.7034186147 * m3 + 1.7076147010 * s3),
  );
}

/// The colors run into one another, darkest to lightest, worked out once so
/// a pixel only has to look its color up.
class _Ramp {
  _Ramp(List<Color> colors, {required bool dark}) {
    final labs = [for (final c in colors) _toOklab(c)];
    final last = labs.length - 1;
    // The card's own shading darkens a dark theme's background further, so
    // only a little is taken off here.
    final dim = dark ? 0.9 : 1.0;
    for (var i = 0; i < _steps; i++) {
      final t = i / (_steps - 1) * last;
      final k = math.min(t.floor(), last - 1);
      final f = t - k;
      final ease = f * f * (3 - 2 * f);
      final a = labs[k], b = labs[k + 1];
      final (r, g, bl) = _fromOklab((
        (a.$1 + (b.$1 - a.$1) * ease) * dim,
        a.$2 + (b.$2 - a.$2) * ease,
        a.$3 + (b.$3 - a.$3) * ease,
      ));
      _rgb[i * 3] = r;
      _rgb[i * 3 + 1] = g;
      _rgb[i * 3 + 2] = bl;
    }
    final end = dark ? labs.first : labs.last;
    final (r, g, b) = _fromOklab(dark
        ? (end.$1 * 0.55, end.$2 * 0.8, end.$3 * 0.8)
        : (0.96, end.$2 * 0.5, end.$3 * 0.5));
    _bareR = r;
    _bareG = g;
    _bareB = b;
  }

  static const _steps = 512;
  final Uint8List _rgb = Uint8List(_steps * 3);

  // The card where no color has reached it.
  late final int _bareR, _bareG, _bareB;

  /// Writes the pixel at [at]. [phase] counts bands: whole numbers are the
  /// lightest color and halfway between two is the darkest. [reached] is how
  /// much of the color is there, 0 to 1.
  void write(Uint8List pixels, int at, double phase, double reached) {
    final t = ((phase - phase.floorToDouble()) * 2 - 1).abs();
    final i = (t * (_steps - 1)).round() * 3;
    pixels[at] = (_bareR + (_rgb[i] - _bareR) * reached).round();
    pixels[at + 1] = (_bareG + (_rgb[i + 1] - _bareG) * reached).round();
    pixels[at + 2] = (_bareB + (_rgb[i + 2] - _bareB) * reached).round();
    pixels[at + 3] = 255;
  }
}

/// [where] says, for a point of the image, which band it is in and how much
/// of the color has reached it.
Future<ui.Image> _paint(
  _Ramp ramp,
  (double phase, double reached) Function(double u, double v) where,
) {
  final pixels = Uint8List(_width * _height * 4);
  var at = 0;
  for (var y = 0; y < _height; y++) {
    final v = y / (_height - 1);
    for (var x = 0; x < _width; x++) {
      final (phase, reached) = where(x / (_width - 1), v);
      ramp.write(pixels, at, phase, reached);
      at += 4;
    }
  }
  final done = Completer<ui.Image>();
  ui.decodeImageFromPixels(pixels, _width, _height, ui.PixelFormat.rgba8888, done.complete);
  return done.future;
}

/// Smooth random values over a coarse grid, the same for the same seed.
class _ValueNoise {
  _ValueNoise(int seed, this.cols, this.rows) : _values = Float64List((cols + 1) * (rows + 1)) {
    final random = math.Random(seed);
    for (var i = 0; i < _values.length; i++) {
      _values[i] = random.nextDouble();
    }
  }

  final int cols;
  final int rows;
  final Float64List _values;

  /// [u] and [v] run 0 to 1 across the image; past that the edge carries on.
  double at(double u, double v) {
    final x = u.clamp(0.0, 1.0) * cols;
    final y = v.clamp(0.0, 1.0) * rows;
    final x0 = math.min(x.floor(), cols - 1);
    final y0 = math.min(y.floor(), rows - 1);
    final fx = x - x0;
    final fy = y - y0;
    final sx = fx * fx * (3 - 2 * fx);
    final sy = fy * fy * (3 - 2 * fy);
    final row = cols + 1;
    final a = _values[y0 * row + x0];
    final b = _values[y0 * row + x0 + 1];
    final c = _values[(y0 + 1) * row + x0];
    final d = _values[(y0 + 1) * row + x0 + 1];
    return (a + (b - a) * sx) * (1 - sy) + (c + (d - c) * sx) * sy;
  }
}

/// Broad shapes with two finer layers on top.
class _LayeredNoise {
  _LayeredNoise(int seed)
      : _broad = _ValueNoise(seed, 2, 4),
        _mid = _ValueNoise(seed + 1, 4, 8),
        _fine = _ValueNoise(seed + 2, 9, 16);

  final _ValueNoise _broad;
  final _ValueNoise _mid;
  final _ValueNoise _fine;

  double at(double u, double v) =>
      _broad.at(u, v) * 0.55 + _mid.at(u, v) * 0.3 + _fine.at(u, v) * 0.15;
}

/// Paint floating on water: the colors folded into one another.
Future<ui.Image> _hydroDip(_Ramp ramp, int seed) {
  final pushX = _LayeredNoise(seed);
  final pushY = _LayeredNoise(seed + 10);
  final field = _LayeredNoise(seed + 20);
  return _paint(ramp, (u, v) {
    // Read from the middle of the field so the push rarely runs off its edge.
    final fu = 0.15 + 0.7 * u + (pushX.at(u, v) - 0.5) * 0.55;
    final fv = 0.15 + 0.7 * v + (pushY.at(u, v) - 0.5) * 0.3;
    return (field.at(fu, fv) * 2.8, 1.0);
  });
}

/// Ink soaking out from behind the cover: a ragged wet edge that is further
/// out the more of the book is done, with the colors in bands behind it. A
/// new book is a blot round the cover, a finished one has soaked the whole
/// card.
Future<ui.Image> _soak(_Ramp ramp, int seed, double progress) {
  // In card widths from the middle of the cover. The far corners are 1.34
  // away, further still where the edge runs slow.
  const start = 0.46;
  const end = 1.75;
  const bandGap = 0.56;
  final reach = _LayeredNoise(seed);
  final fray = _ValueNoise(seed + 7, 15, 26);
  final feather = _LayeredNoise(seed + 10);
  final front = start + (end - start) * progress;
  return _paint(ramp, (u, v) {
    final dx = u - 0.5;
    final dy = (v - 0.3) * (_height / _width);
    final r = math.sqrt(dx * dx + dy * dy);
    // How far the ink has to travel to get here, which is not the same in
    // every direction, so the edge is not a circle.
    final d = r * (1 + (reach.at(u, v) - 0.5) * 0.6) + (fray.at(u, v) - 0.5) * 0.07;
    final behind = math.max(front - d, 0.0);
    final past = math.max(d - front, 0.0);
    final soft = 0.035 + 0.05 * feather.at(u, v);
    return (behind / bandGap + 0.3, math.exp(-(past / soft) * (past / soft)));
  });
}
