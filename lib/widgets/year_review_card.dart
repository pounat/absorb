import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';
import '../services/year_review.dart';
import 'expressive.dart';
import 'stats_tints.dart';

enum YearCardLayout { highlights, covers, topBooks, months, custom }

enum YearCardShape { square, tall }

enum YearCardBackground { color, cover, plain }

/// What a custom card is put together from.
enum YearCardPart { total, numbers, chart, covers, books, authors }

/// The small numbers to choose from.
enum YearCardNumber { finished, days, streak, busiest, average, sessions }

/// The dates of [span] as they are written on the card.
String reviewSpanLabel(ReviewSpan span, String locale) {
  final from = span.from, last = span.last;
  if (span.wholeYear != null) return '${from.year}';
  if (span.period == ReviewPeriod.year) {
    final month = DateFormat.yMMM(locale);
    return '${month.format(from)} - ${month.format(last)}';
  }
  if (span.period == ReviewPeriod.month && !span.rolling) return DateFormat.yMMMM(locale).format(from);
  final day = DateFormat.MMMd(locale);
  final end = last.year == DateTime.now().year ? day : DateFormat.yMMMd(locale);
  return '${day.format(from)} - ${end.format(last)}';
}

/// A length of time as the card writes it.
String reviewDuration(AppLocalizations l, int seconds) {
  final h = seconds ~/ 3600;
  final m = (seconds % 3600) ~/ 60;
  if (h <= 0) return l.yirDurM(m);
  return m == 0 ? l.yirDurH(h) : l.yirDurHM(h, m);
}

/// The day or month of [span] that [bar] is, as the card names it.
String reviewBarName(ReviewSpan span, DateTime bar, String locale) => switch (span.period) {
      ReviewPeriod.week => DateFormat.EEEE(locale).format(bar),
      ReviewPeriod.month => DateFormat.MMMd(locale).format(bar),
      ReviewPeriod.year => DateFormat.MMMM(locale).format(bar),
    };

/// The colors a card can be made in. Null is the app's own color. One past the
/// last is the reader's own.
const yearCardColors = <Color?>[
  null,
  Color(0xFF4F7CFF),
  Color(0xFF2FA36B),
  Color(0xFFE0A030),
  Color(0xFFE0567A),
  Color(0xFF8A63E8),
  Color(0xFF8A8F98),
];

/// How many books a custom card can list.
const yearCardBookCounts = [1, 3, 5, 10];

/// The reader's own choices for the card, kept between visits.
class YearCardOptions {
  final YearCardLayout layout;
  final YearCardShape shape;
  final int color;
  final int customColor;
  final bool light;
  final YearCardBackground background;
  final bool showSplit;
  final bool showMark;

  /// Stands in for "Month in Review". Empty keeps that.
  final String title;
  final YearReviewCount count;
  final int minBookMinutes;

  /// Podcasts count unless turned off, as they do on Stats.
  final bool podcasts;
  final YearBookOrder order;

  /// Every part in the order a custom card has them, and the ones left out.
  final List<YearCardPart> parts;
  final Set<YearCardPart> hiddenParts;
  final Set<YearCardNumber> numbers;
  final int bookCount;

  const YearCardOptions({
    this.layout = YearCardLayout.highlights,
    this.shape = YearCardShape.square,
    this.color = 0,
    this.customColor = 0xFF2AA5A0,
    this.light = false,
    this.background = YearCardBackground.color,
    this.showSplit = true,
    this.showMark = true,
    this.title = '',
    this.count = YearReviewCount.all,
    this.minBookMinutes = 0,
    this.podcasts = true,
    this.order = YearBookOrder.time,
    this.parts = YearCardPart.values,
    this.hiddenParts = const {YearCardPart.covers, YearCardPart.authors},
    this.numbers = const {
      YearCardNumber.finished,
      YearCardNumber.days,
      YearCardNumber.streak,
      YearCardNumber.busiest,
    },
    this.bookCount = 3,
  });

