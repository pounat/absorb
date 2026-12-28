import 'dart:async';

import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';

import '../l10n/app_localizations.dart';
import '../services/api_service.dart';
import '../services/home_widget_service.dart';
import '../services/player_settings.dart';
import '../services/server_backend.dart';
import '../utils/app_platform.dart';
import '../utils/widget_options.dart';
import '../widgets/overlay_toast.dart';
import '../widgets/reduce_motion.dart';
import '../widgets/settings_tiles.dart';

typedef PlacedWidget = ({int id, WidgetKind kind});

/// The Continue and Stats widgets on the home screen, or null when Android
/// could not be asked.
Future<List<PlacedWidget>?> placedOptionWidgets() async {
  if (!AppPlatform.isAndroid) return const [];
  try {
    final placed = <PlacedWidget>[];
    for (final w in await HomeWidget.getInstalledWidgets()) {
      final id = w.androidWidgetId;
      final kind = WidgetKind.fromClassName(w.androidClassName);
      if (id != null && kind != null) placed.add((id: id, kind: kind));
    }
    return placed;
  } catch (e) {
    debugPrint('[WidgetSettings] could not list widgets: $e');
    return null;
  }
}

Future<String?> _readString(String key) async {
  try {
    final v = await HomeWidget.getWidgetData<Object>(key);
    return v is String ? v : null;
  } catch (e) {
    debugPrint('[WidgetSettings] could not read $key: $e');
    return null;
  }
}

/// The goals that are on: `daily`, `weekly`, `monthly`, and `year` for the
/// book goal set here or on the server.
Future<Set<String>> _goalsOn() async {
  final on = <String>{};
  try {
    for (final p in PlayerSettings.statsGoalPeriods) {
      if (await PlayerSettings.getStatsGoalMinutesFor(p) > 0) on.add(p);
    }
    // On BookOrbit only the server's goal counts, which the saved widget value below holds.
    if (!ServerBackend.active.isBookOrbit && await PlayerSettings.getStatsBookGoal() > 0) on.add('year');
  } catch (e) {
    debugPrint('[WidgetSettings] could not read goals: $e');
  }
  if (!on.contains('year')) {
    try {
      final saved = await HomeWidget.getWidgetData<Object>('widget_stats_year_goal');
      if (saved is num && saved > 0) on.add('year');
    } catch (_) {}
  }
  return on;
}

String _kindTitle(AppLocalizations l, WidgetKind kind) => switch (kind) {
      WidgetKind.continueBook => l.widgetSettingsContinueTitle,
      WidgetKind.stats => l.widgetSettingsStatsTitle,
    };

String _cornerLabel(AppLocalizations l, String corner) => switch (corner) {
      playCornerTopLeft => l.widgetSettingsTopLeft,
      playCornerBottomLeft => l.widgetSettingsBottomLeft,
      playCornerBottomRight => l.widgetSettingsBottomRight,
      _ => l.widgetSettingsTopRight,
    };

String _layoutLabel(AppLocalizations l, String layout) => switch (layout) {
      continueLayoutSingle => l.widgetLayoutSingle,
      continueLayoutFeatured => l.widgetLayoutFeatured,
      continueLayoutList => l.widgetLayoutList,
      continueLayoutRow => l.widgetLayoutRow,
      _ => l.widgetLayoutAuto,
    };

String _smallLabel(AppLocalizations l, String choice) => switch (choice) {
      'today' => l.statsToday,
      'streak' => l.widgetDayStreak,
      'books' => l.statsBooksThisYear,
      'goal_daily' => l.statsDailyGoal,
      'goal_weekly' => l.statsWeeklyGoal,
      'goal_monthly' => l.statsMonthlyGoal,
      'goal_year' => l.statsBookChallengeTitle,
      _ => l.statsThisWeek,
    };

/// A check on the picked row in the accent, faded in and out.
Widget _check(BuildContext context, bool on) => AnimatedOpacity(
      opacity: on ? 1 : 0,
      duration: paced(const Duration(milliseconds: 180)),
      curve: Curves.easeOutCubic,
      child: Icon(Icons.check_rounded, color: Theme.of(context).colorScheme.primary),
    );

