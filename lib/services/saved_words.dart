import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'scoped_prefs.dart';

/// A book a word was looked up in, with the sentence it was in there.
@immutable
class WordPlace {
  final String itemId;
  final String? bookTitle;
  final String? sentence;
  const WordPlace({required this.itemId, this.bookTitle, this.sentence});

  Map<String, dynamic> toJson() => {
        'itemId': itemId,
        if (bookTitle != null) 'book': bookTitle,
        if (sentence != null) 'sentence': sentence,
      };

  static WordPlace? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['itemId'], book = raw['book'], sentence = raw['sentence'];
    if (id is! String || id.isEmpty) return null;
    return WordPlace(
      itemId: id,
      bookTitle: book is String ? book : null,
      sentence: sentence is String ? sentence : null,
    );
  }
}

/// A word looked up while reading.
@immutable
class SavedWord {
  final String word;
  final String? partOfSpeech;
  final String? meaning;

  /// Every book it was looked up in, the latest first.
  final List<WordPlace> places;
  final DateTime savedAt;
  final DateTime dueAt;

  /// How many reviews in a row it was known.
  final int step;

  /// When anything about it last changed, so two devices can tell whose copy
  /// is newer. A removed word stays behind as a marker for a while, or the
  /// next sync would bring it back.
  final DateTime changedAt;
  final bool removed;

  const SavedWord({
    required this.word,
    this.partOfSpeech,
    this.meaning,
    this.places = const [],
    required this.savedAt,
    required this.dueAt,
    this.step = 0,
    required this.changedAt,
    this.removed = false,
  });

  String get key => word.toLowerCase();
  String? get sentence => places.firstOrNull?.sentence;
  String? get bookTitle => places.firstOrNull?.bookTitle;

  WordPlace? placeIn(String itemId) => places.where((p) => p.itemId == itemId).firstOrNull;

  SavedWord copyWith({
    String? partOfSpeech,
    String? meaning,
    List<WordPlace>? places,
    DateTime? dueAt,
    int? step,
    required DateTime changedAt,
    bool? removed,
  }) =>
      SavedWord(
        word: word,
        partOfSpeech: partOfSpeech ?? this.partOfSpeech,
        meaning: meaning ?? this.meaning,
        places: places ?? this.places,
        savedAt: savedAt,
        dueAt: dueAt ?? this.dueAt,
        step: step ?? this.step,
        changedAt: changedAt,
        removed: removed ?? this.removed,
      );

  Map<String, dynamic> toJson() => {
        'word': word,
        if (partOfSpeech != null) 'pos': partOfSpeech,
        if (meaning != null) 'meaning': meaning,
        if (places.isNotEmpty) 'places': [for (final p in places) p.toJson()],
        'saved': savedAt.millisecondsSinceEpoch,
        'due': dueAt.millisecondsSinceEpoch,
        'step': step,
        'changed': changedAt.millisecondsSinceEpoch,
        if (removed) 'removed': true,
      };

  static SavedWord? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final word = raw['word'];
    if (word is! String || word.isEmpty) return null;
    String? text(String key) => raw[key] is String ? raw[key] as String : null;
    DateTime time(String key) =>
        DateTime.fromMillisecondsSinceEpoch(raw[key] is num ? (raw[key] as num).toInt() : 0);
    final kept = raw['places'];
    return SavedWord(
      word: word,
      partOfSpeech: text('pos'),
      meaning: text('meaning'),
      places: (kept is List ? kept : [raw]).map(WordPlace.fromJson).whereType<WordPlace>().toList(),
      savedAt: time('saved'),
      dueAt: time('due'),
      step: raw['step'] is num ? (raw['step'] as num).toInt() : 0,
      changedAt: time('changed'),
      removed: raw['removed'] == true,
    );
  }
}

/// The words looked up in the reader, kept per account on this device and
/// carried to others by the settings backup.
class SavedWords {
  static const prefsKey = 'saved_words';
  static const _keepRemovedFor = Duration(days: 90);

  /// Days until a word comes back, by how many reviews in a row it was known.
  static const reviewDays = [1, 3, 7, 14, 30, 90];

  /// Goes up with every change, so an open list can refresh.
  static final changes = ValueNotifier<int>(0);

  // Writes wait for one another; two at once would each save over the other.
  static Future<void> _writing = Future.value();

  static List<SavedWord> decode(String? raw) {
    if (raw == null || raw.isEmpty) return [];
    try {
      return (jsonDecode(raw) as List).map(SavedWord.fromJson).whereType<SavedWord>().toList();
    } catch (e) {
      debugPrint('[Words] could not read the saved words: $e');
      return [];
    }
  }

  static String encode(Iterable<SavedWord> words) =>
      jsonEncode([for (final w in words) w.toJson()]);

  /// Every word from both lists, taking whichever copy changed last. The books
  /// it was met in add up, since each device may know different ones.
  static List<SavedWord> merge(List<SavedWord> a, List<SavedWord> b) {
    final out = <String, SavedWord>{};
    for (final w in [...a, ...b]) {
      final have = out[w.key];
      if (have == null) {
        out[w.key] = w;
        continue;
      }
      final (newer, older) = w.changedAt.isAfter(have.changedAt) ? (w, have) : (have, w);
      out[w.key] = newer.removed || older.removed
          ? newer
          : newer.copyWith(changedAt: newer.changedAt, places: [
              ...newer.places,
              ...older.places.where((p) => newer.placeIn(p.itemId) == null),
            ]);
    }
    return out.values.toList();
  }

