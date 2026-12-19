import 'package:flutter/material.dart';
import 'expressive.dart';
import '../l10n/app_localizations.dart';
import '../screens/library_screen.dart';
import '../utils/desktop_workspace.dart';
import 'alphabet_jump_bar.dart';
import 'library_grid_tiles.dart';
import 'library_list_row.dart';

class LibraryAuthorsTab extends StatefulWidget {
  final List<Map<String, dynamic>> authors;
  final bool isLoadingAuthors;
  final bool authorsLoaded;
  final double desktopMaxCrossAxisExtent;

  /// More pages exist past [authors]: the grid shows a loader cell and calls
  /// [onLoadMore] as the user nears the bottom.
  final bool hasMore;
  final VoidCallback? onLoadMore;
  final Future<void> Function() onRefresh;
  final Widget? headerSliver;
  final ScrollController? scrollController;
  final bool selectionMode;
  final Set<String> selectedAuthorIds;
  final String? matchingAuthorId;
  final void Function(Map<String, dynamic> author, int index)?
      onSelectionToggle;

  /// Rows in place of cover tiles.
  final bool listView;

  /// The A to Z strip down the edge, while sorted by name.
  final bool alphabetBar;
  final bool alphabetDescending;

  const LibraryAuthorsTab({
    super.key,
    this.listView = false,
    this.alphabetBar = false,
    this.alphabetDescending = false,
    required this.authors,
    required this.isLoadingAuthors,
    required this.authorsLoaded,
    this.desktopMaxCrossAxisExtent = kDesktopLibraryTileMaxExtent,
    this.hasMore = false,
    this.onLoadMore,
    required this.onRefresh,
    this.headerSliver,
    this.scrollController,
    this.selectionMode = false,
    this.selectedAuthorIds = const {},
    this.matchingAuthorId,
    this.onSelectionToggle,
  });

  @override
  State<LibraryAuthorsTab> createState() => _LibraryAuthorsTabState();
}

class _LibraryAuthorsTabState extends State<LibraryAuthorsTab> {
  final _listKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final LibraryAuthorsTab(
      :authors, :isLoadingAuthors, :authorsLoaded, :desktopMaxCrossAxisExtent,
      :hasMore, :onLoadMore, :onRefresh, :headerSliver, :scrollController,
      :selectionMode, :selectedAuthorIds, :matchingAuthorId, :onSelectionToggle,
      :listView,
    ) = widget;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;

    final headers = <Widget>[if (headerSliver != null) headerSliver];

    Widget body;
    if (isLoadingAuthors && authors.isEmpty) {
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
    } else if (authors.isEmpty && authorsLoaded) {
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
                    Icons.people_outline_rounded,
                    size: 56,
                    color: cs.onSurfaceVariant.withValues(alpha: 0.3),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l.libraryNoAuthorsFound,
                    style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    } else {
      // Same next-page trigger as the books grid: driven by which tile index
      // the viewport builds, not by scroll metrics, which go stale after
      // items are appended beyond the fold (see LibraryBooksTab).
      final cols = responsiveGridCount(context);
      final loadAheadAt = authors.length - (listView ? 24 : cols * 8);
      final route = ModalRoute.of(context);
      final loadMore = onLoadMore;
      void maybeLoadAhead(int index) {
        if (!hasMore || isLoadingAuthors || loadMore == null) return;
        if (index < loadAheadAt) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (route != null && !route.isCurrent) return;
          loadMore();
        });
      }

      Widget tile(BuildContext context, int index) {
                  maybeLoadAhead(index);
                  if (index >= authors.length) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: AdaptiveSpinner(strokeWidth: 2),
                      ),
                    );
                  }
                  final author = authors[index];
                  final authorId = author['id'] as String? ?? '';
                  return GridAuthorTile(
                    row: listView,
                    author: author,
                    selectionMode: selectionMode,
                    isSelected: selectedAuthorIds.contains(authorId),
                    isMatching: matchingAuthorId == authorId,
                    onSelectionToggle: onSelectionToggle == null
                        ? null
                        : () => onSelectionToggle(author, index),
                  );
                }

      final tileCount = authors.length + (hasMore ? 1 : 0);
      final alphabet = widget.alphabetBar;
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
            sliver: listView
                ? LibraryListSliver(count: tileCount, itemBuilder: tile)
                : SliverGrid(
              gridDelegate: libraryGridDelegate(
                context,
                childAspectRatio: 0.68,
                desktopMaxCrossAxisExtent: desktopMaxCrossAxisExtent,
                crossAxisCount: cols,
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
          letters: [for (final a in authors) alphabetLetterOf(a['name'] as String?)],
          descending: widget.alphabetDescending,
          hasMore: hasMore,
          onLoadMore: onLoadMore,
          top: libraryAlphabetBarTop(context),
          bottom: libraryAlphabetBarBottom(context),
          child: body,
        );
      }
    }

    return isDesktopWorkspace(context)
        ? body
        : RefreshIndicator(onRefresh: onRefresh, child: body);
  }
}
