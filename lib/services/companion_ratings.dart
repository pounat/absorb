import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../providers/auth_provider.dart';
import 'api_service.dart';
import 'companion_service.dart';
import 'scoped_prefs.dart';
import 'user_account_service.dart';

/// One person's rating of a book.
class PersonRating {
  final String name;
  final double value;
  final DateTime at;
  final bool mine;

  /// What they wrote about it, empty when they only gave stars.
  final String text;

  /// Whose it is, told to admins only, to take a review down.
  final String? who;

  const PersonRating({
    required this.name,
    required this.value,
    required this.at,
    required this.mine,
    this.text = '',
    this.who,
  });
}

/// What the people on this server gave one book.
class BookRatings {
  final String id;

  /// False when the server's admins chose to keep names off ratings; then
  /// [ratings] is empty and only the average and your own are known.
  final bool names;
  final double? average;
  final int count;
  final double? mine;

  /// Your own review, empty when you have not written one.
  final String mineText;

  /// True for an admin of the server, who can take reviews down.
  final bool admin;
  final List<PersonRating> ratings;

  const BookRatings({
    required this.id,
    required this.names,
    required this.average,
    required this.count,
    required this.mine,
    required this.ratings,
    this.mineText = '',
    this.admin = false,
  });

  static BookRatings? from(Map<String, dynamic>? j) {
    if (j == null || j['id'] is! String) return null;
    return BookRatings(
      id: j['id'] as String,
      names: j['names'] == true,
      average: (j['average'] as num?)?.toDouble(),
      count: (j['count'] as num?)?.toInt() ?? 0,
      mine: (j['mine'] as num?)?.toDouble(),
      mineText: '${j['mineText'] ?? ''}',
      admin: j['admin'] == true,
      ratings: [
        for (final r in (j['ratings'] as List? ?? const []))
          if (r is Map && r['value'] is num)
            PersonRating(
              name: '${r['name'] ?? ''}',
              value: (r['value'] as num).toDouble(),
              at: DateTime.fromMillisecondsSinceEpoch((r['at'] as num?)?.toInt() ?? 0),
              mine: r['mine'] == true,
              text: '${r['text'] ?? ''}',
              who: r['who'] as String?,
            ),
      ],
    );
  }

  /// Your own stars alone, on a server whose companion has no ratings.
  factory BookRatings.own(String id, double? stars) =>
      BookRatings(id: id, names: false, average: null, count: 0, mine: stars, ratings: const []);

  /// The same, with your own stars as the server keeps them.
  BookRatings withMine(double? stars) => BookRatings(
        id: id,
        names: names,
        average: average,
        count: count,
        mine: stars,
        mineText: stars == null ? '' : mineText,
        admin: admin,
        ratings: [
          for (final r in ratings)
            if (!r.mine)
              r
            else if (stars != null)
              PersonRating(name: r.name, value: stars, at: r.at, mine: true, text: r.text, who: r.who),
        ],
      );
}

/// One line of the list of everything rated on this server.
class RatedBook {
  final String id;
  final String title;
  final String author;
  final double average;
  final int count;
  final double? mine;
  final DateTime? mineAt;
  final DateTime latestAt;

  const RatedBook({
    required this.id,
    required this.title,
    required this.author,
    required this.average,
    required this.count,
    required this.mine,
    required this.mineAt,
    required this.latestAt,
  });
}

/// Books whose own stars on the server and on the companion have been
/// brought in line at least once, for one account. Kept on the device, so a
/// rating found only on the companion can be told apart: never matched means
/// it was given here before the server kept stars, matched means it was taken
/// away on the server since.
class MatchedRatings {
  static const _prefKey = 'companion_ratings_matched';
  static const _cap = 3000;

  static final _loaded = <String, Future<Set<String>>>{};

  final String scope;

  MatchedRatings(this.scope);

  String get _key => ScopedPrefs.keyForScope(scope, _prefKey);

  Future<Set<String>> _ids() {
    final key = _key;
    return _loaded[key] ??= SharedPreferences.getInstance()
        .then((prefs) => <String>{...?prefs.getStringList(key)})
        .catchError((Object e) {
      _loaded.remove(key);
      throw e;
    });
  }

