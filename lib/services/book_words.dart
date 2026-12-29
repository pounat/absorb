import 'dart:io';

import 'package:flutter/foundation.dart';

import 'api_service.dart';
import 'ebook_cache.dart';
import 'epub_book_text.dart';
import 'media_overlay.dart';
import 'narration_service.dart';
import 'transcript_line_store.dart';

/// The words of a narrated book as lines timed to its audio, read from the
/// EPUB itself, so the player can show them with nothing transcribed and no
/// reader open.
class BookWords {
  BookWords._();

  static final Map<String, ({MediaOverlay timings, List<TranscriptLine> lines})> _kept = {};

  /// The words of the narrated EPUB [item] comes with, from its details.
  /// [inline] is the ebook file the caller already has, if nothing else says.
  static Future<List<TranscriptLine>?> forItem(
    ApiService? api,
    Map<String, dynamic> item, {
    required String title,
    Map<String, dynamic>? inline,
  }) async {
    final itemId = item['id'] as String;
    if (api != null && NarrationService.instance.hasReadAlongToLookFor(api, item)) {
      await NarrationService.instance.findReadAlong(api, item);
    }
    final ebookFile = resolveEbookFile(item) ?? await cachedEbookFileFor(itemId) ?? inline;
    return ebookFile == null ? null : of(api, itemId, ebookFile, title);
  }

  /// Null when the book's audio has no timings or its EPUB can't be read.
  static Future<List<TranscriptLine>?> of(
    ApiService? api,
    String itemId,
    Map<String, dynamic> ebookFile,
    String title,
  ) async {
    final narration = NarrationService.instance;
    final timings = api != null && api.isBookOrbit
        ? (await narration.overlayFor(api, itemId))?.overlay
        : await narration.sentenceTimings(api, itemId);
    if (timings == null || timings.isEmpty) {
      debugPrint('[BookWords] $itemId has no timings to follow');
      return null;
    }
    final kept = _kept[itemId];
    if (kept != null && identical(kept.timings, timings)) return kept.lines;
    var lines = const <TranscriptLine>[];
    // A copy kept from before may be the book's plain EPUB, which has none of
    // the sentences the timings name: that one is fetched again, once.
    for (var again = false; lines.isEmpty; again = true) {
      final File epub;
      try {
        epub = api == null
            ? await ebookCacheFileFor(itemId, ebookFile)
            : await narration.readerFile(api, itemId, ebookFile, title);
      } catch (e) {
        debugPrint('[BookWords] could not get the EPUB for $itemId: $e');
        return null;
      }
      if (!epub.existsSync()) return null;
      final started = DateTime.now();
      lines = await compute(narratedLines, (epubPath: epub.path, overlay: timings));
      debugPrint('[BookWords] $itemId: ${lines.length} lines from ${timings.clips.length} clips in '
          '${DateTime.now().difference(started).inMilliseconds}ms');
      if (lines.isNotEmpty) break;
      if (again || api == null || ebookFile['ino'] == null) return null;
      await doubtCachedEbook(epub);
    }
    if (_kept.length >= 2) _kept.remove(_kept.keys.first);
    _kept[itemId] = (timings: timings, lines: lines);
    return lines;
  }
}

typedef _Piece = ({int si, double start, double end, String text});

final RegExp _sentenceEnd = RegExp(r'[.!?…]["”’»)\]]*$');

List<String> _words(String text) => text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();

/// Every narrated sentence of the EPUB at [epubPath], in the order it is
/// heard. A book timed word by word gets its words joined into sentences,
/// each word keeping its own time. Runs through [compute].
List<TranscriptLine> narratedLines(({String epubPath, MediaOverlay overlay}) a) {
  final book = EpubBookText.open(a.epubPath);
  if (book == null) return const [];
  try {
    final o = a.overlay;
    final sectionOf = <String, int>{};
    final wanted = <int, Set<String>>{};
    final clips = [
      for (final c in o.clips)
        if (c.fragment != null) c,
    ]..sort((x, y) => o.startOf(x).compareTo(o.startOf(y)));
    for (final c in clips) {
      final si = sectionOf.putIfAbsent(c.textHref, () => book.sectionOf(c.textHref));
      if (si >= 0) (wanted[si] ??= {}).add(c.fragment!);
    }
    final texts = {for (final w in wanted.entries) w.key: book.narratedTexts(w.key, w.value)};
    final pieces = <_Piece>[];
    String? last;
    for (final c in clips) {
      final si = sectionOf[c.textHref]!;
      final text = texts[si]?[c.fragment];
      if (text == null || text.isEmpty) continue;
      final start = o.startOf(c);
      final end = start + (c.end - c.begin);
      final id = '$si#${c.fragment}';
      // One sentence read across two audio files comes as two clips.
      if (id == last) {
        final p = pieces.removeLast();
        pieces.add((si: si, start: p.start, end: end, text: text));
        continue;
      }
      last = id;
      pieces.add((si: si, start: start, end: end, text: text));
    }
    if (pieces.isEmpty) return const [];
    final perPiece = pieces.fold<int>(0, (n, p) => n + _words(p.text).length) / pieces.length;
    if (perPiece >= 2.5) {
      return [for (final p in pieces) TranscriptLine(p.start, p.end, p.text, exact: true)];
    }
    final lines = <TranscriptLine>[];
    var open = <_Piece>[];
    void close() {
      if (open.isEmpty) return;
      final words = <String>[];
      final starts = <double>[];
      for (final p in open) {
        final w = _words(p.text);
        for (var i = 0; i < w.length; i++) {
          words.add(w[i]);
          starts.add(p.start + (p.end - p.start) * i / w.length);
        }
      }
      lines.add(TranscriptLine(open.first.start, open.last.end, words.join(' '), exact: true, wordStarts: starts));
      open = [];
    }

    for (final p in pieces) {
      if (open.isNotEmpty && (open.last.si != p.si || p.start - open.last.end > 2 || open.length >= 60)) close();
      open.add(p);
      if (_sentenceEnd.hasMatch(p.text)) close();
    }
    close();
    return lines;
  } finally {
    book.close();
  }
}