  YearReviewFilter get filter =>
      YearReviewFilter(count: count, minBookSeconds: minBookMinutes * 60, podcasts: podcasts);

  /// Null for the app's own.
  Color? get seed => color >= yearCardColors.length ? Color(customColor) : yearCardColors[color];

  bool shows(YearCardPart part) => !hiddenParts.contains(part);

  YearCardOptions copyWith({
    YearCardLayout? layout,
    YearCardShape? shape,
    int? color,
    int? customColor,
    bool? light,
    YearCardBackground? background,
    bool? showSplit,
    bool? showMark,
    String? title,
    YearReviewCount? count,
    int? minBookMinutes,
    bool? podcasts,
    YearBookOrder? order,
    List<YearCardPart>? parts,
    Set<YearCardPart>? hiddenParts,
    Set<YearCardNumber>? numbers,
    int? bookCount,
  }) =>
      YearCardOptions(
        layout: layout ?? this.layout,
        shape: shape ?? this.shape,
        color: color ?? this.color,
        customColor: customColor ?? this.customColor,
        light: light ?? this.light,
        background: background ?? this.background,
        showSplit: showSplit ?? this.showSplit,
        showMark: showMark ?? this.showMark,
        title: title ?? this.title,
        count: count ?? this.count,
        minBookMinutes: minBookMinutes ?? this.minBookMinutes,
        podcasts: podcasts ?? this.podcasts,
        order: order ?? this.order,
        parts: parts ?? this.parts,
        hiddenParts: hiddenParts ?? this.hiddenParts,
        numbers: numbers ?? this.numbers,
        bookCount: bookCount ?? this.bookCount,
      );

  String encode() => jsonEncode({
        'layout': layout.name,
        'shape': shape.name,
        'color': color,
        'customColor': customColor,
        'light': light,
        'background': background.name,
        'showSplit': showSplit,
        'showMark': showMark,
        'title': title,
        'count': count.name,
        'minBookMinutes': minBookMinutes,
        'countPodcasts': podcasts,
        'order': order.name,
        'parts': [for (final p in parts) p.name],
        'hiddenParts': [for (final p in hiddenParts) p.name],
        'numbers': [for (final n in numbers) n.name],
        'bookCount': bookCount,
      });

  /// Anything missing or unreadable falls back to the default for it.
  static YearCardOptions decode(String? raw) {
    const base = YearCardOptions();
    if (raw == null || raw.isEmpty) return base;
    try {
      final m = jsonDecode(raw);
      if (m is! Map) return base;
      T named<T extends Enum>(List<T> values, Object? name, T fallback) =>
          values.firstWhere((v) => v.name == name, orElse: () => fallback);
      Set<T>? picked<T extends Enum>(List<T> values, Object? names) => names is! List
          ? null
          : {
              for (final name in names)
                for (final v in values)
                  if (v.name == name) v,
            };
      final color = m['color'];
      final minutes = m['minBookMinutes'];
      final parts = picked(YearCardPart.values, m['parts']);
      return YearCardOptions(
        layout: named(YearCardLayout.values, m['layout'], base.layout),
        shape: named(YearCardShape.values, m['shape'], base.shape),
        color: color is int && color >= 0 && color <= yearCardColors.length ? color : base.color,
        customColor: m['customColor'] is int ? m['customColor'] as int : base.customColor,
        light: m['light'] is bool ? m['light'] as bool : base.light,
        background: named(YearCardBackground.values, m['background'], base.background),
        showSplit: m['showSplit'] is bool ? m['showSplit'] as bool : base.showSplit,
        showMark: m['showMark'] is bool ? m['showMark'] as bool : base.showMark,
        title: m['title'] is String ? m['title'] as String : base.title,
        count: named(YearReviewCount.values, m['count'], base.count),
        minBookMinutes: minutes is int && minutes >= 0 ? minutes : base.minBookMinutes,
        // Kept under a new name, so that off, which used to be the default,
        // is not taken for a choice.
        podcasts: m['countPodcasts'] is bool ? m['countPodcasts'] as bool : base.podcasts,
        order: named(YearBookOrder.values, m['order'], base.order),
        parts: parts == null ? base.parts : {...parts, ...YearCardPart.values}.toList(),
        hiddenParts: picked(YearCardPart.values, m['hiddenParts']) ?? base.hiddenParts,
        numbers: picked(YearCardNumber.values, m['numbers']) ?? base.numbers,
        bookCount: yearCardBookCounts.contains(m['bookCount']) ? m['bookCount'] as int : base.bookCount,
      );
    } catch (_) {
      return base;
    }
  }
}