  static Future<void> _update(List<SavedWord> Function(List<SavedWord> words, DateTime now) change) {
    final run = _writing.then((_) async {
      final now = DateTime.now();
      final words = change(decode(await ScopedPrefs.getString(prefsKey)), now)
        ..removeWhere((w) => w.removed && now.difference(w.changedAt) > _keepRemovedFor);
      await ScopedPrefs.setString(prefsKey, encode(words));
      changes.value++;
    });
    _writing = run.catchError((Object e) => debugPrint('[Words] save failed: $e'));
    return _writing;
  }

  static Future<void> _put(String word, SavedWord Function(SavedWord? old, DateTime now) make) {
    final key = word.toLowerCase();
    return _update((words, now) {
      final at = words.indexWhere((w) => w.key == key);
      final next = make(at < 0 ? null : words[at], now);
      at < 0 ? words.add(next) : words[at] = next;
      return words;
    });
  }

  /// Saved words, newest first.
  static Future<List<SavedWord>> all() async {
    await _writing;
    return decode(await ScopedPrefs.getString(prefsKey)).where((w) => !w.removed).toList()
      ..sort((a, b) => b.savedAt.compareTo(a.savedAt));
  }

  static Future<bool> contains(String word) async {
    final key = word.toLowerCase();
    return (await all()).any((w) => w.key == key);
  }

  /// Keeps a looked-up word. Looking one up again means it didn't stick, so
  /// its reviews start over.
  static Future<void> save(
    String word, {
    String? partOfSpeech,
    String? meaning,
    String? sentence,
    String? itemId,
    String? bookTitle,
  }) =>
      _put(word, (old, now) {
        final kept = old == null || old.removed ? null : old;
        final places = [...?kept?.places];
        if (itemId != null) {
          final before = kept?.placeIn(itemId);
          places
            ..remove(before)
            ..insert(0, WordPlace(
              itemId: itemId,
              bookTitle: bookTitle ?? before?.bookTitle,
              sentence: sentence ?? before?.sentence,
            ));
        }
        return SavedWord(
          word: word,
          partOfSpeech: partOfSpeech ?? kept?.partOfSpeech,
          meaning: meaning ?? kept?.meaning,
          places: places,
          savedAt: kept?.savedAt ?? now,
          dueAt: now.add(Duration(days: reviewDays.first)),
          changedAt: now,
        );
      });

  static Future<void> remove(SavedWord word) =>
      _put(word.word, (old, now) => (old ?? word).copyWith(changedAt: now, removed: true));

  static Future<void> restore(SavedWord word) =>
      _put(word.word, (old, now) => word.copyWith(changedAt: now, removed: false));

  static Future<void> addMeaning(SavedWord word, {String? partOfSpeech, required String meaning}) =>
      _put(word.word, (old, now) => (old ?? word)
          .copyWith(changedAt: now, partOfSpeech: partOfSpeech, meaning: meaning));

  static SavedWord reviewed(SavedWord word, {required bool knew, required DateTime now}) {
    final step = knew ? word.step + 1 : 0;
    final days = reviewDays[step.clamp(0, reviewDays.length - 1)];
    return word.copyWith(step: step, dueAt: now.add(Duration(days: days)), changedAt: now);
  }

  static Future<void> review(SavedWord word, {required bool knew}) =>
      _put(word.word, (old, now) => reviewed(old ?? word, knew: knew, now: now));

  static Future<void> importMerged(String raw) =>
      _update((words, _) => merge(words, decode(raw)));

  /// The sentence around [at] in [text], for showing where a word was met.
  static String? sentenceAround(String text, int at) {
    if (text.trim().isEmpty) return null;
    final spot = at.clamp(0, text.length);
    var start = 0;
    var end = text.length;
    final stops = RegExp(r'''[.!?…]+["'”’»)\]]*(?=\s|$)|[。！？]+[」』”]*''');
    for (final m in stops.allMatches(text)) {
      if (_abbreviation.hasMatch(text.substring(0, m.end))) continue;
      if (m.end <= spot) {
        start = m.end;
      } else {
        end = m.end;
        break;
      }
    }
    final sentence = text.substring(start, end).replaceAll(RegExp(r'\s+'), ' ').trim();
    if (sentence.isEmpty) return null;
    if (sentence.length <= _longestSentence) return sentence;
    final lead = text.substring(start, spot.clamp(start, end)).replaceAll(RegExp(r'\s+'), ' ').trimLeft().length;
    final from = (lead - _longestSentence ~/ 2).clamp(0, sentence.length - _longestSentence);
    final to = from + _longestSentence;
    return '${from > 0 ? '…' : ''}${sentence.substring(from, to).trim()}${to < sentence.length ? '…' : ''}';
  }

  static const _longestSentence = 280;
  static final _abbreviation = RegExp(r'\b(Mr|Mrs|Ms|Dr|St|Prof|Sr|Jr|vs|No)\.$');
}
