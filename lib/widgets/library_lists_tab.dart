import 'package:flutter/material.dart';
import 'expressive.dart';
import '../l10n/app_localizations.dart';
import '../screens/library_screen.dart';
import '../services/server_backend.dart';
import '../utils/desktop_workspace.dart';
import 'alphabet_jump_bar.dart';
import 'library_grid_tiles.dart';
import 'library_list_row.dart';
import 'library_shelf_row.dart';

/// Library "Lists" tab: a stacked-cover grid of all collections and playlists
/// together (sorted by the screen). Each [entry] carries an injected
/// `_isPlaylist` flag. Tapping a tile opens its detail sheet, like a series.
class LibraryListsTab extends StatefulWidget {
  final List<Map<String, dynamic>> entries;
  final bool isLoading;
  final double coverAspectRatio;
  final double desktopMaxCrossAxisExtent;
  final void Function(Map<String, dynamic>) onOpenCollection;
  final void Function(Map<String, dynamic>) onOpenPlaylist;
  final Future<void> Function() onRefresh;
  /// The lists couldn't be loaded, which is a different thing from having
  /// none - the tab says so rather than claiming the library is empty.
  final bool hasError;
  final Future<void> Function()? onRetry;
  final Widget? headerSliver;
  final ScrollController? scrollController;

  /// Rows in place of cover tiles.
  final bool listView;

  /// Each list as a row of its covers side by side. The workspace list view
  /// ([listView]) wins over it.
  final bool shelfRows;

  /// The A to Z strip, beside the shelf rows while sorted by name.
  final bool alphabetBar;
  final bool alphabetDescending;

  const LibraryListsTab({
    super.key,
    this.listView = false,
    this.shelfRows = false,
    this.alphabetBar = false,
    this.alphabetDescending = false,
    required this.entries,
    required this.coverAspectRatio,
    this.desktopMaxCrossAxisExtent = kDesktopLibraryTileMaxExtent,
    required this.onOpenCollection,
    required this.onOpenPlaylist,
    required this.onRefresh,
    this.isLoading = false,
    this.hasError = false,
    this.onRetry,
    this.headerSliver,
    this.scrollController,
  });

  static List<String> _collectionBookIds(Map<String, dynamic> c) =>
      ((c['books'] as List<dynamic>?) ?? [])
          .whereType<Map<String, dynamic>>()
          .map((b) => b['id'] as String? ?? '')
          .where((id) => id.isNotEmpty)
          .toList();

  static List<String> _playlistBookIds(Map<String, dynamic> p) {
    final ids = <String>[];
    for (final it in (p['items'] as List<dynamic>?) ?? []) {
      if (it is Map<String, dynamic>) {
        final li = it['libraryItem'];
        if (li is Map<String, dynamic>) {
          final id = li['id'] as String? ?? '';
          if (id.isNotEmpty) ids.add(id);
        }
      }
    }
    return ids;
  }

  /// The books of a collection or playlist, for its shelf row.
  static List<Map<String, dynamic>> _shelfBooks(Map<String, dynamic> entry) {
    if (entry['_isPlaylist'] == true) {
      return [
        for (final it in (entry['items'] as List<dynamic>?) ?? const [])
          if (it is Map<String, dynamic> && it['libraryItem'] is Map<String, dynamic>)
            it['libraryItem'] as Map<String, dynamic>,
      ];
    }
    return ((entry['books'] as List<dynamic>?) ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
  }

  @override
  State<LibraryListsTab> createState() => _LibraryListsTabState();
}

class _LibraryListsTabState extends State<LibraryListsTab> {
  final _listKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final LibraryListsTab(
      :entries, :isLoading, :coverAspectRatio, :desktopMaxCrossAxisExtent,
      :onOpenCollection, :onOpenPlaylist, :onRefresh, :hasError, :onRetry,
      :headerSliver, :scrollController, :listView,
    ) = widget;
    final shelves = widget.shelfRows && !listView;
    final alphabet = shelves && widget.alphabetBar && entries.isNotEmpty;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    // BookOrbit has collections and Smart Scopes, no playlists.
    final bookOrbit = ServerBackend.active.isBookOrbit;
    final headers = <Widget>[if (headerSliver != null) headerSliver];

