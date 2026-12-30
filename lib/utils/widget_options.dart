import 'dart:convert';

/// The home screen widgets that have their own options page.
enum WidgetKind {
  continueBook('continue', 'ContinueWidget'),
  stats('stats', 'StatsWidget');

  const WidgetKind(this.id, this.className);

  /// The name used in the configure link.
  final String id;

  /// The Android provider's class name, without its package.
  final String className;

  static WidgetKind? fromId(String? id) {
    for (final k in values) {
      if (k.id == id) return k;
    }
    return null;
  }

  /// The kind of a placed widget from its provider's class name, which can
  /// be short (`.ContinueWidget`) or full.
  static WidgetKind? fromClassName(String? name) {
    if (name == null || name.isEmpty) return null;
    final last = name.split('.').last;
    for (final k in values) {
      if (k.className == last) return k;
    }
    return null;
  }
}

/// Where a placed widget's options are saved.
String widgetOptionsKey(int appWidgetId) => 'widget_cfg_$appWidgetId';

/// The saved list of book keys the app keeps for the Continue widget.
const widgetPinnedKey = 'widget_continue_pinned';

Map<String, dynamic>? _object(String? raw) {
  if (raw == null || raw.trim().isEmpty) return null;
  try {
    final v = jsonDecode(raw);
    return v is Map ? v.cast<String, dynamic>() : null;
  } catch (_) {
    return null;
  }
}

bool _bool(Object? v, bool fallback) => v is bool ? v : fallback;

/// The corners the Continue widget's play button can sit in.
const playCornerTopLeft = 'topLeft';
const playCornerTopRight = 'topRight';
const playCornerBottomLeft = 'bottomLeft';
const playCornerBottomRight = 'bottomRight';
const playCorners = [playCornerTopLeft, playCornerTopRight, playCornerBottomLeft, playCornerBottomRight];

/// How the Continue widget lays its books out. Automatic picks by the
/// widget's size.
const continueLayoutAuto = 'auto';
const continueLayoutSingle = 'single';
const continueLayoutFeatured = 'featured';
const continueLayoutList = 'list';
const continueLayoutRow = 'row';
const continueLayouts = [
  continueLayoutAuto,
  continueLayoutSingle,
  continueLayoutFeatured,
  continueLayoutList,
  continueLayoutRow,
];

/// A Continue widget's options.
class ContinueWidgetOptions {
  /// `recent`, or the key of a picked book: the item id, then `|` and the
  /// episode id for an episode.
  final String book;
  final bool chapterLeft;

  /// One of [playCorners]; anything else counts as top right.
  final String playCorner;

  /// One of [continueLayouts]; anything else counts as automatic.
  final String layout;

  static const recent = 'recent';

  const ContinueWidgetOptions({
    this.book = recent,
    this.chapterLeft = false,
    this.playCorner = playCornerTopRight,
    this.layout = continueLayoutAuto,
  });

  bool get picked => book != recent;

  /// Whether this layout can show the big card with its play button.
  bool get showsPlayCorner =>
      layout == continueLayoutAuto || layout == continueLayoutSingle || layout == continueLayoutFeatured;

  factory ContinueWidgetOptions.parse(String? raw) {
    final o = _object(raw);
    if (o == null) return const ContinueWidgetOptions();
    final book = o['book'];
    final corner = o['playCorner'];
    final layout = o['layout'];
    return ContinueWidgetOptions(
      book: book is String && book.trim().isNotEmpty ? book.trim() : recent,
      chapterLeft: _bool(o['chapterLeft'], false),
      playCorner: corner is String && playCorners.contains(corner) ? corner : playCornerTopRight,
      layout: layout is String && continueLayouts.contains(layout) ? layout : continueLayoutAuto,
    );
  }

  ContinueWidgetOptions copyWith({String? book, bool? chapterLeft, String? playCorner, String? layout}) =>
      ContinueWidgetOptions(
        book: book ?? this.book,
        chapterLeft: chapterLeft ?? this.chapterLeft,
        playCorner: playCorner ?? this.playCorner,
        layout: layout ?? this.layout,
      );

  String encode() => jsonEncode({
        'book': book,
        'chapterLeft': chapterLeft,
        'playCorner': playCorner,
        'layout': layout,
      });
}