  Future<bool> has(String itemId) async => (await _ids()).contains(itemId);

  Future<void> add(String itemId) async {
    try {
      final ids = await _ids();
      if (!ids.add(itemId)) return;
      while (ids.length > _cap) {
        ids.remove(ids.first);
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_key, ids.toList());
    } catch (e) {
      debugPrint('[Ratings] saving matched books: $e');
    }
  }

  @visibleForTesting
  static void forgetLoaded() => _loaded.clear();
}

/// Where one book's ratings are read and written: the companion's shared
/// ratings, and on BookOrbit your own stars, which the server keeps itself.
abstract class RatingsLink {
  /// The companion offers shared ratings.
  bool get shared;

  /// The server keeps your own stars for this book, in half steps.
  bool get ownStars;

  /// Still signed in to the account the link was made for.
  bool get current;

  MatchedRatings get matched;

  Future<BookRatings?> forBook(String itemId);
  Future<BookRatings?> rate(String itemId, double value, {String title = '', String author = '', String? text});
  Future<BookRatings?> clear(String itemId);
  Future<BookRatings?> removeReview(String itemId, String who);
  Future<({double? stars, String title, String author})?> own(String itemId);
  Future<bool> setOwn(String itemId, double? stars);

  /// The link for [itemId] on the signed-in account, or null when there is
  /// nowhere to keep a rating.
  static Future<RatingsLink?> of(AuthProvider auth, String itemId) async {
    final scope = UserAccountService().activeScopeKey;
    final api = auth.apiService;
    final session = await CompanionRatings.session(auth);
    if (UserAccountService().activeScopeKey != scope) return null;
    final ownStars = api != null && auth.isBookOrbit && api.keepsPersonalRating(itemId);
    if (session == null && !ownStars) return null;
    return _LiveRatingsLink(session, ownStars ? api : null, scope);
  }
}

class _LiveRatingsLink implements RatingsLink {
  final CompanionSession? session;
  final ApiService? api;
  final String scope;
  @override
  final MatchedRatings matched;

  _LiveRatingsLink(this.session, this.api, this.scope) : matched = MatchedRatings(scope);

  @override
  bool get shared => session != null;
  @override
  bool get ownStars => api != null;
  @override
  bool get current => UserAccountService().activeScopeKey == scope;

  @override
  Future<BookRatings?> forBook(String itemId) async {
    final s = session;
    return s == null ? null : CompanionRatings.forBook(s, itemId);
  }

  @override
  Future<BookRatings?> rate(String itemId, double value, {String title = '', String author = '', String? text}) async {
    final s = session;
    return s == null ? null : CompanionRatings.rate(s, itemId, value, title: title, author: author, text: text);
  }

  @override
  Future<BookRatings?> clear(String itemId) async {
    final s = session;
    return s == null ? null : CompanionRatings.clear(s, itemId);
  }

  @override
  Future<BookRatings?> removeReview(String itemId, String who) async {
    final s = session;
    return s == null ? null : CompanionRatings.removeReview(s, itemId, who);
  }

  @override
  Future<({double? stars, String title, String author})?> own(String itemId) async =>
      await api?.personalRating(itemId);

  @override
  Future<bool> setOwn(String itemId, double? stars) async => await api?.setPersonalRating(itemId, stars) ?? false;
}

/// One book's ratings, loaded once and shared by everything on its page that
/// shows them: the pill by the cover, the block further down, and the list of
/// who gave what. On BookOrbit your own stars are the server's, and the
/// companion is handed a copy so they count toward the shared ratings.
class BookRatingsModel extends ChangeNotifier {
  final String itemId;

  BookRatingsModel(this.itemId);

  RatingsLink? _link;
  BookRatings? _ratings;
  bool _shared = false;
  String _title = '';
  String _author = '';
  bool _saving = false;
  bool _gone = false;
  Future<void> _matching = Future.value();

  /// Null until loaded, and for good on a server with no ratings.
  BookRatings? get ratings => _ratings;
  bool get saving => _saving;

  /// The companion's shared ratings are here, not only your own stars.
  bool get shared => _shared;

