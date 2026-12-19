import 'package:flutter/material.dart';
import 'expressive.dart';
import '../l10n/app_localizations.dart';
import '../screens/library_screen.dart';
import '../utils/desktop_workspace.dart';
import 'alphabet_jump_bar.dart';
import 'narrator_books_sheet.dart';

/// How tall a narrator row is, divider included, at the current text size.
double _narratorRowHeight(BuildContext context) =>
    29 + MediaQuery.textScalerOf(context).scale(24);

class LibraryNarratorsTab extends StatefulWidget {
  final List<String> narrators;

  /// Book count per narrator, when the server has answered; rows without an
  /// entry show no count.
  final Map<String, int> narratorCounts;
  final bool isLoading;
  final bool loaded;
  final Future<void> Function() onRefresh;
  final Widget? headerSliver;
  final ScrollController? scrollController;

  /// The A to Z strip down the edge, while sorted by name.
  final bool alphabetBar;
  final bool alphabetDescending;

  const LibraryNarratorsTab({
    super.key,
    this.alphabetBar = false,
    this.alphabetDescending = false,
    required this.narrators,
    this.narratorCounts = const {},
    required this.isLoading,
    required this.loaded,
    required this.onRefresh,
    this.headerSliver,
    this.scrollController,
  });

  @override
  State<LibraryNarratorsTab> createState() => _LibraryNarratorsTabState();
}

class _LibraryNarratorsTabState extends State<LibraryNarratorsTab> {
  final _listKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final LibraryNarratorsTab(
      :narrators, :narratorCounts, :isLoading, :loaded, :onRefresh,
      :headerSliver, :scrollController,
    ) = widget;
    final alphabet = widget.alphabetBar && narrators.isNotEmpty;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;

    final headers = <Widget>[if (headerSliver != null) headerSliver];

    Widget body;
    if (isLoading) {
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
    } else if (narrators.isEmpty && loaded) {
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
                  Icon(Icons.mic_none_rounded,
                      size: 56, color: cs.onSurfaceVariant.withValues(alpha: 0.3)),
                  const SizedBox(height: 12),
                  Text(l.libraryNoNarratorsFound,
                      style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant)),
                ],
              ),
            ),
          ),
        ],
      );
    } else {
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
            // Rows of one height, so the A to Z strip can work out where a
            // name is. The divider sits under every row but the last.
            sliver: SliverFixedExtentList.builder(
              itemExtent: _narratorRowHeight(context),
              itemCount: narrators.length,
              itemBuilder: (context, index) {
                final name = narrators[index];
                return Column(children: [
                  Expanded(child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => showNarratorBooksSheet(context, narratorName: name),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      children: [
                        Icon(Icons.mic_rounded,
                            size: 18, color: cs.onSurfaceVariant.withValues(alpha: 0.6)),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            name,
                            style: tt.bodyLarge?.copyWith(
                              color: cs.onSurface,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (narratorCounts[name] case final count?) ...[
                          Text(
                            l.seriesBooksBookCount(count),
                            style: tt.bodySmall?.copyWith(
                              color: cs.onSurfaceVariant.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Icon(Icons.chevron_right_rounded,
                            size: 18, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
                      ],
                    ),
                  ),
                  )),
                  if (index < narrators.length - 1)
                    Divider(
                      height: 1,
                      thickness: 0.5,
                      color: cs.outlineVariant.withValues(alpha: 0.4),
                    ),
                ]);
              },
            ),
          ),
        ],
      );
      if (alphabet) {
        body = AlphabetJumpBar(
          enabled: true,
          controller: scrollController,
          sliverKey: _listKey,
          letters: [for (final n in narrators) alphabetLetterOf(n)],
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
