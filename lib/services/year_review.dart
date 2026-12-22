enum ReviewPeriod { week, month, year }

/// The days a review covers: a week, a month or a year off the calendar, or
/// the same length counted back from today.
class ReviewSpan {
  final ReviewPeriod period;

  /// The first day, at midnight.
  final DateTime from;

  /// The day after the last one, at midnight.
  final DateTime to;

  /// Counted back from today instead of off the calendar.
  final bool rolling;

  const ReviewSpan._(this.period, this.from, this.to, {this.rolling = false});

  factory ReviewSpan.year(int year) =>
      ReviewSpan._(ReviewPeriod.year, DateTime(year), DateTime(year + 1));

  factory ReviewSpan.month(int year, int month) =>
      ReviewSpan._(ReviewPeriod.month, DateTime(year, month), DateTime(year, month + 1));

  factory ReviewSpan.week(DateTime first) => ReviewSpan._(ReviewPeriod.week,
      DateTime(first.year, first.month, first.day), DateTime(first.year, first.month, first.day + 7));

  /// The 7 days, 30 days or 12 months up to and including [today].
  factory ReviewSpan.past(ReviewPeriod period, DateTime today) {
    final from = switch (period) {
      ReviewPeriod.week => DateTime(today.year, today.month, today.day - 6),
      ReviewPeriod.month => DateTime(today.year, today.month, today.day - 29),
      ReviewPeriod.year => DateTime(today.year, today.month - 11),
    };
    final to = period == ReviewPeriod.year
        ? DateTime(today.year, today.month + 1)
        : DateTime(today.year, today.month, today.day + 1);
    return ReviewSpan._(period, from, to, rolling: true);
  }

  DateTime get last => DateTime(to.year, to.month, to.day - 1);

  /// The calendar year this is, or null for anything else.
  int? get wholeYear => period == ReviewPeriod.year && !rolling ? from.year : null;

  Iterable<int> get years => [for (var y = from.year; y <= last.year; y++) y];

  bool contains(DateTime at) => !at.isBefore(from) && at.isBefore(to);

  /// A bar for each month of a year, and for each day of anything shorter.
  List<DateTime> get bars => period == ReviewPeriod.year
      ? [for (var i = 0; i < 12; i++) DateTime(from.year, from.month + i)]
      : [for (var d = from; d.isBefore(to); d = DateTime(d.year, d.month, d.day + 1)) d];

  int barOf(DateTime at) => period == ReviewPeriod.year
      ? (at.year - from.year) * 12 + at.month - from.month
      : DateTime.utc(at.year, at.month, at.day)
          .difference(DateTime.utc(from.year, from.month, from.day))
          .inDays;

  @override
  bool operator ==(Object other) =>
      other is ReviewSpan &&
      other.period == period &&
      other.from == from &&
      other.to == to &&
      other.rolling == rolling;

  @override
  int get hashCode => Object.hash(period, from, to, rolling);
}

/// What can be picked for [period], nearest first. [weekStart] is the first day
/// of a week, 0 being Sunday.
List<ReviewSpan> reviewSpansFor(ReviewPeriod period, DateTime now, int weekStart) {
  final past = ReviewSpan.past(period, now);
  switch (period) {
    case ReviewPeriod.week:
      final into = (now.weekday % 7 - weekStart + 7) % 7;
      return [
        past,
        for (var i = 0; i < 26; i++) ReviewSpan.week(DateTime(now.year, now.month, now.day - into - 7 * i)),
      ];
    case ReviewPeriod.month:
      return [
        past,
        for (var i = 0; i < 24; i++)
          ReviewSpan.month(DateTime(now.year, now.month - i).year, DateTime(now.year, now.month - i).month),
      ];
    case ReviewPeriod.year:
      return [
        for (var y = now.year; y >= now.year - 6; y--) ReviewSpan.year(y),
        // In December this is the year itself.
        if (now.month != 12) past,
      ];
  }
}

/// One sitting with a book.
class YearSession {
  final String bookId;
  final String? title;
  final bool listening;
  final DateTime start;
  final int seconds;

