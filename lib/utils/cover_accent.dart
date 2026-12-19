import 'dart:async';
import 'dart:convert';
import 'dart:typed_data' show ByteData;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';

import '../main.dart' show colorSourceNotifier, tonalStrengthNotifier, trueCoverColorsNotifier, useColorEverywhereNotifier;
import '../widgets/expressive.dart' show expressiveNotifier;
import '../services/scoped_prefs.dart';
import 'tonal_scheme.dart' show readableColor;

/// A book's colors from its cover color: softened, or kept close to the
/// cover when True cover colors is on.
ColorScheme schemeFromCover(Color seed, Brightness brightness) {
  final soft = ColorScheme.fromSeed(seedColor: seed, brightness: brightness);
  return trueCoverColorsNotifier.value ? trueCoverScheme(seed, soft) : soft;
}

/// [soft] with its main color kept close to the cover. The second and third
/// colors stay the soft ones: the faithful style pairs a color with its
/// opposite, so a red cover got blue next to it.
ColorScheme trueCoverScheme(Color seed, ColorScheme soft) {
  final faithful = ColorScheme.fromSeed(
    seedColor: seed,
    brightness: soft.brightness,
    dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
  );
  return _readableContainer(
    vividInDark(
      soft.copyWith(primary: faithful.primary, onPrimary: faithful.onPrimary, surfaceTint: faithful.surfaceTint),
      seed,
    ),
    seed,
  );
}

/// The faithful style fills with the cover's own color and writes on it in
/// near black or near white, whichever fits that one fill. The app draws the
/// accent and plain text on these fills too, and their ink on plain pages, so
/// the fill stays deep in dark mode and pale in light.
ColorScheme _readableContainer(ColorScheme cs, Color seed) {
  final dark = cs.brightness == Brightness.dark;
  final hsl = HSLColor.fromColor(seed);
  final shade = hsl.withSaturation(hsl.saturation.clamp(0.0, dark ? 0.6 : 0.8)).withLightness(dark ? 0.26 : 0.86);
  final fill = readableColor(
    readableColor(shade.toColor(), cs.primary, lighten: !dark, least: 3),
    cs.onSurface,
    lighten: !dark,
  );
  return cs.copyWith(
    primaryContainer: fill,
    onPrimaryContainer: readableColor(
      hsl.withSaturation(hsl.saturation.clamp(0.0, 0.7)).withLightness(dark ? 0.9 : 0.15).toColor(),
      fill,
      lighten: dark,
      least: 7,
    ),
  );
}

/// A cover color as the glow and card backgrounds show it: the cover's own
/// color with True cover colors on, a calmer version of the same hue otherwise.
Color shownCoverColor(Color raw) {
  final hsl = HSLColor.fromColor(raw);
  // In the Expressive look Tonal strength says how much of the cover's own
  // color is kept: toned down at the bottom, all of it at the top.
  final keep = expressiveNotifier.value
      ? 0.55 + 0.45 * tonalStrengthNotifier.value
      : (trueCoverColorsNotifier.value ? 0.8 : 0.55);
  return hsl.withSaturation(hsl.saturation * keep).toColor();
}

/// In dark mode Material makes the main accent a pale version of the color so
/// it reads on black, which turns any red pink. With True cover colors on,
/// the accent is the cover's color, lightened enough to read and a little
/// calmer than the cover itself. A cover with no real color is left alone.
ColorScheme vividInDark(ColorScheme scheme, Color seed) {
  if (scheme.brightness != Brightness.dark) return scheme;
  final hsl = HSLColor.fromColor(seed);
  if (hsl.saturation < 0.15) return scheme;
  // Blues and purples are far darker to the eye than other colors this light.
  final primary = readableColor(
    hsl.withLightness(hsl.lightness.clamp(0.6, 0.72)).withSaturation(hsl.saturation.clamp(0.45, 0.7)).toColor(),
    scheme.surfaceContainerHighest,
    lighten: true,
    least: 3,
  );
  return scheme.copyWith(
    primary: primary,
    onPrimary: primary.computeLuminance() > 0.3 ? Colors.black : Colors.white,
    surfaceTint: primary,
  );
}

