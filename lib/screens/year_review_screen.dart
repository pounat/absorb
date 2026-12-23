import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/api_service.dart';
import '../services/player_settings.dart';
import '../services/scoped_prefs.dart';
import '../services/year_review.dart';
import '../utils/app_platform.dart';
import '../utils/share_origin.dart';
import '../widgets/absorb_page_header.dart';
import '../widgets/arrange_books_sheet.dart';
import '../widgets/color_wheel_picker.dart';
import '../widgets/expressive.dart';
import '../widgets/overlay_toast.dart';
import '../widgets/review_span_picker.dart';
import '../widgets/settings_tiles.dart';
import '../widgets/year_review_card.dart';
import '../utils/haptics.dart';
import '../widgets/reduce_motion.dart';

/// A week, month or year of listening and reading as a picture to share, with
/// the reader's pick of layout, shape, color and what counts.
class YearReviewScreen extends StatefulWidget {
  /// The days to open on. Without any it opens on the length shared last time,
  /// up to today.
  final ReviewSpan? span;

  const YearReviewScreen({super.key, this.span});

  @override
  State<YearReviewScreen> createState() => _YearReviewScreenState();
}

class _YearReviewScreenState extends State<YearReviewScreen> {
  static const _prefsKey = 'year_review_card';
  static const _periodKey = 'year_review_period';
  static const _ordersKey = 'year_review_book_orders';
  static const _shortBookMinutes = [0, 30, 60, 120];

  final _cardKey = GlobalKey();
  final _title = TextEditingController();
  ReviewSpan _span = ReviewSpan.past(ReviewPeriod.week, DateTime.now());
  final Map<ReviewSpan, YearReviewSource> _loaded = {};

  /// The first day of a week, as picked for Stats. 0 is Sunday.
  int _weekStart = 1;
  YearCardOptions _options = const YearCardOptions();
  YearReviewSource? _source;

