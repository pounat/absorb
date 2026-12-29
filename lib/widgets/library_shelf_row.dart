import 'dart:io';
import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import 'package:provider/provider.dart';
import '../providers/library_provider.dart';
import '../utils/local_path.dart';
import 'absorbing_shared.dart';
import 'book_detail_sheet.dart';

/// The cover strip's height at the current text size.
double _shelfCoverHeight(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(112).clamp(96.0, 150.0);

/// How tall a [LibraryShelfRow] is, divider included, at the current text size.
double libraryShelfRowHeight(BuildContext context) =>
    // Padding, the gap under the header and the divider, then three lines
    // of header text and the covers.
    16 + 12 + 10 + 1 + MediaQuery.textScalerOf(context).scale(58) + _shelfCoverHeight(context);

/// The years a set of books came out in, as "2005–2026", or empty.
String shelfYearRange(Iterable<Map<String, dynamic>> books) {
  int? from, to;
  for (final b in books) {
    final media = b['media'];
    final metadata = media is Map ? media['metadata'] : null;
    final year = int.tryParse(
        (metadata is Map ? metadata['publishedYear'] : null)?.toString().trim() ?? '');
    if (year == null || year <= 0) continue;
    from = from == null || year < from ? year : from;
    to = to == null || year > to ? year : to;
  }
  if (from == null || to == null) return '';
  return from == to ? '$from' : '$from–$to';
}

/// A series, collection or playlist as one row: who it is by, its name and
/// a line about it, then its covers side by side. Tapping the header opens
/// it; tapping a cover opens that book.
class LibraryShelfRow extends StatelessWidget {
  final String kicker;
  final String title;
  final String info;
  final IconData? icon;

  /// The books, each at least `{'id': ...}`, in the order they show.
  final List<Map<String, dynamic>> books;

  /// The badge on a cover, such as its number in a series.
  final String? Function(Map<String, dynamic> book)? badgeOf;
  final double coverAspectRatio;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const LibraryShelfRow({
    super.key,
    required this.title,
    required this.books,
    required this.onTap,
    this.kicker = '',
    this.info = '',
    this.icon,
    this.badgeOf,
    this.coverAspectRatio = 1.0,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final coverHeight = _shelfCoverHeight(context);
    final coverWidth = coverHeight * coverAspectRatio.clamp(0.5, 1.0);
    Widget line(String text, TextStyle? style) => Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: style,
        );
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.35), width: 1),
        ),
      ),
      padding: const EdgeInsets.only(top: 12, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            onLongPress: onLongPress,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: MediaQuery.textScalerOf(context).scale(16),
                        child: kicker.isEmpty
                            ? null
                            : line(kicker, tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                      ),
                      Row(children: [
                        if (icon != null) ...[
                          Icon(icon, size: 18, color: cs.onSurfaceVariant),
                          const SizedBox(width: 6),
                        ],
                        Expanded(
                          child: line(
                            title,
                            tt.titleMedium?.copyWith(
                              color: cs.onSurface,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ]),
                      line(info, tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded,
                    color: cs.onSurfaceVariant.withValues(alpha: 0.6)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: coverHeight,
            child: ScrollConfiguration(
              // A mouse drags the strip too, on desktops and the web.
              behavior: ScrollConfiguration.of(context).copyWith(
                dragDevices: {
                  PointerDeviceKind.touch,
                  PointerDeviceKind.mouse,
                  PointerDeviceKind.trackpad,
                  PointerDeviceKind.stylus,
                },
              ),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: books.isEmpty ? 1 : books.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, i) => SizedBox(
                  width: coverWidth,
                  child: books.isEmpty
                      ? GestureDetector(
                          onTap: onTap,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: CoverPlaceholder(title: title),
                          ),
                        )
                      : _ShelfCover(book: books[i], badge: badgeOf?.call(books[i])),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShelfCover extends StatelessWidget {
  final Map<String, dynamic> book;
  final String? badge;
  const _ShelfCover({required this.book, this.badge});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final lib = context.watch<LibraryProvider>();
    final id = book['id'] as String? ?? '';
    final media = book['media'];
    final metadata = media is Map ? media['metadata'] : null;
    final title = metadata is Map ? metadata['title'] as String? : null;
    final url = id.isEmpty ? null : lib.getCoverUrl(id);
    final finished = lib.getProgressData(id)?['isFinished'] == true;
    final progress = finished ? 1.0 : lib.getProgress(id);
    final placeholder = CoverPlaceholder(title: title);
    final decodeWidth = (MediaQuery.devicePixelRatioOf(context) * 150).round();
    return GestureDetector(
      onTap: id.isEmpty ? null : () => showBookDetailSheet(context, id),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            url == null
                ? placeholder
                : isLocalFilePath(url)
                    ? Image.file(File(url),
                        fit: BoxFit.cover,
                        cacheWidth: decodeWidth,
                        errorBuilder: (_, __, ___) => placeholder)
                    : CachedNetworkImage(
                        imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
                        imageUrl: url,
                        fit: BoxFit.cover,
                        httpHeaders: lib.mediaHeaders,
                        memCacheWidth: decodeWidth,
                        placeholder: (_, __) => placeholder,
                        errorWidget: (_, __, ___) => placeholder,
                      ),
            if (finished || progress > 0)
              Positioned(
                top: 5,
                right: 5,
                child: Container(
                  width: 22,
                  height: 22,
                  padding: EdgeInsets.all(finished ? 0 : 3),
                  decoration: BoxDecoration(
                    color: finished ? cs.primary : Colors.black.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                  child: finished
                      ? Icon(Icons.check_rounded, size: 16, color: cs.onPrimary)
                      : CircularProgressIndicator(
                          value: progress.clamp(0.0, 1.0),
                          strokeWidth: 2.5,
                          backgroundColor: Colors.white24,
                          valueColor: AlwaysStoppedAnimation(cs.primary),
                        ),
                ),
              ),
            if (badge != null && badge!.isNotEmpty)
              Positioned(
                right: 5,
                bottom: 5,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '#$badge',
                    textScaler: TextScaler.noScaling,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
