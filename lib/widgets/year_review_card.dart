import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';
import '../services/year_review.dart';

enum YearCardLayout { highlights, covers, topBooks, months }

enum YearCardShape { square, tall }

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

/// The colors a card can be made in. Null is the app's own color.
const yearCardColors = <Color?>[
  null,
  Color(0xFF4F7CFF),
  Color(0xFF2FA36B),
  Color(0xFFE0A030),
  Color(0xFFE0567A),
  Color(0xFF8A63E8),
  Color(0xFF8A8F98),
];

/// The reader's own choices for the card, kept between visits.
class YearCardOptions {
  final YearCardLayout layout;
  final YearCardShape shape;
  final int color;
  final bool light;
  final bool showSplit;
  final bool showMark;
  final YearReviewCount count;
  final int minBookMinutes;
  final bool podcasts;

  const YearCardOptions({
    this.layout = YearCardLayout.highlights,
    this.shape = YearCardShape.square,
    this.color = 0,
    this.light = false,
    this.showSplit = true,
    this.showMark = true,
    this.count = YearReviewCount.all,
    this.minBookMinutes = 0,
    this.podcasts = false,
  });

  YearReviewFilter get filter =>
      YearReviewFilter(count: count, minBookSeconds: minBookMinutes * 60, podcasts: podcasts);

  YearCardOptions copyWith({
    YearCardLayout? layout,
    YearCardShape? shape,
    int? color,
    bool? light,
    bool? showSplit,
    bool? showMark,
    YearReviewCount? count,
    int? minBookMinutes,
    bool? podcasts,
  }) =>
      YearCardOptions(
        layout: layout ?? this.layout,
        shape: shape ?? this.shape,
        color: color ?? this.color,
        light: light ?? this.light,
        showSplit: showSplit ?? this.showSplit,
        showMark: showMark ?? this.showMark,
        count: count ?? this.count,
        minBookMinutes: minBookMinutes ?? this.minBookMinutes,
        podcasts: podcasts ?? this.podcasts,
      );

  String encode() => jsonEncode({
        'layout': layout.name,
        'shape': shape.name,
        'color': color,
        'light': light,
        'showSplit': showSplit,
        'showMark': showMark,
        'count': count.name,
        'minBookMinutes': minBookMinutes,
        'podcasts': podcasts,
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
      final color = m['color'];
      final minutes = m['minBookMinutes'];
      return YearCardOptions(
        layout: named(YearCardLayout.values, m['layout'], base.layout),
        shape: named(YearCardShape.values, m['shape'], base.shape),
        color: color is int && color >= 0 && color < yearCardColors.length ? color : base.color,
        light: m['light'] is bool ? m['light'] as bool : base.light,
        showSplit: m['showSplit'] is bool ? m['showSplit'] as bool : base.showSplit,
        showMark: m['showMark'] is bool ? m['showMark'] as bool : base.showMark,
        count: named(YearReviewCount.values, m['count'], base.count),
        minBookMinutes: minutes is int && minutes >= 0 ? minutes : base.minBookMinutes,
        podcasts: m['podcasts'] is bool ? m['podcasts'] as bool : base.podcasts,
      );
    } catch (_) {
      return base;
    }
  }
}

class _Palette {
  final Color top, bottom, text, dim, accent, tile;

  const _Palette(this.top, this.bottom, this.text, this.dim, this.accent, this.tile);

  factory _Palette.from(Color seed, {required bool light}) {
    final scheme = ColorScheme.fromSeed(seedColor: seed, brightness: light ? Brightness.light : Brightness.dark);
    if (light) {
      return _Palette(
        scheme.primaryContainer,
        scheme.surface,
        scheme.onSurface,
        scheme.onSurfaceVariant,
        scheme.primary,
        scheme.onSurface.withValues(alpha: 0.06),
      );
    }
    const base = Color(0xFF0C0C10);
    return _Palette(
      Color.alphaBlend(scheme.primary.withValues(alpha: 0.38), base),
      base,
      Colors.white,
      Colors.white.withValues(alpha: 0.66),
      scheme.primary,
      Colors.white.withValues(alpha: 0.09),
    );
  }
}