  /// The smallest change to your own stars.
  double get step => _link?.ownStars == true ? 0.5 : 0.25;

  /// True once at least one person has rated the book.
  bool get hasAny => (_ratings?.count ?? 0) > 0 && _ratings?.average != null;

  Future<void> load(AuthProvider auth) async {
    final link = await RatingsLink.of(auth, itemId);
    if (link == null || _gone) return;
    await loadWith(link);
  }

  @visibleForTesting
  Future<void> loadWith(RatingsLink link) async {
    final sharedLoad = link.shared ? link.forBook(itemId) : Future<BookRatings?>.value();
    final ownLoad = link.ownStars ? link.own(itemId) : Future<({double? stars, String title, String author})?>.value();
    final shared = await sharedLoad;
    final own = await ownLoad;
    if (_gone || !link.current) return;
    if (!link.ownStars) {
      if (shared == null) return;
      _ratings = shared;
      _shared = true;
    } else {
      // Without the server's own stars nothing is shown, so the companion's
      // copy is never taken for them.
      if (own == null) return;
      _title = own.title;
      _author = own.author;
      _ratings = shared?.withMine(own.stars) ?? BookRatings.own(itemId, own.stars);
      _shared = shared != null;
    }
    _link = link;
    notifyListeners();
    if (link.ownStars && shared != null && own != null) {
      _matching = _match(link, own.stars, shared.mine);
      await _matching;
    }
  }

  /// Brings the companion's copy of your stars in line with the server's.
  Future<void> _match(RatingsLink link, double? stars, double? theirs) async {
    try {
      if (stars == theirs) {
        if (stars != null) await link.matched.add(itemId);
        return;
      }
      BookRatings? now;
      var mine = stars;
      if (stars != null) {
        if (!link.current) return;
        now = await link.rate(itemId, stars, title: _title, author: _author);
        if (now == null) {
          debugPrint('[Ratings] companion did not take the stars for $itemId');
          return;
        }
      } else if (await link.matched.has(itemId)) {
        if (!link.current) return;
        now = await link.clear(itemId);
        if (now == null) {
          debugPrint('[Ratings] companion did not take back the stars for $itemId');
          return;
        }
      } else {
        final up = CompanionRatings.halfStep(theirs!);
        if (!link.current) return;
        if (!await link.setOwn(itemId, up)) {
          debugPrint('[Ratings] server did not take the stars for $itemId');
          return;
        }
        mine = up;
        if (up != theirs && link.current) now = await link.rate(itemId, up, title: _title, author: _author);
      }
      await link.matched.add(itemId);
      if (_gone || !link.current) return;
      _ratings = (now ?? _ratings)?.withMine(mine);
      notifyListeners();
    } catch (e) {
      debugPrint('[Ratings] matching stars for $itemId failed: $e');
    }
  }

  /// Gives the book [value] stars, or takes the rating back at 0. A [text]
  /// replaces the review, an empty one takes it away, and none at all leaves
  /// it as it was. False when it could not be saved.
  Future<bool> save(double value, {String title = '', String author = '', String? text}) async {
    final link = _link;
    if (link == null || _ratings == null || _saving) return false;
    if (!link.ownStars) {
      return _settle(link, value <= 0
          ? link.clear(itemId)
          : link.rate(itemId, value, title: title, author: author, text: text));
    }
    _saving = true;
    notifyListeners();
    await _matching;
    final stars = value <= 0 ? null : CompanionRatings.halfStep(value).clamp(0.5, 5.0);
    final ok = link.current && (stars == _ratings?.mine || await link.setOwn(itemId, stars));
    if (!ok || !link.current) {
      _saving = false;
      if (!_gone) notifyListeners();
      return false;
    }
    await link.matched.add(itemId);
    BookRatings? now;
    if (_shared) {
      now = stars == null
          ? await link.clear(itemId)
          : await link.rate(itemId, stars,
              title: title.isEmpty ? _title : title, author: author.isEmpty ? _author : author, text: text);
      // The server has it; the companion catches up the next time the book is opened.
      if (now == null) debugPrint('[Ratings] companion did not take the stars for $itemId');
    }
    _saving = false;
    if (link.current) _ratings = (now ?? _ratings)?.withMine(stars);
    if (!_gone) notifyListeners();
    return text == null || now != null;
  }