  /// The reader's own order of books for each span they arranged.
  Map<String, List<String>> _orders = {};
  bool _loading = true;
  bool _sharing = false;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _options = YearCardOptions.decode(prefs.getString(_prefsKey));
      _title.text = _options.title;
      _weekStart = await PlayerSettings.getStatsWeekStart();
      _span = widget.span ??
          reviewSpansFor(
            ReviewPeriod.values.firstWhere((p) => p.name == prefs.getString(_periodKey),
                orElse: () => ReviewPeriod.week),
            DateTime.now(),
            _weekStart,
          ).first;
      final orders = await ScopedPrefs.getString(_ordersKey);
      if (orders != null) {
        _orders = (jsonDecode(orders) as Map<String, dynamic>)
            .map((span, keys) => MapEntry(span, (keys as List).cast<String>().toList()));
      }
    } catch (_) {}
    if (mounted) _load(_span);
  }

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  void _pick(ReviewSpan span) {
    if (span.period != _span.period) {
      SharedPreferences.getInstance()
          .then((p) => p.setString(_periodKey, span.period.name))
          .catchError((_) => false);
    }
    _load(span);
  }

  String get _orderKey {
    if (_span.rolling) return '${_span.period.name}-past';
    final from = _span.from;
    return '${_span.period.name}-${from.year}-${from.month}-${from.day}';
  }

  void _setOrder(List<String>? keys) {
    setState(() {
      final before = _orders.remove(_orderKey);
      if (keys == null) return;
      // Books the filters hide right now keep their place for later.
      _orders[_orderKey] = [...keys, ...?before?.where((k) => !keys.contains(k))];
      while (_orders.length > 40) {
        _orders.remove(_orders.keys.first);
      }
    });
    ScopedPrefs.setString(_ordersKey, jsonEncode(_orders)).catchError((_) {});
  }

  void _arrange(ApiService api, YearReview review) {
    ArrangeBooksSheet.show(
      context,
      books: arrangeYearBooks(review.books, YearBookOrder.mine, _orders[_orderKey] ?? const []),
      byTime: review.books,
      cover: (id) => _cover(api, Theme.of(context).colorScheme, id),
      onChanged: _setOrder,
    );
  }

  Future<void> _load(ReviewSpan span) async {
    final generation = ++_generation;
    final kept = _loaded[span];
    setState(() {
      _span = span;
      _loading = kept == null;
      if (kept != null) _source = kept;
    });
    if (kept != null) return;
    // Books taken off this year's finished list stay off the picture too.
    final thisYear = DateTime.now().year;
    final hidden = span.years.contains(thisYear) ? context.read<LibraryProvider?>()?.yearHiddenIds : null;
    var source = await context.read<AuthProvider>().apiService?.yearReviewSource(span);
    if (!mounted || generation != _generation) return;
    if (source != null && hidden != null && hidden.isNotEmpty) source = source.withoutFinished(hidden, thisYear);
    if (source != null && source.missingWeeks == 0) _loaded[span] = source;
    setState(() {
      _source = source;
      _loading = false;
    });
  }

  void _set(YearCardOptions options) {
    setState(() => _options = options);
    SharedPreferences.getInstance()
        .then((p) => p.setString(_prefsKey, options.encode()))
        .catchError((_) => false);
  }

  Future<void> _share() async {
    final l = AppLocalizations.of(context)!;
    setState(() => _sharing = true);
    try {
      final boundary = _cardKey.currentContext?.findRenderObject();
      if (boundary is! RenderRepaintBoundary) throw StateError('no card to draw');
      final image = await boundary.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (data == null) throw StateError('no picture data');
      final desktop = AppPlatform.isDesktop;
      final dir = (desktop ? await getDownloadsDirectory() : null) ?? await getTemporaryDirectory();
      final file = File('${dir.path}/absorb-$_fileDates-${_options.layout.name}.png');
      await file.writeAsBytes(data.buffer.asUint8List(), flush: true);
      if (!mounted) return;
      if (desktop) {
        showOverlayToast(context, l.yirSaved, icon: Icons.download_done_rounded);
      } else {
        await Share.shareXFiles([XFile(file.path)], sharePositionOrigin: shareOriginFor(context));
      }
    } catch (e) {
      debugPrint('[YearReview] picture failed: $e');
      if (mounted) showOverlayToast(context, l.yirPictureFailed, icon: Icons.error_outline_rounded);
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  String get _fileDates {
    if (_span.wholeYear != null) return '${_span.wholeYear}';
    String day(DateTime d) => '${d.year}-${'${d.month}'.padLeft(2, '0')}-${'${d.day}'.padLeft(2, '0')}';
    return '${day(_span.from)}-to-${day(_span.last)}';
  }

  Widget _cover(ApiService api, ColorScheme cs, String bookId) {
    final blank = ColoredBox(color: cs.surfaceContainerHighest);
    if (bookId.isEmpty) return blank;
    return CachedNetworkImage(
      imageUrl: api.getCoverUrl(bookId, width: 400),
      fit: BoxFit.cover,
      fadeInDuration: Duration.zero,
      placeholder: (_, __) => blank,
      errorWidget: (_, __, ___) => blank,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final api = context.watch<AuthProvider>().apiService;
    final source = _source;
    final review = source == null ? null : buildYearReview(source, _filterFor(source));
    final order = review == null ? YearBookOrder.time : _orderFor(review);

    Widget body;
    final String shown;
    if (_loading && source == null) {
      shown = 'loading';
      body = const Center(child: AdaptiveSpinner(strokeWidth: 2));
    } else if (source == null || api == null) {
      shown = 'failed';
      body = Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(l.yirLoadFailedHere, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: 8),
          TextButton(onPressed: () => _load(_span), child: Text(l.retry)),
        ]),
      );
    } else {
      shown = 'ready';
      final card = review == null || review.isEmpty
          ? null
          : ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: FittedBox(
                child: RepaintBoundary(
                  key: _cardKey,
                  child: YearReviewCard(
                    review: review,
                    options: _options.copyWith(order: order),
                    books: arrangeYearBooks(review.books, order, _orders[_orderKey] ?? const []),
                    appColor: cs.primary,
                    cover: (id) => _cover(api, cs, id),
                  ),
                ),
              ),
            );
      final picture = card == null
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Text(l.yirNothingHere,
                  textAlign: TextAlign.center, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            )
          : ConstrainedBox(
              constraints: BoxConstraints(
                  maxWidth: _options.layout == YearCardLayout.custom
                      ? 360
                      : _options.shape == YearCardShape.tall
                          ? 300
                          : 420),
              child: AnimatedSize(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: card,
              ),
            );
      final below = Column(mainAxisSize: MainAxisSize.min, children: [
        if (card != null) ...[
          const SizedBox(height: 14),
          // A long label in large text makes the button smaller, not cut off.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: FilledButton.icon(
              onPressed: _sharing || _loading ? null : _share,
              icon: Icon(AppPlatform.isDesktop ? Icons.download_rounded : Icons.ios_share_rounded, size: 18),
              label: Text(AppPlatform.isDesktop ? l.yirSavePicture : l.yirShare),
            ),
          ),
        ],
        if (source.missingWeeks > 0) ...[
          const SizedBox(height: 12),
          Text(l.yirMissingWeeks,
              textAlign: TextAlign.center, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
          TextButton(onPressed: () => _load(_span), child: Text(l.retry)),
        ],
      ]);
      final preview = Column(mainAxisSize: MainAxisSize.min, children: [picture, below]);
      final options = Column(mainAxisSize: MainAxisSize.min, children: _optionGroups(context, source, api, review!, order));
      body = LayoutBuilder(builder: (context, box) {
        if (box.maxWidth >= 860) {
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(24, 16, 12, 32), child: Center(child: preview)),
            ),
            SizedBox(
              width: 420,
              child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(12, 8, 24, 32), child: options),
            ),
          ]);
        }
        if (card == null) {
          return ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 32), children: [
            Center(child: preview),
            const SizedBox(height: 20),
            options,
          ]);
        }
        return _ShrinkingPreview(picture: picture, below: below, options: options);
      });
      // The last picture stays, dimmed, until the next one is in.
      body = Stack(children: [
        Positioned.fill(
          child: IgnorePointer(
            ignoring: _loading,
            child: AnimatedOpacity(
              opacity: _loading ? 0.35 : 1,
              duration: const Duration(milliseconds: 220),
              child: body,
            ),
          ),
        ),
        if (_loading) const Positioned.fill(child: Center(child: AdaptiveSpinner(strokeWidth: 2))),
      ]);
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 8, 0),
            child: Row(children: [
              Expanded(child: AbsorbPageHeader(title: l.yirShareStats, padding: EdgeInsets.zero)),
              IconButton(
                icon: Icon(Icons.close_rounded, color: cs.onSurfaceVariant),
                onPressed: () => Navigator.pop(context),
              ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ReviewSpanPicker(span: _span, weekStart: _weekStart, onChanged: _pick),
            ),
          ),
          // The picture and its options fade in once they are loaded.
          Expanded(
            child: AnimatedSwitcher(
              duration: _still ? Duration.zero : paced(const Duration(milliseconds: 220)),
              switchInCurve: Curves.easeOutCubic,
              layoutBuilder: (current, previous) =>
                  Stack(fit: StackFit.expand, children: [...previous, if (current != null) current]),
              child: KeyedSubtree(key: ValueKey(shown), child: body),
            ),
          ),
        ]),
      ),
    );
  }

  /// A server with no reading time has nothing to split the count by, so a
  /// choice left over from another server is not held against it.
  YearReviewFilter _filterFor(YearReviewSource source) {
    final chosen = _options.filter;
    return YearReviewFilter(
      count: source.hasReading ? chosen.count : YearReviewCount.all,
      // Little time in a week or a month doesn't make it a short book.
      minBookSeconds: source.span.period == ReviewPeriod.year ? chosen.minBookSeconds : 0,
      podcasts: chosen.podcasts,
    );
  }

  /// Ratings picked earlier mean nothing where none of the books has one.
  YearBookOrder _orderFor(YearReview review) =>
      _options.order == YearBookOrder.rating && !review.books.any((b) => b.rating != null)
          ? YearBookOrder.time
          : _options.order;

  bool get _still => PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);

  /// Options that come and go with the layout slide in and out.
  Widget _when(bool shown, Widget Function() child) =>
      _grows(shown ? child() : const SizedBox(width: double.infinity));

  /// A group grows and shrinks as rows in it come and go.
  Widget _grows(Widget child) => AnimatedSize(
        duration: _still ? Duration.zero : paced(const Duration(milliseconds: 260)),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: child,
      );

  bool get _custom => _options.layout == YearCardLayout.custom;

  bool get _booksShown => switch (_options.layout) {
        YearCardLayout.covers || YearCardLayout.topBooks => true,
        YearCardLayout.highlights => _options.shape == YearCardShape.tall,
        YearCardLayout.months => false,
        YearCardLayout.custom => _options.shows(YearCardPart.books) || _options.shows(YearCardPart.covers),
      };

  bool get _numbersShown => switch (_options.layout) {
        YearCardLayout.highlights => true,
        YearCardLayout.months => _options.shape == YearCardShape.tall,
        YearCardLayout.custom => _options.shows(YearCardPart.numbers),
        YearCardLayout.covers || YearCardLayout.topBooks => false,
      };

  Widget _bookOrder(BuildContext context, ApiService api, YearReview review, YearBookOrder order) {
    final l = AppLocalizations.of(context)!;
    final several = review.books.length > 1;
    final counted = _custom && _options.shows(YearCardPart.books);
    return _when(
      _booksShown && several,
      () => SettingsGroup(children: [
        _heading(context, l.yirBookOrder),
        _choices<YearBookOrder>([
          (YearBookOrder.time, l.yirOrderTime),
          if (review.books.any((b) => b.rating != null)) (YearBookOrder.rating, l.yirOrderRating),
          (YearBookOrder.mine, l.yirOrderMine),
        ], order, (v) {
          _set(_options.copyWith(order: v));
          if (v == YearBookOrder.mine && _orders[_orderKey] == null) _arrange(api, review);
        }),
        if (order == YearBookOrder.mine)
          SettingsTile(
            title: l.yirArrangeBooks,
            icon: Icons.swap_vert_rounded,
            onTap: () => _arrange(api, review),
          ),
        if (counted) ...[
          _heading(context, l.yirHowManyBooks),
          _choices<int>([for (final n in yearCardBookCounts) (n, '$n')], _options.bookCount,
              (v) => _set(_options.copyWith(bookCount: v))),
        ],
      ]),
    );
  }

  Widget _partsList(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    final parts = _options.parts;
    String name(YearCardPart part) => switch (part) {
          YearCardPart.total => l.yirTotalTime,
          YearCardPart.numbers => l.yirNumbers,
          YearCardPart.chart => l.yirChart,
          YearCardPart.covers => l.yirLayoutCovers,
          YearCardPart.books => l.yirLayoutTopBooks,
          YearCardPart.authors => l.yirTopAuthors,
        };
    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      padding: EdgeInsets.zero,
      itemCount: parts.length,
      onReorderStart: (_) => Haptics.medium(),
      onReorder: (from, to) {
        final next = [...parts];
        final moved = next.removeAt(from);
        next.insert(to > from ? to - 1 : to, moved);
        _set(_options.copyWith(parts: next));
      },
      itemBuilder: (context, i) {
        final part = parts[i];
        return Material(
          key: ValueKey(part),
          color: Colors.transparent,
          child: Row(children: [
            ReorderableDragStartListener(
              index: i,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 12, 16),
                child: Icon(Icons.drag_handle_rounded, size: 20, color: cs.onSurfaceVariant),
              ),
            ),
            Expanded(child: Text(name(part), style: Theme.of(context).textTheme.bodyLarge)),
            Switch.adaptive(
              value: _options.shows(part),
              onChanged: (on) => _set(_options.copyWith(
                  hiddenParts: on ? ({..._options.hiddenParts}..remove(part)) : {..._options.hiddenParts, part})),
            ),
            const SizedBox(width: 12),
          ]),
        );
      },
    );
  }

  Widget _numberChoices(BuildContext context, YearReviewSource source) {
    final l = AppLocalizations.of(context)!;
    final yearly = source.span.period == ReviewPeriod.year;
    String name(YearCardNumber number) => switch (number) {
          YearCardNumber.finished => l.yirBooksFinished,
          YearCardNumber.days => l.yirDaysActive,
          YearCardNumber.streak => l.yirLongestStreak,
          YearCardNumber.busiest => yearly ? l.yirTopMonth : l.yirTopDay,
          YearCardNumber.average => l.yirDailyAverage,
          YearCardNumber.sessions => l.yirSessions,
        };
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Wrap(spacing: 8, runSpacing: 4, children: [
          for (final number in YearCardNumber.values)
            FilterChip(
              label: Text(name(number)),
              selected: _options.numbers.contains(number),
              showCheckmark: false,
              onSelected: (on) => _set(_options.copyWith(
                  numbers: on ? {..._options.numbers, number} : ({..._options.numbers}..remove(number)))),
            ),
        ]),
      ),
    );
  }

  Future<void> _pickColor() async {
    final l = AppLocalizations.of(context)!;
    var picked = Color(_options.customColor);
    final save = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.yirColor),
        content: SizedBox(
          width: 300,
          child: ColorWheelPicker(initialColor: picked, onChanged: (c) => picked = c),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.save)),
        ],
      ),
    );
    if (save != true || !mounted) return;
    _set(_options.copyWith(
        color: yearCardColors.length, customColor: picked.withValues(alpha: 1).toARGB32()));
  }

  Widget _choices<T>(List<(T, String)> items, T selected, ValueChanged<T> onPick) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Wrap(spacing: 8, runSpacing: 4, children: [
          for (final (value, label) in items)
            ChoiceChip(
              label: Text(label),
              selected: value == selected,
              showCheckmark: false,
              onSelected: (_) => onPick(value),
            ),
        ]),
      ),
    );
  }

  Widget _heading(BuildContext context, String text, {String? help}) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(text, style: tt.titleSmall),
          if (help != null) Text(help, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
        ]),
      ),
    );
  }

  List<Widget> _optionGroups(
      BuildContext context, YearReviewSource source, ApiService api, YearReview review, YearBookOrder order) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    final o = _options;
    final counts = (source.hasReading, source.hasPodcasts, source.span.period == ReviewPeriod.year);
    return [
      _grows(SettingsGroup(children: [
        _heading(context, l.yirLayout),
        _choices<YearCardLayout>([
          (YearCardLayout.highlights, l.yirLayoutHighlights),
          (YearCardLayout.covers, l.yirLayoutCovers),
          (YearCardLayout.topBooks, l.yirLayoutTopBooks),
          (YearCardLayout.months, source.span.period == ReviewPeriod.year ? l.yirLayoutMonths : l.yirLayoutDays),
          (YearCardLayout.custom, l.custom),
        ], o.layout, (v) => _set(o.copyWith(layout: v))),
        // A custom picture is as tall as what is on it.
        if (!_custom) ...[
          _heading(context, l.yirShape),
          _choices<YearCardShape>([
            (YearCardShape.square, l.yirShapeSquare),
            (YearCardShape.tall, l.yirShapeTall),
          ], o.shape, (v) => _set(o.copyWith(shape: v))),
        ],
      ])),
      _when(
        _custom,
        () => SettingsGroup(children: [
          _heading(context, l.yirParts, help: l.yirPartsHint),
          _partsList(context),
        ]),
      ),
      _when(
        _numbersShown,
        () => SettingsGroup(children: [
          _heading(context, l.yirNumbers),
          _numberChoices(context, source),
        ]),
      ),
      _bookOrder(context, api, review, order),
      // Rows in the middle come and go here, so each set of rows is its own
      // group: it is laid out anew and the size change is the only thing moving.
      _grows(SettingsGroup(key: ValueKey(o.layout != YearCardLayout.covers), children: [
        _heading(context, l.yirColor),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Wrap(spacing: 10, runSpacing: 8, children: [
              for (var i = 0; i < yearCardColors.length; i++)
                Tooltip(
                  message: i == 0 ? l.yirColorApp : '',
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => _set(o.copyWith(color: i)),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: yearCardColors[i] ?? cs.primary,
                        border: Border.all(
                          color: i == o.color ? cs.onSurface : Colors.transparent,
                          width: 2.5,
                        ),
                      ),
                    ),
                  ),
                ),
              Tooltip(
                message: l.custom,
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: _pickColor,
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: o.color == yearCardColors.length ? Color(o.customColor) : cs.surfaceContainerHighest,
                      border: Border.all(
                        color: o.color == yearCardColors.length ? cs.onSurface : Colors.transparent,
                        width: 2.5,
                      ),
                    ),
                    child: Icon(Icons.colorize_rounded,
                        size: 16,
                        color: o.color == yearCardColors.length
                            ? (ThemeData.estimateBrightnessForColor(Color(o.customColor)) == Brightness.dark
                                ? Colors.white
                                : Colors.black)
                            : cs.onSurfaceVariant),
                  ),
                ),
              ),
            ]),
          ),
        ),
        if (o.layout != YearCardLayout.covers) ...[
          _heading(context, l.yirBackground),
          _choices<YearCardBackground>([
            (YearCardBackground.color, l.yirBackgroundColor),
            (YearCardBackground.cover, l.yirBackgroundCover),
            (YearCardBackground.plain, l.yirBackgroundPlain),
          ], o.background, (v) => _set(o.copyWith(background: v))),
        ],
        SettingsSwitchTile(
          title: l.yirLightBackground,
          value: o.light,
          onChanged: (v) => _set(o.copyWith(light: v)),
        ),
      ])),
      _grows(SettingsGroup(label: l.yirShow, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: TextField(
            controller: _title,
            maxLength: 32,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l.yirOwnTitle,
              hintText: switch (source.span.period) {
                ReviewPeriod.week => l.yirWeekInReview,
                ReviewPeriod.month => l.yirMonthInReview,
                ReviewPeriod.year => l.statsYearReview,
              },
              counterText: '',
            ),
            onChanged: (v) => _set(_options.copyWith(title: v)),
          ),
        ),
        if (source.hasReading)
          SettingsSwitchTile(
            title: l.yirShowSplit,
            value: o.showSplit,
            onChanged: (v) => _set(o.copyWith(showSplit: v)),
          ),
        SettingsSwitchTile(
          title: l.yirShowMark,
          value: o.showMark,
          onChanged: (v) => _set(o.copyWith(showMark: v)),
        ),
      ])),
      _when(
        counts.$1 || counts.$2 || counts.$3,
        () => SettingsGroup(key: ValueKey(counts), children: [
        if (source.hasReading) ...[
          _heading(context, l.yirCount),
          _choices<YearReviewCount>([
            (YearReviewCount.all, l.yirCountAll),
            (YearReviewCount.listening, l.yirCountListening),
            (YearReviewCount.reading, l.yirCountReading),
          ], o.count, (v) => _set(o.copyWith(count: v))),
        ],
        if (source.hasPodcasts)
          SettingsSwitchTile(
            title: l.yirCountPodcasts,
            value: o.podcasts,
            onChanged: (v) => _set(o.copyWith(podcasts: v)),
          ),
        if (source.span.period == ReviewPeriod.year) ...[
        _heading(context, l.yirShortBooks, help: l.yirShortBooksHelp),
        _choices<int>([
          for (final minutes in _shortBookMinutes)
            (
              minutes,
              minutes == 0
                  ? l.yirShortOff
                  : minutes < 60
                      ? l.yirUnderMinutes(minutes)
                      : l.yirUnderHours(minutes ~/ 60),
            ),
        ], o.minBookMinutes, (v) => _set(o.copyWith(minBookMinutes: v))),
        ],
      ]),
      ),
    ];
  }
}

