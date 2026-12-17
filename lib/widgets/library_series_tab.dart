import 'package:flutter/material.dart';
import 'expressive.dart';
import '../l10n/app_localizations.dart';
import '../screens/library_screen.dart';
import '../utils/desktop_workspace.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'alphabet_jump_bar.dart';
import 'library_grid_tiles.dart';
import 'library_list_row.dart';
import 'library_shelf_row.dart';
import 'series_books_sheet.dart';

class LibrarySeriesTab extends StatefulWidget {
  final List<Map<String, dynamic>> seriesItems;
  final bool isLoadingSeriesPage;
  final bool hasMoreSeries;
  final bool rectangleCovers;
  final double coverAspectRatio;
  final double desktopMaxCrossAxisExtent;
  final Future<void> Function() onRefresh;
  final VoidCallback onLoadMore;
  final Widget? headerSliver;
  final ScrollController? scrollController;

  /// Rows in place of cover tiles.
  final bool listView;

  /// Each series as a row of its covers side by side. The workspace list
  /// view ([listView]) wins over it.
  final bool shelfRows;

  /// The A to Z strip, beside the shelf rows while sorted by name.
  final bool alphabetBar;
  final bool alphabetDescending;

  const LibrarySeriesTab({
    super.key,
    this.listView = false,
    this.shelfRows = false,
    this.alphabetBar = false,
    this.alphabetDescending = false,
    required this.seriesItems,
    required this.isLoadingSeriesPage,
    required this.hasMoreSeries,
    required this.rectangleCovers,
    required this.coverAspectRatio,
    this.desktopMaxCrossAxisExtent = kDesktopLibraryTileMaxExtent,
    required this.onRefresh,
    required this.onLoadMore,
    this.headerSliver,
    this.scrollController,
  });

  @override
  State<LibrarySeriesTab> createState() => _LibrarySeriesTabState();
}

/// A book's number in [seriesId], from whichever shape the server sent.
String? _sequenceIn(Map<String, dynamic> book, String seriesId, String seriesName) {
  final direct = book['sequence'];
  if (direct != null && direct.toString().isNotEmpty) return direct.toString();
  final media = book['media'];
  final metadata = media is Map ? media['metadata'] : null;
  if (metadata is! Map) return null;
  final series = metadata['series'];
  if (series is Map && series['sequence'] != null) return series['sequence'].toString();
  if (series is List) {
    for (final s in series) {
      if (s is Map && (s['id'] == seriesId || s['name'] == seriesName)) {
        final seq = s['sequence']?.toString() ?? '';
        return seq.isEmpty ? null : seq;
      }
    }
  }
  final fallback = metadata['seriesSequence'];
  if (fallback != null && fallback.toString().isNotEmpty) return fallback.toString();
  final joined = metadata['seriesName'] as String? ?? '';
  for (final entry in joined.split(',')) {
    final m = RegExp(r'^(.+?)\s*#\s*([\d.]+)$').firstMatch(entry.trim());
    if (m != null && m.group(1)!.toLowerCase() == seriesName.toLowerCase()) return m.group(2);
  }
  return null;
}

class _LibrarySeriesTabState extends State<LibrarySeriesTab> {
  final _listKey = GlobalKey();

