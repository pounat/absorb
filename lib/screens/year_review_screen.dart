import 'dart:io';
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
import '../services/year_review.dart';
import '../utils/app_platform.dart';
import '../utils/share_origin.dart';
import '../widgets/absorb_page_header.dart';
import '../widgets/expressive.dart';
import '../widgets/overlay_toast.dart';
import '../widgets/settings_tiles.dart';
import '../widgets/year_review_card.dart';

/// A year in review as a picture to share, with the reader's pick of layout,
/// shape, color and what counts.
class YearReviewScreen extends StatefulWidget {
  final int year;

  const YearReviewScreen({super.key, required this.year});

  @override
  State<YearReviewScreen> createState() => _YearReviewScreenState();
}

class _YearReviewScreenState extends State<YearReviewScreen> {
  static const _prefsKey = 'year_review_card';
  static const _shortBookMinutes = [0, 30, 60, 120];

  final _cardKey = GlobalKey();
  late int _year = widget.year;
  YearCardOptions _options = const YearCardOptions();
  YearReviewSource? _source;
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
    } catch (_) {}
    if (mounted) _load(_year);
  }

  Future<void> _load(int year) async {
    final generation = ++_generation;
    setState(() {
      _year = year;
      _loading = true;
    });
    // Books taken off this year's finished list stay off the picture too.
    final hidden = year == DateTime.now().year ? context.read<LibraryProvider?>()?.yearHiddenIds : null;
    var source = await context.read<AuthProvider>().apiService?.yearReviewSource(year);
    if (!mounted || generation != _generation) return;
    if (source != null && hidden != null && hidden.isNotEmpty) source = source.withoutFinished(hidden);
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
      final file = File('${dir.path}/absorb-$_year-${_options.layout.name}.png');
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
    final thisYear = DateTime.now().year;
    final source = _source;
    final review = source == null ? null : buildYearReview(source, _filterFor(source));

    Widget body;
    if (_loading) {
      body = const Center(child: AdaptiveSpinner(strokeWidth: 2));
    } else if (source == null || api == null) {
      body = Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(l.yirLoadFailed(_year), style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: 8),
          TextButton(onPressed: () => _load(_year), child: Text(l.retry)),
        ]),
      );
    } else {
      final card = review == null || review.isEmpty
          ? null
          : ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: FittedBox(
                child: RepaintBoundary(
                  key: _cardKey,
                  child: YearReviewCard(
                    review: review,
                    options: _options,
                    appColor: cs.primary,
                    cover: (id) => _cover(api, cs, id),
                  ),
                ),
              ),
            );
      final preview = Column(mainAxisSize: MainAxisSize.min, children: [
        if (card == null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: Text(l.yirNothing(_year),
                textAlign: TextAlign.center, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          )
        else ...[
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: _options.shape == YearCardShape.tall ? 300 : 420),
            child: card,
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: _sharing ? null : _share,
            icon: Icon(AppPlatform.isDesktop ? Icons.download_rounded : Icons.ios_share_rounded, size: 18),
            label: Text(AppPlatform.isDesktop ? l.yirSavePicture : l.yirShare),
          ),
        ],
        if (source.missingWeeks > 0) ...[
          const SizedBox(height: 12),
          Text(l.yirMissingWeeks,
              textAlign: TextAlign.center, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
          TextButton(onPressed: () => _load(_year), child: Text(l.retry)),
        ],
      ]);
      final options = Column(mainAxisSize: MainAxisSize.min, children: _optionGroups(context, source));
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
        return ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 32), children: [
          Center(child: preview),
          const SizedBox(height: 20),
          options,
        ]);
      });
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 8, 0),
            child: Row(children: [
              Expanded(child: AbsorbPageHeader(title: l.statsYearReview, padding: EdgeInsets.zero)),
              DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: _year,
                  isDense: true,
                  borderRadius: BorderRadius.circular(12),
                  style: tt.bodyMedium?.copyWith(color: cs.onSurface),
                  items: [
                    for (var y = thisYear; y >= thisYear - 6; y--) DropdownMenuItem(value: y, child: Text('$y')),
                  ],
                  onChanged: (y) {
                    if (y != null && y != _year) _load(y);
                  },
                ),
              ),
              IconButton(
                icon: Icon(Icons.close_rounded, color: cs.onSurfaceVariant),
                onPressed: () => Navigator.pop(context),
              ),
            ]),
          ),
          Expanded(child: body),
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
      minBookSeconds: chosen.minBookSeconds,
      podcasts: chosen.podcasts,
    );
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

  Widget _title(BuildContext context, String text, {String? help}) {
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

  List<Widget> _optionGroups(BuildContext context, YearReviewSource source) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    final o = _options;
    return [
      SettingsGroup(children: [
        _title(context, l.yirLayout),
        _choices<YearCardLayout>([
          (YearCardLayout.highlights, l.yirLayoutHighlights),
          (YearCardLayout.covers, l.yirLayoutCovers),
          (YearCardLayout.topBooks, l.yirLayoutTopBooks),
          (YearCardLayout.months, l.yirLayoutMonths),
        ], o.layout, (v) => _set(o.copyWith(layout: v))),
        _title(context, l.yirShape),
        _choices<YearCardShape>([
          (YearCardShape.square, l.yirShapeSquare),
          (YearCardShape.tall, l.yirShapeTall),
        ], o.shape, (v) => _set(o.copyWith(shape: v))),
      ]),
      SettingsGroup(children: [
        _title(context, l.yirColor),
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
            ]),
          ),
        ),
        SettingsSwitchTile(
          title: l.yirLightBackground,
          value: o.light,
          onChanged: (v) => _set(o.copyWith(light: v)),
        ),
      ]),
      SettingsGroup(label: l.yirShow, children: [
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
      ]),
      SettingsGroup(children: [
        if (source.hasReading) ...[
          _title(context, l.yirCount),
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
        _title(context, l.yirShortBooks, help: l.yirShortBooksHelp),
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
      ]),
    ];
  }
}