/// The accent color of a cover, found once and remembered: in memory for
/// this run and in the preferences across runs, so a sheet opening on a
/// cover seen before paints in its color straight away. The palette is read
/// from a small copy of the image, a few milliseconds rather than the
/// second a full-size cover took.
class CoverAccents {
  CoverAccents._();

  // v3: browns and tans are no longer thrown out before the pick, so v2's
  // picks are redone.
  static const _prefsKey = 'cover_accent_seeds_v3';
  static const _keep = 400;
  static final Map<String, Color?> _known = {};
  static final Map<String, Future<Color?>> _inFlight = {};
  static Map<String, int>? _saved;

  /// The accent of the cover at [url] when it is already known, else null.
  static Color? known(String url) => _known[_keyOf(url)];

  /// The accent of the cover at [url], read through [provider] when it is
  /// not known yet. Null when the cover has no usable color.
  static Future<Color?> seed(String url, ImageProvider provider) {
    final key = _keyOf(url);
    if (_known.containsKey(key)) return Future.value(_known[key]);
    final running = _inFlight[key];
    if (running != null) return running;
    // A block, not an arrow: whenComplete waits on a future its callback
    // returns, and remove would hand back this very future.
    final found = _find(key, provider).whenComplete(() {
      _inFlight.remove(key);
    });
    _inFlight[key] = found;
    return found;
  }

  /// The same cover asked for at another size, with another sign-in token, or
  /// through another proxy prefix, is the same cover. The app color and the
  /// cards once kept apart picks for one cover, so a cover with two strong
  /// colors could tint the app in one and the card in the other.
  static String _keyOf(String url) {
    var key = url;
    final api = key.indexOf('/api/');
    if (api > 0) key = key.substring(api);
    final at = key.indexOf('?');
    if (at < 0) return key;
    final kept = key
        .substring(at + 1)
        .split('&')
        .where((p) => p.isNotEmpty && !p.startsWith('width=') && !p.startsWith('token='))
        .join('&');
    return kept.isEmpty ? key.substring(0, at) : '${key.substring(0, at)}?$kept';
  }

  @visibleForTesting
  static String keyOf(String url) => _keyOf(url);

  static Future<Map<String, int>> _loadSaved() async {
    final have = _saved;
    if (have != null) return have;
    final out = <String, int>{};
    try {
      final raw = await ScopedPrefs.getString(_prefsKey);
      if (raw != null && raw.isNotEmpty) {
        (jsonDecode(raw) as Map<String, dynamic>).forEach((k, v) {
          if (v is int) out[k] = v;
        });
      }
    } catch (_) {}
    return _saved ??= out;
  }

  static Future<Color?> _find(String key, ImageProvider provider) async {
    final saved = await _loadSaved();
    final argb = saved[key];
    if (argb != null) {
      final color = Color(argb);
      _known[key] = color;
      return color;
    }
    final t0 = DateTime.now();
    final palette = await _coverPalette(provider);
    final color = accentFromCoverPalette(palette);
    debugPrint(
      '[CoverAccent] ${color == null ? 'no accent' : 'accent found'} '
      'in ${DateTime.now().difference(t0).inMilliseconds}ms for $key',
    );
    _known[key] = color;
    if (color != null) {
      saved[key] = color.toARGB32();
      while (saved.length > _keep) {
        saved.remove(saved.keys.first);
      }
      unawaited(ScopedPrefs.setString(_prefsKey, jsonEncode(saved)));
    }
    return color;
  }
}

/// The few colors that fill most of a cover, for backgrounds built from more
/// than its accent. Kept for this run only: reading them takes a few
/// milliseconds from the same small copy of the image the accent uses.
class CoverPalettes {
  CoverPalettes._();

  static final Map<String, List<Color>> _known = {};
  static final Map<String, Future<List<Color>>> _inFlight = {};

