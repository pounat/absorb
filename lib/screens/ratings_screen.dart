import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/companion_ratings.dart';
import '../utils/local_path.dart';
import '../widgets/book_detail_sheet.dart';
import '../widgets/star_rating.dart';

enum _Sort { rating, count, recent }

/// Everything rated on this server: your own ratings, or everyone's.
class RatingsScreen extends StatefulWidget {
  const RatingsScreen({super.key});

  @override
  State<RatingsScreen> createState() => _RatingsScreenState();
}

class _RatingsScreenState extends State<RatingsScreen> {
  List<RatedBook>? _books;
  bool _loading = true;
  bool _mineOnly = true;
  _Sort _sort = _Sort.rating;

  @override
  void initState() {
    super.initState();
    CompanionRatings.changed.addListener(_load);
    _load();
  }

  @override
  void dispose() {
    CompanionRatings.changed.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    final session = await CompanionRatings.session(context.read<AuthProvider>());
    final all = session == null ? null : await CompanionRatings.all(session);
    if (!mounted) return;
    setState(() {
      _books = all?.books;
      _loading = false;
    });
  }

  List<RatedBook> _shown(List<RatedBook> books) {
    final list = _mineOnly ? books.where((b) => b.mine != null).toList() : [...books];
    final never = DateTime.fromMillisecondsSinceEpoch(0);
    int byTitle(RatedBook a, RatedBook b) => a.title.toLowerCase().compareTo(b.title.toLowerCase());
    double score(RatedBook b) => _mineOnly ? b.mine! : b.average;
    DateTime when(RatedBook b) => _mineOnly ? (b.mineAt ?? never) : b.latestAt;
    list.sort((a, b) {
      final first = switch (_sort) {
        _Sort.rating => score(b).compareTo(score(a)),
        _Sort.count => b.count.compareTo(a.count),
        _Sort.recent => when(b).compareTo(when(a)),
      };
      if (first != 0) return first;
      final second = _sort == _Sort.rating ? b.count.compareTo(a.count) : score(b).compareTo(score(a));
      return second != 0 ? second : byTitle(a, b);
    });
    return list;
  }

  String _sortName(AppLocalizations l, _Sort s) => switch (s) {
        _Sort.rating => l.ratingsSortRating,
        _Sort.count => l.ratingsSortCount,
        _Sort.recent => l.ratingsSortRecent,
      };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final books = _books;
    final shown = books == null ? const <RatedBook>[] : _shown(books);

    Widget message(String text) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(text,
                textAlign: TextAlign.center,
                style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          ),
        );

    return Scaffold(
      appBar: AppBar(
        title: Text(l.ratingsTitle),
        actions: [
          PopupMenuButton<_Sort>(
            icon: const Icon(Icons.sort_rounded),
            tooltip: _sortName(l, _sort),
            initialValue: _sort,
            onSelected: (s) => setState(() => _sort = s),
            itemBuilder: (_) => [
              for (final s in _Sort.values) PopupMenuItem(value: s, child: Text(_sortName(l, s))),
            ],
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<bool>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: true, label: Text(l.ratingsTabMine)),
                    ButtonSegment(value: false, label: Text(l.ratingsTabEveryone)),
                  ],
                  selected: {_mineOnly},
                  onSelectionChanged: (picked) => setState(() => _mineOnly = picked.first),
                  style: const ButtonStyle(visualDensity: VisualDensity.compact),
                ),
              ),
            ),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : books == null
                      ? message(l.ratingsLoadFailed)
                      : shown.isEmpty
                          ? message(_mineOnly ? l.ratingsEmptyMine : l.ratingsEmptyEveryone)
                          : RefreshIndicator(
                              onRefresh: _load,
                              child: ListView.builder(
                                padding: const EdgeInsets.only(bottom: 24),
                                itemCount: shown.length,
                                itemBuilder: (context, i) => _RatedBookTile(book: shown[i], mineOnly: _mineOnly),
                              ),
                            ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _RatedBookTile extends StatelessWidget {
  final RatedBook book;
  final bool mineOnly;

  const _RatedBookTile({required this.book, required this.mineOnly});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final lib = context.read<LibraryProvider>();
    final muted = cs.onSurfaceVariant;
    final mine = book.mine;
    // On your own list the stars are yours; on everyone's they are the
    // server's average, with your own beside it in words.
    final stars = mineOnly ? mine! : book.average;

    return InkWell(
      onTap: () => showBookDetailSheet(context, book.id),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SizedBox(
              width: 52,
              height: 52,
              child: _cover(lib.getCoverUrl(book.id, width: 200), lib.mediaHeaders, cs),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(book.title.isEmpty ? l.unknown : book.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tt.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
              if (book.author.isNotEmpty)
                Text(book.author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tt.bodySmall?.copyWith(color: muted)),
              const SizedBox(height: 4),
              Row(children: [
                StarRating(value: stars, size: 15, color: cs.primary),
                const SizedBox(width: 6),
                Text(mineOnly ? ratingText(stars) : averageText(stars),
                    style: tt.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    mineOnly || mine == null
                        ? '(${book.count})'
                        : '(${book.count})  ·  ${l.ratingsYouGave(ratingText(mine))}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tt.bodySmall?.copyWith(color: muted),
                  ),
                ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _cover(String? url, Map<String, String> headers, ColorScheme cs) {
    final blank = Container(
      color: cs.surfaceContainerHighest,
      child: Center(
        child: Icon(Icons.menu_book_rounded, size: 22, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
      ),
    );
    if (url == null || url.isEmpty) return blank;
    if (isLocalFilePath(url)) {
      final file = File(url);
      return file.existsSync()
          ? Image.file(file, fit: BoxFit.cover, errorBuilder: (_, __, ___) => blank)
          : blank;
    }
    return CachedNetworkImage(
      imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
      imageUrl: url,
      fit: BoxFit.cover,
      httpHeaders: headers,
      placeholder: (_, __) => blank,
      errorWidget: (_, __, ___) => blank,
    );
  }
}
