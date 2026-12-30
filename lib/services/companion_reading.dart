import 'package:flutter/foundation.dart';

import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import 'companion_service.dart';

/// A book someone is part way through, as they chose to share it.
class SharedBook {
  final String id;
  final String title;
  final String author;
  final double progress;
  final bool finished;
  final DateTime at;

  /// Seconds into the audio, when there is audio and they have started it.
  final double? position;

  /// The chapter that falls in, by name. Empty when not known.
  final String chapter;

  const SharedBook({
    required this.id,
    required this.title,
    required this.author,
    required this.progress,
    required this.finished,
    required this.at,
    this.position,
    this.chapter = '',
  });

  SharedBook inChapter(String chapter) => SharedBook(
      id: id, title: title, author: author, progress: progress, finished: finished, at: at,
      position: position, chapter: chapter);

  SharedBook atPosition(double seconds) => SharedBook(
      id: id, title: title, author: author, progress: progress, finished: finished, at: at,
      position: seconds, chapter: chapter);

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'author': author,
        'progress': progress,
        'finished': finished,
        'at': at.millisecondsSinceEpoch,
        if (position != null) 'position': position,
        if (chapter.isNotEmpty) 'chapter': chapter,
      };
}

/// One person who shares, and what they are reading.
class ReadingPerson {
  final String id;
  final String name;
  final bool me;

  /// Kept at the top of your own list. Nobody else is told.
  final bool pinned;
  final List<SharedBook> items;

  const ReadingPerson({
    required this.id,
    required this.name,
    required this.me,
    required this.pinned,
    required this.items,
  });
}

/// One person's place in one book.
class BookReader {
  final String name;
  final bool me;
  final double progress;
  final bool finished;
  final double? position;
  final String chapter;

  const BookReader({
    required this.name,
    required this.me,
    required this.progress,
    required this.finished,
    this.position,
    this.chapter = '',
  });
}

/// What the people on a server are reading, for those who chose to share it,
/// kept by the Absorb companion. Nobody is in it until they turn it on for
/// themselves, and turning it off takes everything of theirs out.
/// What the companion has of this person's reading. With [fromServer] the
/// companion reads it from the server itself and the app has nothing to send.
typedef MyReading = ({bool sharing, List<SharedBook> items, bool fromServer});

class CompanionReading {
  CompanionReading._();

  static const _every = Duration(minutes: 5);
  static const _most = 10;
  // Opened once and put down, or not touched in a month, is not "reading".
  static const _started = 0.01;
  static const _recent = Duration(days: 30);

  static DateTime? _lastSync;
  static String? _lastSyncFor;
  static bool _busy = false;

  static Future<CompanionSession?> session(AuthProvider auth) async {
    final s = await CompanionService.instance.session(auth);
    return s != null && s.info.hasReading ? s : null;
  }

  static SharedBook? _book(Object? b) {
    if (b is! Map || b['id'] is! String) return null;
    return SharedBook(
      id: b['id'] as String,
      title: '${b['title'] ?? ''}',
      author: '${b['author'] ?? ''}',
      progress: (b['progress'] as num?)?.toDouble() ?? 0,
      finished: b['finished'] == true,
      at: DateTime.fromMillisecondsSinceEpoch((b['at'] as num?)?.toInt() ?? 0),
      position: (b['position'] as num?)?.toDouble(),
      chapter: '${b['chapter'] ?? ''}',
    );
  }

  static List<SharedBook> _books(List list) => list.map(_book).whereType<SharedBook>().toList();

  static MyReading? _mine(Map<String, dynamic>? j) {
    if (j == null || j['sharing'] is! bool || j['items'] is! List) return null;
    return (
      sharing: j['sharing'] as bool,
      items: _books(j['items'] as List),
      fromServer: j['fromServer'] == true,
    );
  }

  /// Whether this person shares, and what the companion has of theirs.
  static Future<MyReading?> mine(CompanionSession s) async =>
      _mine(await CompanionService.instance.request(s, 'GET', 'reading/mine'));

  /// Starts or stops sharing. With [items] the books shared are replaced.
  static Future<MyReading?> setSharing(
    CompanionSession s,
    bool sharing, {
    List<SharedBook>? items,
  }) async =>
      _mine(await CompanionService.instance.request(s, 'PUT', 'reading/mine', body: {
        'sharing': sharing,
        if (sharing && items != null) 'items': [for (final b in items) b.toJson()],
      }));

