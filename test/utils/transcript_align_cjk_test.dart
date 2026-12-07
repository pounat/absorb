import 'package:absorb/utils/transcript_align.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('English regression', () {
    test('normalizeWord strips punctuation and lowercases ASCII', () {
      expect(normalizeWord("Don't"), 'dont');
      expect(normalizeWord('Hello,'), 'hello');
      expect(normalizeWord('Chapter-12'), 'chapter12');
    });

    test('wordsFromSegments, alignCorrected, and linesFromWords preserve English behavior', () {
      final heard = wordsFromSegments([
        (start: 0.0, end: 2.0, text: 'Call me Ishmael.'),
        (start: 2.0, end: 4.5, text: 'Some years ago.'),
      ]);
      expect(heard.length, 6);

      final aligned = alignCorrected(heard, 'Call me Ishmael. Some years ago.');
      expect(aligned, isNotNull);
      expect(aligned!.matched, 6);

      final lines = linesFromWords(aligned.words, exact: true);
      expect(lines.length, 2);
      expect(lines[0].text, 'Call me Ishmael.');
      expect(lines[1].text, 'Some years ago.');
      expect(lines[0].words.length, lines[0].wordStarts.length);
    });
  });

  group('Japanese / CJK alignment', () {
    test('normalizeWord handles Kanji, Hiragana, Katakana, and fullwidth ASCII', () {
      expect(normalizeWord('吾輩'), '吾輩');
      expect(normalizeWord('コンピュータ'), normalizeWord('こんぴゅーた'));
      expect(normalizeWord('ＡＢＣ１２３'), 'abc123');
      expect(normalizeWord('が'), isNot(normalizeWord('か')));
      expect(normalizeWord('ぱ'), isNot(normalizeWord('は')));
    });

    test('alignCorrected and linesFromWords work on Japanese text without inserting spaces', () {
      final heard = wordsFromSegments([
        (start: 1.0, end: 3.0, text: '吾輩は猫である。'),
        (start: 3.0, end: 5.5, text: '名前はまだない。'),
      ]);
      expect(heard.length, greaterThanOrEqualTo(10));
      for (var i = 1; i < heard.length; i++) {
        expect(heard[i].start, greaterThanOrEqualTo(heard[i - 1].start));
      }

      final aligned = alignCorrected(heard, '吾輩は猫である。名前はまだ無い。');
      expect(aligned, isNotNull);
      expect(aligned!.words, isNotEmpty);

      final lines = linesFromWords(aligned.words, exact: true);
      expect(lines.length, 2);
      expect(lines[0].text, '吾輩は猫である。');
      expect(lines[1].text, '名前はまだ無い。');
      expect(lines[0].words.length, lines[0].wordStarts.length);
      expect(lines[1].words.length, lines[1].wordStarts.length);
    });

    test('Japanese sentence boundaries include ！, ？, and 。」', () {
      final words = estimatedWords('「本当ですか？」「はい！」', 0.0, 0.2);
      final lines = linesFromWords(words, exact: true);
      expect(lines.length, 2);
      expect(lines[0].text, '「本当ですか？」');
      expect(lines[1].text, '「はい！」');
    });
  });
}