  /// A podcast episode. [bookId] is then the show.
  final bool podcast;

  const YearSession({
    required this.bookId,
    required this.title,
    required this.listening,
    required this.start,
    required this.seconds,
    this.podcast = false,
  });
}

/// One read of a book that ended in the days covered.
class YearRead {
  final String? bookId;
  final String title;
  final List<String> authors;
  final bool listening;
  final bool completed;

  /// Time spent on this read, whenever it happened.
  final int seconds;

  /// The server has no time for this read at all, which is not the same as
  /// a short one.
  final bool unmeasured;
  final double? rating;
  final DateTime? endedOn;

  const YearRead({
    required this.bookId,
    required this.title,
    required this.authors,
    required this.listening,
    required this.completed,
    required this.seconds,
    this.unmeasured = false,
    this.rating,
    this.endedOn,
  });

  /// The same read, counted as listening.
  YearRead heard() => YearRead(
        bookId: bookId,
        title: title,
        authors: authors,
        listening: true,
        completed: completed,
        seconds: seconds,
        unmeasured: unmeasured,
        rating: rating,
        endedOn: endedOn,
      );
}

/// Everything a review is worked out from, before any of the reader's own
/// choices are applied.
class YearReviewSource {
  final ReviewSpan span;
  final List<YearSession> sessions;
  final List<YearRead> reads;

  /// Authors of books that have no read ending in these days, by book id.
  final Map<String, List<String>> authors;

  /// The server's own count of books finished, for a server too old to list
  /// them. Null when [reads] is the real list.
  final int? finishedCount;

  /// False when the server could not say what was finished in these days.
  final bool finishedKnown;

  /// Weeks that could not be fetched, so the times run short.
  final int missingWeeks;

  const YearReviewSource({
    required this.span,
    required this.sessions,
    required this.reads,
    this.authors = const {},
    this.finishedCount,
    this.finishedKnown = true,
    this.missingWeeks = 0,
  });

  /// Whether any of it is reading, so there is something to split by.
  bool get hasReading => sessions.any((s) => !s.listening) || reads.any((r) => !r.listening);

  bool get hasPodcasts => sessions.any((s) => s.podcast);

  /// The same days with the finishes [bookIds] had in [year] taken out.
  YearReviewSource withoutFinished(Set<String> bookIds, int year) => YearReviewSource(
        span: span,
        sessions: sessions,
        reads: [
          for (final r in reads)
            if (!(r.completed && bookIds.contains(r.bookId) && (r.endedOn ?? span.from).year == year)) r,
        ],
        authors: authors,
        finishedCount: finishedCount,
        finishedKnown: finishedKnown,
        missingWeeks: missingWeeks,
      );
}

enum YearReviewCount { all, listening, reading }

class YearReviewFilter {
  final YearReviewCount count;

  /// Books with less time than this are left out. 0 keeps all.
  final int minBookSeconds;

  /// Whether podcast episodes count.
  final bool podcasts;

  const YearReviewFilter({
    this.count = YearReviewCount.all,
    this.minBookSeconds = 0,
    this.podcasts = false,
  });
}

class YearBook {
  final String id;
  final String title;
  final List<String> authors;
  final int seconds;
  final double? rating;

  const YearBook({
    required this.id,
    required this.title,
    required this.authors,
    required this.seconds,
    this.rating,
  });

  /// Tells books apart, also one that is gone from the server.
  String get key => id.isNotEmpty ? id : 'title:$title';
}

/// How the books on a review are put in order.
enum YearBookOrder { time, rating, mine }

/// [books] in the chosen [order]. A book that has no rating, or that isn't in
/// [mine] yet, comes after the ones that are, by time.
List<YearBook> arrangeYearBooks(List<YearBook> books, YearBookOrder order, List<String> mine) {
  switch (order) {
    case YearBookOrder.time:
      return books;
    case YearBookOrder.rating:
      final at = {for (var i = 0; i < books.length; i++) books[i].key: i};
      return [...books]..sort((a, b) {
          final byRating = (b.rating ?? 0).compareTo(a.rating ?? 0);
          return byRating != 0 ? byRating : at[a.key]!.compareTo(at[b.key]!);
        });
    case YearBookOrder.mine:
      final left = {for (final b in books) b.key: b};
      return [
        for (final key in mine)
          if (left.remove(key) case final book?) book,
        ...left.values,
      ];
  }
}