  /// Everyone who shares: the people you pinned, then most recently active.
  static Future<({bool sharing, List<ReadingPerson> people})?> everyone(CompanionSession s) async =>
      _everyone(await CompanionService.instance.request(s, 'GET', 'reading'));

  /// Puts someone at the top of your own list, or lets them go back down.
  static Future<({bool sharing, List<ReadingPerson> people})?> pin(
          CompanionSession s, String personId, bool pinned) async =>
      _everyone(await CompanionService.instance
          .request(s, 'PUT', 'reading', body: {'id': personId, 'pinned': pinned}));

  static ({bool sharing, List<ReadingPerson> people})? _everyone(Map<String, dynamic>? j) {
    if (j == null || j['people'] is! List) return null;
    return (
      sharing: j['sharing'] == true,
      people: [
        for (final p in j['people'] as List)
          if (p is Map && p['items'] is List)
            ReadingPerson(
              id: '${p['id'] ?? ''}',
              name: '${p['name'] ?? ''}',
              me: p['me'] == true,
              pinned: p['pinned'] == true,
              items: _books(p['items'] as List),
            ),
      ],
    );
  }

  /// The people who share and are on [itemId].
  static Future<List<BookReader>?> onBook(CompanionSession s, String itemId) async {
    final j = await CompanionService.instance.request(s, 'GET', 'reading/item', query: {'id': itemId});
    if (j == null || j['people'] is! List) return null;
    return [
      for (final p in j['people'] as List)
        if (p is Map)
          BookReader(
            name: '${p['name'] ?? ''}',
            me: p['me'] == true,
            progress: (p['progress'] as num?)?.toDouble() ?? 0,
            finished: p['finished'] == true,
            position: (p['position'] as num?)?.toDouble(),
            chapter: '${p['chapter'] ?? ''}',
          ),
    ];
  }

  /// The books to share now: the ones on the Continue shelves, plus books
  /// shared before that have since been finished or sit in another library.
  /// Null when the app has nothing to go on yet, which must never be taken
  /// for "reading nothing".
  @visibleForTesting
  static List<SharedBook>? snapshot(LibraryProvider lib, List<SharedBook> before) {
    if (lib.isOffline) return null;
    final sections = lib.personalizedSections;
    if (sections.isEmpty) return null;
    final now = DateTime.now();
    DateTime when(String id) {
      final ms = (lib.getProgressData(id)?['lastUpdate'] as num?)?.toInt() ?? 0;
      return ms > 0 && ms <= now.millisecondsSinceEpoch ? DateTime.fromMillisecondsSinceEpoch(ms) : now;
    }

    double place(String id) {
      final audio = lib.getProgress(id);
      final ebook = lib.getEbookProgress(id);
      return (audio > ebook ? audio : ebook).clamp(0.0, 1.0);
    }

    double? spot(String id) {
      final seconds = (lib.getProgressData(id)?['currentTime'] as num?)?.toDouble() ?? 0;
      return seconds > 0 ? seconds : null;
    }

    final books = <String, SharedBook>{};
    for (final section in sections) {
      if (section is! Map) continue;
      if (section['id'] != 'continue-listening' && section['id'] != 'continue-reading') continue;
      for (final e in (section['entities'] as List? ?? const [])) {
        if (e is! Map || e['id'] is! String) continue;
        if (e['mediaType'] == 'podcast' || e['recentEpisode'] != null) continue;
        final id = e['id'] as String;
        final progress = place(id);
        if (progress < _started || books.containsKey(id)) continue;
        if (now.difference(when(id)) > _recent) continue;
        final meta = (e['media'] as Map?)?['metadata'] as Map?;
        books[id] = SharedBook(
          id: id,
          title: '${meta?['title'] ?? ''}',
          author: '${meta?['authorName'] ?? ''}',
          progress: progress,
          finished: false,
          at: when(id),
          position: spot(id),
        );
      }
    }
    for (final b in before) {
      if (books.containsKey(b.id)) continue;
      final data = lib.getProgressData(b.id);
      if (data?['isFinished'] == true) {
        books[b.id] = SharedBook(
            id: b.id, title: b.title, author: b.author, progress: 1, finished: true, at: b.finished ? b.at : now);
      } else if (place(b.id) >= _started && now.difference(when(b.id)) <= _recent) {
        books[b.id] = SharedBook(
            id: b.id, title: b.title, author: b.author, progress: place(b.id), finished: false,
            at: when(b.id), position: spot(b.id));
      }
    }
    final list = books.values.toList()..sort((a, b) => b.at.compareTo(a.at));
    return list.length > _most ? list.sublist(0, _most) : list;
  }