typedef _Tile = ({StatTint tint, IconData icon, String value, String label});

/// A review as a picture in the look of the Stats page, drawn at a fixed width
/// so it comes out the same on every screen. [cover] draws a book's cover to
/// fill its box.
class YearReviewCard extends StatelessWidget {
  static const double width = 360;

  final YearReview review;
  final YearCardOptions options;

  /// The review's books in the order picked for them.
  final List<YearBook> books;
  final Color appColor;
  final Widget Function(String bookId) cover;

  const YearReviewCard({
    super.key,
    required this.review,
    required this.options,
    required this.books,
    required this.appColor,
    required this.cover,
  });

  /// Null for a card that is as tall as what is on it.
  static double? heightFor(YearCardOptions options) => options.layout == YearCardLayout.custom
      ? null
      : options.shape == YearCardShape.square
          ? 360
          : 640;

  bool get _tall => options.shape == YearCardShape.tall;

  double _s(double square, double tall) => _tall ? tall : square;

  static const _gap = 8.0;

  @override
  Widget build(BuildContext context) {
    final seeded = ColorScheme.fromSeed(
      seedColor: options.seed ?? appColor,
      brightness: options.light ? Brightness.light : Brightness.dark,
    );
    final cs = options.light ? seeded : seeded.copyWith(onSurface: Colors.white);
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(colorScheme: cs),
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
        child: DefaultTextStyle(
          style: (theme.textTheme.bodyMedium ?? const TextStyle())
              .copyWith(color: cs.onSurface, fontSize: 13, height: 1.2, decoration: TextDecoration.none),
          child: SizedBox(
            width: width,
            height: heightFor(options),
            child: _body(_Look(cs, AppLocalizations.of(context)!)),
          ),
        ),
      ),
    );
  }

  Widget _body(_Look k) {
    final covers = _coverIds;
    final layout = switch (options.layout) {
      YearCardLayout.covers when covers.isEmpty => YearCardLayout.highlights,
      YearCardLayout.topBooks when _ranked.isEmpty => YearCardLayout.highlights,
      final chosen => chosen,
    };
    if (layout == YearCardLayout.covers) return _covers(k, covers);
    final content = Padding(
      padding: const EdgeInsets.all(18),
      child: switch (layout) {
        YearCardLayout.topBooks => _topBooks(k),
        YearCardLayout.months => _months(k),
        YearCardLayout.custom => _custom(k, covers),
        _ => _highlights(k),
      },
    );
    return Stack(children: [
      Positioned.fill(child: _background(k, covers)),
      if (layout == YearCardLayout.custom) content else Positioned.fill(child: content),
    ]);
  }

  Widget _background(_Look k, List<String> covers) {
    if (options.background == YearCardBackground.cover && covers.isNotEmpty) {
      return ClipRect(
        child: Stack(fit: StackFit.expand, children: [
          ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: 26, sigmaY: 26, tileMode: TileMode.clamp),
            child: cover(covers.first),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [k.base.withValues(alpha: 0.58), k.base.withValues(alpha: 0.82)],
              ),
            ),
          ),
        ]),
      );
    }
    final plain = options.background == YearCardBackground.plain;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: plain ? k.base : null,
        gradient: plain
            ? null
            : LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.alphaBlend(k.cs.primary.withValues(alpha: options.light ? 0.26 : 0.20), k.base),
                  k.base,
                ],
                stops: const [0, 0.8],
              ),
      ),
    );
  }

  // By time, a book with no time in these days has no place on the list.
  List<YearBook> get _ranked =>
      options.order == YearBookOrder.time ? [for (final b in books) if (b.seconds > 0) b] : books;

  List<String> get _coverIds {
    final finished = {for (final b in review.finished) b.id};
    return <String>{
      if (options.order == YearBookOrder.time)
        for (final b in books)
          if (finished.contains(b.id)) b.id,
      for (final b in books) b.id,
    }.where((id) => id.isNotEmpty).toList();
  }

  String _barName(AppLocalizations l, int bar) => reviewBarName(review.span, review.span.bars[bar], l.localeName);

  String _topBarLabel(AppLocalizations l) =>
      review.span.period == ReviewPeriod.year ? l.yirTopMonth : l.yirTopDay;

  String _duration(AppLocalizations l, int seconds) => reviewDuration(l, seconds);

  String _totalLabel(AppLocalizations l) => review.readingSeconds <= 0
      ? l.yirListened
      : review.listeningSeconds <= 0
          ? l.statsYearRead
          : l.yirTotalTime;

  StatTint get _totalTint =>
      review.listeningSeconds <= 0 && review.readingSeconds > 0 ? StatTint.reading : StatTint.listening;

  bool get _splitShown => options.showSplit && review.listeningSeconds > 0 && review.readingSeconds > 0;

  Widget _heading(_Look k, {double? size}) {
    final l = k.l;
    final own = options.title.trim();
    final title = own.isNotEmpty
        ? own
        : switch (review.span.period) {
            ReviewPeriod.week => l.yirWeekInReview,
            ReviewPeriod.month => l.yirMonthInReview,
            ReviewPeriod.year => l.statsYearReview,
          };
    final height = size ?? _s(34, 44);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Row(children: [
          Expanded(child: _label(k, title)),
          if (options.showMark)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 10),
              child: Text('Absorb',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: k.cs.onSurfaceVariant)),
            ),
        ]),
        const SizedBox(height: 3),
        SizedBox(
          height: height,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(reviewSpanLabel(review.span, l.localeName),
                maxLines: 1,
                style: TextStyle(
                    fontSize: height * 0.94, height: 1, letterSpacing: -0.6, fontWeight: FontWeight.w800)),
          ),
        ),
      ]),
    );
  }

  Widget _label(_Look k, String text) => Text(text.toUpperCase(),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
          fontSize: 10, letterSpacing: 1.3, fontWeight: FontWeight.w700, color: k.cs.onSurfaceVariant));

  Widget _panel(_Look k, Widget child, {EdgeInsets padding = const EdgeInsets.all(14)}) => Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(color: k.gray, borderRadius: BorderRadius.circular(22)),
        child: child,
      );

  /// The total the way Stats opens with it. With [fills] it takes the height it
  /// is given and draws the days in whatever is left.
  Widget _total(_Look k, {required double size, bool fills = false}) {
    final l = k.l;
    final roomy = size >= 48;
    final hours = review.totalSeconds ~/ 3600;
    final minutes = (review.totalSeconds % 3600) ~/ 60;
    final big = TextStyle(fontSize: size, height: 1, letterSpacing: -size / 34, fontWeight: FontWeight.w800);
    final unit = TextStyle(fontSize: size * 0.4, fontWeight: FontWeight.w600, color: k.tints.icon(_totalTint));
    final number = SizedBox(
      height: size,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
          if (hours > 0) ...[
            Text('$hours', style: big),
            const SizedBox(width: 3),
            Text(l.statsHoursUnit, style: unit),
            const SizedBox(width: 10),
          ],
          if (minutes > 0 || hours == 0) ...[
            Text('$minutes', style: big),
            const SizedBox(width: 3),
            Text(l.statsMinutesUnit, style: unit),
          ],
        ]),
      ),
    );
    Widget side(String label, int seconds, StatTint tint) => Flexible(
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(shape: BoxShape.circle, color: k.tints.icon(tint)),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text('$label ${_duration(l, seconds)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11, color: k.cs.onSurfaceVariant)),
            ),
          ]),
        );
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(size >= 54 ? 18 : roomy ? 16 : 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: k.tints.heroWash(_totalTint, _splitShown ? StatTint.reading : _totalTint, k.gray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: fills ? MainAxisSize.max : MainAxisSize.min,
        children: [
          _label(k, _totalLabel(l)),
          SizedBox(height: roomy ? 8 : 5),
          number,
          if (_splitShown) ...[
            SizedBox(height: roomy ? 14 : 10),
            ListenReadBar(
              listening: review.listeningSeconds.toDouble(),
              reading: review.readingSeconds.toDouble(),
              tints: k.tints,
            ),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              side(l.statsMediaListening, review.listeningSeconds, StatTint.listening),
              const SizedBox(width: 10),
              side(l.statsMediaReading, review.readingSeconds, StatTint.reading),
            ]),
          ],
          if (fills)
            Expanded(
              child: LayoutBuilder(builder: (context, box) {
                final room = box.maxHeight - 18;
                if (room < 22 || review.totalSeconds <= 0) return const SizedBox.shrink();
                return Align(
                  alignment: Alignment.bottomCenter,
                  child: ListenReadDays(
                    days: [
                      for (var i = 0; i < review.bars.length; i++)
                        (
                          listening: review.listeningBars[i].toDouble(),
                          reading: (review.bars[i] - review.listeningBars[i]).toDouble(),
                        ),
                    ],
                    height: math.min(room, 96),
                    tints: k.tints,
                  ),
                );
              }),
            ),
        ],
      ),
    );
  }

  _Tile? _number(_Look k, YearCardNumber number) {
    final l = k.l;
    final top = review.topBar;
    return switch (number) {
      YearCardNumber.finished => (
          tint: StatTint.finished,
          icon: Icons.menu_book_rounded,
          value: '${review.showsFinished ? review.booksFinished : review.booksOpened}',
          label: review.showsFinished ? l.yirBooksFinished : l.yirBooks,
        ),
      YearCardNumber.days => (
          tint: StatTint.days,
          icon: Icons.calendar_today_rounded,
          value: '${review.activeDays}',
          label: l.yirDaysActive,
        ),
      YearCardNumber.streak => (
          tint: StatTint.streak,
          icon: Icons.local_fire_department_rounded,
          value: l.yirDays(review.longestStreak),
          label: l.yirLongestStreak,
        ),
      YearCardNumber.busiest => top == null
          ? null
          : (
              tint: StatTint.best,
              icon: Icons.emoji_events_rounded,
              value: _barName(l, top),
              label: _topBarLabel(l),
            ),
      YearCardNumber.average => review.activeDays == 0
          ? null
          : (
              tint: StatTint.pace,
              icon: Icons.speed_rounded,
              value: _duration(l, review.totalSeconds ~/ review.activeDays),
              label: l.yirDailyAverage,
            ),
      YearCardNumber.sessions => (
          tint: StatTint.year,
          icon: Icons.play_circle_outline_rounded,
          value: '${review.sessions}',
          label: l.yirSessions,
        ),
    };
  }

  List<_Tile> _numbersPicked(_Look k) => [
        for (final n in YearCardNumber.values)
          if (options.numbers.contains(n))
            if (_number(k, n) case final tile?) tile,
      ];

  Widget _numbers(_Look k, List<_Tile> tiles) {
    final n = tiles.length;
    final across = n == 3 || n > 4 ? 3 : 2;
    final rows = [for (var i = 0; i < n; i += across) tiles.sublist(i, math.min(i + across, n))];
    Radius corner(bool outside) => Radius.circular(outside ? 18 : 6);
    return Column(mainAxisSize: MainAxisSize.min, children: [
      for (final (r, row) in rows.indexed) ...[
        if (r > 0) const SizedBox(height: connectedGap),
        Row(children: [
          for (final (c, t) in row.indexed) ...[
            if (c > 0) const SizedBox(width: connectedGap),
            Expanded(
              child: _numberTile(
                k,
                t,
                small: across == 3,
                corners: BorderRadiusDirectional.only(
                  topStart: corner(r == 0 && c == 0),
                  topEnd: corner(r == 0 && c == row.length - 1),
                  bottomStart: corner(r == rows.length - 1 && c == 0),
                  bottomEnd: corner(r == rows.length - 1 && c == row.length - 1),
                ),
              ),
            ),
          ],
        ]),
      ],
    ]);
  }

  Widget _numberTile(_Look k, _Tile t, {required bool small, required BorderRadiusDirectional corners}) {
    return Container(
      height: 50,
      padding: EdgeInsets.symmetric(horizontal: small ? 10 : 9),
      decoration: BoxDecoration(color: k.tints.fill(t.tint, k.gray), borderRadius: corners),
      child: Row(children: [
        if (!small) ...[
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(color: k.tints.iconFill(t.tint), shape: BoxShape.circle),
            child: Icon(t.icon, size: 18, color: k.tints.icon(t.tint)),
          ),
          const SizedBox(width: 9),
        ],
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(t.value,
                    maxLines: 1, style: const TextStyle(fontSize: 17, height: 1.1, fontWeight: FontWeight.w800)),
              ),
              const SizedBox(height: 1),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  if (small) ...[
                    Icon(t.icon, size: 11, color: k.tints.icon(t.tint)),
                    const SizedBox(width: 3),
                  ],
                  Text(t.label, maxLines: 1, style: TextStyle(fontSize: 10.5, color: k.cs.onSurfaceVariant)),
                ]),
              ),
            ],
          ),
        ),
      ]),
    );
  }

  /// A book on its own row. Without a [size] the cover fits the height given.
  Widget _bookRow(_Look k, YearBook book, int index, int count, {double? size, bool ranked = true}) {
    final stars = options.order == YearBookOrder.rating && book.rating != null;
    Widget row(double art) => Row(children: [
          if (ranked) ...[
            SizedBox(
              width: 22,
              child: Text('${index + 1}',
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: index == 0 ? k.tints.icon(_totalTint) : k.cs.onSurfaceVariant)),
            ),
            const SizedBox(width: 6),
          ],
          ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: SizedBox(width: art, height: art, child: cover(book.id)),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(book.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
                if (book.authors.isNotEmpty)
                  Text(book.authors.join(', '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, color: k.cs.onSurfaceVariant)),
              ],
            ),
          ),
          if (stars || book.seconds > 0) ...[
            const SizedBox(width: 8),
            if (stars) ...[
              Icon(Icons.star_rounded, size: 14, color: k.tints.icon(StatTint.best)),
              const SizedBox(width: 2),
            ],
            Text(stars ? NumberFormat('0.##', k.l.localeName).format(book.rating) : _duration(k.l, book.seconds),
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: stars ? k.cs.onSurface : k.tints.icon(_totalTint))),
          ],
        ]);
    return Container(
      padding: const EdgeInsets.fromLTRB(7, 6, 12, 6),
      decoration: BoxDecoration(
        color: k.tints.fill(index == 0 ? _totalTint : null, k.gray),
        borderRadius: connectedCorners(index, count, outer: 18),
      ),
      child: size != null ? row(size) : LayoutBuilder(builder: (_, box) => row(math.min(box.maxHeight, 58))),
    );
  }

  Widget _authors(_Look k, int limit) => _panel(
        k,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          _label(k, k.l.yirTopAuthors),
          for (final a in review.topAuthors.take(limit))
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(children: [
                Expanded(
                  child: Text(a.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(width: 8),
                Text(_duration(k.l, a.seconds), style: TextStyle(fontSize: 12, color: k.cs.onSurfaceVariant)),
              ]),
            ),
        ]),
      );

  /// A bar for each day or month. Without a [height] it fills what it is given.
  Widget _chart(_Look k, {double? height}) {
    final l = k.l;
    final most = review.bars.fold<int>(0, math.max);
    final top = review.topBar;
    final days = review.span.bars;
    final monthly = review.span.period == ReviewPeriod.month;
    final bright = k.tints.icon(_totalTint);
    final name = switch (review.span.period) {
      ReviewPeriod.week => DateFormat.E(l.localeName),
      ReviewPeriod.month => DateFormat.d(l.localeName),
      ReviewPeriod.year => DateFormat('MMMMM', l.localeName),
    };
    final bars = Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (var i = 0; i < days.length; i++)
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: monthly ? 1.2 : 3),
            child: Column(children: [
              Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: FractionallySizedBox(
                    heightFactor: most <= 0 ? 0.03 : math.max(0.03, review.bars[i] / most),
                    widthFactor: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: i == top ? bright : bright.withValues(alpha: 0.30),
                        borderRadius: BorderRadius.circular(monthly ? 2.5 : 6),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 5),
              SizedBox(
                height: 12,
                // A month has no room for a number under every day.
                child: monthly && i % 7 != 0
                    ? null
                    : OverflowBox(
                        maxWidth: 44,
                        child: Text(name.format(days[i]),
                            maxLines: 1,
                            style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: i == top ? FontWeight.w700 : null,
                                color: i == top ? bright : k.cs.onSurfaceVariant)),
                      ),
              ),
            ]),
          ),
        ),
    ]);
    return _panel(
      k,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: height != null ? MainAxisSize.min : MainAxisSize.max,
        children: [
          if (top != null) ...[
            Row(children: [
              Expanded(child: _label(k, _topBarLabel(l))),
              const SizedBox(width: 8),
              Text('${_barName(l, top)}, ${_duration(l, review.bars[top])}',
                  maxLines: 1, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 12),
          ],
          if (height != null) SizedBox(height: height, child: bars) else Expanded(child: bars),
        ],
      ),
    );
  }

  Widget _highlights(_Look k) {
    final tiles = _numbersPicked(k);
    final top = _ranked.firstOrNull;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _heading(k),
      const SizedBox(height: 12),
      Expanded(child: _total(k, size: _s(48, 70), fills: true)),
      if (tiles.isNotEmpty) ...[const SizedBox(height: _gap), _numbers(k, tiles)],
      if (_tall && top != null) ...[
        const SizedBox(height: _gap),
        _bookRow(k, top, 0, 1, size: 48, ranked: false),
      ],
      if (_tall && review.topAuthors.isNotEmpty) ...[const SizedBox(height: _gap), _authors(k, 3)],
    ]);
  }

  Widget _topBooks(_Look k) {
    final l = k.l;
    final most = _tall ? 7 : 4;
    final books = _ranked.take(most).toList();
    final count =
        review.showsFinished ? l.yirBooksFinishedCount(review.booksFinished) : l.yirBooksCount(review.booksOpened);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _heading(k),
      const SizedBox(height: 4),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Text.rich(
          TextSpan(children: [
            TextSpan(
                text: _duration(l, review.totalSeconds),
                style: TextStyle(fontWeight: FontWeight.w800, color: k.tints.icon(_totalTint))),
            TextSpan(text: '   $count'),
          ]),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 12.5, color: k.cs.onSurfaceVariant),
        ),
      ),
      const SizedBox(height: 12),
      Expanded(
        child: Column(children: [
          for (var i = 0; i < most; i++) ...[
            if (i > 0) const SizedBox(height: connectedGap),
            // Keeps a short list at the top instead of spreading it out.
            Expanded(child: i < books.length ? _bookRow(k, books[i], i, books.length) : const SizedBox.shrink()),
          ],
        ]),
      ),
    ]);
  }

  Widget _months(_Look k) {
    final tiles = _numbersPicked(k);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _heading(k),
      const SizedBox(height: 10),
      _total(k, size: _s(34, 54)),
      const SizedBox(height: _gap),
      Expanded(child: _chart(k)),
      if (_tall && tiles.isNotEmpty) ...[const SizedBox(height: _gap), _numbers(k, tiles)],
      if (_tall && review.topAuthors.isNotEmpty) ...[const SizedBox(height: _gap), _authors(k, 2)],
    ]);
  }

  Widget _custom(_Look k, List<String> covers) {
    final shown = [
      for (final part in options.parts)
        if (options.shows(part))
          if (_part(k, part, covers) case final built?) built,
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      _heading(k, size: 40),
      const SizedBox(height: 12),
      for (final (i, part) in shown.indexed) ...[if (i > 0) const SizedBox(height: _gap), part],
    ]);
  }

  Widget? _part(_Look k, YearCardPart part, List<String> covers) {
    switch (part) {
      case YearCardPart.total:
        return _total(k, size: 60);
      case YearCardPart.numbers:
        final tiles = _numbersPicked(k);
        return tiles.isEmpty ? null : _numbers(k, tiles);
      case YearCardPart.chart:
        return review.totalSeconds <= 0 ? null : _chart(k, height: 110);
      case YearCardPart.covers:
        return covers.isEmpty ? null : _coverStrip(covers);
      case YearCardPart.books:
        final books = _ranked.take(options.bookCount).toList();
        if (books.isEmpty) return null;
        return Column(mainAxisSize: MainAxisSize.min, children: [
          for (final (i, book) in books.indexed) ...[
            if (i > 0) const SizedBox(height: connectedGap),
            _bookRow(k, book, i, books.length, size: 46, ranked: books.length > 1),
          ],
        ]);
      case YearCardPart.authors:
        return review.topAuthors.isEmpty ? null : _authors(k, 3);
    }
  }

  Widget _coverStrip(List<String> ids) {
    final across = ids.length < 4
        ? ids.length
        : ids.length < 10
            ? 4
            : 5;
    final rows = math.min(2, ids.length ~/ across);
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        for (var r = 0; r < rows; r++) ...[
          if (r > 0) const SizedBox(height: connectedGap),
          Row(children: [
            for (var c = 0; c < across; c++) ...[
              if (c > 0) const SizedBox(width: connectedGap),
              Expanded(child: AspectRatio(aspectRatio: 1, child: cover(ids[r * across + c]))),
            ],
          ]),
        ],
      ]),
    );
  }

  Widget _covers(_Look k, List<String> ids) {
    final l = k.l;
    final n = ids.length;
    final (cols, rows) = _tall
        ? (n >= 20 ? (4, 7) : n >= 10 ? (3, 5) : n >= 3 ? (2, 4) : (1, 2))
        : (n >= 12 ? (4, 4) : n >= 6 ? (3, 3) : n >= 2 ? (2, 2) : (1, 1));
    return Stack(fit: StackFit.expand, children: [
      Column(children: [
        for (var r = 0; r < rows; r++)
          Expanded(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              for (var c = 0; c < cols; c++) Expanded(child: cover(ids[(r * cols + c) % n])),
            ]),
          ),
      ]),
      DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [k.base.withValues(alpha: 0), k.base.withValues(alpha: 0.9), k.base],
            stops: _tall ? const [0.45, 0.76, 1] : const [0.25, 0.64, 1],
          ),
        ),
      ),
      Positioned(
        left: 18,
        right: 18,
        bottom: 18,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          _heading(k),
          const SizedBox(height: 10),
          _numbers(k, [
            (
              tint: _totalTint,
              icon: _totalTint == StatTint.reading ? Icons.auto_stories_rounded : Icons.headphones_rounded,
              value: _duration(l, review.totalSeconds),
              label: _totalLabel(l),
            ),
            _number(k, YearCardNumber.finished)!,
          ]),
        ]),
      ),
    ]);
  }
}

/// The colors and words one card is drawn with.
class _Look {
  final ColorScheme cs;
  final AppLocalizations l;
  final StatsTints tints;

  _Look(this.cs, this.l) : tints = StatsTints(cs, picture: true);

  bool get _dark => cs.brightness == Brightness.dark;

  Color get base =>
      _dark ? Color.alphaBlend(cs.primary.withValues(alpha: 0.05), const Color(0xFF0C0C10)) : cs.surface;

  Color get gray => cs.onSurface.withValues(alpha: _dark ? 0.06 : 0.05);
}
