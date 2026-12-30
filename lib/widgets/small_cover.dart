import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/library_provider.dart';
import '../utils/local_path.dart';

/// A book's cover as a small square for a list row, by the book's id alone.
class SmallCover extends StatelessWidget {
  final String itemId;
  final double size;

  const SmallCover({super.key, required this.itemId, this.size = 48});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final lib = context.read<LibraryProvider>();
    final url = lib.getCoverUrl(itemId, width: 200);
    final blank = Container(
      color: cs.surfaceContainerHighest,
      child: Center(
        child: Icon(Icons.menu_book_rounded, size: size * 0.42, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
      ),
    );
    Widget image;
    if (url == null || url.isEmpty) {
      image = blank;
    } else if (isLocalFilePath(url)) {
      final file = File(url);
      image = file.existsSync()
          ? Image.file(file, fit: BoxFit.cover, errorBuilder: (_, __, ___) => blank)
          : blank;
    } else {
      image = CachedNetworkImage(
        imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
        imageUrl: url,
        fit: BoxFit.cover,
        httpHeaders: lib.mediaHeaders,
        placeholder: (_, __) => blank,
        errorWidget: (_, __, ___) => blank,
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(width: size, height: size, child: image),
    );
  }
}