class YearAuthor {
  final String name;
  final int seconds;
  final int books;

  const YearAuthor(this.name, this.seconds, this.books);
}

class YearReview {
  final ReviewSpan span;
  final int listeningSeconds;
  final int readingSeconds;
  final int sessions;
  final int activeDays;
  final int longestStreak;
  final DateTime? busiestDay;
  final int busiestDaySeconds;

  /// Seconds for each of the span's bars.
  final List<int> bars;

  /// The listening in each of [bars].
  final List<int> listeningBars;

  /// Books finished, oldest first.
  final List<YearBook> finished;

  /// Used when the server could not list the finished books.
  final int? finishedCount;
  final bool finishedKnown;

  /// Books by time spent, most first.
  final List<YearBook> topBooks;

  /// Every book opened by time spent, then any finished with no time in these
  /// days.
  final List<YearBook> books;
  final List<YearAuthor> topAuthors;

  /// Books with time in these days. A podcast is not a book.
  final int booksOpened;

  const YearReview({
    required this.span,
    required this.listeningSeconds,
    required this.readingSeconds,
    required this.sessions,
    required this.activeDays,
    required this.longestStreak,
    required this.busiestDay,
    required this.busiestDaySeconds,
    required this.bars,
    required this.listeningBars,
    required this.finished,
    required this.finishedCount,
    required this.finishedKnown,
    required this.topBooks,
    this.books = const [],
    required this.topAuthors,
    required this.booksOpened,
  });

  int get totalSeconds => listeningSeconds + readingSeconds;
  int get booksFinished => finishedCount ?? finished.length;
  bool get isEmpty => totalSeconds <= 0 && booksFinished == 0;

  /// Whether books finished is worth showing. Few weeks have one, so a short
  /// stretch without any goes by the books opened instead.
  bool get showsFinished => finishedKnown && (span.period == ReviewPeriod.year || booksFinished > 0);

  /// The bar with the most time. Null when there is no time at all.
  int? get topBar {
    int? top;
    for (var i = 0; i < bars.length; i++) {
      if (bars[i] > 0 && (top == null || bars[i] > bars[top])) top = i;
    }
    return top;
  }
}