/// What the small Stats widget can show.
const statsSmallChoices = [
  'week',
  'today',
  'streak',
  'books',
  'goal_daily',
  'goal_weekly',
  'goal_monthly',
  'goal_year',
];

/// A Stats widget's options.
class StatsWidgetOptions {
  final String small;

  const StatsWidgetOptions({this.small = 'week'});

  factory StatsWidgetOptions.parse(String? raw) {
    final small = _object(raw)?['small'];
    return StatsWidgetOptions(small: small is String && statsSmallChoices.contains(small) ? small : 'week');
  }

  /// What the widget really shows: a goal that is off falls back to the
  /// week, as the widget does. [goalsOn] holds `daily`, `weekly`, `monthly`
  /// and `year` for the goals that are on.
  String shown(Set<String> goalsOn) {
    if (!small.startsWith('goal_')) return small;
    return goalsOn.contains(small.substring(5)) ? small : 'week';
  }

  String encode() => jsonEncode({'small': small});
}

/// One book the Continue widget can be set to, from the saved books list.
class WidgetBookChoice {
  final String id;
  final String? episodeId;
  final String title;
  final String author;
  final double progress;

  const WidgetBookChoice({
    required this.id,
    this.episodeId,
    required this.title,
    this.author = '',
    this.progress = 0,
  });

  String get key => episodeId == null ? id : '$id|$episodeId';
}

/// The books in the saved `widget_books` list, skipping broken entries and
/// repeats. Missing or malformed JSON gives none.
List<WidgetBookChoice> parseWidgetBookChoices(String? raw) {
  if (raw == null || raw.trim().isEmpty) return const [];
  Object? list;
  try {
    list = jsonDecode(raw);
  } catch (_) {
    return const [];
  }
  if (list is! List) return const [];
  final out = <WidgetBookChoice>[];
  final seen = <String>{};
  for (final e in list) {
    if (e is! Map) continue;
    final id = e['id'];
    final title = e['title'];
    if (id is! String || id.trim().isEmpty || title is! String || title.trim().isEmpty) continue;
    final ep = e['ep'];
    final author = e['author'];
    final progress = e['progress'];
    final choice = WidgetBookChoice(
      id: id.trim(),
      episodeId: ep is String && ep.trim().isNotEmpty ? ep.trim() : null,
      title: title.trim(),
      author: author is String ? author.trim() : '',
      progress: progress is num && progress.isFinite ? progress.toDouble().clamp(0.0, 1.0) : 0,
    );
    if (seen.add(choice.key)) out.add(choice);
  }
  return out;
}

/// The keys in the saved pinned list.
List<String> parsePinned(String? raw) {
  final out = <String>[];
  for (final k in (raw ?? '').split(',')) {
    final t = k.trim();
    if (t.isNotEmpty && !out.contains(t)) out.add(t);
  }
  return out;
}

/// The pinned list once a Continue widget's options change. With
/// [everyWidget], the options of every placed Continue widget including the
/// changed one, the list is exactly the books they picked. Without it (the
/// placed widgets could not be listed) [mine]'s book is added and nothing is
/// taken away, so no other widget loses its book.
String pinnedAfterChange({
  String? saved,
  required ContinueWidgetOptions mine,
  Iterable<ContinueWidgetOptions>? everyWidget,
}) {
  final keys = everyWidget == null ? parsePinned(saved) : <String>[];
  void add(ContinueWidgetOptions o) {
    // The saved list is split on commas.
    if (o.picked && !o.book.contains(',') && !keys.contains(o.book)) keys.add(o.book);
  }

  if (everyWidget != null) everyWidget.forEach(add);
  add(mine);
  return keys.join(',');
}

/// The colors of the widgets that are black by default: `black`, or
/// `system` for the phone's own colors (Android 12 and up). Anything else
/// that was saved counts as black.
const String widgetColorsBlack = 'black';
const String widgetColorsSystem = 'system';

String widgetColorsValue(String? raw) => raw == widgetColorsSystem ? widgetColorsSystem : widgetColorsBlack;

/// System colors need Android 12 (SDK 31); an unknown SDK counts as older.
bool widgetSystemColorsSupported(int sdkInt) => sdkInt >= 31;