  /// An admin takes down what [who] wrote. Their stars stay.
  Future<bool> removeReview(String who) async {
    final link = _link;
    if (link == null || !_shared || _ratings == null || _saving) return false;
    return _settle(link, link.removeReview(itemId, who));
  }

  Future<bool> _settle(RatingsLink link, Future<BookRatings?> change) async {
    _saving = true;
    notifyListeners();
    final now = await change;
    _saving = false;
    if (now != null && link.current) _ratings = link.ownStars ? now.withMine(_ratings?.mine) : now;
    if (!_gone) notifyListeners();
    return now != null;
  }

  @override
  void dispose() {
    _gone = true;
    super.dispose();
  }
}

/// Star ratings shared by the people on one server, kept by the Absorb
/// companion. On BookOrbit your own stars live on the server, and the
/// companion keeps a copy of them (see [BookRatingsModel]).
class CompanionRatings {
  CompanionRatings._();

  /// Moves whenever a rating is given or taken back here, so an open list of
  /// ratings can catch up.
  static final ValueNotifier<int> changed = ValueNotifier(0);

  /// Stars come in quarters.
  static double step(double value) => (value * 4).round() / 4;

  /// BookOrbit keeps half stars; a quarter between rounds up.
  static double halfStep(double value) => (value * 2).round() / 2;

  /// The companion to ask, or null when this server has none or its admins
  /// have ratings off.
  static Future<CompanionSession?> session(AuthProvider auth) async {
    final s = await CompanionService.instance.session(auth);
    return s != null && s.info.hasRatings ? s : null;
  }

  static Future<BookRatings?> forBook(CompanionSession s, String itemId) async =>
      BookRatings.from(await CompanionService.instance.request(s, 'GET', 'ratings/item', query: {'id': itemId}));

  /// Gives [itemId] a rating, replacing any earlier one. [title] and [author]
  /// go along so the list of ratings has something to show for the book.
  static Future<BookRatings?> rate(
    CompanionSession s,
    String itemId,
    double value, {
    String title = '',
    String author = '',
    String? text,
  }) async {
    final now = BookRatings.from(await CompanionService.instance.request(
      s,
      'PUT',
      'ratings/item',
      query: {'id': itemId},
      body: {'value': step(value), 'title': title, 'author': author, if (text != null) 'text': text.trim()},
    ));
    if (now != null) changed.value++;
    return now;
  }

  static Future<BookRatings?> removeReview(CompanionSession s, String itemId, String who) async =>
      BookRatings.from(await CompanionService.instance
          .request(s, 'DELETE', 'admin/ratings/review', query: {'id': itemId, 'who': who}));

  static Future<BookRatings?> clear(CompanionSession s, String itemId) async {
    final now = BookRatings.from(
        await CompanionService.instance.request(s, 'DELETE', 'ratings/item', query: {'id': itemId}));
    if (now != null) changed.value++;
    return now;
  }

  /// Every rated book on the server. Null when the companion did not answer.
  static Future<({bool names, List<RatedBook> books})?> all(CompanionSession s) async {
    final j = await CompanionService.instance.request(s, 'GET', 'ratings');
    if (j == null || j['items'] is! List) return null;
    DateTime? when(Object? ms) =>
        ms is num && ms > 0 ? DateTime.fromMillisecondsSinceEpoch(ms.toInt()) : null;
    return (
      names: j['names'] == true,
      books: [
        for (final b in j['items'] as List)
          if (b is Map && b['id'] is String && b['average'] is num)
            RatedBook(
              id: b['id'] as String,
              title: '${b['title'] ?? ''}',
              author: '${b['author'] ?? ''}',
              average: (b['average'] as num).toDouble(),
              count: (b['count'] as num?)?.toInt() ?? 0,
              mine: (b['mine'] as num?)?.toDouble(),
              mineAt: when(b['mineAt']),
              latestAt: when(b['latestAt']) ?? DateTime.fromMillisecondsSinceEpoch(0),
            ),
      ],
    );
  }
}
