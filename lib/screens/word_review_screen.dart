import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/dictionary_service.dart';
import '../services/saved_words.dart';
import '../widgets/absorb_page_header.dart';
import '../widgets/desktop_page_body.dart';
import '../widgets/dictionary_sheet.dart';
import '../widgets/expressive.dart';

/// Goes through the saved words that are due: the word in its sentence, then
/// its meaning on tap. A word that was forgotten comes round again before the
/// end.
class WordReviewScreen extends StatefulWidget {
  final List<SavedWord> words;
  const WordReviewScreen({super.key, required this.words});

  @override
  State<WordReviewScreen> createState() => _WordReviewScreenState();
}

class _WordReviewScreenState extends State<WordReviewScreen> {
  late final List<SavedWord> _deck = [...widget.words];
  final Set<String> _forgotten = {};
  bool _shown = false;
  bool _looking = false;
  String? _foundMeaning;
  bool _lookupFailed = false;

  SavedWord get _word => _deck.first;

  Future<void> _show() async {
    final word = _word;
    setState(() => _shown = true);
    if (word.meaning != null) return;
    // Words defined by the phone's own dictionary were saved without a
    // meaning, so it is looked up the first time it is needed.
    setState(() => _looking = true);
    final result = await DictionaryService.lookup(word.word);
    if (!mounted || _deck.isEmpty || _word.key != word.key) return;
    final first = result.meanings.firstOrNull;
    final meaning = first?.definitions.firstOrNull?.definition;
    setState(() {
      _looking = false;
      _foundMeaning = meaning;
      _lookupFailed = meaning == null;
    });
    if (meaning != null) {
      await SavedWords.addMeaning(word, partOfSpeech: first!.partOfSpeech, meaning: meaning);
    }
  }

  Future<void> _answer(bool knew) async {
    final word = _word;
    final firstTry = !_forgotten.contains(word.key);
    setState(() {
      _deck.removeAt(0);
      if (!knew) {
        _forgotten.add(word.key);
        _deck.add(word);
      }
      _shown = false;
      _looking = false;
      _foundMeaning = null;
      _lookupFailed = false;
    });
    // Getting it right after forgetting it a minute ago doesn't count.
    if (firstTry) await SavedWords.review(word, knew: knew);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: DesktopPageBody(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 8, 0),
              child: Row(children: [
                Expanded(child: AbsorbPageHeader(title: l.wordsReviewTitle, padding: EdgeInsets.zero)),
                IconButton(
                  icon: Icon(Icons.close_rounded, color: cs.onSurfaceVariant),
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: () => Navigator.pop(context),
                ),
              ]),
            ),
            Expanded(child: _deck.isEmpty ? _done(cs, l) : _card(cs, l)),
          ]),
        ),
      ),
    );
  }

  Widget _done(ColorScheme cs, AppLocalizations l) {
    final tt = Theme.of(context).textTheme;
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.check_circle_outline_rounded, size: 48, color: cs.onSurfaceVariant),
        const SizedBox(height: 12),
        Text(l.wordsReviewDone, style: tt.titleMedium),
        const SizedBox(height: 20),
        FilledButton.tonal(onPressed: () => Navigator.pop(context), child: Text(l.done)),
      ]),
    );
  }

  Widget _card(ColorScheme cs, AppLocalizations l) {
    final tt = Theme.of(context).textTheme;
    final word = _word;
    final meaning = word.meaning ?? _foundMeaning;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(children: [
        Text(l.wordsReviewLeft(_deck.length),
            style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
        const SizedBox(height: 12),
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _shown ? null : _show,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: cs.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Text(word.word,
                        textAlign: TextAlign.center,
                        style: tt.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
                    if (word.sentence != null) ...[
                      const SizedBox(height: 16),
                      Text.rich(
                        wordInSentence(word.sentence!, word.word),
                        textAlign: TextAlign.center,
                        style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant, height: 1.4),
                      ),
                    ],
                    if (word.bookTitle != null) ...[
                      const SizedBox(height: 8),
                      Text(word.bookTitle!,
                          textAlign: TextAlign.center,
                          style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
                    ],
                    if (_shown) ...[
                      const SizedBox(height: 24),
                      if (_looking)
                        const SizedBox(width: 36, height: 36, child: AdaptiveSpinner(strokeWidth: 2))
                      else if (meaning != null)
                        Text(
                          [
                            if ((word.partOfSpeech ?? '').isNotEmpty) word.partOfSpeech!,
                            meaning,
                          ].join(': '),
                          textAlign: TextAlign.center,
                          style: tt.titleMedium?.copyWith(height: 1.35),
                        )
                      else if (_lookupFailed)
                        TextButton.icon(
                          icon: const Icon(Icons.menu_book_rounded, size: 18),
                          label: Text(l.readerTooltipDefine),
                          onPressed: () => defineWord(context, word.word),
                        ),
                    ],
                  ]),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 52,
          child: _shown
              ? Row(children: [
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: FilledButton.tonal(
                          onPressed: () => _answer(false), child: Text(l.wordsForgot)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: FilledButton(
                          onPressed: () => _answer(true), child: Text(l.wordsGotIt)),
                    ),
                  ),
                ])
              : SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton.tonal(onPressed: _show, child: Text(l.wordsShowMeaning)),
                ),
        ),
      ]),
    );
  }
}

/// [sentence] with each use of [word] in bold.
TextSpan wordInSentence(String sentence, String word) {
  final spans = <TextSpan>[];
  var from = 0;
  for (final m in RegExp(RegExp.escape(word), caseSensitive: false, unicode: true).allMatches(sentence)) {
    spans.add(TextSpan(text: sentence.substring(from, m.start)));
    spans.add(TextSpan(text: m[0], style: const TextStyle(fontWeight: FontWeight.w700)));
    from = m.end;
  }
  spans.add(TextSpan(text: sentence.substring(from)));
  return TextSpan(children: spans);
}