YearReview buildYearReview(YearReviewSource source, YearReviewFilter filter) {
  bool counts(bool listening) => switch (filter.count) {
        YearReviewCount.all => true,
        YearReviewCount.listening => listening,
        YearReviewCount.reading => !listening,
      };

  final span = source.span;
  final inSpan = [
    for (final s in source.sessions)
      if (span.contains(s.start) &&
          s.seconds > 0 &&
          counts(s.listening) &&
          (filter.podcasts || !s.podcast))
        s,
  ];
  final bookSeconds = <String, int>{};
  final bookTitle = <String, String>{};
  for (final s in inSpan) {
    bookSeconds[s.bookId] = (bookSeconds[s.bookId] ?? 0) + s.seconds;
    final title = s.title;
    if (title != null && title.isNotEmpty) bookTitle[s.bookId] = title;
  }

  final authorsOf = <String, List<String>>{...source.authors};
  final ratingOf = <String, double>{};
  for (final r in source.reads) {
    final id = r.bookId;
    if (id == null) continue;
    if (r.authors.isNotEmpty) authorsOf[id] = r.authors;
    if (r.rating != null) ratingOf[id] = r.rating!;
    if (r.title.isNotEmpty) bookTitle.putIfAbsent(id, () => r.title);
  }

  // A book finished early on can have most of its time from before, so a finished book is measured by the whole read when that is
  // the bigger number.
  final kept = <String>{};
  final finished = <YearBook>[];
  final finishedIds = <String>{};
  final reads = [...source.reads.where((r) => r.completed && counts(r.listening))]..sort((a, b) {
      final x = a.endedOn, y = b.endedOn;
      if (x == null || y == null) return x == null ? (y == null ? 0 : 1) : -1;
      return x.compareTo(y);
    });
  for (final r in reads) {
    final id = r.bookId;
    final spanSeconds = id == null ? 0 : (bookSeconds[id] ?? 0);
    final seconds = r.seconds > spanSeconds ? r.seconds : spanSeconds;
    if (!r.unmeasured && seconds < filter.minBookSeconds) continue;
    if (id != null) {
      kept.add(id);
      if (!finishedIds.add(id)) continue;
    }
    finished.add(YearBook(
      id: id ?? '',
      title: r.title,
      authors: r.authors,
      seconds: seconds,
      rating: r.rating,
    ));
  }
  bookSeconds.forEach((id, seconds) {
    if (seconds >= filter.minBookSeconds) kept.add(id);
  });

  var listening = 0, reading = 0, count = 0;
  final bars = List<int>.filled(span.bars.length, 0);
  final listeningBars = List<int>.filled(bars.length, 0);
  final days = <DateTime, int>{};
  for (final s in inSpan) {
    if (!kept.contains(s.bookId)) continue;
    if (s.listening) {
      listening += s.seconds;
    } else {
      reading += s.seconds;
    }
    count++;
    final bar = span.barOf(s.start);
    bars[bar] += s.seconds;
    if (s.listening) listeningBars[bar] += s.seconds;
    final day = DateTime(s.start.year, s.start.month, s.start.day);
    days[day] = (days[day] ?? 0) + s.seconds;
  }

  DateTime? busiest;
  var busiestSeconds = 0;
  days.forEach((day, seconds) {
    if (seconds > busiestSeconds) {
      busiest = day;
      busiestSeconds = seconds;
    }
  });
  var streak = 0, run = 0;
  DateTime? previous;
  for (final day in days.keys.toList()..sort()) {
    // Noon to noon, so a clock change in between can't break a run.
    final gap = previous == null
        ? null
        : DateTime(day.year, day.month, day.day, 12)
            .difference(DateTime(previous.year, previous.month, previous.day, 12))
            .inHours;
    run = gap != null && gap > 12 && gap < 36 ? run + 1 : 1;
    if (run > streak) streak = run;
    previous = day;
  }

  final opened = [
    for (final e in bookSeconds.entries)
      if (kept.contains(e.key)) e,
  ]..sort((a, b) => b.value.compareTo(a.value));
  final shows = {
    for (final s in inSpan)
      if (s.podcast) s.bookId,
  };
  final books = [
    for (final e in opened)
      YearBook(
        id: e.key,
        title: bookTitle[e.key] ?? '',
        authors: authorsOf[e.key] ?? const [],
        seconds: e.value,
        rating: ratingOf[e.key],
      ),
  ];
  final timed = {for (final b in books) b.key};
  final untimed = [
    for (final b in finished)
      if (timed.add(b.key)) YearBook(id: b.id, title: b.title, authors: b.authors, seconds: 0, rating: b.rating),
  ];

  final authorSeconds = <String, int>{};
  final authorBooks = <String, Set<String>>{};
  for (final e in opened) {
    for (final name in authorsOf[e.key] ?? const <String>[]) {
      if (name.trim().isEmpty) continue;
      authorSeconds[name] = (authorSeconds[name] ?? 0) + e.value;
      (authorBooks[name] ??= {}).add(e.key);
    }
  }
  final topAuthors = [
    for (final e in authorSeconds.entries) YearAuthor(e.key, e.value, authorBooks[e.key]!.length),
  ]..sort((a, b) => b.seconds.compareTo(a.seconds));

  return YearReview(
    span: span,
    listeningSeconds: listening,
    readingSeconds: reading,
    sessions: count,
    activeDays: days.length,
    longestStreak: streak,
    busiestDay: busiest,
    busiestDaySeconds: busiestSeconds,
    bars: bars,
    listeningBars: listeningBars,
    finished: finished,
    finishedCount: source.finishedCount,
    finishedKnown: source.finishedKnown,
    topBooks: books.take(10).toList(),
    books: [...books, ...untimed],
    topAuthors: topAuthors.take(5).toList(),
    booksOpened: opened.where((e) => !shows.contains(e.key)).length,
  );
}