  Widget _shelf(BuildContext context, Map<String, dynamic> series) {
    final l = AppLocalizations.of(context)!;
    final auth = context.read<AuthProvider>();
    final name = series['name'] as String? ?? l.libraryGridTilesUnknownSeries;
    final seriesId = series['id'] as String? ?? '';
    final books = (series['books'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final ids = books.isNotEmpty
        ? [for (final b in books) b['id'] as String? ?? '']
        : [for (final id in (series['libraryItemIds'] as List<dynamic>? ?? const [])) id.toString()];
    final shown = books.isNotEmpty ? books : [for (final id in ids) <String, dynamic>{'id': id}];
    final rawNumBooks = series['numBooks'] as int? ?? 0;
    final numBooks = books.isNotEmpty ? books.length : (rawNumBooks > 0 ? rawNumBooks : ids.length);
    final firstMeta = books.isEmpty ? null : (books.first['media'] as Map?)?['metadata'];
    final author = firstMeta is Map ? firstMeta['authorName'] as String? ?? '' : '';
    final years = shelfYearRange(books);
    return LibraryShelfRow(
      kicker: author,
      title: name,
      info: [l.seriesBooksBookCount(numBooks), if (years.isNotEmpty) years].join(' · '),
      books: shown,
      badgeOf: (b) => _sequenceIn(b, seriesId, name),
      coverAspectRatio: widget.coverAspectRatio,
      onTap: () => showSeriesBooksSheet(
        context,
        seriesName: name,
        seriesId: seriesId.isEmpty ? null : seriesId,
        books: seriesId.isEmpty ? books : const [],
        itemIds: ids,
        serverUrl: auth.serverUrl,
        token: auth.token,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final LibrarySeriesTab(
      :seriesItems, :isLoadingSeriesPage, :hasMoreSeries, :rectangleCovers,
      :coverAspectRatio, :desktopMaxCrossAxisExtent, :onRefresh, :onLoadMore,
      :headerSliver, :scrollController, :listView,
    ) = widget;
    final shelves = widget.shelfRows && !listView;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;

    final headers = <Widget>[if (headerSliver != null) headerSliver];

    Widget body;
    if (seriesItems.isEmpty && isLoadingSeriesPage) {
      body = CustomScrollView(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          ...headers,
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: AdaptiveSpinner()),
          ),
        ],
      );
    } else if (seriesItems.isEmpty && !isLoadingSeriesPage) {
      body = CustomScrollView(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          ...headers,
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.collections_bookmark_outlined,
                    size: 56,
                    color: cs.onSurfaceVariant.withValues(alpha: 0.3),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l.libraryNoSeriesFound,
                    style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    } else {
      Widget tile(BuildContext context, int index) {
                if (index >= seriesItems.length) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: AdaptiveSpinner(strokeWidth: 2),
                    ),
                  );
                }
                if (shelves) return _shelf(context, seriesItems[index]);
                return GridSeriesTileDirect(
                  row: listView,
                  series: seriesItems[index],
                  coverAspectRatio: coverAspectRatio,
                );
              }

      final tileCount = seriesItems.length + (hasMoreSeries ? 1 : 0);
      final alphabet = shelves && widget.alphabetBar;
      body = CustomScrollView(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          ...headers,
          SliverPadding(
            key: _listKey,
            padding: EdgeInsets.fromLTRB(
              16,
              8,
              alphabet ? AlphabetJumpBar.width + 4 : 16,
              libraryGridBottomPadding(context),
            ),
            sliver: shelves
                ? LibraryListSliver(
                    count: tileCount,
                    itemBuilder: tile,
                    itemExtent: libraryShelfRowHeight(context),
                  )
                : listView
                ? LibraryListSliver(count: tileCount, itemBuilder: tile)
                : SliverGrid(
              gridDelegate: isDesktopWorkspace(context)
                  ? CoverTileGridDelegate(
                      maxCrossAxisExtent: desktopMaxCrossAxisExtent,
                      coverAspectRatio: coverAspectRatio,
                      labelHeight:
                          coverTileLabelHeight(context, subtitle: false),
                    )
                  : libraryGridDelegate(
                      context,
                      childAspectRatio: rectangleCovers ? 0.48 : 0.68,
                      desktopMaxCrossAxisExtent: desktopMaxCrossAxisExtent,
                    ),
              delegate: SliverChildBuilderDelegate(tile, childCount: tileCount),
            ),
          ),
        ],
      );
      if (alphabet) {
        body = AlphabetJumpBar(
          enabled: true,
          controller: scrollController,
          sliverKey: _listKey,
          leadingPadding: 8,
          itemExtent: libraryShelfRowHeight(context),
          letters: [
            for (final s in seriesItems)
              alphabetLetterOf(s['nameIgnorePrefix'] as String? ?? s['name'] as String?),
          ],
          descending: widget.alphabetDescending,
          hasMore: hasMoreSeries,
          onLoadMore: onLoadMore,
          top: libraryAlphabetBarTop(context),
          bottom: libraryAlphabetBarBottom(context),
          child: body,
        );
      }
    }

    // Tablets: a page of results can land entirely within the current screen,
    // so nothing scrolls and the bottom-trigger never fires. After layout,
    // keep pulling pages while there's less content below the fold than the
    // scroll-trigger's own 400px margin - stopping merely at "technically
    // scrollable" left a visible, forever-spinning loader on iPads.
    if (hasMoreSeries && !isLoadingSeriesPage && seriesItems.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final c = scrollController;
        if (c != null && c.hasClients && c.position.extentAfter < 400) {
          onLoadMore();
        }
      });
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n is ScrollUpdateNotification &&
            n.depth == 0 &&
            n.metrics.axis == Axis.vertical &&
            n.metrics.pixels >= n.metrics.maxScrollExtent - 400) {
          onLoadMore();
        }
        return false;
      },
      child: isDesktopWorkspace(context)
          ? body
          : RefreshIndicator(onRefresh: onRefresh, child: body),
    );
  }
}