    Widget body;
    if (entries.isEmpty) {
      body = CustomScrollView(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          ...headers,
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: isLoading
                  ? const AdaptiveSpinner()
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                            hasError
                                ? Icons.cloud_off_rounded
                                : Icons.collections_bookmark_outlined,
                            size: 56,
                            color: cs.onSurfaceVariant.withValues(alpha: 0.3)),
                        const SizedBox(height: 12),
                        Text(
                            hasError
                                ? l.listsLoadFailed
                                : bookOrbit
                                    ? l.listsNoneBookOrbit
                                    : l.listsNone,
                            style: tt.bodyLarge
                                ?.copyWith(color: cs.onSurfaceVariant)),
                        const SizedBox(height: 6),
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 40),
                          child: Text(
                            hasError
                                ? bookOrbit
                                    ? l.listsLoadFailedHintBookOrbit
                                    : l.listsLoadFailedHint
                                : bookOrbit
                                    ? l.listsNoneHintBookOrbit
                                    : l.listsNoneHint,
                            textAlign: TextAlign.center,
                            style: tt.bodySmall?.copyWith(
                                color: cs.onSurfaceVariant
                                    .withValues(alpha: 0.7)),
                          ),
                        ),
                        if (hasError && onRetry != null) ...[
                          const SizedBox(height: 16),
                          FilledButton.tonal(
                            onPressed: () => onRetry(),
                            child: Text(l.retry),
                          ),
                        ],
                      ],
                    ),
            ),
          ),
        ],
      );
    } else {
      Widget tile(BuildContext context, int index) {
                final entry = entries[index];
                final isPlaylist = entry['_isPlaylist'] == true;
                final name = entry['name'] as String? ?? '';
                final ids = isPlaylist
                    ? LibraryListsTab._playlistBookIds(entry)
                    : LibraryListsTab._collectionBookIds(entry);
                final count = isPlaylist
                    ? (entry['items'] as List<dynamic>?)?.length ?? ids.length
                    : ((entry['bookOrbit'] as Map?)?['total'] as num?)?.toInt() ??
                        (entry['books'] as List<dynamic>?)?.length ??
                        ids.length;
                final isSmartScope = (entry['bookOrbit'] as Map?)?['smartScope'] == true;
                if (shelves) {
                  final books = LibraryListsTab._shelfBooks(entry);
                  final years = shelfYearRange(books);
                  final countText = isPlaylist
                      ? l.playlistDetailItemCount(count)
                      : isSmartScope
                          ? l.smartScopeBookCount(count)
                          : l.collectionDetailBookCount(count);
                  return LibraryShelfRow(
                    title: name,
                    icon: isPlaylist
                        ? Icons.playlist_play_rounded
                        : isSmartScope
                            ? Icons.filter_alt_rounded
                            : Icons.collections_bookmark_rounded,
                    info: [countText, if (years.isNotEmpty) years].join(' · '),
                    books: books.isNotEmpty
                        ? books
                        : [for (final id in ids) <String, dynamic>{'id': id}],
                    coverAspectRatio: coverAspectRatio,
                    onTap: () => isPlaylist
                        ? onOpenPlaylist(entry)
                        : onOpenCollection(entry),
                  );
                }
                return GridListTile(
                  row: listView,
                  name: name,
                  bookIds: ids,
                  count: count,
                  isPlaylist: isPlaylist,
                  isSmartScope: isSmartScope,
                  coverAspectRatio: coverAspectRatio,
                  onTap: () => isPlaylist
                      ? onOpenPlaylist(entry)
                      : onOpenCollection(entry),
                );
              }

      final tileCount = entries.length;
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
              gridDelegate: libraryGridDelegate(
                context,
                childAspectRatio: coverAspectRatio < 1 ? 0.48 : 0.68,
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
          letters: [for (final e in entries) alphabetLetterOf(e['name'] as String?)],
          descending: widget.alphabetDescending,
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
