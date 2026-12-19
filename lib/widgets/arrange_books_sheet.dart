import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/year_review.dart';
import 'adaptive_modal.dart';
import '../utils/haptics.dart';

/// Puts the books of a review in the reader's own order. Every move goes to
/// [onChanged] right away, and null when the order is reset to [byTime].
class ArrangeBooksSheet extends StatefulWidget {
  final List<YearBook> books;
  final List<YearBook> byTime;
  final Widget Function(String bookId) cover;
  final ValueChanged<List<String>?> onChanged;
  final ScrollController scrollController;

  const ArrangeBooksSheet({
    super.key,
    required this.books,
    required this.byTime,
    required this.cover,
    required this.onChanged,
    required this.scrollController,
  });

  static Future<void> show(
    BuildContext context, {
    required List<YearBook> books,
    required List<YearBook> byTime,
    required Widget Function(String bookId) cover,
    required ValueChanged<List<String>?> onChanged,
  }) {
    return showAdaptiveSheetDialog<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      expand: false,
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      builder: (_, controller) => ArrangeBooksSheet(
        books: books,
        byTime: byTime,
        cover: cover,
        onChanged: onChanged,
        scrollController: controller,
      ),
    );
  }

  @override
  State<ArrangeBooksSheet> createState() => _ArrangeBooksSheetState();
}

class _ArrangeBooksSheetState extends State<ArrangeBooksSheet> {
  late List<YearBook> _books = [...widget.books];

  void _move(int from, int to) {
    setState(() => _books.insert(to, _books.removeAt(from)));
    widget.onChanged([for (final b in _books) b.key]);
  }

  void _reset() {
    setState(() => _books = [...widget.byTime]);
    widget.onChanged(null);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    return Column(children: [
      SheetHandle(
        child: Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 16),
          child: Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: cs.onSurface.withValues(alpha: 0.24),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ),
      SheetHeader(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 12, 0),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.yirArrangeBooks, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                Text(l.yirArrangeHint, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ]),
            ),
            TextButton(onPressed: _reset, child: Text(l.reset)),
          ]),
        ),
      ),
      const SizedBox(height: 8),
      Expanded(
        child: ReorderableListView.builder(
          scrollController: widget.scrollController,
          buildDefaultDragHandles: false,
          padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + 12),
          itemCount: _books.length,
          onReorderStart: (_) => Haptics.medium(),
          onReorder: (from, to) => _move(from, to > from ? to - 1 : to),
          itemBuilder: (context, i) {
            final book = _books[i];
            return Material(
              key: ValueKey(book.key),
              color: Colors.transparent,
              child: ReorderableDelayedDragStartListener(
                index: i,
                child: ListTile(
                  contentPadding: const EdgeInsets.only(left: 20, right: 8),
                  leading: Row(mainAxisSize: MainAxisSize.min, children: [
                    SizedBox(
                      width: 26,
                      child: Text('${i + 1}',
                          style: tt.titleSmall?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w700)),
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: SizedBox(width: 44, height: 44, child: widget.cover(book.id)),
                    ),
                  ]),
                  title: Text(book.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: tt.bodyMedium),
                  subtitle: book.authors.isEmpty
                      ? null
                      : Text(book.authors.join(', '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    if (i > 0)
                      IconButton(
                        tooltip: l.yirMoveToTop,
                        icon: Icon(Icons.vertical_align_top_rounded, size: 20, color: cs.onSurfaceVariant),
                        onPressed: () => _move(i, 0),
                      ),
                    ReorderableDragStartListener(
                      index: i,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Icon(Icons.drag_handle_rounded, size: 20, color: cs.onSurfaceVariant),
                      ),
                    ),
                  ]),
                ),
              ),
            );
          },
        ),
      ),
    ]);
  }
}