  // Each book's chapters, asked for once in a run of the app: they do not
  // change, and a full book is a heavy thing to ask the server for.
  static final _chapters = <String, List<({double start, double end, String title})>>{};

  // BookOrbit's shelves say how far along a book is but not the place in
  // it, so the place is asked for book by book, and again only once the
  // book has moved.
  static final _spots = <String, ({double progress, double? seconds})>{};

  static Future<SharedBook> _withSpot(AuthProvider auth, SharedBook b) async {
    final api = auth.apiService;
    if (b.position != null || b.finished || api == null || !api.isBookOrbit) return b;
    final known = _spots[b.id];
    double? seconds;
    if (known != null && (known.progress - b.progress).abs() < 0.005) {
      seconds = known.seconds;
    } else {
      final row = await api.getItemProgress(b.id);
      if (row == null) return b;
      final at = (row['currentTime'] as num?)?.toDouble() ?? 0;
      seconds = at > 0 ? at : null;
      if (_spots.length > 200) _spots.clear();
      _spots[b.id] = (progress: b.progress, seconds: seconds);
    }
    return seconds == null ? b : b.atPosition(seconds);
  }

  static Future<SharedBook> _withChapter(AuthProvider auth, SharedBook b) async {
    final at = b.position;
    if (at == null || b.finished) return b;
    var chapters = _chapters[b.id];
    if (chapters == null) {
      final item = await auth.apiService?.getLibraryItem(b.id);
      if (item == null) return b;
      chapters = [
        for (final c in ((item['media'] as Map?)?['chapters'] as List? ?? const []))
          if (c is Map)
            (
              start: (c['start'] as num?)?.toDouble() ?? 0,
              end: (c['end'] as num?)?.toDouble() ?? 0,
              title: '${c['title'] ?? ''}',
            ),
      ];
      if (_chapters.length > 200) _chapters.clear();
      _chapters[b.id] = chapters;
    }
    for (final c in chapters) {
      if (at >= c.start && at < c.end) return b.inChapter(c.title);
    }
    return b;
  }

  static bool _same(List<SharedBook> a, List<SharedBook> b) {
    if (a.length != b.length) return false;
    final was = {for (final x in a) x.id: x};
    for (final x in b) {
      final y = was[x.id];
      if (y == null || y.finished != x.finished || (y.progress - x.progress).abs() >= 0.005) return false;
      if (y.chapter != x.chapter || ((y.position ?? 0) - (x.position ?? 0)).abs() >= 60) return false;
    }
    return true;
  }

  /// Sends this person's books to the companion if they share and anything
  /// moved. Paced, so it can be called often.
  static Future<void> sync(AuthProvider auth, LibraryProvider lib, {bool force = false}) async {
    if (_busy || auth.isSignedOut) return;
    final account = '${auth.serverUrl}|${auth.username}';
    final now = DateTime.now();
    if (!force && _lastSyncFor == account && _lastSync != null && now.difference(_lastSync!) < _every) return;
    _busy = true;
    try {
      _lastSync = now;
      _lastSyncFor = account;
      final s = await session(auth);
      if (s == null) return;
      final kept = await mine(s);
      if (kept == null || !kept.sharing || kept.fromServer) return;
      final books = snapshot(lib, kept.items);
      if (books == null) {
        // The shelves were not loaded yet: look again on the next round.
        _lastSync = null;
        return;
      }
      final named = [for (final b in books) await _withChapter(auth, await _withSpot(auth, b))];
      if (_same(kept.items, named)) return;
      await setSharing(s, true, items: named);
    } finally {
      _busy = false;
    }
  }
}