  /// The cover's main colors, most common first. Empty when the cover has
  /// none to offer; the future fails when the image can't be read.
  static Future<List<Color>> dominant(String url, ImageProvider provider) {
    final key = CoverAccents._keyOf(url);
    final have = _known[key];
    if (have != null) return Future.value(have);
    final running = _inFlight[key];
    if (running != null) return running;
    final found = _find(key, provider).whenComplete(() {
      _inFlight.remove(key);
    });
    _inFlight[key] = found;
    return found;
  }

  static Future<List<Color>> _find(String key, ImageProvider provider) async {
    final palette = await _coverPalette(provider);
    return _known[key] = dominantFromCoverPalette(palette);
  }
}

/// Up to [count] of a cover's colors, the ones covering the most of it first.
/// A shade close to one already taken is passed over, so the result is the
/// cover's different colors and not four cuts of its background.
List<Color> dominantFromCoverPalette(PaletteGenerator palette, {int count = 4}) {
  final swatches = [...palette.paletteColors]..sort((a, b) => b.population.compareTo(a.population));
  final picked = <Color>[];
  for (final pc in swatches) {
    if (picked.any((c) => _closeShades(c, pc.color))) continue;
    picked.add(pc.color);
    if (picked.length == count) break;
  }
  return picked;
}

bool _closeShades(Color a, Color b) {
  final x = HSLColor.fromColor(a);
  final y = HSLColor.fromColor(b);
  final turn = (x.hue - y.hue).abs();
  final hueGap = turn > 180 ? 360 - turn : turn;
  // Hue means nothing between two grays, so lightness alone tells them apart.
  final bothGray = x.saturation < 0.12 && y.saturation < 0.12;
  return (bothGray || hueGap < 28) && (x.lightness - y.lightness).abs() < 0.18;
}

/// The palette's own default also drops browns and tans, which left a brown
/// cover with nothing but its shadows to pick from.
/// The palette of the top of a cover: the "Only from Audible" badge sits in
/// the bottom corner and would otherwise be the brightest color on a dark
/// cover. Only a small copy is read, and the colors are counted off the main
/// thread, so a cover seen for the first time doesn't hold up what is moving.
Future<PaletteGenerator> _coverPalette(ImageProvider provider) async {
  final stream = ResizeImage(provider, width: 96).resolve(ImageConfiguration.empty);
  final loaded = Completer<ui.Image>();
  late final ImageStreamListener listener;
  listener = ImageStreamListener(
    (info, _) {
      stream.removeListener(listener);
      if (!loaded.isCompleted) loaded.complete(info.image);
    },
    onError: (error, stack) {
      stream.removeListener(listener);
      if (!loaded.isCompleted) loaded.completeError(error, stack);
    },
  );
  stream.addListener(listener);
  final image = await loaded.future.timeout(
    const Duration(seconds: 15),
    onTimeout: () {
      stream.removeListener(listener);
      throw TimeoutException('cover did not load');
    },
  );
  final ByteData? bytes;
  try {
    bytes = await image.toByteData();
  } finally {
    image.dispose();
  }
  if (bytes == null) throw StateError('cover could not be read');
  return compute(_paletteOf, (bytes: bytes, width: image.width, height: image.height));
}

Future<PaletteGenerator> _paletteOf(({ByteData bytes, int width, int height}) image) => PaletteGenerator.fromByteData(
  EncodedImage(image.bytes, width: image.width, height: image.height),
  maximumColorCount: 16,
  region: Rect.fromLTWH(0, 0, image.width.toDouble(), (image.width * 0.72).clamp(1.0, image.height.toDouble())),
  filters: const [_notBlackOrWhite],
);

bool _notBlackOrWhite(HSLColor color) => color.lightness > 0.05 && color.lightness < 0.95;

