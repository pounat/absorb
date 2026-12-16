import 'package:absorb/services/carplay_audiobook_chapters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keeps book-wide chapter offsets, including after the first hour', () {
    final chapters = [
      {'title': 'First chapter', 'start': 0},
      {'title': 'Second part', 'start': 3902.5},
      {'title': 'Invalid', 'start': -1},
      {'title': '', 'start': 4200},
    ];
    final list = CarPlayAudiobookChapters(
      itemId: 'book-a',
      generation: 1,
      chapters: chapters,
    );
    expect(list.entries.map((c) => c.title), [
      'First chapter',
      'Second part',
      'Chapter 4',
    ]);
    expect(list.entries[1].start, const Duration(milliseconds: 3902500));
    expect(
      CarPlayAudiobookChapters.timestamp(list.entries[1].start),
      '1:05:02',
    );
    expect(CarPlayAudiobookChapters.hasEntries(chapters), isTrue);
    expect(CarPlayAudiobookChapters.hasEntries([]), isFalse);
    expect(
      CarPlayAudiobookChapters.hasEntries([
        {'start': double.nan},
        null,
      ]),
      isFalse,
    );
  });

  test('rejects a stale list after a book, episode or source change', () {
    final chapters = [
      {'title': 'First chapter', 'start': 0},
    ];
    final list = CarPlayAudiobookChapters(
      itemId: 'book-a',
      generation: 1,
      chapters: chapters,
    );
    bool matches({
      String? id = 'book-a',
      String? episode,
      int generation = 1,
      List<dynamic>? source,
    }) => list.matches(
      itemId: id,
      episodeId: episode,
      generation: generation,
      chapters: source ?? chapters,
    );

    expect(matches(), isTrue);
    expect(matches(id: 'book-b'), isFalse);
    expect(matches(episode: 'podcast-episode'), isFalse);
    expect(matches(generation: 2), isFalse);
    expect(matches(source: [...chapters]), isFalse);
    expect(matches(id: null), isFalse);
  });
  test(
    'marks the active chapter at the absolute position and exact boundary',
    () {
      final list = CarPlayAudiobookChapters(
        itemId: 'book-a',
        generation: 1,
        chapters: [
          {'start': 0, 'end': 120},
          {'start': 120, 'end': 600},
          {'start': 3902.5, 'end': 4200},
          {'start': 4200},
        ],
      );
      expect(list.indexAt(Duration.zero), 0);
      expect(list.indexAt(const Duration(seconds: 120)), 1);
      expect(list.indexAt(const Duration(seconds: 300)), 1);
      expect(list.indexAt(const Duration(seconds: 600)), isNull);
      expect(list.indexAt(const Duration(milliseconds: 3902500)), 2);
      expect(list.indexAt(const Duration(seconds: 4215)), 3);
    },
  );
  test('finds chapter 004 without moving it out of book order', () {
    final list = CarPlayAudiobookChapters(
      itemId: 'book-a',
      generation: 1,
      chapters: [
        {'title': '001', 'start': 0},
        {'title': '002', 'start': 24},
        {'title': '003', 'start': 41},
        {'title': '004', 'start': 68},
        {'title': '005', 'start': 99},
      ],
    );
    final rows = list.rowsAt(const Duration(seconds: 75)).toList();
    expect(rows.map((row) => row.title), ['001', '002', '003', '▶ 004', '005']);
    expect(rows[3].start, const Duration(seconds: 68));
    expect(list.rowsAt(const Duration(seconds: 100)).last.title, '▶ 005');
  });
}
