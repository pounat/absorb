import 'dart:convert';

/// The most books the Continue widget is given.
const widgetBooksMax = 7;

/// One book or episode as the Continue widget shows it.
class WidgetBook {
  final String id;
  final String? episodeId;
  final String title;
  final String author;

  /// How far through, 0 to 1.
  final double progress;

  /// Time left in the book, in seconds of listening.
  final int leftS;

  /// Time left in the chapter, or null when the book has no chapters.
  final int? chapterLeftS;

  /// The chapter's name, empty when the book has none or it is untitled.
  final String chapter;

  /// The cover's file on this phone, empty when there is none yet.
  final String cover;

  /// When it was last played, in milliseconds, 0 when never.
  final int at;

  const WidgetBook({
    required this.id,
    this.episodeId,
    required this.title,
    required this.author,
    required this.progress,
    required this.leftS,
    this.chapterLeftS,
    this.chapter = '',
    this.cover = '',
    this.at = 0,
  });

  /// The key the widget's options use: the item id, then `|` and the
  /// episode id for an episode.
  String get key => episodeId == null ? id : '$id|$episodeId';

  WidgetBook withCover(String path) => WidgetBook(
        id: id,
        episodeId: episodeId,
        title: title,
        author: author,
        progress: progress,
        leftS: leftS,
        chapterLeftS: chapterLeftS,
        chapter: chapter,
        cover: path,
        at: at,
      );

  Map<String, Object?> toJson() => {
        'id': id,
        'ep': episodeId,
        'title': title,
        'author': author,
        'progress': progress,
        'leftS': leftS,
        'chapterLeftS': chapterLeftS,
        'chapter': chapter,
        'cover': cover,
        'at': at,
      };
}

double _num(Object? v) => v is num && v.isFinite ? v.toDouble() : 0;

Map<String, dynamic>? _map(Object? v) => v is Map ? v.cast<String, dynamic>() : null;

String _text(Object? v) => v is String ? v.trim() : '';

// Longest chapter name kept, so one odd title cannot bloat the saved list.
const _chapterMaxChars = 80;

/// Time left in the chapter at [position] and the chapter's name.
({int? left, String title}) _chapterAt(Object? chapters, double position, double speed) {
  const none = (left: null, title: '');
  if (chapters is! List || chapters.isEmpty) return none;
  for (var i = 0; i < chapters.length; i++) {
    final ch = _map(chapters[i]);
    if (ch == null) continue;
    final start = _num(ch['start']);
    final end = _num(ch['end']);
    if (end <= start) continue;
    if (position >= start && (position < end || i == chapters.length - 1)) {
      final title = _text(ch['title']);
      return (
        left: ((end - position).clamp(0, end - start) / speed).round(),
        title: title.length > _chapterMaxChars ? title.substring(0, _chapterMaxChars) : title,
      );
    }
  }
  return none;
}

/// The books for the Continue widget, from the Absorbing list's [keys] and
/// its [items], most recently played first, finished ones left out. Keys in
/// [pinned] are kept even past [max], so a widget showing one picked book
/// still has it. [progressOf] gives the saved progress of a book or episode;
/// [speedOf] its playback speed, used when [speedAdjusted] is on.
List<WidgetBook> buildWidgetBooks({
  required List<String> keys,
  required Map<String, Map<String, dynamic>> items,
  required Map<String, dynamic>? Function(String itemId, String? episodeId) progressOf,
  double Function(String itemId)? speedOf,
  bool speedAdjusted = true,
  Set<String> pinned = const {},
  int max = widgetBooksMax,
}) {
  final books = <WidgetBook>[];
  final seen = <String>{};
  for (final key in keys) {
    final item = items[key];
    if (item == null) continue;
    final id = _text(item['id']);
    if (id.isEmpty) continue;
    final episode = _map(item['recentEpisode']);
    var episodeId = _text(episode?['id']);
    if (episodeId.isEmpty && key.length > id.length + 1 && key.startsWith('$id-')) {
      episodeId = key.substring(id.length + 1);
    }
    final ep = episodeId.isEmpty ? null : episodeId;
    final media = _map(item['media']) ?? const {};
    final metadata = _map(media['metadata']) ?? const {};
    final bookTitle = _text(metadata['title']);
    final title = ep != null ? _text(episode?['title']) : bookTitle;
    if (title.isEmpty) continue;
    final author = ep != null ? bookTitle : _text(metadata['authorName'] ?? metadata['author']);

    final data = progressOf(id, ep);
    if (data != null && data['isFinished'] == true) continue;
    var duration = _num(data?['duration']);
    if (duration <= 0) {
      duration = ep != null
          ? (_num(episode?['duration']) > 0 ? _num(episode?['duration']) : _num(_map(episode?['audioFile'])?['duration']))
          : _num(media['duration']);
    }
    final position = _num(data?['currentTime']).clamp(0, duration > 0 ? duration : double.infinity).toDouble();
    final progress = (duration > 0 ? position / duration : _num(data?['progress'])).clamp(0.0, 1.0).toDouble();
    final rawSpeed = speedAdjusted && speedOf != null ? speedOf(id) : 1.0;
    final speed = rawSpeed.isFinite && rawSpeed > 0 ? rawSpeed : 1.0;
    final left = duration > 0 ? ((duration - position) / speed).round() : 0;
    final chapters = ep != null ? (episode == null ? null : episode['chapters']) : media['chapters'];
    final chapter = _chapterAt(chapters, position, speed);

    final book = WidgetBook(
      id: id,
      episodeId: ep,
      title: title,
      author: author,
      progress: progress,
      leftS: left,
      chapterLeftS: chapter.left,
      chapter: chapter.title,
      at: _num(data?['lastUpdate']).round(),
    );
    if (seen.add(book.key)) books.add(book);
  }
  // Stable, so books never played keep the Absorbing list's order.
  final ordered = [for (var i = 0; i < books.length; i++) (i, books[i])]
    ..sort((a, b) {
      final byTime = b.$2.at.compareTo(a.$2.at);
      return byTime != 0 ? byTime : a.$1.compareTo(b.$1);
    });
  final sorted = [for (final e in ordered) e.$2];
  return [
    ...sorted.take(max),
    ...sorted.skip(max).where((b) => pinned.contains(b.key)),
  ];
}

/// The books as the JSON list saved for the widget.
String encodeWidgetBooks(List<WidgetBook> books) => jsonEncode([for (final b in books) b.toJson()]);

/// What the saved list shows, so it is only written again when that
/// changes. The book in [liveKey] is the playing one: the widget works out
/// its progress itself, so only its place and chapter count.
String widgetBooksSignature(List<WidgetBook> books, {String? liveKey}) => [
      for (final b in books)
        b.key == liveKey
            ? '${b.key}|${b.cover}|${b.chapter}'
            : '${b.key}|${b.title}|${b.author}|${(b.progress * 1000).round()}|${b.leftS ~/ 60}|${(b.chapterLeftS ?? -60) ~/ 60}|${b.chapter}|${b.cover}',
    ].join('\n');