/// A short line under a group.
Widget _note(BuildContext context, String text) {
  final cs = Theme.of(context).colorScheme;
  final tt = Theme.of(context).textTheme;
  return Transform.translate(
    offset: const Offset(0, -12),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(28, 0, 28, 8),
      child: Text(text, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.3)),
    ),
  );
}

/// One placed widget's options: which book and what else the Continue
/// widget shows, or what the small Stats widget shows.
class WidgetSettingsScreen extends StatefulWidget {
  final int appWidgetId;
  final WidgetKind kind;

  const WidgetSettingsScreen({super.key, required this.appWidgetId, required this.kind});

  static const routeName = 'widget-settings';

  /// The page as a route, named so a second one can take an open one's place.
  static Route<void> route(int appWidgetId, WidgetKind kind) => MaterialPageRoute<void>(
        settings: const RouteSettings(name: routeName),
        builder: (_) => WidgetSettingsScreen(appWidgetId: appWidgetId, kind: kind),
      );

  @override
  State<WidgetSettingsScreen> createState() => _WidgetSettingsScreenState();
}

class _WidgetSettingsScreenState extends State<WidgetSettingsScreen> with WidgetsBindingObserver {
  bool _loaded = false;
  ContinueWidgetOptions _continue = const ContinueWidgetOptions();
  StatsWidgetOptions _stats = const StatsWidgetOptions();
  List<WidgetBookChoice> _books = const [];
  Set<String> _goals = const {};
  Future<void> _saving = Future.value();
  bool _gone = false;

