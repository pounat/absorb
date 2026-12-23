import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/api_service.dart';
import '../services/book_requests.dart';
import 'adaptive_modal.dart';

/// Picks the library book that already fills [request]. Returns its id, or
/// null when the sheet is closed without a pick.
Future<String?> showBookRequestLibraryPicker(BuildContext context, ApiService api, BookRequest request) {
  return showAppSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _LibraryPicker(api: api, request: request),
  );
}

class _LibraryPicker extends StatefulWidget {
  final ApiService api;
  final BookRequest request;

  const _LibraryPicker({required this.api, required this.request});

  @override
  State<_LibraryPicker> createState() => _LibraryPickerState();
}

class _LibraryPickerState extends State<_LibraryPicker> {
  late final TextEditingController _query;
  Timer? _debounce;
  int _generation = 0;
  bool _searching = false;
  List<Map<String, dynamic>> _books = const [];
  String? _picked;

  @override
  void initState() {
    super.initState();
    _query = TextEditingController(text: widget.request.title);
    _search();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _query.dispose();
    super.dispose();
  }

  void _onChanged(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), _search);
  }

  Future<void> _search() async {
    final term = _query.text.trim();
    final generation = ++_generation;
    if (term.isEmpty) {
      setState(() {
        _books = const [];
        _searching = false;
        _picked = null;
      });
      return;
    }
    setState(() => _searching = true);
    final found = await widget.api.bookRequestLibraryMatches(term);
    if (!mounted || generation != _generation) return;
    setState(() {
      _books = found;
      _searching = false;
      if (!found.any((b) => '${b['id']}' == _picked)) _picked = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final headers = widget.api.mediaHeaders;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 16 + MediaQuery.of(context).viewInsets.bottom),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l.breqInLibraryTitle, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(l.breqInLibraryBody, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
        const SizedBox(height: 14),
        TextField(
          controller: _query,
          onChanged: _onChanged,
          onSubmitted: (_) => _search(),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: l.search,
            prefixIcon: const Icon(Icons.search_rounded),
            isDense: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 320,
          child: _searching && _books.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : _books.isEmpty
                  ? Center(
                      child: Text(
                        l.breqInLibraryNothing,
                        style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _books.length,
                      itemBuilder: (_, i) {
                        final book = _books[i];
                        final id = '${book['id']}';
                        final metadata = (book['media'] as Map?)?['metadata'] as Map? ?? const {};
                        final title = '${metadata['title'] ?? ''}';
                        final author = '${metadata['authorName'] ?? ''}';
                        final picked = id == _picked;
                        return Material(
                          color: picked ? cs.primary.withValues(alpha: 0.14) : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () => setState(() => _picked = picked ? null : id),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                              child: Row(children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: CachedNetworkImage(
                                    imageUrl: widget.api.getCoverUrl(id, width: 120),
                                    httpHeaders: headers,
                                    width: 40,
                                    height: 58,
                                    fit: BoxFit.cover,
                                    placeholder: (_, __) => _blank(cs),
                                    errorWidget: (_, __, ___) => _blank(cs),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                    Text(
                                      title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                                    ),
                                    if (author.isNotEmpty)
                                      Text(
                                        author,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                                      ),
                                  ]),
                                ),
                                if (picked) Icon(Icons.check_circle_rounded, color: cs.primary),
                              ]),
                            ),
                          ),
                        );
                      },
                    ),
        ),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(
            child: OutlinedButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FilledButton(
              onPressed: _picked == null ? null : () => Navigator.pop(context, _picked),
              child: Text(l.breqInLibraryConfirm),
            ),
          ),
        ]),
      ]),
    );
  }

  Widget _blank(ColorScheme cs) => Container(
        width: 40,
        height: 58,
        color: cs.surfaceContainerHighest,
        child: Icon(Icons.menu_book_rounded, size: 16, color: cs.onSurfaceVariant),
      );
}