/// Picks an accent color from a cover's [palette].
///
/// A strong color on a cover comes back split into several shades, so shades
/// of one hue are counted together, each by how vivid it is and how much of
/// the cover it fills. Murky near-blacks and greys don't count. The winning
/// hue is shown by its most vivid shade that isn't a speck: the red title on
/// a black cover wins over the cover's near-black, and a mostly blue cover
/// stays blue. With no real color at all, the most common one is used.
Color? accentFromCoverPalette(PaletteGenerator palette) {
  final swatches = palette.paletteColors;
  final total = swatches.fold<int>(0, (n, c) => n + c.population);
  if (total == 0) return palette.dominantColor?.color;
  final score = <int, double>{};
  final share = <int, double>{};
  final members = <int, List<PaletteColor>>{};
  for (final pc in swatches) {
    final hsv = HSVColor.fromColor(pc.color);
    if (hsv.saturation * hsv.value < 0.12) continue;
    final family = ((hsv.hue + 15) % 360 ~/ 30);
    final part = pc.population / total;
    score[family] = (score[family] ?? 0) + part * hsv.saturation * hsv.saturation * hsv.value;
    share[family] = (share[family] ?? 0) + part;
    (members[family] ??= []).add(pc);
  }
  int? best;
  for (final f in score.keys) {
    if (share[f]! < 0.03) continue;
    if (best == null || score[f]! > score[best]!) best = f;
  }
  if (best == null) return palette.dominantColor?.color;
  PaletteColor? pick;
  var pickVivid = -1.0;
  for (final pc in members[best]!) {
    if (pc.population / total < 0.005) continue;
    final hsv = HSVColor.fromColor(pc.color);
    final vivid = hsv.saturation * hsv.value;
    if (vivid > pickVivid) {
      pick = pc;
      pickVivid = vivid;
    }
  }
  return (pick ?? members[best]!.first).color;
}

/// Mean brightness of the top strip of a blurred cover - the strip the
/// player's progress row sits on. Read from the small blurred image the cards
/// already keep, and only every fourth pixel, so this is a few thousand
/// samples once per cover.
///
/// Deliberately averages the gamma-encoded bytes rather than linearising them:
/// the threshold this feeds is about what the eye reads as light or dark, and
/// mid-grey should land near the middle.
Future<double?> topStripLuminance(ui.Image image) async {
  try {
    final rows = (image.height * 0.28).round().clamp(1, image.height);
    final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    if (data == null) return null;
    final bytes = data.buffer.asUint8List();
    var total = 0.0;
    var count = 0;
    for (var y = 0; y < rows; y++) {
      for (var x = 0; x < image.width; x += 4) {
        final i = (y * image.width + x) * 4;
        if (i + 2 >= bytes.length) break;
        total += (0.2126 * bytes[i] + 0.7152 * bytes[i + 1] + 0.0722 * bytes[i + 2]) / 255.0;
        count++;
      }
    }
    return count == 0 ? null : total / count;
  } catch (_) {
    return null;
  }
}

/// What the eye actually sees when a [scrim] at [scrimAlpha] is laid over
/// artwork of [artworkLuminance].
double scrimmedLuminance(double artworkLuminance, Color scrim, double scrimAlpha) =>
    artworkLuminance * (1 - scrimAlpha) + scrim.computeLuminance() * scrimAlpha;

/// Ink and its shadow for text drawn on a backdrop of [luminance].
///
/// The player's elapsed/percent/remaining row used to take its color from the
/// app theme, which says nothing about the cover behind it: a pale cover in
/// dark mode left white text on a near-white backdrop, which is what a user
/// reported as unreadable. Choosing by what is actually behind the text fixes
/// it in both directions, and needs no setting.
({Color ink, Color shadow}) inkForLuminance(double luminance) {
  final useLightInk = luminance < 0.45;
  return (
    ink: useLightInk ? Colors.white.withValues(alpha: 0.82) : Colors.black.withValues(alpha: 0.72),
    shadow: useLightInk ? Colors.black.withValues(alpha: 0.6) : Colors.white.withValues(alpha: 0.6),
  );
}

/// Whether a color picked in Settings is used everywhere, books included. Then
/// no cover's colors are shown, so none need working out.
bool pickedColorEverywhere() => colorSourceNotifier.value == 'manual' && useColorEverywhereNotifier.value;