  String get _key => widgetOptionsKey(widget.appWidgetId);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Back in the app: read what is saved again, after any save still on its
  // way, so this page never shows or saves picks from before.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _queue(_load);
  }

  Future<void> _load() async {
    final raw = await _readString(_key);
    if (!mounted) return;
    if (widget.kind == WidgetKind.continueBook) {
      _continue = ContinueWidgetOptions.parse(raw);
      _books = parseWidgetBookChoices(await _readString('widget_books'));
    } else {
      _stats = StatsWidgetOptions.parse(raw);
      _goals = await _goalsOn();
    }
    if (mounted) setState(() => _loaded = true);
  }

  void _setContinue(ContinueWidgetOptions next) {
    setState(() => _continue = next);
    _queue(() => _write(next.encode(), continueOptions: next));
  }

  void _setStats(StatsWidgetOptions next) {
    setState(() => _stats = next);
    _queue(() => _write(next.encode()));
  }

  // One save at a time, in the order they were made.
  void _queue(Future<void> Function() save) {
    _saving = _saving.then((_) => save()).catchError((Object e) {
      debugPrint('[WidgetSettings] save failed: $e');
    });
  }

  Future<void> _write(String encoded, {ContinueWidgetOptions? continueOptions}) async {
    if (_gone) return;
    final placed = await placedOptionWidgets();
    if (placed != null && !placed.any((w) => w.id == widget.appWidgetId)) {
      _gone = true;
      if (!mounted) return;
      showOverlayToast(context, AppLocalizations.of(context)!.widgetSettingsGone, icon: Icons.widgets_outlined);
      Navigator.of(context).maybePop();
      return;
    }
    try {
      await HomeWidget.saveWidgetData<String>(_key, encoded);
      if (continueOptions != null) await _updatePinned(continueOptions, placed);
    } catch (e) {
      debugPrint('[WidgetSettings] could not save ${widget.appWidgetId}: $e');
      if (mounted) {
        showOverlayToast(context, AppLocalizations.of(context)!.sessionSaveFailed, icon: Icons.error_outline_rounded);
      }
      return;
    }
    await HomeWidgetService().redrawAndroidWidget(widget.kind);
  }

  Future<void> _updatePinned(ContinueWidgetOptions mine, List<PlacedWidget>? placed) async {
    List<ContinueWidgetOptions>? every;
    if (placed != null) {
      every = [];
      for (final w in placed) {
        if (w.kind != WidgetKind.continueBook) continue;
        every.add(w.id == widget.appWidgetId ? mine : ContinueWidgetOptions.parse(await _readString(widgetOptionsKey(w.id))));
      }
    }
    final saved = await _readString(widgetPinnedKey);
    final next = pinnedAfterChange(saved: saved, mine: mine, everyWidget: every);
    if (next != (saved ?? '')) await HomeWidget.saveWidgetData<String>(widgetPinnedKey, next);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return SettingsPage(
      title: _kindTitle(l, widget.kind),
      child: AnimatedSwitcher(
        duration: paced(const Duration(milliseconds: 220)),
        child: !_loaded
            ? const SizedBox(key: ValueKey('loading'), height: 120)
            : Column(
                key: const ValueKey('loaded'),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: widget.kind == WidgetKind.continueBook ? _continueGroups(l) : _statsGroups(l),
              ),
      ),
    );
  }

  List<Widget> _continueGroups(AppLocalizations l) {
    final o = _continue;
    final pickedShown = o.picked && _books.any((b) => b.key == o.book);
    return [
      SettingsGroup(
        label: l.widgetSettingsBook,
        children: [
          SettingsTile(
            title: l.widgetSettingsMostRecent,
            subtitle: l.widgetSettingsMostRecentSubtitle,
            trailing: _check(context, !pickedShown),
            onTap: () => _setContinue(_continue.copyWith(book: ContinueWidgetOptions.recent)),
          ),
          for (final b in _books)
            SettingsTile(
              title: b.title,
              subtitle: b.author.isEmpty ? null : b.author,
              trailing: _check(context, pickedShown && b.key == o.book),
              onTap: () => _setContinue(_continue.copyWith(book: b.key)),
            ),
        ],
      ),
      _note(context, _books.isEmpty ? l.widgetSettingsNoBooks : l.widgetSettingsBookNote),
      SettingsGroup(
        label: l.widgetSettingsLayout,
        children: [
          for (final c in continueLayouts)
            SettingsTile(
              title: _layoutLabel(l, c),
              subtitle: c == continueLayoutAuto ? l.widgetLayoutAutoSubtitle : null,
              trailing: _check(context, c == o.layout),
              onTap: () => _setContinue(_continue.copyWith(layout: c)),
            ),
        ],
      ),
      AnimatedSize(
        duration: paced(const Duration(milliseconds: 220)),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: AnimatedOpacity(
          opacity: o.showsPlayCorner ? 1 : 0,
          duration: paced(const Duration(milliseconds: 180)),
          curve: Curves.easeOutCubic,
          child: o.showsPlayCorner
              ? SettingsGroup(
                  label: l.widgetSettingsPlayButton,
                  children: [
                    for (final c in playCorners)
                      SettingsTile(
                        title: _cornerLabel(l, c),
                        trailing: _check(context, c == o.playCorner),
                        onTap: () => _setContinue(_continue.copyWith(playCorner: c)),
                      ),
                  ],
                )
              : const SizedBox(width: double.infinity),
        ),
      ),
      SettingsGroup(
        label: l.widgetSettingsShow,
        children: [
          SettingsSwitchTile(
            title: l.widgetSettingsChapterLeft,
            value: o.chapterLeft,
            onChanged: (v) => _setContinue(_continue.copyWith(chapterLeft: v)),
          ),
        ],
      ),
    ];
  }

  List<Widget> _statsGroups(AppLocalizations l) {
    final shown = _stats.shown(_goals);
    final choices = [
      for (final c in statsSmallChoices)
        if (!c.startsWith('goal_') || _goals.contains(c.substring(5))) c,
    ];
    return [
      SettingsGroup(
        label: l.widgetSettingsSmallShows,
        children: [
          for (final c in choices)
            SettingsTile(
              title: _smallLabel(l, c),
              trailing: _check(context, c == shown),
              onTap: () => _setStats(StatsWidgetOptions(small: c)),
            ),
        ],
      ),
      _note(context, l.widgetSettingsSmallNote),
    ];
  }
}

/// Settings > Media controls > Home screen widgets: the black widgets'
/// colors, then the placed Continue and Stats widgets, each opening its
/// options.
class HomeWidgetsScreen extends StatefulWidget {
  const HomeWidgetsScreen({super.key});