/// The picture over the options on a narrow screen. Scrolling down shrinks it
/// to a smaller size that stays in view, so what an option changes can still
/// be seen; back at the top it is full size again.
class _ShrinkingPreview extends StatefulWidget {
  const _ShrinkingPreview({required this.picture, required this.below, required this.options});

  final Widget picture;
  final Widget below;
  final Widget options;

  @override
  State<_ShrinkingPreview> createState() => _ShrinkingPreviewState();
}

class _ShrinkingPreviewState extends State<_ShrinkingPreview> {
  static const _top = 12.0;
  static const _gap = 20.0;
  static const _peek = 48.0;
  final _picture = GlobalKey();
  final _below = GlobalKey();
  double _pictureHeight = 0;
  double _belowHeight = 0;

  void _measure() {
    double height(GlobalKey key) {
      final box = key.currentContext?.findRenderObject();
      return box is RenderBox && box.hasSize ? box.size.height : 0;
    }

    final picture = height(_picture);
    final below = height(_below);
    if ((picture - _pictureHeight).abs() > 0.5 || (below - _belowHeight).abs() > 0.5) {
      setState(() {
        _pictureHeight = picture;
        _belowHeight = below;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _measure();
    });
    final screen = MediaQuery.sizeOf(context);
    return LayoutBuilder(builder: (context, box) {
      // At the top the picture and the button under it fit on the screen,
      // with some of the options showing, however tall the picture is made
      // or however large the text is.
      final room = box.maxHeight - _top - _belowHeight - _PreviewHeader._under - _peek;
      // Scrolled down it is small enough to leave most of the screen to the
      // options, never so small it can't be made out.
      final least = math.min(_pictureHeight, math.max(120.0, box.maxHeight * 0.26));
      final most = math.max(least, math.min(_pictureHeight, room));
      return NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverPersistentHeader(
            pinned: true,
            delegate: _PreviewHeader(
              top: _top,
              pictureHeight: most,
              belowHeight: _belowHeight,
              least: least,
              width: screen.width - 32,
              color: Theme.of(context).scaffoldBackgroundColor,
              picture: KeyedSubtree(key: _picture, child: widget.picture),
              below: KeyedSubtree(key: _below, child: widget.below),
            ),
          ),
        ],
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, _gap - 8, 16, 32),
          children: [widget.options],
        ),
      );
    });
  }
}