/// A review as a picture, drawn at a fixed size so it comes out the
/// same on every screen. [cover] draws a book's cover to fill its box.
class YearReviewCard extends StatelessWidget {
  static const double width = 360;

  static double heightFor(YearCardShape shape) => shape == YearCardShape.square ? 360 : 640;

  final YearReview review;
  final YearCardOptions options;
  final Color appColor;
  final Widget Function(String bookId) cover;

  const YearReviewCard({
    super.key,
    required this.review,
    required this.options,
    required this.appColor,
    required this.cover,
  });

  bool get _tall => options.shape == YearCardShape.tall;

  double _s(double square, double tall) => _tall ? tall : square;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final p = _Palette.from(yearCardColors[options.color] ?? appColor, light: options.light);
    final base = (Theme.of(context).textTheme.bodyMedium ?? const TextStyle())
        .copyWith(color: p.text, fontSize: 13, height: 1.2, decoration: TextDecoration.none);

    final covers = <String>{
      for (final b in review.finished)
        if (b.id.isNotEmpty) b.id,
      for (final b in review.topBooks) b.id,
    }.toList();
    final layout = switch (options.layout) {
      YearCardLayout.covers when covers.isEmpty => YearCardLayout.highlights,
      YearCardLayout.topBooks when review.topBooks.isEmpty => YearCardLayout.highlights,
      final chosen => chosen,
    };

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: SizedBox(
        width: width,
        height: heightFor(options.shape),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [p.top, p.bottom],
              stops: const [0, 0.75],
            ),
          ),
          child: DefaultTextStyle(
            style: base,
            child: switch (layout) {
              YearCardLayout.highlights => _highlights(l, p),
              YearCardLayout.covers => _covers(l, p, covers),
              YearCardLayout.topBooks => _topBooks(l, p),
              YearCardLayout.months => _months(context, l, p),
            },
          ),
        ),
      ),
    );
  }

  // Under an hour goes by minutes, since a quiet week is mostly decimals.
  bool get _short => review.totalSeconds >= 60 && review.totalSeconds < 3600;

  String _total() => _short ? '${review.totalSeconds ~/ 60}' : _hours(review.totalSeconds);

  String _booksLine(AppLocalizations l) =>
      review.showsFinished ? l.yirBooksFinishedCount(review.booksFinished) : l.yirBooksCount(review.booksOpened);

  String _barName(AppLocalizations l, int bar) {
    final day = review.span.bars[bar];
    return switch (review.span.period) {
      ReviewPeriod.week => DateFormat.EEEE(l.localeName).format(day),
      ReviewPeriod.month => DateFormat.MMMd(l.localeName).format(day),
      ReviewPeriod.year => DateFormat.MMMM(l.localeName).format(day),
    };
  }

  String _topBarLabel(AppLocalizations l) =>
      review.span.period == ReviewPeriod.year ? l.yirTopMonth : l.yirTopDay;

  String _hours(int seconds) {
    final hours = seconds / 3600;
    if (hours >= 10) return '${hours.round()}';
    final tenths = (hours * 10).round() / 10;
    return tenths == tenths.roundToDouble() ? '${tenths.round()}' : '$tenths';
  }

  String _duration(AppLocalizations l, int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    if (h <= 0) return l.yirDurM(m);
    return m == 0 ? l.yirDurH(h) : l.yirDurHM(h, m);
  }

  String _hoursLabel(AppLocalizations l) {
    final n = review.totalSeconds ~/ 60;
    if (review.readingSeconds <= 0) return _short ? l.yirMinutesListened(n) : l.yirHoursListened;
    if (review.listeningSeconds <= 0) return _short ? l.yirMinutesRead(n) : l.yirHoursRead;
    return _short ? l.yirMinutesBoth(n) : l.yirHoursBoth;
  }

  Widget _heading(AppLocalizations l, _Palette p) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
              switch (review.span.period) {
                ReviewPeriod.week => l.yirWeekInReview,
                ReviewPeriod.month => l.yirMonthInReview,
                ReviewPeriod.year => l.statsYearReview,
              }
                  .toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 10.5, letterSpacing: 1.6, fontWeight: FontWeight.w700, color: p.dim)),
          SizedBox(
            height: _s(42, 57),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(reviewSpanLabel(review.span, l.localeName),
                  maxLines: 1, style: TextStyle(fontSize: _s(40, 54), height: 1.05, fontWeight: FontWeight.w800)),
            ),
          ),
        ]),
      ),
      if (options.showMark)
        Text('Absorb', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: p.dim)),
    ]);
  }

  Widget _hero(AppLocalizations l, _Palette p, double size) {
    return Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
      Text(_total(),
          style: TextStyle(fontSize: size, height: 1.0, fontWeight: FontWeight.w800, color: p.accent)),
      const SizedBox(width: 8),
      Flexible(
        child: Text(_hoursLabel(l),
            maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: size * 0.22 + 2, color: p.dim)),
      ),
    ]);
  }

  bool get _splitShown => options.showSplit && review.listeningSeconds > 0 && review.readingSeconds > 0;

  Widget _split(AppLocalizations l, _Palette p) {
    final total = review.totalSeconds;
    final listenFlex = math.max(1, (review.listeningSeconds * 1000 / total).round());
    final readFlex = math.max(1, 1000 - listenFlex);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(3),
        child: SizedBox(
          height: 6,
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(flex: listenFlex, child: ColoredBox(color: p.accent)),
            const SizedBox(width: 2),
            Expanded(flex: readFlex, child: ColoredBox(color: p.text.withValues(alpha: 0.45))),
          ]),
        ),
      ),
      const SizedBox(height: 6),
      Text(
        '${l.yirListened} ${_duration(l, review.listeningSeconds)}   ${l.statsYearRead} ${_duration(l, review.readingSeconds)}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 11, color: p.dim),
      ),
    ]);
  }

  Widget _tile(_Palette p, String value, String label) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: p.tile, borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value, maxLines: 1, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          ),
          Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 10.5, color: p.dim)),
        ],
      ),
    );
  }

  Widget _tiles(AppLocalizations l, _Palette p, {required bool all}) {
    final top = review.topBar;
    final tiles = [
      review.showsFinished
          ? _tile(p, '${review.booksFinished}', l.yirBooksFinished)
          : _tile(p, '${review.booksOpened}', l.yirBooks),
      _tile(p, '${review.activeDays}', l.yirDaysActive),
      if (all) _tile(p, l.yirDays(review.longestStreak), l.yirLongestStreak),
      if (all) _tile(p, top == null ? '' : _barName(l, top), _topBarLabel(l)),
    ];
    return Column(children: [
      for (var i = 0; i < tiles.length; i += 2) ...[
        if (i > 0) const SizedBox(height: 8),
        Row(children: [
          Expanded(child: tiles[i]),
          const SizedBox(width: 8),
          Expanded(child: tiles[i + 1]),
        ]),
      ],
    ]);
  }

  Widget _bookRow(AppLocalizations l, _Palette p, YearBook book, {int? rank, required double size}) {
    return Row(children: [
      if (rank != null)
        SizedBox(
          width: 20,
          child: Text('$rank', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: p.dim)),
        ),
      ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: SizedBox(width: size, height: size, child: cover(book.id)),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(book.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            if (book.authors.isNotEmpty)
              Text(book.authors.join(', '),
                  maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: p.dim)),
          ],
        ),
      ),
      const SizedBox(width: 8),
      Text(_duration(l, book.seconds), style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: p.accent)),
    ]);
  }

  Widget _label(_Palette p, String text) => Text(text.toUpperCase(),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontSize: 10, letterSpacing: 1.2, fontWeight: FontWeight.w700, color: p.dim));

  Widget _authors(AppLocalizations l, _Palette p, int limit) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _label(p, l.yirTopAuthors),
      const SizedBox(height: 6),
      for (final a in review.topAuthors.take(limit))
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(children: [
            Expanded(
              child: Text(a.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(width: 8),
            Text(_duration(l, a.seconds), style: TextStyle(fontSize: 12, color: p.dim)),
          ]),
        ),
    ]);
  }

  Widget _highlights(AppLocalizations l, _Palette p) {
    final top = review.topBooks.isEmpty ? null : review.topBooks.first;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _heading(l, p),
        const Spacer(),
        _hero(l, p, _s(60, 84)),
        if (_splitShown) ...[
          const SizedBox(height: 10),
          _split(l, p),
        ],
        const Spacer(),
        _tiles(l, p, all: true),
        if (_tall && top != null) ...[
          const SizedBox(height: 20),
          _label(p, l.yirTopBook),
          const SizedBox(height: 8),
          _bookRow(l, p, top, size: 56),
        ],
        if (_tall && review.topAuthors.isNotEmpty) ...[
          const SizedBox(height: 18),
          _authors(l, p, 3),
        ],
      ]),
    );
  }

  Widget _covers(AppLocalizations l, _Palette p, List<String> ids) {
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
            colors: [p.bottom.withValues(alpha: 0), p.bottom.withValues(alpha: 0.9), p.bottom],
            stops: const [0.3, 0.72, 1],
          ),
        ),
      ),
      Positioned(
        left: 22,
        right: 22,
        bottom: 20,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          _heading(l, p),
          const SizedBox(height: 4),
          Text(
            '${_booksLine(l)}   ${_total()} ${_hoursLabel(l)}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: p.dim),
          ),
        ]),
      ),
    ]);
  }

  Widget _topBooks(AppLocalizations l, _Palette p) {
    final books = review.topBooks.take(_tall ? 7 : 4).toList();
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _heading(l, p),
        const SizedBox(height: 4),
        Text(
          '${_total()} ${_hoursLabel(l)}   ${_booksLine(l)}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 12, color: p.dim),
        ),
        SizedBox(height: _s(10, 18)),
        _label(p, l.yirLayoutTopBooks),
        const SizedBox(height: 8),
        Expanded(
          child: Column(children: [
            for (var i = 0; i < books.length; i++)
              Expanded(child: _bookRow(l, p, books[i], rank: i + 1, size: _s(40, 50))),
            // Keeps a short list at the top instead of spreading it out.
            for (var i = books.length; i < (_tall ? 7 : 4); i++) const Expanded(child: SizedBox.shrink()),
          ]),
        ),
      ]),
    );
  }

  Widget _months(BuildContext context, AppLocalizations l, _Palette p) {
    final most = review.bars.fold<int>(0, math.max);
    final top = review.topBar;
    final days = review.span.bars;
    final monthly = review.span.period == ReviewPeriod.month;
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
                        color: i == top ? p.accent : p.text.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(monthly ? 2.5 : 4),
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
                            maxLines: 1, style: TextStyle(fontSize: 9.5, color: p.dim)),
                      ),
              ),
            ]),
          ),
        ),
    ]);
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _heading(l, p),
        SizedBox(height: _s(6, 14)),
        _hero(l, p, _s(34, 48)),
        SizedBox(height: _s(12, 22)),
        Expanded(child: bars),
        if (top != null) ...[
          const SizedBox(height: 10),
          Text(
            '${_topBarLabel(l)}: ${_barName(l, top)}, ${_duration(l, review.bars[top])}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ],
        if (_tall) ...[
          const SizedBox(height: 16),
          _tiles(l, p, all: false),
          if (review.topAuthors.isNotEmpty) ...[
            const SizedBox(height: 18),
            _authors(l, p, 4),
          ],
        ],
      ]),
    );
  }
}