  @override
  State<HomeWidgetsScreen> createState() => _HomeWidgetsScreenState();
}

class _HomeWidgetsScreenState extends State<HomeWidgetsScreen> with WidgetsBindingObserver {
  bool _loaded = false;
  List<PlacedWidget> _placed = const [];
  Map<int, String?> _options = const {};
  List<WidgetBookChoice> _books = const [];
  Set<String> _goals = const {};
  String _colors = widgetColorsBlack;

  bool get _colorsShown => AppPlatform.isAndroid && widgetSystemColorsSupported(ApiService.deviceSdkInt);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Back from the home screen, where a widget may have been added or removed.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _load();
  }

  Future<void> _load() async {
    final placed = await placedOptionWidgets() ?? const <PlacedWidget>[];
    final options = <int, String?>{};
    for (final w in placed) {
      options[w.id] = await _readString(widgetOptionsKey(w.id));
    }
    final books = placed.any((w) => w.kind == WidgetKind.continueBook)
        ? parseWidgetBookChoices(await _readString('widget_books'))
        : const <WidgetBookChoice>[];
    final goals = placed.any((w) => w.kind == WidgetKind.stats) ? await _goalsOn() : const <String>{};
    final colors = await PlayerSettings.getWidgetColors();
    if (!mounted) return;
    setState(() {
      _colors = colors;
      _placed = placed;
      _options = options;
      _books = books;
      _goals = goals;
      _loaded = true;
    });
  }

  String _summary(AppLocalizations l, PlacedWidget w) {
    final raw = _options[w.id];
    if (w.kind == WidgetKind.stats) return _smallLabel(l, StatsWidgetOptions.parse(raw).shown(_goals));
    final o = ContinueWidgetOptions.parse(raw);
    final book = _books.where((b) => o.picked && b.key == o.book).firstOrNull?.title ?? l.widgetSettingsMostRecent;
    return '${_layoutLabel(l, o.layout)} \u00B7 $book';
  }

  void _setColors(String value) {
    if (value == _colors) return;
    setState(() => _colors = value);
    unawaited(PlayerSettings.setWidgetColors(value));
  }

  Future<void> _open(PlacedWidget w) async {
    await Navigator.of(context).push(WidgetSettingsScreen.route(w.id, w.kind));
    if (mounted) unawaited(_load());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return SettingsPage(
      title: l.homeScreenWidgets,
      child: AnimatedSwitcher(
        duration: paced(const Duration(milliseconds: 220)),
        child: !_loaded
            ? const SizedBox(key: ValueKey('loading'), height: 120)
            : Column(
                key: const ValueKey('loaded'),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_colorsShown) ...[
                    SettingsGroup(
                      label: l.widgetColorsLabel,
                      children: [
                        SettingsTile(
                          title: l.widgetColorsBlack,
                          trailing: _check(context, _colors == widgetColorsBlack),
                          onTap: () => _setColors(widgetColorsBlack),
                        ),
                        SettingsTile(
                          title: l.widgetColorsSystem,
                          trailing: _check(context, _colors == widgetColorsSystem),
                          onTap: () => _setColors(widgetColorsSystem),
                        ),
                      ],
                    ),
                    _note(context, l.widgetColorsNote),
                  ],
                  AnimatedSwitcher(
                    duration: paced(const Duration(milliseconds: 220)),
                    child: SettingsGroup(
                      key: ValueKey(_placed.isEmpty),
                      children: _placed.isEmpty
                          ? [
                              Padding(
                                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                                child: Text(l.homeScreenWidgetsNone,
                                    style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant, height: 1.35)),
                              ),
                            ]
                          : [
                              for (final w in _placed)
                                SettingsTile(
                                  icon: w.kind == WidgetKind.continueBook
                                      ? Icons.auto_stories_outlined
                                      : Icons.bar_chart_rounded,
                                  title: _kindTitle(l, w.kind),
                                  subtitle: _summary(l, w),
                                  trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                                  onTap: () => _open(w),
                                ),
                            ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
