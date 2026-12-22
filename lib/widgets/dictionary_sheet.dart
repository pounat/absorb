import 'package:flutter/material.dart';
import 'expressive.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../services/dictionary_service.dart';
import '../services/saved_words.dart';
import 'adaptive_modal.dart';

/// Where a word was met, so it can be saved with its sentence.
class WordSource {
  final String? sentence;
  final String itemId;
  final String bookTitle;
  const WordSource({this.sentence, required this.itemId, required this.bookTitle});
}

/// Looks [word] up. The platform dictionary comes first (offline, any
/// language); the in-app sheet only when the device has nothing to offer.
/// With a [source] the word is also kept in the saved words.
Future<void> defineWord(BuildContext context, String word, {WordSource? source}) async {
  if (await NativeDictionary.define(word)) {
    if (source != null) {
      await SavedWords.save(word,
          sentence: source.sentence, itemId: source.itemId, bookTitle: source.bookTitle);
    }
    return;
  }
  if (context.mounted) await showDictionarySheet(context, word, source: source);
}

/// In-app word lookup: opens instantly with a spinner, then renders the
/// definition (or a not-found / error state with a web-search escape hatch).
/// Tapping a synonym looks that word up in place.
Future<void> showDictionarySheet(BuildContext context, String word, {WordSource? source}) {
  return showAppSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => _DictionarySheet(word: word, source: source),
  );
}

class _DictionarySheet extends StatefulWidget {
  final String word;
  final WordSource? source;
  const _DictionarySheet({required this.word, this.source});

  @override
  State<_DictionarySheet> createState() => _DictionarySheetState();
}

class _DictionarySheetState extends State<_DictionarySheet> {
  late Future<DictionaryResult> _lookup;
  late String _word;
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    _word = widget.word;
    _lookup = DictionaryService.lookup(_word);
    _afterLookup(_lookup, keep: widget.source != null);
  }

  void _lookupWord(String word, {bool keep = false}) {
    setState(() {
      _word = word;
      _saved = false;
      _lookup = DictionaryService.lookup(word);
    });
    _afterLookup(_lookup, keep: keep);
  }

  /// Keeps the word the reader asked about once it turns out to be one.
  Future<void> _afterLookup(Future<DictionaryResult> lookup, {required bool keep}) async {
    final result = await lookup;
    if (result.status != DictionaryStatus.found) return;
    if (keep) await _save(result);
    final saved = await SavedWords.contains(result.word);
    if (mounted && identical(lookup, _lookup)) setState(() => _saved = saved);
  }

  Future<void> _save(DictionaryResult result) {
    final first = result.meanings.firstOrNull;
    // A synonym tapped in the sheet wasn't in the sentence.
    final met = _word == widget.word ? widget.source : null;
    return SavedWords.save(
      result.word,
      partOfSpeech: first?.partOfSpeech,
      meaning: first?.definitions.firstOrNull?.definition,
      sentence: met?.sentence,
      itemId: met?.itemId,
      bookTitle: met?.bookTitle,
    );
  }

  Future<void> _toggleSaved(DictionaryResult result) async {
    final saved = !_saved;
    setState(() => _saved = saved);
    if (saved) {
      await _save(result);
      return;
    }
    final key = result.word.toLowerCase();
    final word = (await SavedWords.all()).where((w) => w.key == key).firstOrNull;
    if (word != null) await SavedWords.remove(word);
  }

  void _searchWeb() {
    final query = Uri.encodeComponent('define $_word');
    launchUrl(Uri.parse('https://www.google.com/search?q=$query'),
        mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: FutureBuilder<DictionaryResult>(
          future: _lookup,
          builder: (context, snap) {
            final result = snap.data;
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Flexible(
                        child: Text(_word,
                            style: tt.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w700)),
                      ),
                      if (result?.phonetic != null) ...[
                        const SizedBox(width: 10),
                        Text(result!.phonetic!,
                            style: tt.bodyMedium
                                ?.copyWith(color: cs.onSurfaceVariant)),
                      ],
                    ],
                  ),
                        ),
                      ),
                      if (result?.status == DictionaryStatus.found)
                        IconButton(
                          icon: Icon(
                              _saved ? Icons.bookmark_added_rounded : Icons.bookmark_add_outlined,
                              color: _saved ? cs.primary : cs.onSurfaceVariant),
                          tooltip: _saved ? l.wordsRemoveFromSaved : l.wordsSave,
                          onPressed: () => _toggleSaved(result!),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (result == null)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                          child: AdaptiveSpinner(strokeWidth: 2)),
                    )
                  else if (result.status == DictionaryStatus.found)
                    ..._buildMeanings(result, cs, tt)
                  else ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        result.status == DictionaryStatus.notFound
                            ? l.dictionaryNotFound
                            : l.dictionaryError,
                        style: tt.bodyMedium
                            ?.copyWith(color: cs.onSurfaceVariant),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(children: [
                      if (result.status == DictionaryStatus.error)
                        OutlinedButton.icon(
                          icon: const Icon(Icons.refresh_rounded, size: 18),
                          label: Text(l.dictionaryRetry),
                          onPressed: () => _lookupWord(_word,
                              keep: widget.source != null && _word == widget.word),
                        ),
                      if (result.status == DictionaryStatus.error)
                        const SizedBox(width: 12),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.travel_explore_rounded, size: 18),
                        label: Text(l.dictionarySearchWeb),
                        onPressed: _searchWeb,
                      ),
                    ]),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  List<Widget> _buildMeanings(
      DictionaryResult result, ColorScheme cs, TextTheme tt) {
    final widgets = <Widget>[];
    for (final m in result.meanings) {
      final language = m.language;
      final label = (language == null || language.isEmpty || language == 'English')
          ? m.partOfSpeech
          : '$language · ${m.partOfSpeech}';
      widgets.add(Padding(
        padding: const EdgeInsets.only(top: 10, bottom: 4),
        child: Text(label,
            style: tt.titleSmall?.copyWith(
                color: cs.primary,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w600)),
      ));
      for (var i = 0; i < m.definitions.length; i++) {
        final d = m.definitions[i];
        widgets.add(Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${i + 1}. ${d.definition}', style: tt.bodyMedium),
              if (d.example != null && d.example!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 2),
                  child: Text('"${d.example}"',
                      style: tt.bodySmall?.copyWith(
                          color: cs.onSurfaceVariant,
                          fontStyle: FontStyle.italic)),
                ),
            ],
          ),
        ));
      }
      if (m.synonyms.isNotEmpty) {
        widgets.add(Padding(
          padding: const EdgeInsets.only(top: 2, bottom: 6),
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final s in m.synonyms)
                ActionChip(
                  label: Text(s, style: tt.labelSmall),
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _lookupWord(s),
                ),
            ],
          ),
        ));
      }
    }
    return widgets;
  }
}
