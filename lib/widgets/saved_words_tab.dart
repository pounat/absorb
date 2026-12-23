import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../screens/word_review_screen.dart';
import '../services/saved_words.dart';
import 'dictionary_sheet.dart';
import 'overlay_toast.dart';

/// Rebuilds with the words saved from one book, as they change.
class BookWordsBuilder extends StatefulWidget {
  final String itemId;
  final Widget Function(BuildContext context, List<SavedWord> words) builder;

  const BookWordsBuilder({super.key, required this.itemId, required this.builder});

  @override
  State<BookWordsBuilder> createState() => _BookWordsBuilderState();
}

class _BookWordsBuilderState extends State<BookWordsBuilder> {
  List<SavedWord> _words = const [];

  @override
  void initState() {
    super.initState();
    SavedWords.changes.addListener(_load);
    _load();
  }

  @override
  void dispose() {
    SavedWords.changes.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    final words = await SavedWords.all();
    if (!mounted) return;
    setState(() => _words = words.where((w) => w.placeIn(widget.itemId) != null).toList());
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _words);
}

/// The words looked up in the reader, with a button to review the ones due.
/// With an [itemId] it is one book's list, shown inside that book: its own
/// sentences, and no title or reviews.
class SavedWordsTab extends StatelessWidget {
  final List<SavedWord> words;

  /// Lowercase search text; empty shows everything.
  final String query;
  final String? itemId;
  final ScrollController? scrollController;

  const SavedWordsTab({
    super.key,
    required this.words,
    this.query = '',
    this.itemId,
    this.scrollController,
  });

  static bool matches(SavedWord w, String query) =>
      query.isEmpty ||
      [w.word, w.meaning, for (final p in w.places) ...[p.sentence, p.bookTitle]]
          .any((text) => (text ?? '').toLowerCase().contains(query));

  Future<void> _remove(BuildContext context, SavedWord word) async {
    final l = AppLocalizations.of(context)!;
    final navigator = Navigator.of(context, rootNavigator: true);
    await SavedWords.remove(word);
    showOffer(navigator, l.wordsRemoved(word.word),
        action: l.jumpUndoAction, onTap: () => SavedWords.restore(word));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final shown = words.where((w) => matches(w, query)).toList();
    if (shown.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(words.isEmpty ? Icons.menu_book_rounded : Icons.search_off_rounded,
                size: 48, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
            const SizedBox(height: 12),
            Text(words.isEmpty ? l.wordsEmpty : l.bookmarksNoMatches,
                textAlign: TextAlign.center,
                style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant)),
          ]),
        ),
      );
    }
    final now = DateTime.now();
    final due = query.isEmpty && itemId == null ? words.where((w) => !w.dueAt.isAfter(now)).toList() : const <SavedWord>[];
    return ListView(
      controller: scrollController,
      padding: EdgeInsets.fromLTRB(16, itemId == null ? 0 : 12, 16, 24),
      children: [
        if (due.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: FilledButton.tonalIcon(
              icon: const Icon(Icons.style_rounded, size: 20),
              label: Text(l.wordsReviewDue(due.length)),
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => WordReviewScreen(words: due))),
            ),
          ),
        for (final (word, place) in shown.map((w) => (w, itemId == null ? w.places.firstOrNull : w.placeIn(itemId!))))
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: cs.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(14),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => defineWord(context, word.word),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 4, 12),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const SizedBox(height: 4),
                        Text(word.word, style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                        if (word.meaning != null) ...[
                          const SizedBox(height: 4),
                          Text(word.meaning!,
                              maxLines: 2, overflow: TextOverflow.ellipsis, style: tt.bodyMedium),
                        ],
                        if (place?.sentence case final sentence?) ...[
                          const SizedBox(height: 6),
                          Text.rich(wordInSentence(sentence, word.word),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                        ],
                        if (itemId == null && place?.bookTitle != null) ...[
                          const SizedBox(height: 6),
                          Text(place!.bookTitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                        ],
                      ]),
                    ),
                    IconButton(
                      icon: Icon(Icons.close_rounded, size: 20, color: cs.onSurfaceVariant),
                      tooltip: l.remove,
                      onPressed: () => _remove(context, word),
                    ),
                  ]),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