class _PreviewHeader extends SliverPersistentHeaderDelegate {
  _PreviewHeader({
    required this.top,
    required this.pictureHeight,
    required this.belowHeight,
    required this.least,
    required this.width,
    required this.color,
    required this.picture,
    required this.below,
  });

  final double top;

  /// How tall the picture is shown at the top, where it is largest.
  final double pictureHeight;
  final double belowHeight;
  final double least;
  final double width;
  final Color color;
  final Widget picture;
  final Widget below;

  static const _under = 8.0;

  @override
  double get maxExtent => top + pictureHeight + belowHeight + _under;

  @override
  double get minExtent => top + least + belowHeight + _under;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    // Only the picture shrinks; the button under it stays to hand.
    final pictureShown = (pictureHeight - shrinkOffset).clamp(least, math.max(least, pictureHeight)).toDouble();
    return ColoredBox(
      color: color,
      child: Padding(
        padding: EdgeInsets.only(top: top, bottom: _under),
        child: Column(children: [
          SizedBox(
            height: pictureShown,
            child: FittedBox(
              fit: BoxFit.contain,
              alignment: Alignment.topCenter,
              child: SizedBox(width: width, child: Center(child: picture)),
            ),
          ),
          below,
        ]),
      ),
    );
  }

  @override
  bool shouldRebuild(_PreviewHeader old) =>
      old.pictureHeight != pictureHeight ||
      old.belowHeight != belowHeight ||
      old.least != least ||
      old.width != width ||
      old.color != color ||
      old.picture != picture ||
      old.below != below;
}