/// A review from what an Audiobookshelf server keeps: listening
/// sessions as `/api/me/listening-sessions` gives them, and the account's
/// media progress for what was finished. [items] names finished books that
/// no session does. With no [progress], [finishedCount] stands in for the
/// list of finished books.
YearReviewSource audiobookshelfYearSource({
  required ReviewSpan span,
  required List<Map<String, dynamic>> sessions,
  required List<Map<String, dynamic>>? progress,
  Map<String, ({String title, List<String> authors})> items = const {},
  int? finishedCount,
  bool complete = true,
}) {
  String? text(Object? v) => v is String && v.trim().isNotEmpty ? v.trim() : null;

  // An old session carries only the book's own id. Progress turns that back
  // into the library item's id, which is what covers are asked for by.
  final itemOf = <String, String>{};
  for (final p in progress ?? const <Map<String, dynamic>>[]) {
    final media = text(p['mediaItemId']), item = text(p['libraryItemId']);
    if (media != null && item != null && text(p['episodeId']) == null) itemOf[media] = item;
  }

  final titles = <String, String>{};
  final authors = <String, List<String>>{};
  final out = <YearSession>[];
  for (final s in sessions) {
    final podcast = s['mediaType'] == 'podcast';
    final media = text(s['bookId']);
    final id = text(s['libraryItemId']) ?? (media == null ? null : itemOf[media] ?? media) ?? text(s['episodeId']);
    // The session's own day is the one the server's stats go by.
    final started = s['startedAt'];
    final start = DateTime.tryParse(text(s['date']) ?? '') ??
        (started is num ? DateTime.fromMillisecondsSinceEpoch(started.toInt()) : null);
    if (id == null || start == null) continue;
    final time = s['timeListening'];
    final seconds = time is num ? time.round() : (double.tryParse('$time') ?? 0).round();

    final meta = s['mediaMetadata'];
    final metaTitle = meta is Map ? text(meta['title']) : null;
    final title = podcast ? metaTitle ?? text(s['displayTitle']) : text(s['displayTitle']) ?? metaTitle;
    if (title != null) titles[id] = title;
    final names = <String>[
      if (meta is Map && meta['authors'] is List)
        for (final a in meta['authors'] as List)
          if (a is Map && text(a['name']) != null) text(a['name'])! else if (text(a) != null) text(a)!,
    ];
    final single = (meta is Map ? text(meta['author']) : null) ?? text(s['displayAuthor']);
    if (names.isNotEmpty) {
      authors[id] = names;
    } else if (single != null) {
      authors.putIfAbsent(id, () => [single]);
    }
    out.add(YearSession(
      bookId: id,
      title: title,
      listening: true,
      start: start,
      seconds: seconds,
      podcast: podcast,
    ));
  }

  final reads = <YearRead>[];
  for (final p in progress ?? const <Map<String, dynamic>>[]) {
    if (p['isFinished'] != true || text(p['episodeId']) != null) continue;
    final at = p['finishedAt'];
    if (at is! num) continue;
    final ended = DateTime.fromMillisecondsSinceEpoch(at.toInt());
    if (!span.contains(ended)) continue;
    final id = text(p['libraryItemId']) ?? text(p['mediaItemId']);
    if (id == null) continue;
    // The book's own length stands in for the time the read took, which the
    // server does not keep. A book with no audio has no length to go by.
    final length = p['duration'];
    final seconds = length is num ? length.round() : 0;
    reads.add(YearRead(
      bookId: id,
      title: titles[id] ?? items[id]?.title ?? '',
      authors: authors[id] ?? items[id]?.authors ?? const [],
      listening: true,
      completed: true,
      seconds: seconds,
      unmeasured: seconds <= 0,
      endedOn: ended,
    ));
  }

  return YearReviewSource(
    span: span,
    sessions: out,
    reads: reads,
    authors: authors,
    finishedCount: progress == null ? finishedCount : null,
    finishedKnown: progress != null || finishedCount != null,
    missingWeeks: complete ? 0 : 1,
  );
}
