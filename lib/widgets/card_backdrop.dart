import 'dart:io';
import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import 'package:flutter/material.dart';

import '../main.dart' show manualSeedNotifier;
import '../services/player_settings.dart';
import '../utils/app_platform.dart';
import '../utils/cover_accent.dart';
import '../utils/local_path.dart';
import 'cover_pattern.dart';
import 'glass_look.dart';
import 'tonal_book_theme.dart';

/// The card background a details card wears: the player card's own, so a
/// card turning from one into the other stays the same card. E-ink keeps
/// the plain one, and the Tonal background and a TV are always Tonal.
String detailsCardBackground() => PlayerSettings.einkMode
    ? 'off'
    : tonalLook || AppPlatform.isTv
        ? 'tonal'
        : PlayerSettings.cardBackgroundNow;

/// [theme] in the colors of a card on the Tonal background made from
/// [cover], for a details card to match the player card.
ThemeData tonalCardThemeData(ThemeData theme, Color cover) {
  final cs = tonalCardScheme(cover, dark: theme.brightness == Brightness.dark);
  final base = tonalLook ? tonalBookThemeData(theme, cover) : theme;
  return base.copyWith(
    colorScheme: cs,
    scaffoldBackgroundColor: cs.surface,
    canvasColor: cs.surface,
    cardColor: cs.surfaceContainerHigh,
    dividerColor: cs.outlineVariant,
    cardTheme: base.cardTheme.copyWith(color: cs.surfaceContainerHigh),
  );
}

/// The color a card's background is made from: the cover's as the player
/// card shows it, or the picked one when that is used everywhere.
Color? cardBackdropColor(Color? cover) {
  if (PlayerSettings.einkMode) return null;
  if (pickedColorEverywhere()) return manualSeedNotifier.value;
  return cover == null ? null : shownCoverColor(cover);
}

/// The player card's background drawn behind a details card, from the same
/// setting and the same cover: Tonal, Solid, Gradient, a pattern, the
/// blurred cover or plain. A pattern shows the gradient until it is drawn.
class CardBackdrop extends StatefulWidget {
  final String kind;
  final Color? color;
  final String? coverUrl;
  final Map<String, String>? headers;

  /// Which of a pattern's shapes it takes: the same as the player card's.
  final String patternKey;

  /// How far through the book is, for the spreading soak.
  final double progress;

  const CardBackdrop({
    super.key,
    required this.kind,
    required this.color,
    required this.coverUrl,
    this.headers,
    required this.patternKey,
    this.progress = 0,
  });

  @override
  State<CardBackdrop> createState() => _CardBackdropState();
}

/// The cover a handful of pixels across, stretched over the whole card: a
/// page this tall shows the steps of the player card's 32 pixels, and a real
/// blur behind it would cost every frame that scrolls.
Widget _blurOf(String url, Map<String, String>? headers) {
  const across = 10;
  if (isLocalFilePath(url)) {
    return Image.file(File(url),
        fit: BoxFit.cover,
        cacheWidth: across,
        filterQuality: FilterQuality.medium,
        gaplessPlayback: true,
        errorBuilder: (_, __, ___) => const SizedBox.shrink());
  }
  return CachedNetworkImage(
    imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
    imageUrl: url,
    httpHeaders: headers,
    fit: BoxFit.cover,
    memCacheWidth: across,
    filterQuality: FilterQuality.medium,
    fadeInDuration: Duration.zero,
    fadeOutDuration: Duration.zero,
    errorWidget: (_, __, ___) => const SizedBox.shrink(),
  );
}

class _CardBackdropState extends State<CardBackdrop> {
  ui.Image? _pattern;
  String? _patternFor;

  @override
  void dispose() {
    _pattern?.dispose();
    super.dispose();
  }

  void _ensurePattern(bool dark) {
    final url = widget.coverUrl;
    if (url == null || !coverPatternKinds.contains(widget.kind)) return;
    final step = widget.kind == coverSoakInKind ? coverSoakStep(widget.progress) : 0;
    final key = '${widget.kind}|$url|$dark|$step|${pickedColorEverywhere()}';
    if (_patternFor == key) return;
    _patternFor = key;
    () async {
      ui.Image? image;
      try {
        final colors = pickedColorEverywhere()
            ? [manualSeedNotifier.value]
            : await CoverPalettes.dominant(
                url,
                isLocalFilePath(url)
                    ? FileImage(File(url)) as ImageProvider
                    : CachedNetworkImageProvider(url,
                        headers: widget.headers, imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet),
              );
        image = await buildCoverPattern(
          widget.kind,
          colors,
          coverPatternSeed(widget.patternKey),
          dark: dark,
          progress: step / coverSoakSteps,
        );
      } catch (e) {
        debugPrint('[CardBackdrop] ${widget.kind} background failed for $url: $e');
      }
      if (!mounted || _patternFor != key) {
        image?.dispose();
        return;
      }
      final old = _pattern;
      setState(() => _pattern = image);
      old?.dispose();
    }();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final kind = widget.kind;
    final color = widget.color ?? theme.colorScheme.primary;
    _ensurePattern(dark);
    final Widget fill;
    switch (kind) {
      case 'off':
        fill = ColoredBox(color: theme.scaffoldBackgroundColor);
      case 'solid':
        fill = ColoredBox(color: solidCoverBackground(color, dark: dark));
      case 'tonal':
        fill = DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: tonalCoverBackground(color, dark: dark),
            ),
          ),
        );
      case 'blurred' when widget.coverUrl != null:
        fill = ColoredBox(
          color: dark ? Colors.black : Colors.white,
          child: _blurOf(widget.coverUrl!, widget.headers),
        );
      default:
        fill = _pattern != null && coverPatternKinds.contains(kind)
            ? RawImage(image: _pattern, fit: BoxFit.cover, filterQuality: FilterQuality.medium)
            : DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [gradientCoverStart(color, dark: dark), theme.colorScheme.surface],
                  ),
                ),
              );
    }
    // Long text sits on it here, so the blurred cover and the patterns get
    // the player card's scrim; the plain shades are dark enough already.
    final scrim = switch (kind) {
      'off' || 'solid' || 'tonal' => null,
      'blurred' => dark
          ? [Colors.black.withValues(alpha: 0.45), Colors.black.withValues(alpha: 0.7), Colors.black.withValues(alpha: 0.88)]
          : [Colors.white.withValues(alpha: 0.5), Colors.white.withValues(alpha: 0.75), Colors.white.withValues(alpha: 0.9)],
      _ => dark
          ? [Colors.black.withValues(alpha: 0.2), Colors.black.withValues(alpha: 0.45), Colors.black.withValues(alpha: 0.7)]
          : [Colors.white.withValues(alpha: 0.3), Colors.white.withValues(alpha: 0.55), Colors.white.withValues(alpha: 0.8)],
    };
    return RepaintBoundary(
      child: Stack(
        fit: StackFit.expand,
        children: [
          fill,
          if (scrim != null)
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: scrim),
              ),
            ),
        ],
      ),
    );
  }
}
