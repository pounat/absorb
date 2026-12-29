import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import 'package:flutter/material.dart';

import '../utils/cover_accent.dart';
import 'adaptive_modal.dart';
import 'tonal_book_theme.dart';

/// Gives the [TonalBookTheme] around a podcast pop-up the show's cover
/// color, the way a book's pop-up wears its book's.
void tintPodcastSheet(BuildContext context, String? coverUrl, Map<String, String>? headers) {
  if (coverUrl == null || coverUrl.isEmpty) return;
  final known = CoverAccents.known(coverUrl);
  if (known != null) {
    TonalBookTheme.setCover(context, known);
    return;
  }
  final provider = CachedNetworkImageProvider(
    coverUrl,
    headers: headers,
    imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
  );
  CoverAccents.seed(coverUrl, provider).then((color) {
    if (color != null && context.mounted) TonalBookTheme.setCover(context, color);
  }).catchError((_) {});
}

/// What is under a podcast pop-up: under the Tonal background the show's
/// own color, as a book's pop-up has; otherwise the show's cover, blurred.
List<Widget> podcastSheetBackground(BuildContext context, String? coverUrl, Map<String, String>? headers) {
  final theme = Theme.of(context);
  final scaffold = theme.scaffoldBackgroundColor;
  if (tonalLook) {
    return [
      Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        stops: const [0.0, 0.4, 1.0],
        colors: [
          theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.8),
          sheetFill(context, scaffold.withValues(alpha: 0.85), keep: 0.4),
          sheetFill(context, scaffold, keep: 0.4),
        ],
      )))),
    ];
  }
  return [
    if (coverUrl != null)
      Positioned.fill(
        child: RepaintBoundary(
          child: CachedNetworkImage(
            imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
            imageUrl: coverUrl,
            fit: BoxFit.cover,
            httpHeaders: headers,
            imageBuilder: (_, p) => ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 50, sigmaY: 50, tileMode: TileMode.decal),
              child: Image(image: p, fit: BoxFit.cover),
            ),
            placeholder: (_, __) => const SizedBox(),
            errorWidget: (_, __, ___) => const SizedBox(),
          ),
        ),
      ),
    Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
      begin: Alignment.topCenter, end: Alignment.bottomCenter,
      colors: [
        sheetFill(context, scaffold.withValues(alpha: 0.6), keep: 0.4),
        sheetFill(context, scaffold.withValues(alpha: 0.85), keep: 0.4),
        sheetFill(context, scaffold, keep: 0.4),
      ],
    )))),
  ];
}

/// The rounding of a podcast pop-up's top: none inside a desktop dialog,
/// which already frames it.
BorderRadius podcastSheetRadius(BuildContext context) => ModalSurface.isDesktopOf(context)
    ? BorderRadius.zero
    : const BorderRadius.vertical(top: Radius.circular(24));
