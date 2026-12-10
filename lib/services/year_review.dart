/// One sitting with a book.
class YearSession {
  final String bookId;
  final String? title;
  final bool listening;
  final DateTime start;
  final int seconds;

  const YearSession({
    required this.bookId,
    required this.title,
    required this.listening,
    required this.start,
    required this.seconds,
  });
}

/// One read of a book that ended in the year.
class YearRead {
  final String? bookId;
  final String title;
  final List<String> authors;
  final bool listening;
  final bool completed;

  /// Time spent on this read, whenever it happened.
  final int seconds;
  final double? rating;
  final DateTime? endedOn;

  const YearRead({
    required this.bookId,
    required this.title,
    required this.authors,
    required this.listening,
    required this.completed,
    required this.seconds,
    this.rating,
    this.endedOn,
  });
}

/// Everything a year in review is worked out from, before any of the
/// reader's own choices are applied.
class YearReviewSource {
  final int year;
  final List<YearSession> sessions;
  final List<YearRead> reads;

  /// Authors of books that have no read ending in the year, by book id.
  final Map<String, List<String>> authors;

  /// The server's own count of books finished, for a server too old to list
  /// them. Null when [reads] is the real list.
  final int? finishedCount;

  /// Weeks of the year that could not be fetched, so the times run short.
  final int missingWeeks;

  const YearReviewSource({
    required this.year,
    required this.sessions,
    required this.reads,
    this.authors = const {},
    this.finishedCount,
    this.missingWeeks = 0,
  });
}

enum YearReviewCount { all, listening, reading }

class YearReviewFilter {
  final YearReviewCount count;

  /// Books with less time than this in the year are left out. 0 keeps all.
  final int minBookSeconds;

  const YearReviewFilter({this.count = YearReviewCount.all, this.minBookSeconds = 0});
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
}

class YearAuthor {
  final String name;
  final int seconds;
  final int books;

  const YearAuthor(this.name, this.seconds, this.books);
}

class YearReview {
  final int year;
  final int listeningSeconds;
  final int readingSeconds;
  final int sessions;
  final int activeDays;
  final int longestStreak;
  final DateTime? busiestDay;
  final int busiestDaySeconds;

  /// Seconds for each month, January first.
  final List<int> months;

  /// Books finished, oldest first.
  final List<YearBook> finished;

  /// Used when the server could not list the finished books.
  final int? finishedCount;

  /// Books by time spent, most first.
  final List<YearBook> topBooks;
  final List<YearAuthor> topAuthors;
  final int booksOpened;

  const YearReview({
    required this.year,
    required this.listeningSeconds,
    required this.readingSeconds,
    required this.sessions,
    required this.activeDays,
    required this.longestStreak,
    required this.busiestDay,
    required this.busiestDaySeconds,
    required this.months,
    required this.finished,
    required this.finishedCount,
    required this.topBooks,
    required this.topAuthors,
    required this.booksOpened,
  });

  int get totalSeconds => listeningSeconds + readingSeconds;
  int get booksFinished => finishedCount ?? finished.length;
  bool get isEmpty => totalSeconds <= 0 && booksFinished == 0;

  /// 0 is January. Null for a year with no time in it.
  int? get topMonth {
    int? top;
    for (var i = 0; i < months.length; i++) {
      if (months[i] > 0 && (top == null || months[i] > months[top])) top = i;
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

  final inYear = [
    for (final s in source.sessions)
      if (s.start.year == source.year && s.seconds > 0 && counts(s.listening)) s,
  ];
  final bookSeconds = <String, int>{};
  final bookTitle = <String, String>{};
  for (final s in inYear) {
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

  // A book finished early in the year can have most of its time in the year
  // before, so a finished book is measured by the whole read when that is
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
    final inYearSeconds = id == null ? 0 : (bookSeconds[id] ?? 0);
    final seconds = r.seconds > inYearSeconds ? r.seconds : inYearSeconds;
    if (seconds < filter.minBookSeconds) continue;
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
  final months = List<int>.filled(12, 0);
  final days = <DateTime, int>{};
  for (final s in inYear) {
    if (!kept.contains(s.bookId)) continue;
    if (s.listening) {
      listening += s.seconds;
    } else {
      reading += s.seconds;
    }
    count++;
    months[s.start.month - 1] += s.seconds;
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
  final topBooks = [
    for (final e in opened.take(10))
      YearBook(
        id: e.key,
        title: bookTitle[e.key] ?? '',
        authors: authorsOf[e.key] ?? const [],
        seconds: e.value,
        rating: ratingOf[e.key],
      ),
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
    year: source.year,
    listeningSeconds: listening,
    readingSeconds: reading,
    sessions: count,
    activeDays: days.length,
    longestStreak: streak,
    busiestDay: busiest,
    busiestDaySeconds: busiestSeconds,
    months: months,
    finished: finished,
    finishedCount: source.finishedCount,
    topBooks: topBooks,
    topAuthors: topAuthors.take(5).toList(),
    booksOpened: opened.length,
  );
}
