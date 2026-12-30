import 'dart:async';
import '../services/native_tab_bar.dart';
import '../widgets/expressive.dart';
import 'dart:convert';
import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/api_service.dart';
import '../services/audio_player_service.dart';
import '../services/device_time_zone.dart';
import '../services/scoped_prefs.dart';
import '../services/user_account_service.dart';
import '../services/year_review.dart';
import '../utils/desktop_workspace.dart';
import '../utils/episode_key.dart';
import '../utils/stats_calendar.dart';
import '../utils/stats_streak.dart';
import '../widgets/absorb_page_header.dart';
import '../widgets/absorb_slider.dart';
import '../widgets/adaptive_modal.dart';
import '../widgets/finished_books_this_year_sheet.dart';
import '../widgets/stats_charts.dart';
import '../widgets/stats_tints.dart';
import '../widgets/day_sessions_sheet.dart';
import '../widgets/listening_session_card.dart';
import '../widgets/review_span_picker.dart';
import '../widgets/year_review_card.dart' show reviewBarName, reviewDuration;
import '../widgets/overlay_toast.dart';
import '../main.dart' show flatNotifier;
import '../widgets/cover_glow.dart';
import 'app_shell.dart';
import 'year_review_screen.dart';
import '../l10n/app_localizations.dart';

typedef _Split = ({double listening, double reading});

class StatsScreen extends StatefulWidget {
  /// Opened as a page of its own, with no tab to come back through, so the
  /// header carries a back arrow.
  final bool pushed;
  const StatsScreen({super.key, this.pushed = false});
  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen>
    with SingleTickerProviderStateMixin {
  Map<String, dynamic>? _stats;
  List<dynamic> _sessions = [];
  bool _isLoading = true;
  int _booksFinished = 0;
  int _episodesFinished = 0;
  int _booksFinishedThisYear = 0;
  int _episodesFinishedThisYear = 0;
  final Map<String, int> _goalMinutes = {
    for (final p in PlayerSettings.statsGoalPeriods) p: 0
  };
  int _bookGoal = 0;
  int _weekStart = 1;
  String _chartStyle = 'bar';
  int _chartRange = 7;
  List<String> _statsOrder = [];
  Set<String> _statsHidden = {};
  String? _selectedDayKey;
  // Which section owns the current day selection ('chart' or 'heatmap') so the
  // detail card only shows under the one that was tapped.
  String? _selectedSection;
  double _selectedDaySeconds = 0;
  double _timeSavedSeconds = 0;
  DateTime? _timeSavedSince;
  // Null until the length picked last time is read back.
  ReviewSpan? _yirSpan;
  Map<String, dynamic>? _yirData;
  bool _yirLoading = false;
  ReviewSpan? _yirLoadedSpan;
  int _yirGeneration = 0;
  final Map<ReviewSpan, Map<String, dynamic>> _yirKept = {};
  static const _kReviewPeriod = 'stats_review_period';
  // BookOrbit keeps listening and reading apart: 'all', 'listening' or
  // 'reading'.
  String _media = 'all';
  static const _kMedia = 'stats_media';
  ({String server, String phone})? _zoneMismatch;
  String? _zoneChecked;
  bool _zoneSaving = false;
  static const _kZoneDismissed = 'stats_zone_note_dismissed';
  late AnimationController _animController;

  // Recent sessions stays out of the reorderable sections: it loads more as
  // you scroll, so anything placed under it would never be reachable.
  static const _defaultSectionOrder = [
    'hero', 'goals', 'periods', 'activity', 'chart', 'heatmap', 'dayofweek', 'timeofday', 'top',
    'finished', 'sources', 'habits', 'yearreview',
  ];

  late Animation<double> _animValue;

  static const int _sessionsPerPage = 10;
  int _sessionsPage = 0;
  bool _hasMoreSessions = true;
  bool _isLoadingMoreSessions = false;
  final ScrollController _scrollController = ScrollController();
  StreamSubscription<int?>? _serverGoalSub;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));
    _animValue =
        CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic);
    _scrollController.addListener(_onScroll);
    PlayerSettings.settingsChanged.addListener(_onSettingsChanged);
    _serverGoalSub = YearBookGoalResult.saved.listen(_onServerGoalSaved);
    _loadStats();
    _loadGoalSettings();
    SharedPreferences.getInstance().then((prefs) {
      final media = prefs.getString(_kMedia);
      final period = ReviewPeriod.values.firstWhere((p) => p.name == prefs.getString(_kReviewPeriod),
          orElse: () => ReviewPeriod.year);
      if (!mounted) return;
      setState(() {
        if (media != null) _media = media;
        _yirSpan ??= reviewSpansFor(period, DateTime.now(), _weekStart).first;
      });
    });
  }

  void _setMedia(String media) {
    if (media == _media) return;
    setState(() {
      _media = media;
      _selectedDayKey = null;
      _selectedSection = null;
    });
    _animController
      ..reset()
      ..forward();
    SharedPreferences.getInstance().then((prefs) => prefs.setString(_kMedia, media));
  }

  /// The days the screen counts. On BookOrbit that is listening, reading or
  /// both, as picked at the top; elsewhere whatever the server sent.
  Map<String, dynamic> _countedDays(Map<String, dynamic> stats) {
    final bo = stats['bookOrbit'];
    if (bo is Map) {
      final picked = switch (_media) {
        'listening' => bo['listenDays'],
        'reading' => bo['readDays'],
        _ => null,
      };
      if (picked is Map<String, dynamic>) return picked;
    }
    return _extractDailyMap(stats);
  }

  Map<String, dynamic> _kindDays(Object? days) =>
      days is Map ? days.cast<String, dynamic>() : const {};

  /// On BookOrbit the account's yearly goal is the book goal, and a goal set
  /// on the device is not used.
  int get _bookGoalOrServer {
    if (_bookGoal > 0 && !context.read<AuthProvider>().isBookOrbit) return _bookGoal;
    final bo = _stats?['bookOrbit'];
    return bo is Map ? (bo['goalBooks'] as num?)?.toInt() ?? 0 : 0;
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    PlayerSettings.settingsChanged.removeListener(_onSettingsChanged);
    _serverGoalSub?.cancel();
    _scrollController.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 300) {
      _loadMoreSessions();
    }
  }

  Future<void> _loadMoreSessions() async {
    if (_isLoadingMoreSessions || !_hasMoreSessions) return;
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return;
    setState(() => _isLoadingMoreSessions = true);
    final nextPage = _sessionsPage + 1;
    final data = await api.getListeningSessions(
        page: nextPage, itemsPerPage: _sessionsPerPage);
    if (!mounted) return;
    final fetched = data?['sessions'] as List<dynamic>? ?? [];
    setState(() {
      if (fetched.isNotEmpty) {
        _sessions = [..._sessions, ...fetched];
        _sessionsPage = nextPage;
      }
      if (fetched.length < _sessionsPerPage) _hasMoreSessions = false;
      _isLoadingMoreSessions = false;
    });
  }

  void _onSettingsChanged() => _loadGoalSettings();

  void _onServerGoalSaved(int? books) {
    final bo = _stats?['bookOrbit'];
    if (!mounted || bo is! Map) return;
    setState(() => _stats = {
          ..._stats!,
          'bookOrbit': <String, dynamic>{...bo, 'goalBooks': books},
        });
  }

  Future<void> _loadGoalSettings() async {
    final minutes = <String, int>{
      for (final p in PlayerSettings.statsGoalPeriods)
        p: await PlayerSettings.getStatsGoalMinutesFor(p)
    };
    final books = await PlayerSettings.getStatsBookGoal();
    final weekStart = await PlayerSettings.getStatsWeekStart();
    final chartStyle = await PlayerSettings.getStatsChartStyle();
    final chartRange = await PlayerSettings.getStatsChartRange();
    final order = await PlayerSettings.getStatsSectionOrder();
    final hidden = await PlayerSettings.getStatsHiddenSections();
    final timeSaved = await PlayerSettings.getStatsTimeSaved();
    final timeSavedSince = await PlayerSettings.getStatsTimeSavedSince();
    if (!mounted) return;
    setState(() {
      if (chartStyle != _chartStyle || chartRange != _chartRange) {
        _selectedDayKey = null;
        _selectedSection = null;
      }
      _goalMinutes
        ..clear()
        ..addAll(minutes);
      _bookGoal = books;
      _weekStart = weekStart;
      _chartStyle = chartStyle;
      _chartRange = chartRange;
      _statsOrder = order;
      _statsHidden = hidden.toSet();
      _timeSavedSeconds = timeSaved;
      _timeSavedSince = timeSavedSince;
    });
  }

  void _pickReview(ReviewSpan span) {
    if (span.period != _yirSpan?.period) {
      SharedPreferences.getInstance().then((prefs) => prefs.setString(_kReviewPeriod, span.period.name));
    }
    _loadReview(span);
  }

  Future<void> _loadReview(ReviewSpan span) async {
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return;
    final generation = ++_yirGeneration;
    final kept = _yirKept[span];
    setState(() {
      _yirSpan = span;
      _yirLoading = kept == null;
      if (kept != null) {
        _yirData = kept;
        _yirLoadedSpan = span;
      }
    });
    if (kept != null) return;
    final data = await _reviewOf(api, span);
    if (!mounted || generation != _yirGeneration) return;
    if (data != null && data['missingWeeks'] == null) _yirKept[span] = data;
    setState(() {
      _yirData = data;
      _yirLoadedSpan = span;
      _yirLoading = false;
    });
  }

  /// The servers only add up whole years, so anything else is worked out from
  /// the sessions and put in the same shape.
  Future<Map<String, dynamic>?> _reviewOf(ApiService api, ReviewSpan span) async {
    final year = span.wholeYear;
    final thisYear = DateTime.now().year;
    final lib = context.read<LibraryProvider>();
    if (year != null) {
      // Books taken off this year's finished list are not counted, the same
      // as on the picture and under Books this year.
      final off = year == thisYear ? _hiddenFinishedIn(lib, year) : 0;
      final data = await api.getMyYearStats(year);
      final finished = data?['numBooksFinished'];
      if (data == null || off == 0 || finished is! num) return data;
      return {...data, 'numBooksFinished': max(0, finished.toInt() - off)};
    }
    final splits = _stats?['bookOrbit'] != null;
    final hidden = span.years.contains(thisYear) ? lib.yearHiddenIds : const <String>{};
    var source = await api.yearReviewSource(span);
    if (source == null) return null;
    if (hidden.isNotEmpty) source = source.withoutFinished(hidden, thisYear);
    final all = buildYearReview(source, const YearReviewFilter(podcasts: true));
    final books = source.hasPodcasts ? buildYearReview(source, const YearReviewFilter()) : all;
    final top = all.topBar;
    return {
      'totalListeningTime': all.listeningSeconds,
      if (splits) 'bookOrbitReadingTime': all.readingSeconds,
      if (splits) 'bookOrbitActiveDays': all.activeDays,
      'totalListeningSessions': all.sessions,
      'numBooksFinished': books.booksFinished,
      'numBooksListened': books.booksOpened,
      'booksWithCovers': [for (final b in books.books.take(30)) if (b.id.isNotEmpty) b.id],
      'topAuthors': [for (final a in books.topAuthors) {'name': a.name, 'time': a.seconds}],
      if (span.period == ReviewPeriod.year && top != null)
        'mostListenedMonth': {'month': span.bars[top].month - 1},
      if (span.period != ReviewPeriod.year && top != null) 'busiestDay': span.bars[top],
      if (span.period != ReviewPeriod.year && books.topBooks.isNotEmpty) 'topBook': books.topBooks.first.title,
      if (source.missingWeeks > 0) 'missingWeeks': source.missingWeeks,
    };
  }

  int _hiddenFinishedIn(LibraryProvider lib, int year) {
    var count = 0;
    for (final id in lib.yearHiddenIds) {
      final progress = lib.getProgressData(id);
      final at = progress?['finishedAt'];
      if (progress?['isFinished'] == true &&
          at is num &&
          DateTime.fromMillisecondsSinceEpoch(at.toInt()).year == year) {
        count++;
      }
    }
    return count;
  }

  bool get _audnext => _stats?['audnext'] == true;

  void _selectDay(String section, String key, double seconds) {
    setState(() {
      if (_selectedSection == section && _selectedDayKey == key) {
        _selectedSection = null;
        _selectedDayKey = null;
      } else {
        _selectedSection = section;
        _selectedDayKey = key;
        _selectedDaySeconds = seconds;
      }
    });
  }

  /// Detail card for the tapped day, scoped to [section] so it only appears
  /// under the chart or the heatmap — whichever was tapped. Animates in/out.
  Widget _dayDetailSlot(ColorScheme cs, TextTheme tt, String section) {
    final show = _selectedSection == section && _selectedDayKey != null;
    return AnimatedSize(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: show
          ? Padding(
              padding: const EdgeInsets.only(top: 12),
              child: _dayDetailCard(cs, tt),
            )
          : const SizedBox(width: double.infinity),
    );
  }

  Widget _dayDetailCard(ColorScheme cs, TextTheme tt) {
    final parts = _selectedDayKey!.split('-');
    final date = DateTime(
        int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final l = AppLocalizations.of(context)!;
    final dateLabel = '${_dayLabel(date, l)}, ${months[date.month - 1]} ${date.day}';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: cs.onSurface.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.onSurface.withValues(alpha: 0.06)),
      ),
      child: Row(children: [
        Expanded(
          child: InkWell(
            onTap: _audnext ? null : () => _showDaySessions(date),
            borderRadius: BorderRadius.circular(10),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: cs.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.calendar_today_rounded,
                    size: 16,
                    color: cs.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(dateLabel,
                          style: tt.bodyMedium?.copyWith(
                              color: cs.onSurface,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text(_formatDuration(_selectedDaySeconds),
                          style: tt.bodySmall?.copyWith(
                              color: cs.onSurface,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      if (!_audnext) Text(
                        l.statsViewSessions,
                        style: tt.labelSmall?.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!_audnext) Icon(
                  Icons.chevron_right_rounded,
                  color: cs.onSurfaceVariant.withValues(alpha: 0.55),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 6),
        InkWell(
          onTap: () => setState(() {
            _selectedSection = null;
            _selectedDayKey = null;
          }),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Icon(Icons.close_rounded,
                size: 16, color: cs.onSurface.withValues(alpha: 0.4)),
          ),
        ),
      ]),
    );
  }

  static const _kStats = 'cached_stats';
  static const _kSessions = 'cached_sessions';

  Future<void> _loadStats() async {
    final accountScope = UserAccountService().activeScopeKey;
    bool isActiveAccount() =>
        UserAccountService().activeScopeKey == accountScope;
    final api = context.read<AuthProvider>().apiService;
    final lib = context.read<LibraryProvider>();
    final prefs = await SharedPreferences.getInstance();
    final statsCacheKey = ScopedPrefs.keyForScope(accountScope, _kStats);
    final sessionsCacheKey = ScopedPrefs.keyForScope(accountScope, _kSessions);

    // The saved-by-speed counter banks while listening, so re-read it on
    // every load (incl. pull-to-refresh), not just at screen creation.
    final timeSaved = await PlayerSettings.getStatsTimeSaved();
    final timeSavedSince = await PlayerSettings.getStatsTimeSavedSince();
    if (!isActiveAccount()) return;
    if (mounted && (timeSaved != _timeSavedSeconds || timeSavedSince != _timeSavedSince)) {
      setState(() {
        _timeSavedSeconds = timeSaved;
        _timeSavedSince = timeSavedSince;
      });
    }

    // Load cached data first so the page renders immediately even offline.
    if (_isLoading) {
      final cachedStats = prefs.getString(statsCacheKey);
      final cachedSessions = prefs.getString(sessionsCacheKey);
      if (cachedStats != null) {
        final stats = jsonDecode(cachedStats) as Map<String, dynamic>;
        final sessions = cachedSessions != null
            ? (jsonDecode(cachedSessions) as List<dynamic>)
            : <dynamic>[];
        if (mounted) {
          setState(() {
            _stats = stats;
            _sessions = sessions;
            _booksFinished = lib.finishedBooksCount;
            _episodesFinished = lib.finishedEpisodesCount;
            _booksFinishedThisYear = lib.finishedBooksThisYearCount;
            _episodesFinishedThisYear = lib.finishedEpisodesThisYearCount;
            _isLoading = false;
          });
          _animController.reset();
          _animController.forward();
        }
      }
    }

    if (api == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    // Phase 1: load core stats from network and cache them.
    final stats = await api.getListeningStats();
    if (!mounted || !isActiveAccount()) return;
    final finishedBooks = lib.finishedBooksCount;
    final finishedEpisodes = lib.finishedEpisodesCount;
    final finishedBooksYear = lib.finishedBooksThisYearCount;
    final finishedEpisodesYear = lib.finishedEpisodesThisYearCount;

    if (stats != null) {
      prefs.setString(statsCacheKey, jsonEncode(stats));
    }

    if (stats != null) unawaited(_checkTimeZone(stats));
    if (mounted) {
      setState(() {
        _stats = stats ?? _stats; // keep cached if network failed
        _booksFinished = finishedBooks;
        _episodesFinished = finishedEpisodes;
        _booksFinishedThisYear = finishedBooksYear;
        _episodesFinishedThisYear = finishedEpisodesYear;
        _isLoading = false;
      });
      if (_animController.status != AnimationStatus.forward &&
          _animController.status != AnimationStatus.completed) {
        _animController.reset();
        _animController.forward();
      }
    }

    if (api.isAudnext) return;
    // Phase 2: load heavier sessions list in background and cache.
    final sessionsData =
        await api.getListeningSessions(page: 0, itemsPerPage: _sessionsPerPage);
    if (!mounted || !isActiveAccount()) return;
    final sessions = sessionsData?['sessions'] as List<dynamic>? ?? [];
    if (sessions.isNotEmpty) {
      prefs.setString(sessionsCacheKey, jsonEncode(sessions));
    }
    if (mounted) {
      setState(() {
        if (sessions.isNotEmpty) _sessions = sessions;
        _sessionsPage = 0;
        _hasMoreSessions = sessions.length >= _sessionsPerPage;
        _isLoadingMoreSessions = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: DesktopWorkspaceScope.pageColorOf(context) ??
          Theme.of(context).scaffoldBackgroundColor,
      body: Stack(children: [
        if (!flatNotifier.value) const Positioned.fill(child: CoverGlow()),
        SafeArea(
          // Under the glass tab bar the stats scroll beneath it.
          bottom: !NativeTabBar.overPage,
          child: _isLoading
              ? Center(
                  child: AdaptiveSpinner(
                      strokeWidth: 2,
                      color: cs.onSurface.withValues(alpha: 0.24)))
              : _stats == null
                  ? _errorState(tt, cs, l)
                  : RefreshIndicator(
                      onRefresh: () async {
                        setState(() {
                          _isLoading = true;
                          _yirKept.clear();
                          _yirLoadedSpan = null;
                          final span = _yirSpan;
                          if (span != null && span.rolling) _yirSpan = ReviewSpan.past(span.period, DateTime.now());
                        });
                        await _loadStats();
                      },
                      color: cs.primary,
                      backgroundColor: cs.surfaceContainerHigh,
                      child: AnimatedBuilder(
                        animation: _animValue,
                        builder: (_, __) => _buildContent(cs, tt, l),
                      ),
                    ),
        ),
      ]),
    );
  }

  Widget _errorState(TextTheme tt, ColorScheme cs, AppLocalizations l) {
    return Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.signal_wifi_off_rounded,
          size: 48, color: cs.onSurface.withValues(alpha: 0.15)),
      const SizedBox(height: 12),
      Text(l.statsCouldNotLoad,
          style: tt.bodyMedium
              ?.copyWith(color: cs.onSurface.withValues(alpha: 0.38))),
      const SizedBox(height: 8),
      TextButton(
          onPressed: () {
            setState(() => _isLoading = true);
            _loadStats();
          },
          child: Text(l.retry)),
    ]));
  }

  Widget _buildContent(ColorScheme cs, TextTheme tt, AppLocalizations l) => LayoutBuilder(
      builder: (context, box) => _buildPage(cs, tt, l, wide: box.maxWidth >= 900));

  /// [wide] is a pane with room for two charts side by side.
  Widget _buildPage(ColorScheme cs, TextTheme tt, AppLocalizations l, {required bool wide}) {
    final bo = _stats!['bookOrbit'] as Map<String, dynamic>?;
    final dailyMap = _countedDays(_stats!);
    // The split by day can reach back less far than the totals do.
    final everTotals = bo?['totals'] as Map?;
    final totalSeconds = bo != null
        ? everTotals != null && _media != 'all'
            ? _safeNum(everTotals[_media])
            : dailyMap.values.fold<double>(0, (sum, v) => sum + _safeNum(v))
        : _safeNum(_stats!['totalTime']);
    final hourValues = bo == null ? const <double>[] : _hourValues(bo['hours'] as List<dynamic>? ?? const []);
    final finishedMonths = bo == null ? const <({DateTime month, int count})>[] : _finishedMonths(bo);
    final sources = (bo?['sources'] as List<dynamic>? ?? const []).whereType<Map<String, dynamic>>().toList();
    final habits = bo == null ? const <Widget>[] : _habitRows(cs, tt, l, bo);
    final genres = (bo?['genres'] as List<dynamic>? ?? const []).whereType<Map>().take(5).toList();
    final today = _todaySeconds(dailyMap);
    final thisWeek = _weekSeconds(dailyMap);
    final thisMonth = _monthSeconds(dailyMap);
    final streak = _currentStreak(dailyMap);
    final longestStreak = _longestStreak(dailyMap);
    final chartData = _lastNDays(dailyMap, _chartRange);
    final activeDays = _activeDayCount(dailyMap);
    final avgDaily = _averageDailySeconds(dailyMap);
    final topItems = _topItems(_topCount + 1);
    // With both kinds showing, the totals say how much of each there was.
    final listenDays = _kindDays(bo?['listenDays']);
    final readDays = _kindDays(bo?['readDays']);
    final bothKinds = _media == 'all' && listenDays.isNotEmpty && readDays.isNotEmpty;
    double sumOf(Map<String, dynamic> days) =>
        days.values.fold<double>(0, (sum, v) => sum + _safeNum(v));
    _Split? splitOf(double Function(Map<String, dynamic>) count) =>
        bothKinds ? (listening: count(listenDays), reading: count(readDays)) : null;

    if (!_audnext && !_statsHidden.contains('yearreview') &&
        _yirSpan != null &&
        _yirLoadedSpan != _yirSpan &&
        !_yirLoading) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final span = _yirSpan;
        if (mounted && span != null && _yirLoadedSpan != span && !_yirLoading) _loadReview(span);
      });
    }

    final sections = <String, List<Widget>>{
      'hero': [
        _heroStat(tt, cs, l, totalSeconds,
            bookOrbit: bo != null,
            split: bothKinds
                ? everTotals != null
                    ? (listening: _safeNum(everTotals['listening']), reading: _safeNum(everTotals['reading']))
                    : (listening: sumOf(listenDays), reading: sumOf(readDays))
                : null,
            recent: [
              for (final day in _lastNDays(dailyMap, 30))
                if (bothKinds)
                  (
                    listening: _daySeconds(listenDays, day.fullLabel),
                    reading: _daySeconds(readDays, day.fullLabel),
                  )
                else if (_media == 'reading')
                  (listening: 0, reading: day.seconds)
                else
                  (listening: day.seconds, reading: 0),
            ]),
        const SizedBox(height: 16),
      ],
      'goals': [
        if (_goalMinutes.values.any((m) => m > 0) || _bookGoalOrServer > 0) ...[
          _goalCard(cs, tt, l, today, thisWeek, thisMonth),
          const SizedBox(height: 16),
        ],
      ],
      'periods': [
        Row(children: [
          Expanded(child: _periodCard(tt, cs, l.statsToday, today, place: 0, split: splitOf(_todaySeconds))),
          SizedBox(width: _expressive ? connectedGap : 8),
          Expanded(child: _periodCard(tt, cs, l.statsThisWeek, thisWeek, place: 1, split: splitOf(_weekSeconds))),
          SizedBox(width: _expressive ? connectedGap : 8),
          Expanded(child: _periodCard(tt, cs, _audnext ? l.statsLast7Days : l.statsThisMonth,
              _audnext ? _lastNDays(dailyMap, 7).fold<double>(0, (s, day) => s + day.seconds) : thisMonth, place: 2, split: splitOf(_monthSeconds))),
        ]),
        const SizedBox(height: 24),
      ],
      'activity': [
        _sectionTitle(tt, cs, l.statsActivity),
        const SizedBox(height: 10),
        _responsiveStatsGrid([
          _statCard(
              tt,
              cs,
              Icons.local_fire_department_rounded,
              l.statsScreenStreakDays(streak),
              l.statsCurrentStreak,
              tint: StatTint.streak),
          _statCard(tt, cs, Icons.emoji_events_rounded, l.statsScreenStreakDays(longestStreak), l.statsBestStreak,
              tint: StatTint.best),
          _statCard(tt, cs, Icons.menu_book_rounded, '$_booksFinished', l.statsBooksFinished,
              tint: StatTint.finished),
          if (_episodesFinished > 0)
            _statCard(tt, cs, Icons.podcasts_rounded, '$_episodesFinished', l.statsEpisodesFinished,
                tint: StatTint.episodes),
          _statCard(tt, cs, Icons.auto_stories_rounded, '$_booksFinishedThisYear', l.statsBooksThisYear,
              tint: StatTint.year,
              onTap: _booksFinishedThisYear > 0
                  ? () async {
                      final lib = context.read<LibraryProvider>();
                      final hidden = {...lib.yearHiddenIds};
                      await showFinishedBooksThisYearSheet(context);
                      if (!mounted) return;
                      final after = lib.yearHiddenIds;
                      setState(() {
                        _booksFinishedThisYear = lib.finishedBooksThisYearCount;
                        // The review leaves the same books out, so it is counted again.
                        if (after.length != hidden.length || !after.containsAll(hidden)) {
                          _yirKept.clear();
                          _yirLoadedSpan = null;
                        }
                      });
                    }
                  : null),
          if (_episodesFinishedThisYear > 0)
            _statCard(tt, cs, Icons.graphic_eq_rounded, '$_episodesFinishedThisYear',
                l.statsEpisodesThisYear,
                tint: StatTint.saved),
          _statCard(tt, cs, Icons.calendar_today_rounded, '$activeDays', l.statsDaysActive,
              tint: StatTint.days),
          _statCard(tt, cs, Icons.speed_rounded,
              _formatDuration(avgDaily), l.statsDailyAverage,
              tint: StatTint.pace),
          if (_timeSavedSeconds >= 60)
            _WideStat(
              child: _statCard(tt, cs, Icons.fast_forward_rounded, _formatDuration(_timeSavedSeconds),
                  l.statsTimeSavedLabel,
                  tint: StatTint.saved,
                  subtitle: _timeSavedSince != null
                      ? l.statsTimeSavedSince(
                          MaterialLocalizations.of(context).formatMediumDate(_timeSavedSince!))
                      : null,
                  trailing: IconButton(
                    icon: Icon(Icons.restart_alt_rounded,
                        size: 20, color: cs.onSurfaceVariant),
                    tooltip: l.statsTimeSavedReset,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints.tightFor(width: 36, height: 36),
                    onPressed: _confirmResetTimeSaved,
                  )),
            ),
        ]),
        const SizedBox(height: 28),
      ],
      'chart': [
        _sectionTitle(tt, cs,
            _chartRange == 30 ? l.statsLast30Days : l.statsLast7Days),
        const SizedBox(height: 10),
        _chartCard(cs, tt, chartData),
        _dayDetailSlot(cs, tt, 'chart'),
        const SizedBox(height: 28),
      ],
      'heatmap': [
        _sectionTitle(tt, cs, l.statsThisYearTitle),
        const SizedBox(height: 10),
        _heatmapCard(cs, l, _cardDeco(cs), dailyMap),
        _dayDetailSlot(cs, tt, 'heatmap'),
        const SizedBox(height: 28),
      ],
      'dayofweek': [
        _sectionTitle(tt, cs, l.statsDayOfWeek),
        const SizedBox(height: 10),
        _dayOfWeekChart(cs, tt, l, dailyMap, tall: wide),
        const SizedBox(height: 28),
      ],
      'timeofday': [
        if (hourValues.any((v) => v > 0)) ...[
          _sectionTitle(tt, cs, l.statsTimeOfDay),
          const SizedBox(height: 10),
          _timeOfDayChart(cs, tt, l, hourValues, tall: wide),
          const SizedBox(height: 28),
        ],
      ],
      'top': [
        if (topItems.isNotEmpty) ...[
          // BookOrbit's per-book totals take in reading as well.
          _sectionTitle(tt, cs, bo != null ? l.statsTopBooks : l.statsMostListened),
          const SizedBox(height: 10),
          _responsiveTwoColumnList(
            topItems.map((item) => _topItemCard(tt, cs, l, item)).toList(),
            alone: _topCount,
          ),
          SizedBox(height: genres.isEmpty ? 28 : 14),
        ],
        if (genres.isNotEmpty) ...[
          _yirTopList(cs, tt, l.statsTopGenres, genres, 'genre'),
          const SizedBox(height: 14),
        ],
      ],
      'finished': [
        if (finishedMonths.any((m) => m.count > 0)) ...[
          _sectionTitle(tt, cs, l.statsFinishedByMonth),
          const SizedBox(height: 10),
          _finishedChart(cs, tt, l, finishedMonths),
          const SizedBox(height: 28),
        ],
      ],
      'sources': [
        if (sources.isNotEmpty) ...[
          _sectionTitle(tt, cs, l.statsWhereTitle),
          const SizedBox(height: 10),
          _sourcesCard(cs, tt, l, sources),
          const SizedBox(height: 28),
        ],
      ],
      'habits': [
        if (habits.isNotEmpty) ...[
          _sectionTitle(tt, cs, l.statsHabits),
          const SizedBox(height: 10),
          Container(
            decoration: _cardDeco(cs),
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(children: habits),
          ),
          const SizedBox(height: 28),
        ],
      ],
      'yearreview': _yearReviewSection(cs, tt),
    };

    // Audnext reports a rolling 30-day summary. Keep the range explicit
    // and don't present those numbers as lifetime or calendar-year totals.
    final order = _audnext ? ['hero', 'periods', 'chart', 'top'] : [
      ..._statsOrder.where(sections.containsKey),
      ..._defaultSectionOrder.where((id) => !_statsOrder.contains(id)),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 900;
        final horizontalPadding = isWide ? 32.0 : 20.0;
        return ListView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            0,
            horizontalPadding,
            32 +
                (NativeTabBar.overPage
                    ? MediaQuery.paddingOf(context).bottom
                    : 0),
          ),
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1180),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (widget.pushed)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Transform.translate(
                          offset: const Offset(-12, 0),
                          child: const BackButton(),
                        ),
                      ),
                    AbsorbPageHeader(
                      title: l.statsTitle,
                      padding: EdgeInsets.only(top: isWide ? 24 : 12),
                      actions: [
                        if (bo != null && isWide) _mediaPicker(cs, l),
                        if (!_audnext) IconButton(
                          icon: Icon(Icons.ios_share_rounded, size: 20, color: cs.onSurfaceVariant),
                          tooltip: l.yirShareStats,
                          // With the review hidden there is no length picked
                          // here, so the picture opens on its own last one.
                          onPressed: () => contentNavigator(context).push(MaterialPageRoute<void>(
                              builder: (_) =>
                                  YearReviewScreen(span: _statsHidden.contains('yearreview') ? null : _yirSpan))),
                        ),
                      ],
                    ),
                    SizedBox(height: isWide ? 24 : 16),
                    if (bo != null && !isWide) ...[
                      _mediaPicker(cs, l),
                      const SizedBox(height: 16),
                    ],
                    if (bo != null && _zoneMismatch != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _zoneNote(cs, tt, l, _zoneMismatch!),
                      ),
                    ..._laidOut(order, sections, isWide),
                    if (_sessions.isNotEmpty) ...[
                      _sectionTitle(tt, cs, l.statsRecentSessions),
                      const SizedBox(height: 10),
                      // One column at any width: side by side, the newest
                      // ran left, right, then down a row, which did not read
                      // as a list in time order.
                      _responsiveTwoColumnList(_buildSessions(), twoColumns: false),
                      if (_isLoadingMoreSessions)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: AdaptiveSpinner(
                                  strokeWidth: 2,
                                  color: cs.onSurface.withValues(alpha: 0.24)),
                            ),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// The charts that sit two to a row in a wide pane, each with the next
  /// one of them in the order.
  static const _halfSections = {'chart', 'dayofweek', 'timeofday', 'finished', 'sources', 'habits'};

  List<Widget> _laidOut(List<String> order, Map<String, List<Widget>> sections, bool wide) {
    final shown = [
      for (final id in order)
        if (!_statsHidden.contains(id) && sections[id]!.isNotEmpty) id,
    ];
    if (!wide) return [for (final id in shown) ...sections[id]!];
    final placed = <String>{};
    final out = <Widget>[];
    for (var i = 0; i < shown.length; i++) {
      final id = shown[i];
      if (!placed.add(id)) continue;
      final beside = _halfSections.contains(id)
          ? shown.skip(i + 1).where((o) => _halfSections.contains(o) && !placed.contains(o)).firstOrNull
          : null;
      if (beside == null) {
        out.addAll(sections[id]!);
        continue;
      }
      placed.add(beside);
      out.add(Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (final half in [id, beside]) ...[
          if (half == beside) const SizedBox(width: 16),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: sections[half]!),
          ),
        ],
      ]));
    }
    return out;
  }

  Widget _responsiveStatsGrid(List<Widget> cards) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final units = cards.fold(0, (n, card) => n + (card is _WideStat ? 2 : 1));
        // With the most room every card is on one row, or two even rows.
        final columns = constraints.maxWidth >= 1080
            ? max(units <= 6 ? units : (units / 2).ceil(), 4)
            : constraints.maxWidth >= 900
                ? 3
                : 2;
        const spacing = 12.0;
        final cardWidth =
            (constraints.maxWidth - (spacing * (columns - 1))) / columns;
        if (_expressive) return _connectedStatsGrid(cards, columns);
        // A card with more to say than a number and a label takes two
        // columns, which on a phone is the whole row.
        final wideWidth = columns > 2 ? cardWidth * 2 + spacing : constraints.maxWidth;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final card in cards)
              SizedBox(width: card is _WideStat ? wideWidth : cardWidth, child: card),
          ],
        );
      },
    );
  }

  /// The stat cards as one joined group: a thin gap between them, every
  /// card in a row the same height, round corners only around the outside.
  Widget _connectedStatsGrid(List<Widget> cards, int columns) {
    final cells = <(int row, int start, int end)>[];
    var row = 0;
    var col = 0;
    for (final card in cards) {
      final span = card is _WideStat ? (columns > 2 ? 2 : columns) : 1;
      if (col + span > columns) {
        row++;
        col = 0;
      }
      cells.add((row, col, col + span));
      col += span;
    }
    bool taken(int r, int c) => cells.any((cell) => cell.$1 == r && cell.$2 <= c && c < cell.$3);
    Radius corner(bool outside) => Radius.circular(outside ? 22 : 6);
    final rows = <Widget>[];
    for (var r = 0; r <= row; r++) {
      final inRow = <Widget>[];
      var filled = 0;
      for (var i = 0; i < cards.length; i++) {
        final (cellRow, start, end) = cells[i];
        if (cellRow != r) continue;
        if (inRow.isNotEmpty) inRow.add(const SizedBox(width: connectedGap));
        inRow.add(Expanded(
          flex: end - start,
          child: ExpressiveCell(
            corners: BorderRadiusDirectional.only(
              topStart: corner(r == 0 && start == 0),
              topEnd: corner(r == 0 && !taken(r, end)),
              bottomStart: corner(start == 0 && !taken(r + 1, start)),
              bottomEnd: corner(!taken(r, end) && !taken(r + 1, end - 1)),
            ).resolve(Directionality.of(context)),
            child: cards[i],
          ),
        ));
        filled = end;
      }
      if (filled < columns) {
        inRow.add(const SizedBox(width: connectedGap));
        inRow.add(Spacer(flex: columns - filled));
      }
      if (rows.isNotEmpty) rows.add(const SizedBox(height: connectedGap));
      rows.add(IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: inRow),
      ));
    }
    return Column(children: rows);
  }

  /// [alone] is how many of [cards] show in one column; side by side they
  /// all do, so one more than that fills the last row.
  Widget _responsiveTwoColumnList(List<Widget> all, {bool twoColumns = true, int? alone}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (!twoColumns || constraints.maxWidth < 900) {
          final cards = alone == null ? all : all.take(alone).toList();
          if (_expressive) {
            return Column(children: [
              for (var i = 0; i < cards.length; i++)
                ExpressiveCell(
                  corners: connectedCorners(i, cards.length).resolve(Directionality.of(context)),
                  child: cards[i],
                ),
            ]);
          }
          return Column(children: cards);
        }
        // Each row as tall as its taller card, so the two line up.
        return Column(children: [
          for (var i = 0; i < all.length; i += 2)
            IntrinsicHeight(
              child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Expanded(child: all[i]),
                const SizedBox(width: 12),
                Expanded(child: i + 1 < all.length ? all[i + 1] : const SizedBox.shrink()),
              ]),
            ),
        ]);
      },
    );
  }

  /// The Expressive look: rounder cards with no outline, and the rows of
  /// small cards joined into groups.
  bool get _expressive => ExpressiveListItem.on;

  /// Shared card background used by the line chart and the heatmap.
  BoxDecoration _cardDeco(ColorScheme cs, [StatTint? tint]) => _expressive
      ? BoxDecoration(
          color: StatsTints(cs).fill(tint, cs.onSurface.withValues(alpha: 0.05)),
          borderRadius: BorderRadius.circular(26),
        )
      : BoxDecoration(
          color: cs.onSurface.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cs.onSurface.withValues(alpha: 0.05)),
        );

  Widget _chartCard(ColorScheme cs, TextTheme tt, List<_DayData> chartData) {
    if (_chartStyle == 'line') {
      return Container(
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
        decoration: _cardDeco(cs),
        child: StatsLineChart(
          data: chartData
              .map((d) => ChartDay(label: d.label, dateKey: d.fullLabel, seconds: d.seconds))
              .toList(),
          todayKey: _dateKey(DateTime.now()),
          animValue: _animValue.value,
          lineColor: cs.primary,
          labelColor: cs.onSurface,
          todayColor: cs.primary,
          formatValue: _shortDuration,
          selectedIndex: _selectedSection == 'chart'
              ? chartData.indexWhere((d) => d.fullLabel == _selectedDayKey)
              : -1,
          onDaySelected: (i) => _selectDay('chart', chartData[i].fullLabel, chartData[i].seconds),
        ),
      );
    }
    return _barChart(chartData, cs, tt, dense: _chartRange > 10);
  }

  /// Average listening per weekday (across days that had any listening),
  /// today's weekday highlighted. Averages instead of totals so a year of
  /// Saturdays doesn't read like one monster day.
  Widget _dayOfWeekChart(ColorScheme cs, TextTheme tt, AppLocalizations l,
      Map<String, dynamic> dailyMap, {bool tall = false}) {
    final labels = [
      l.statsScreenDayMon,
      l.statsScreenDayTue,
      l.statsScreenDayWed,
      l.statsScreenDayThu,
      l.statsScreenDayFri,
      l.statsScreenDaySat,
      l.statsScreenDaySun,
    ];
    final sums = List.filled(7, 0.0);
    final counts = List.filled(7, 0);
    for (final e in dailyMap.entries) {
      final d = DateTime.tryParse(e.key);
      if (d == null) continue;
      final v = _safeNum(e.value);
      if (v <= 0) continue;
      sums[d.weekday - 1] += v;
      counts[d.weekday - 1]++;
    }
    final values = [
      for (var i = 0; i < 7; i++) counts[i] > 0 ? sums[i] / counts[i] : 0.0,
    ];
    final maxVal = values.fold(0.0, (a, b) => a > b ? a : b);
    final barMax = maxVal > 0 ? maxVal : 1.0;
    final todayIdx = DateTime.now().weekday - 1;
    final anim = _animValue.value;

    return Container(
      padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
      decoration: _cardDeco(cs),
      child: Column(children: [
        SizedBox(
          // As tall as the daily chart when the two sit side by side.
          height: tall ? 120 : 110,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < 7; i++)
                Expanded(
                    child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (values[i] > 0)
                          Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(_formatDuration(values[i]),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: cs.onSurfaceVariant,
                                      fontSize: 8,
                                      fontWeight: FontWeight.w600))),
                        Container(
                          height: max(
                              (values[i] / barMax * anim).clamp(0.0, 1.0) * (tall ? 80 : 72),
                              values[i] > 0 ? 4 : 2),
                          constraints: const BoxConstraints(maxWidth: _barMaxWidth),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: i == todayIdx
                                ? cs.primary.withValues(alpha: 0.7)
                                : StatsTints(cs).quietBar,
                          ),
                        ),
                      ]),
                )),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(children: [
          for (var i = 0; i < 7; i++)
            Expanded(
                child: Text(labels[i],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: i == todayIdx
                          ? cs.primary.withValues(alpha: 0.8)
                          : cs.onSurfaceVariant,
                      fontSize: 10,
                      fontWeight:
                          i == todayIdx ? FontWeight.w600 : FontWeight.w400,
                    ))),
        ]),
      ]),
    );
  }

  Widget _heatmapCard(ColorScheme cs, AppLocalizations l, BoxDecoration deco,
      Map<String, dynamic> dailyMap) {
    final daily = <String, double>{
      for (final e in dailyMap.entries) e.key: _safeNum(e.value),
    };
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 10),
      decoration: deco,
      child: StatsHeatmap(
        dailySeconds: daily,
        fillColor: cs.primary,
        emptyColor: cs.onSurface.withValues(alpha: 0.06),
        labelColor: cs.onSurface,
        lessLabel: l.statsHeatmapLess,
        moreLabel: l.statsHeatmapMore,
        dayLabels: [
          l.statsScreenDayMon,
          l.statsScreenDayTue,
          l.statsScreenDayWed,
          l.statsScreenDayThu,
          l.statsScreenDayFri,
          l.statsScreenDaySat,
          l.statsScreenDaySun,
        ],
        selectedKey: _selectedSection == 'heatmap' ? _selectedDayKey : null,
        onDaySelected: (key, seconds) => _selectDay('heatmap', key, seconds),
      ),
    );
  }

  /// BookOrbit splits days at midnight in the account's time zone (UTC until
  /// someone sets it), so when that differs from the phone's, time late in
  /// the day lands on another day here. Checked once per zone BookOrbit
  /// reports.
  Future<void> _checkTimeZone(Map<String, dynamic>? stats) async {
    final server = (stats?['bookOrbit'] as Map?)?['timezone'] as String?;
    if (server == null || server.isEmpty || server == _zoneChecked) return;
    _zoneChecked = server;
    final phone = await DeviceTimeZone.compare(server);
    final dismissed = (await SharedPreferences.getInstance()).getString(_kZoneDismissed);
    if (!mounted) return;
    final show = phone != null && phone.differs && dismissed != '$server|${phone.id}';
    setState(() => _zoneMismatch = show ? (server: server, phone: phone.id) : null);
  }

  Future<void> _dismissZoneNote() async {
    final z = _zoneMismatch;
    if (z == null) return;
    setState(() => _zoneMismatch = null);
    (await SharedPreferences.getInstance()).setString(_kZoneDismissed, '${z.server}|${z.phone}');
  }

  Future<void> _usePhoneZone(String zone) async {
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return;
    final l = AppLocalizations.of(context)!;
    setState(() => _zoneSaving = true);
    final ok = await api.setAccountTimeZone(zone);
    if (!mounted) return;
    setState(() {
      _zoneSaving = false;
      if (ok) _zoneMismatch = null;
    });
    if (!ok) {
      showOverlayToast(context, l.statsZoneFailed, icon: Icons.error_outline_rounded);
      return;
    }
    showOverlayToast(context, l.statsZoneSaved(zone), icon: Icons.schedule_rounded);
    setState(() => _isLoading = true);
    await _loadStats();
  }

  Widget _zoneNote(ColorScheme cs, TextTheme tt, AppLocalizations l, ({String server, String phone}) z) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.fromLTRB(12, 10, 4, 2),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.2)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(Icons.schedule_rounded, size: 18, color: cs.onSurfaceVariant),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(l.statsZoneMismatch(z.server, z.phone),
                style: tt.bodySmall?.copyWith(color: cs.onSurface)),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
            icon: Icon(Icons.close_rounded, size: 18, color: cs.onSurfaceVariant),
            onPressed: _dismissZoneNote,
          ),
        ]),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: _zoneSaving ? null : () => _usePhoneZone(z.phone),
            child: _zoneSaving
                ? const SizedBox(width: 16, height: 16, child: AdaptiveSpinner(strokeWidth: 2))
                : Text(l.statsZoneUse(z.phone)),
          ),
        ),
      ]),
    );
  }

  Widget _mediaPicker(ColorScheme cs, AppLocalizations l) {
    return SegmentedButton<String>(
      segments: [
        ButtonSegment(value: 'all', label: Text(l.statsMediaAll)),
        ButtonSegment(
            value: 'listening',
            icon: const Icon(Icons.headphones_rounded, size: 16),
            label: Text(l.statsMediaListening)),
        ButtonSegment(
            value: 'reading',
            icon: const Icon(Icons.menu_book_rounded, size: 16),
            label: Text(l.statsMediaReading)),
      ],
      selected: {_media},
      showSelectedIcon: false,
      style: PlayerSettings.einkMode
          ? null
          : SegmentedButton.styleFrom(
              side: BorderSide.none,
              backgroundColor: cs.onSurface.withValues(alpha: 0.06),
            ),
      onSelectionChanged: (s) => _setMedia(s.first),
    );
  }

  /// Time per hour of the day over the last year, for what is picked at the
  /// top.
  List<double> _hourValues(List<dynamic> hours) {
    final values = List<double>.filled(24, 0);
    for (final h in hours.whereType<Map>()) {
      final i = (h['hour'] as num?)?.toInt();
      if (i == null || i < 0 || i > 23) continue;
      values[i] = switch (_media) {
        'listening' => _safeNum(h['listening']),
        'reading' => _safeNum(h['reading']),
        _ => _safeNum(h['listening']) + _safeNum(h['reading']),
      };
    }
    return values;
  }

  Widget _timeOfDayChart(ColorScheme cs, TextTheme tt, AppLocalizations l, List<double> values,
      {bool tall = false}) {
    // As tall as the finished chart when the two sit side by side.
    final plot = tall ? 96.0 : 80.0;
    final maxVal = values.fold(0.0, max);
    final peak = values.indexOf(maxVal);
    final anim = _animValue.value;
    final ml = MaterialLocalizations.of(context);
    final h24 = MediaQuery.of(context).alwaysUse24HourFormat;
    String hourLabel(int h) =>
        ml.formatTimeOfDay(TimeOfDay(hour: h, minute: 0), alwaysUse24HourFormat: h24);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 8),
      decoration: _cardDeco(cs),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l.statsBusiestAround(hourLabel(peak)),
            style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        SizedBox(
          height: plot,
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            for (var i = 0; i < 24; i++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1),
                  child: Container(
                    height: max((values[i] / maxVal * anim).clamp(0.0, 1.0) * plot, values[i] > 0 ? 3 : 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: i == peak
                          ? cs.primary.withValues(alpha: 0.7)
                          : StatsTints(cs).quietBar,
                    ),
                  ),
                ),
              ),
          ]),
        ),
        const SizedBox(height: 6),
        Row(children: [
          for (final h in const [0, 6, 12, 18])
            Expanded(
              child: Text(hourLabel(h),
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  style: TextStyle(color: cs.onSurfaceVariant, fontSize: tall ? 9 : 10)),
            ),
        ]),
      ]),
    );
  }

  /// The last twelve months, this one last, with the books finished in each.
  List<({DateTime month, int count})> _finishedMonths(Map<String, dynamic> bo) {
    final counts = <String, int>{};
    for (final m in (bo['finishedMonths'] as List<dynamic>? ?? const []).whereType<Map>()) {
      counts['${m['year']}-${m['month']}'] = (m['count'] as num?)?.toInt() ?? 0;
    }
    final now = DateTime.now();
    ({DateTime month, int count}) entry(DateTime d) => (month: d, count: counts['${d.year}-${d.month}'] ?? 0);
    return [for (var i = 11; i >= 0; i--) entry(DateTime(now.year, now.month - i))];
  }

  Widget _finishedChart(ColorScheme cs, TextTheme tt, AppLocalizations l,
      List<({DateTime month, int count})> months) {
    final maxCount = months.fold(0, (a, m) => max(a, m.count));
    final total = months.fold(0, (a, m) => a + m.count);
    final anim = _animValue.value;
    final locale = Localizations.localeOf(context).toString();
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 8),
      decoration: _cardDeco(cs),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l.statsFinishedLast12(total),
            style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        SizedBox(
          height: 96,
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            for (var i = 0; i < months.length; i++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                    if (months[i].count > 0)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text('${months[i].count}',
                            style: TextStyle(
                                color: cs.onSurfaceVariant,
                                fontSize: 9,
                                fontWeight: FontWeight.w600)),
                      ),
                    Container(
                      height: max((months[i].count / max(maxCount, 1) * anim).clamp(0.0, 1.0) * 70,
                          months[i].count > 0 ? 4 : 2),
                      constraints: const BoxConstraints(maxWidth: 48),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: i == months.length - 1
                            ? cs.primary.withValues(alpha: 0.7)
                            : StatsTints(cs).quietBar,
                      ),
                    ),
                  ]),
                ),
              ),
          ]),
        ),
        const SizedBox(height: 6),
        Row(children: [
          for (var i = 0; i < months.length; i++)
            Expanded(
              child: Text(DateFormat.MMM(locale).format(months[i].month),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  style: TextStyle(
                      color: i == months.length - 1
                          ? cs.primary.withValues(alpha: 0.8)
                          : cs.onSurfaceVariant,
                      fontSize: 9)),
            ),
        ]),
      ]),
    );
  }

  static String _sourceName(Object? bucket) => switch (bucket) {
        'android' => 'Android',
        'ios' => 'iOS',
        'watchos' => 'Apple Watch',
        'koreader' => 'KOReader',
        'kobo' => 'Kobo',
        _ => 'BookOrbit',
      };

  static IconData _sourceIcon(Object? bucket) => switch (bucket) {
        'android' => Icons.phone_android_rounded,
        'ios' => Icons.phone_iphone_rounded,
        'watchos' => Icons.watch_rounded,
        'koreader' || 'kobo' => Icons.chrome_reader_mode_rounded,
        _ => Icons.language_rounded,
      };

  Widget _sourcesCard(ColorScheme cs, TextTheme tt, AppLocalizations l, List<Map<String, dynamic>> sources) {
    final sorted = [...sources]..sort((a, b) => _safeNum(b['time']).compareTo(_safeNum(a['time'])));
    final total = sorted.fold(0.0, (a, s) => a + _safeNum(s['time']));
    final anim = _animValue.value;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: _cardDeco(cs),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l.statsLast12Months,
            style: tt.labelSmall?.copyWith(color: cs.onSurface.withValues(alpha: 0.35))),
        for (final s in sorted) ...[
          const SizedBox(height: 10),
          Row(children: [
            Icon(_sourceIcon(s['bucket']), size: 16, color: cs.onSurfaceVariant),
            const SizedBox(width: 10),
            Expanded(
              child: Text(_sourceName(s['bucket']),
                  style: tt.bodySmall?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w600)),
            ),
            Text(_formatDuration(_safeNum(s['time'])),
                style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
          ]),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: total > 0 ? _safeNum(s['time']) / total * anim : 0,
              minHeight: 6,
              backgroundColor: cs.onSurface.withValues(alpha: 0.06),
              valueColor: AlwaysStoppedAnimation(cs.primary.withValues(alpha: 0.6)),
            ),
          ),
        ],
      ]),
    );
  }

  List<Widget> _habitRows(ColorScheme cs, TextTheme tt, AppLocalizations l, Map<String, dynamic> bo) {
    num? n(String key) => bo[key] as num?;
    final session = switch (_media) {
      'listening' => n('medianListen'),
      'reading' => n('medianRead'),
      _ => n('medianSession'),
    };
    String percent(num v) => '${v.toStringAsFixed(v < 10 ? 1 : 0)}%';
    return [
      if (session != null && session > 0)
        _yirRow(cs, tt, Icons.timer_outlined, l.statsTypicalSession, _formatDuration(session.toDouble())),
      if (_media == 'all' && n('medianProgress') != null && n('medianProgress')! > 0)
        _yirRow(cs, tt, Icons.trending_up_rounded, l.statsProgressPerSession, percent(n('medianProgress')!)),
      if (n('medianDaysToFinish') != null)
        _yirRow(cs, tt, Icons.flag_outlined, l.statsTimeToFinish,
            l.statsDayCount(n('medianDaysToFinish')!.round())),
      if ((n('started') ?? 0) > 0) ...[
        _yirRow(cs, tt, Icons.play_arrow_rounded, l.statsBooksStarted, '${n('started')}'),
        if (n('inProgress') != null)
          _yirRow(cs, tt, Icons.auto_stories_outlined, l.statsBooksInProgress, '${n('inProgress')}'),
        if (n('meanProgress') != null)
          _yirRow(cs, tt, Icons.donut_large_rounded, l.statsAverageProgress, percent(n('meanProgress')!)),
      ],
    ];
  }

  // --- SECTION TITLE ---

  Widget _sectionTitle(TextTheme tt, ColorScheme cs, String title) {
    if (_expressive) {
      return Text(title,
          style: tt.titleMedium?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w700));
    }
    return Text(title,
        style: tt.titleMedium?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w700));
  }

  List<Widget> _yearReviewSection(ColorScheme cs, TextTheme tt) {
    final l = AppLocalizations.of(context)!;
    final span = _yirSpan ?? ReviewSpan.year(DateTime.now().year);
    final title = switch (span.period) {
      ReviewPeriod.week => l.yirWeekInReview,
      ReviewPeriod.month => l.yirMonthInReview,
      ReviewPeriod.year => l.statsYearReview,
    };
    final header = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        layoutBuilder: (current, previous) => Stack(
          alignment: Alignment.centerLeft,
          children: [...previous, if (current != null) current],
        ),
        child: KeyedSubtree(key: ValueKey(span.period), child: _sectionTitle(tt, cs, title)),
      ),
      const SizedBox(height: 6),
      ReviewSpanPicker(span: span, weekStart: _weekStart, onChanged: _pickReview),
    ]);

    final body = <Widget>[];
    final d = _yirData;
    // The server reports listening time in seconds (summed timeListening).
    final totalSeconds = (d?['totalListeningTime'] as num?)?.toDouble() ?? 0;
    final sessions = (d?['totalListeningSessions'] as num?)?.toInt() ?? 0;
    final finished = (d?['numBooksFinished'] as num?)?.toInt() ?? 0;
    final listened = (d?['numBooksListened'] as num?)?.toInt() ?? 0;

    if (d == null && (_yirLoading || _yirLoadedSpan != span)) {
      body.add(const Padding(
        padding: EdgeInsets.symmetric(vertical: 28),
        child: Center(child: AdaptiveSpinner()),
      ));
    } else if (d == null || (totalSeconds <= 0 && sessions == 0 && finished == 0)) {
      final failed = d == null;
      body.add(Container(
        width: double.infinity,
        decoration: _cardDeco(cs),
        padding: EdgeInsets.fromLTRB(16, 28, 16, failed ? 12 : 28),
        child: Column(children: [
          Text(failed ? l.yirLoadFailedHere : l.yirNothingHere,
              textAlign: TextAlign.center,
              style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          if (failed) TextButton(onPressed: () => _loadReview(span), child: Text(l.retry)),
        ]),
      ));
    } else {
      final api = context.read<AuthProvider>().apiService;
      final coverIds =
          ((d['booksWithCovers'] as List?) ?? const []).whereType<String>().toList();
      if (api != null && coverIds.isNotEmpty) {
        body.add(SizedBox(
          height: 64,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: coverIds.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) => ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: CachedNetworkImage(imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet, 
                imageUrl: api.getCoverUrl(coverIds[i], width: 120),
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) =>
                    Container(width: 64, height: 64, color: cs.surfaceContainerHigh),
              ),
            ),
          ),
        ));
        body.add(const SizedBox(height: 14));
      }

      // BookOrbit sends reading time and active days in place of the books
      // listened, which it doesn't keep by year.
      final readSeconds = (d['bookOrbitReadingTime'] as num?)?.toDouble();
      body.add(_reviewTiles([
        _statCard(tt, cs, Icons.headphones_rounded, reviewDuration(l, totalSeconds.round()), l.yirListened),
        if (readSeconds != null)
          _statCard(tt, cs, Icons.auto_stories_rounded, reviewDuration(l, readSeconds.round()), l.statsYearRead),
        _statCard(tt, cs, Icons.menu_book_rounded, '$finished', l.yirBooksFinished),
        _statCard(tt, cs, Icons.play_circle_outline_rounded, '$sessions', l.yirSessions),
        if (readSeconds != null)
          _statCard(tt, cs, Icons.calendar_today_rounded, '${(d['bookOrbitActiveDays'] as num?)?.toInt() ?? 0}',
              l.yirDaysActive)
        else
          _statCard(tt, cs, Icons.library_books_rounded, '$listened', l.yirBooksListened),
      ]));
      body.add(const SizedBox(height: 8));
      body.add(SizedBox(
        width: double.infinity,
        child: FilledButton.tonalIcon(
          onPressed: () => contentNavigator(context).push(MaterialPageRoute<void>(
            builder: (_) => YearReviewScreen(span: span),
          )),
          icon: const Icon(Icons.ios_share_rounded, size: 18),
          label: Text(switch (span.period) {
            ReviewPeriod.week => l.yirShareWeek,
            ReviewPeriod.month => l.yirShareMonth,
            ReviewPeriod.year => l.yirShareYear,
          }),
        ),
      ));
      if (d['missingWeeks'] != null) {
        body.add(Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(l.yirMissingWeeks,
              textAlign: TextAlign.center, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
        ));
      }
      body.add(const SizedBox(height: 14));

      final highlights = <Widget>[];
      if (d['busiestDay'] case final DateTime day) {
        highlights.add(_yirRow(cs, tt, Icons.calendar_today_rounded, l.yirTopDay,
            reviewBarName(span, day, l.localeName)));
      }
      if (d['topBook'] case final String book when book.isNotEmpty) {
        highlights.add(_yirRow(cs, tt, Icons.menu_book_rounded, l.yirTopBook, book));
      }
      final mm = d['mostListenedMonth'];
      if (mm is Map) {
        final name = _monthName((mm['month'] as num?)?.toInt());
        if (name.isNotEmpty) {
          highlights.add(_yirRow(cs, tt, Icons.calendar_month_rounded, l.yirTopMonth, name));
        }
      }
      final mn = d['mostListenedNarrator'];
      if (mn is Map && (mn['name']?.toString().isNotEmpty ?? false)) {
        highlights.add(_yirRow(cs, tt, Icons.record_voice_over_rounded,
            l.yirTopNarrator, mn['name'].toString()));
      }
      final lb = d['longestAudiobookFinished'];
      if (lb is Map && (lb['title']?.toString().isNotEmpty ?? false)) {
        highlights.add(_yirRow(cs, tt, Icons.straighten_rounded,
            l.yirLongestFinished, lb['title'].toString()));
      }
      if (highlights.isNotEmpty) {
        body.add(Container(
          decoration: _cardDeco(cs),
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(children: highlights),
        ));
        body.add(const SizedBox(height: 14));
      }

      String time(double seconds) => reviewDuration(l, seconds.round());
      body.add(_yirTopList(cs, tt, l.yirTopAuthors, d['topAuthors'], 'name', time: time));
      body.add(_yirTopList(cs, tt, l.statsTopGenres, d['topGenres'], 'genre', time: time));
    }

    return [
      header,
      const SizedBox(height: 10),
      // The last numbers stay, dimmed, until the next ones are in.
      AnimatedSize(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: IgnorePointer(
          ignoring: _yirLoading,
          child: AnimatedOpacity(
            opacity: _yirLoading && d != null ? 0.35 : 1,
            duration: const Duration(milliseconds: 220),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body),
          ),
        ),
      ),
      const SizedBox(height: 28),
    ];
  }

  /// The review's numbers, two to a row. In the Expressive look they join
  /// into one group, like the cards under Activity.
  Widget _reviewTiles(List<Widget> tiles) {
    if (_expressive) return _connectedStatsGrid(tiles, 2);
    return Column(children: [
      for (var i = 0; i < tiles.length; i += 2) ...[
        if (i > 0) const SizedBox(height: 8),
        Row(children: [
          Expanded(child: tiles[i]),
          const SizedBox(width: 8),
          Expanded(child: i + 1 < tiles.length ? tiles[i + 1] : const SizedBox.shrink()),
        ]),
      ],
    ]);
  }

  Widget _yirRow(ColorScheme cs, TextTheme tt, IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: LayoutBuilder(builder: (context, c) => Row(children: [
        Icon(icon, size: 18, color: cs.onSurfaceVariant),
        const SizedBox(width: 12),
        // A long label gives way before it pushes the value off the card.
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: c.maxWidth * 0.55),
          child: Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(value,
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: tt.bodyMedium?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w600)),
        ),
      ])),
    );
  }

  Widget _yirTopList(ColorScheme cs, TextTheme tt, String title, dynamic raw, String labelKey,
      {String Function(double seconds)? time}) {
    final list = (raw as List?)?.whereType<Map>().toList() ?? [];
    if (list.isEmpty) return const SizedBox.shrink();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _sectionTitle(tt, cs, title),
      const SizedBox(height: 8),
      Container(
        decoration: _cardDeco(cs),
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          children: list.map((e) {
            final name = e[labelKey]?.toString() ?? '';
            final secs = (e['time'] as num?)?.toDouble() ?? 0;
            return ListTile(
              dense: true,
              title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: tt.bodyMedium?.copyWith(color: cs.onSurface)),
              trailing: Text((time ?? _formatDuration)(secs),
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
            );
          }).toList(),
        ),
      ),
      const SizedBox(height: 14),
    ]);
  }

  String _monthName(int? m) => (m != null && m >= 0 && m < 12)
      ? DateFormat.MMMM(AppLocalizations.of(context)!.localeName).format(DateTime(2000, m + 1))
      : '';

  // --- GOAL CARD ---

  Widget _timeGoalRow(ColorScheme cs, TextTheme tt, AppLocalizations l,
      String period, double elapsedSeconds, double ringSize, Color doneColor) {
    final targetSeconds = _goalMinutes[period]! * 60.0;
    final progress = targetSeconds > 0
        ? (elapsedSeconds / targetSeconds).clamp(0.0, 1.0).toDouble()
        : 0.0;
    final reached = targetSeconds > 0 && elapsedSeconds >= targetSeconds;
    final label = switch (period) {
      'weekly' => l.statsWeeklyGoal,
      'monthly' => l.statsMonthlyGoal,
      _ => l.statsDailyGoal,
    };
    final big = ringSize >= 56;
    return Row(children: [
      SizedBox(
        width: ringSize,
        height: ringSize,
        child: Stack(alignment: Alignment.center, children: [
          SizedBox(
            width: ringSize,
            height: ringSize,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: big ? 5 : 4,
              backgroundColor: cs.onSurface.withValues(alpha: 0.08),
              valueColor: AlwaysStoppedAnimation(reached ? doneColor : cs.primary),
            ),
          ),
          if (reached)
            Icon(Icons.check_rounded, color: doneColor, size: ringSize * 0.43)
          else
            Text('${(progress * 100).round()}%',
                style: (big ? tt.labelMedium : tt.labelSmall)
                    ?.copyWith(fontWeight: FontWeight.w700, color: cs.onSurface)),
        ]),
      ),
      const SizedBox(width: 16),
      Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: tt.titleSmall
                ?.copyWith(fontWeight: FontWeight.w700, color: cs.onSurface)),
        const SizedBox(height: 2),
        Text(
          l.statsGoalProgress(
              _formatDuration(elapsedSeconds), _formatDuration(targetSeconds)),
          style:
              tt.bodySmall?.copyWith(color: reached ? doneColor : cs.onSurfaceVariant),
        ),
      ])),
    ]);
  }

  Widget _goalCard(ColorScheme cs, TextTheme tt, AppLocalizations l,
      double today, double thisWeek, double thisMonth) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final doneColor = isDark ? Colors.greenAccent[400]! : Colors.green.shade700;

    // Absorb's own book goal, or the yearly goal set in BookOrbit.
    final bookGoal = _bookGoalOrServer;
    final hasBookGoal = bookGoal > 0;

    final elapsed = {'daily': today, 'weekly': thisWeek, 'monthly': thisMonth};
    final activeGoals = [
      for (final p in PlayerSettings.statsGoalPeriods)
        if (_goalMinutes[p]! > 0) p
    ];
    // Shrink the ring once more than one goal is on, so three still sit
    // comfortably in the card.
    final ringSize = activeGoals.length > 1 ? 44.0 : 56.0;

    final double bookProgress =
        hasBookGoal ? (_booksFinishedThisYear / bookGoal).clamp(0.0, 1.0).toDouble() : 0.0;
    final bookReached = hasBookGoal && _booksFinishedThisYear >= bookGoal;
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays + 1;
    final daysInYear =
        DateTime(now.year, 12, 31).difference(DateTime(now.year, 1, 1)).inDays + 1;
    final projectedBooks = (_booksFinishedThisYear * daysInYear / dayOfYear).round();
    final onTrack = projectedBooks >= bookGoal;

    final tints = StatsTints(cs);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _expressive
          ? _cardDeco(cs, StatTint.finished)
          : BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: tints.fill(StatTint.finished, cs.onSurface.withValues(alpha: 0.03)),
              border: Border.all(
                  color: tints.border(StatTint.finished, cs.onSurface.withValues(alpha: 0.06))),
            ),
      child: Column(children: [
        for (var i = 0; i < activeGoals.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          _timeGoalRow(cs, tt, l, activeGoals[i], elapsed[activeGoals[i]]!,
              ringSize, doneColor),
        ],
        if (activeGoals.isNotEmpty && hasBookGoal) const SizedBox(height: 16),
        if (hasBookGoal)
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.auto_stories_rounded,
                  size: 16, color: bookReached ? doneColor : cs.onSurfaceVariant),
              const SizedBox(width: 8),
              Expanded(
                  child: Text(l.statsBookChallengeTitle,
                      style: tt.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w700, color: cs.onSurface))),
              Text(
                l.statsBookChallengeProgress(_booksFinishedThisYear, bookGoal),
                style: tt.bodySmall
                    ?.copyWith(color: bookReached ? doneColor : cs.onSurfaceVariant),
              ),
            ]),
            const SizedBox(height: 8),
            if (_expressive)
              SizedBox(
                height: 14,
                width: double.infinity,
                child: CustomPaint(
                  painter: BookLinePainter(
                    progress: bookProgress * _animValue.value,
                    color: bookReached ? doneColor : cs.primary,
                    track: cs.onSurface.withValues(alpha: 0.1),
                    thickness: 6,
                    strength: 1,
                  ),
                ),
              )
            else
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: bookProgress,
                minHeight: 8,
                backgroundColor: cs.onSurface.withValues(alpha: 0.08),
                valueColor: AlwaysStoppedAnimation(bookReached ? doneColor : cs.primary),
              ),
            ),
            if (!bookReached) ...[
              const SizedBox(height: 6),
              Row(children: [
                Icon(
                    onTrack
                        ? Icons.trending_up_rounded
                        : Icons.trending_down_rounded,
                    size: 13,
                    color: onTrack ? doneColor : Colors.orange),
                const SizedBox(width: 4),
                Text(l.statsOnPaceFor(projectedBooks),
                    style: tt.labelSmall?.copyWith(
                        color: onTrack ? doneColor : Colors.orange)),
              ]),
            ],
          ]),
      ]),
    );
  }

  // --- HERO STAT ---

  Widget _heroStat(TextTheme tt, ColorScheme cs, AppLocalizations l, double totalSeconds,
      {bool bookOrbit = false, _Split? split, required List<_Split> recent}) {
    final audioOnly = !bookOrbit || _media == 'listening';
    final label = _audnext ? l.statsLast30Days : !bookOrbit
        ? l.statsTotalListeningTime
        : switch (_media) {
            'listening' => l.statsTotalListeningTime,
            'reading' => l.statsTotalReadingTime,
            _ => l.statsTotalTime,
          };
    final hours = (totalSeconds / 3600).floor();
    final minutes = ((totalSeconds % 3600) / 60).floor();
    final anim = _animValue.value;
    final tints = StatsTints(cs);
    final tint = bookOrbit && _media == 'reading' ? StatTint.reading : StatTint.listening;
    final gray = cs.onSurface.withValues(alpha: 0.05);

    return LayoutBuilder(builder: (context, constraints) {
      final wide = constraints.maxWidth >= 720;
      final big = tt.displayLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: cs.onSurface,
          fontSize: wide ? 88 : 68,
          letterSpacing: -2,
          height: 1);
      final unit = tt.headlineMedium?.copyWith(
          color: tints.icon(tint), fontWeight: FontWeight.w600, fontSize: wide ? 32 : 26);

      final total = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: tt.labelMedium?.copyWith(
                color: cs.onSurfaceVariant, letterSpacing: 1.5, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('${(hours * anim).round()}', style: big),
              const SizedBox(width: 4),
              Text(l.statsHoursUnit, style: unit),
              const SizedBox(width: 16),
              Text('${(minutes * anim).round()}', style: big),
              const SizedBox(width: 4),
              Text(l.statsMinutesUnit, style: unit),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(_daysEquivalent(totalSeconds, l, audio: audioOnly),
            style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
        if (split != null) ...[
          const SizedBox(height: 22),
          ListenReadBar(listening: split.listening, reading: split.reading, height: 14, grow: anim),
          const SizedBox(height: 12),
          Row(children: [
            _splitLabel(cs, tt, l, l.statsMediaListening, split.listening, split, StatTint.listening),
            const SizedBox(width: 12),
            _splitLabel(cs, tt, l, l.statsMediaReading, split.reading, split, StatTint.reading,
                align: TextAlign.end),
          ]),
        ],
      ]);

      final days = recent.any((d) => d.listening + d.reading > 0)
          ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              ListenReadDays(days: recent, height: wide ? 150 : 72, grow: anim),
              const SizedBox(height: 10),
              Text(l.statsLast30Days,
                  textAlign: wide ? TextAlign.end : TextAlign.start,
                  style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
            ])
          : null;

      final wash = flatNotifier.value
          ? null
          : tints.heroWash(tint, split != null ? StatTint.reading : tint, gray);
      return Container(
        padding: EdgeInsets.all(wide ? 32 : 22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_expressive ? 34 : 24),
          // A fill under the gradient would fade it by its own opacity.
          color: wash == null ? tints.fill(tint, gray) : null,
          gradient: wash,
          border: _expressive ? null : Border.all(color: tints.border(tint, cs.onSurface.withValues(alpha: 0.06))),
        ),
        child: days == null
            ? total
            : wide
                ? Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Expanded(child: total),
                    const SizedBox(width: 56),
                    Expanded(child: days),
                  ])
                : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    total,
                    const SizedBox(height: 24),
                    days,
                  ]),
      );
    });
  }

  Widget _splitLabel(ColorScheme cs, TextTheme tt, AppLocalizations l, String label, double seconds,
      _Split split, StatTint tint, {TextAlign align = TextAlign.start}) {
    final percent = (seconds / (split.listening + split.reading) * 100).round();
    return Expanded(
      child: Text.rich(
        TextSpan(children: [
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Container(
              width: 8,
              height: 8,
              margin: const EdgeInsetsDirectional.only(end: 8),
              decoration: BoxDecoration(shape: BoxShape.circle, color: StatsTints(cs).icon(tint)),
            ),
          ),
          TextSpan(text: '$label  '),
          TextSpan(
            text: '${(seconds / 3600).round()}${l.statsHoursUnit}',
            style: TextStyle(color: cs.onSurface, fontWeight: FontWeight.w700),
          ),
          TextSpan(text: '  $percent%'),
        ]),
        textAlign: align,
        style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant),
      ),
    );
  }

  String _daysEquivalent(double seconds, AppLocalizations l, {bool audio = true}) {
    final days = seconds / 86400;
    if (days >= 1) {
      final d = days.toStringAsFixed(1);
      return audio ? l.statsDaysOfAudio(d) : l.statsDaysOfTime(d);
    }
    final hours = (seconds / 3600).toStringAsFixed(1);
    return audio ? l.statsHoursOfAudio(hours) : l.statsHoursOfTime(hours);
  }

  // --- ACCENT STAT CARD ---

  Future<void> _confirmResetTimeSaved() async {
    final l = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.statsTimeSavedReset),
        content: Text(l.statsTimeSavedResetConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.reset)),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await PlayerSettings.resetStatsTimeSaved();
    if (!mounted) return;
    setState(() {
      _timeSavedSeconds = 0;
      _timeSavedSince = null;
    });
    showOverlayToast(context, l.statsTimeSavedResetDone, icon: Icons.restart_alt_rounded);
  }

  Widget _statCard(TextTheme tt, ColorScheme cs, IconData icon,
      String value, String label,
      {VoidCallback? onTap, String? subtitle, Widget? trailing, StatTint? tint}) {
    final isTappable = onTap != null;
    final tints = StatsTints(cs);
    return Builder(builder: (context) {
    // Its corners as one of a joined group of cards, when it is in one.
    final cell = ExpressiveCell.cornersOf(context);
    final corners = cell ?? BorderRadius.circular(14);
    final card = Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: tints.fill(tint, cs.onSurface.withValues(alpha: cell != null ? 0.05 : 0.04)),
        borderRadius: corners,
        border: cell != null
            ? null
            : Border.all(color: tints.border(tint, cs.onSurface.withValues(alpha: 0.06))),
      ),
      child: Row(children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: tints.iconFill(tint),
            borderRadius: BorderRadius.circular(cell != null ? 20 : 12),
          ),
          child: Icon(icon, color: tints.icon(tint), size: 22),
        ),
        const SizedBox(width: 10),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(value,
                style: tt.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800, color: cs.onSurface, height: 1.1)),
          ),
          const SizedBox(height: 2),
          // A second note shares the label's line, so the card stays as
          // tall as the ones beside it.
          Text.rich(
            TextSpan(text: label, children: [
              if (subtitle != null)
                TextSpan(
                  text: '  \u00b7  $subtitle',
                  style: TextStyle(color: cs.onSurfaceVariant),
                ),
            ]),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant, fontSize: 11),
          ),
        ])),
        if (trailing != null) trailing,
        if (isTappable)
          Icon(Icons.chevron_right_rounded,
              size: 20, color: cs.onSurfaceVariant),
      ]),
    );
    if (!isTappable) return card;
    return Material(
      color: Colors.transparent,
      borderRadius: corners,
      child: InkWell(
        onTap: onTap,
        borderRadius: corners,
        child: card,
      ),
    );
    });
  }

  // --- PERIOD CARD ---

  Widget _periodCard(
      TextTheme tt, ColorScheme cs, String label, double seconds, {required int place, _Split? split}) {
    final tints = StatsTints(cs);
    final tint = _media == 'reading' ? StatTint.reading : StatTint.listening;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 18, horizontal: 10),
      decoration: _expressive
          ? BoxDecoration(
              color: tints.fill(tint, cs.onSurface.withValues(alpha: 0.05)),
              borderRadius: connectedCorners(place, 3, columns: 3).resolve(Directionality.of(context)),
            )
          : BoxDecoration(
              color: tints.fill(tint, cs.onSurface.withValues(alpha: 0.04)),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: tints.border(tint, cs.onSurface.withValues(alpha: 0.06))),
            ),
      child: Column(children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(_formatDuration(seconds),
              style: tt.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800, color: cs.onSurface, height: 1)),
        ),
        const SizedBox(height: 6),
        Text(label,
            textAlign: TextAlign.center,
            style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
        if (split != null) ...[
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 180),
            child: ListenReadBar(
                listening: split.listening, reading: split.reading, height: 6, grow: _animValue.value),
          ),
        ],
      ]),
    );
  }

  // --- BAR CHART (7 days) ---

  Widget _barChart(List<_DayData> data, ColorScheme cs, TextTheme tt,
      {bool dense = false}) {
    final maxVal =
        data.map((d) => d.seconds).fold(0.0, (a, b) => a > b ? a : b);
    final barMax = maxVal > 0 ? maxVal : 1.0;
    final anim = _animValue.value;

    return Container(
      padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
      decoration: _cardDeco(cs),
      child: Column(children: [
        SizedBox(
          height: 120,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: data.map((d) {
              final ratio = (d.seconds / barMax * anim).clamp(0.0, 1.0);
              final isToday = d.fullLabel == _dateKey(DateTime.now());
              final isSelected =
                  _selectedSection == 'chart' && d.fullLabel == _selectedDayKey;
              return Expanded(
                  child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _selectDay('chart', d.fullLabel, d.seconds),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: dense ? 1 : 3),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if ((!dense || isSelected) && d.seconds > 0)
                          Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(_shortDuration(d.seconds),
                                  style: TextStyle(
                                      color: isSelected
                                          ? cs.primary
                                          : cs.onSurfaceVariant,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600))),
                        Container(
                          height: max(ratio * 80, d.seconds > 0 ? 4 : 2),
                          constraints: const BoxConstraints(maxWidth: _barMaxWidth),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(dense ? 2 : 5),
                            color: isSelected
                                ? cs.primary
                                : isToday
                                    ? cs.primary.withValues(alpha: 0.7)
                                    : StatsTints(cs).quietBar,
                          ),
                        ),
                      ]),
                ),
              ));
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        Row(children: [
          for (var i = 0; i < data.length; i++)
            Expanded(
                child: Text(
                    dense ? (i % 5 == 0 ? data[i].label : '') : data[i].label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: data[i].fullLabel == _dateKey(DateTime.now())
                          ? cs.primary.withValues(alpha: 0.8)
                          : cs.onSurfaceVariant,
                      fontSize: 10,
                      fontWeight: data[i].fullLabel == _dateKey(DateTime.now())
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ))),
        ]),
      ]),
    );
  }

  // --- TOP ITEMS ---

  /// How many of the most listened show in one column.
  static const _topCount = 5;

  /// Bars stop growing here, so a week in a wide card is not seven slabs.
  static const _barMaxWidth = 112.0;

  // Sessions made by the server carry the authors as a list.
  static String _authorOf(Map? meta) {
    final name = meta?['authorName'];
    if (name is String && name.isNotEmpty) return name;
    final authors = meta?['authors'];
    if (authors is List) {
      final names = [
        for (final a in authors)
          if ((a is Map ? a['name'] : a) case final String n when n.isNotEmpty) n,
      ];
      if (names.isNotEmpty) return names.join(', ');
    }
    final one = meta?['author'];
    return one is String ? one : '';
  }

  List<_TopItem> _topItems(int count) {
    // Prefer the server's all-time per-item totals from /me/listening-stats,
    // which sum every session. The _sessions list below is only the paginated
    // recently-loaded page, so aggregating it under-counts older books and
    // makes "Most listened" look wrong.
    final serverItems = _stats?['items'];
    if (serverItems is Map && serverItems.isNotEmpty) {
      final items = <_TopItem>[];
      for (final v in serverItems.values) {
        if (v is! Map) continue;
        final meta = v['mediaMetadata'] as Map<String, dynamic>?;
        final title = meta?['title'] as String? ?? '';
        if (title.isEmpty) continue;
        items.add(_TopItem(
          title: title,
          author: _authorOf(meta),
          totalSeconds: _safeNum(v['timeListening']),
          sessionCount: 0, // server totals don't carry a session count
        ));
      }
      items.sort((a, b) => b.totalSeconds.compareTo(a.totalSeconds));
      return items.take(count).toList();
    }

    // Fallback (no stats loaded yet / offline): aggregate whatever sessions
    // are currently loaded.
    final Map<String, _TopItem> byTitle = {};
    for (final s in _sessions) {
      if (s is! Map<String, dynamic>) continue;
      final rawTitle = s['displayTitle'] as String?;
      final meta = s['mediaMetadata'] as Map<String, dynamic>?;
      final title = (rawTitle != null && !_looksLikeId(rawTitle))
          ? rawTitle
          : meta?['title'] as String? ?? '';
      if (title.isEmpty) continue;
      final rawAuthor = s['displayAuthor'] as String?;
      final author = (rawAuthor != null && !_looksLikeId(rawAuthor))
          ? rawAuthor
          : meta?['authorName'] as String? ?? '';
      final duration = _safeNum(s['timeListening']);
      final existing = byTitle[title];
      if (existing != null) {
        existing.totalSeconds += duration;
        existing.sessionCount++;
      } else {
        byTitle[title] = _TopItem(
            title: title,
            author: author,
            totalSeconds: duration,
            sessionCount: 1);
      }
    }
    final items = byTitle.values.toList()
      ..sort((a, b) => b.totalSeconds.compareTo(a.totalSeconds));
    return items.take(count).toList();
  }

  Widget _topItemCard(TextTheme tt, ColorScheme cs, AppLocalizations l, _TopItem item) {
    return Builder(builder: (context) {
    final cell = ExpressiveCell.cornersOf(context);
    return Padding(
      padding: EdgeInsets.only(bottom: cell != null ? connectedGap : 6),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        decoration: BoxDecoration(
          color: cs.onSurface.withValues(alpha: cell != null ? 0.05 : 0.04),
          borderRadius: cell ?? BorderRadius.circular(12),
          border: cell != null ? null : Border.all(color: cs.onSurface.withValues(alpha: 0.05)),
        ),
        child: Row(children: [
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tt.bodySmall?.copyWith(
                        color: cs.onSurface.withValues(alpha: 0.8),
                        fontWeight: FontWeight.w600)),
                if (item.author.isNotEmpty)
                  Text(item.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: tt.labelSmall?.copyWith(
                          color: cs.onSurfaceVariant,
                          fontSize: 10)),
              ])),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(_formatDuration(item.totalSeconds),
                style: tt.labelSmall?.copyWith(
                    color: cs.onSurface.withValues(alpha: 0.5),
                    fontWeight: FontWeight.w700)),
            if (item.sessionCount > 0)
              Text(
                  item.sessionCount == 1
                      ? l.statsScreenSessionCountOne(item.sessionCount)
                      : l.statsScreenSessionCountOther(item.sessionCount),
                  style: TextStyle(
                      color: cs.onSurface.withValues(alpha: 0.2), fontSize: 9)),
          ]),
        ]),
      ),
    );
    });
  }

  // --- SESSIONS ---

  List<Widget> _buildSessions() {
    return _sessions.map((s) {
      if (s is! Map<String, dynamic>) return const SizedBox.shrink();
      return ListeningSessionCard(
        session: s,
        onTap: () => _showSessionDetails(s),
      );
    }).toList();
  }

  Future<List<Map<String, dynamic>>> _loadSessionsForDay(DateTime day) async {
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return const [];
    final byDay = await api.getListeningSessionsForDay(day);
    if (byDay != null) return byDay;

    const pageSize = 100;
    final target = DateTime(day.year, day.month, day.day);
    final sessions = <Map<String, dynamic>>[];
    var page = 0;

    while (page < 200) {
      final data = await api.getListeningSessions(
        page: page,
        itemsPerPage: pageSize,
      );
      if (data == null) throw StateError('Could not load listening sessions');
      final batch = (data['sessions'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
      if (batch.isEmpty) break;

      sessions.addAll(
        batch.where((session) => listeningSessionMatchesDate(session, target)),
      );

      final oldestDay = listeningSessionDateOf(batch.last);
      if (oldestDay != null) {
        final oldest = DateTime(
          oldestDay.year,
          oldestDay.month,
          oldestDay.day,
        );
        if (oldest.isBefore(target)) break;
      }

      final total = (data['total'] as num?)?.toInt();
      if (batch.length < pageSize ||
          (total != null && (page + 1) * pageSize >= total)) {
        break;
      }
      page++;
    }

    sessions.sort((a, b) {
      final aTime = (a['updatedAt'] as num?)?.toInt() ?? 0;
      final bTime = (b['updatedAt'] as num?)?.toInt() ?? 0;
      return bTime.compareTo(aTime);
    });
    return sessions;
  }

  Future<void> _showDaySessions(DateTime day) async {
    final changed = await showAdaptiveActionMenu<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      desktopWidth: 520,
      desktopScrollWrap: false,
      builder: (_) => DaySessionsSheet(
        initialDate: day,
        loadSessions: _loadSessionsForDay,
        onSessionTap: (session) => _showSessionDetails(
          session,
          refreshStats: false,
        ),
      ),
    );
    if (changed == true && mounted) {
      setState(() => _isLoading = true);
      await _loadStats();
    }
  }

  Future<bool> _showSessionDetails(
    Map<String, dynamic> s, {
    bool refreshStats = true,
  }) async {
    final changed = await showAdaptiveActionMenu<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      desktopWidth: 520,
      desktopScrollWrap: false,
      builder: (_) => SessionDetailsSheet(session: s),
    );
    if (changed == true && mounted && refreshStats) {
      setState(() => _isLoading = true);
      await _loadStats();
    }
    return changed == true;
  }

  // --- HELPERS ---

  static double _safeNum(dynamic val) => val is num ? val.toDouble() : 0;

  static final _idPattern = RegExp(
    r'^([a-z]{2,4}_)?[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
    caseSensitive: false,
  );
  static bool _looksLikeId(String v) => _idPattern.hasMatch(v);

  Map<String, dynamic> _extractDailyMap(Map<String, dynamic> stats) {
    for (final key in ['dayListeningMap', 'days']) {
      final val = stats[key];
      if (val is Map<String, dynamic>) return val;
    }
    return {};
  }

  double _todaySeconds(Map<String, dynamic> dailyMap) =>
      _daySeconds(dailyMap, _dateKey(DateTime.now()));

  /// The start of the week through today, so the total resets on the chosen
  /// day instead of sliding. Days are built from year/month/day rather than by
  /// subtracting Durations, or a DST change would repeat or skip a date key.
  double _weekSeconds(Map<String, dynamic> dailyMap) {
    final now = DateTime.now();
    // DateTime.weekday is 1=Mon..7=Sun; %7 puts it in the 0=Sun..6=Sat space
    // the week-start setting uses.
    final daysIn = (now.weekday % 7 - _weekStart + 7) % 7;
    double total = 0;
    for (int i = daysIn; i >= 0; i--) {
      total += _daySeconds(
          dailyMap, _dateKey(DateTime(now.year, now.month, now.day - i)));
    }
    return total;
  }

  double _monthSeconds(Map<String, dynamic> dailyMap) {
    final now = DateTime.now();
    double total = 0;
    for (final day in calendarMonthDays(now)) {
      total += _daySeconds(dailyMap, _dateKey(day));
    }
    return total;
  }

  double _daySeconds(Map<String, dynamic> map, String key) {
    final val = map[key];
    if (val is num) return val.toDouble();
    if (val is Map) {
      final t = _safeNum(val['timeListening']);
      return t > 0 ? t : _safeNum(val['totalTime']);
    }
    return 0;
  }

  int _currentStreak(Map<String, dynamic> dailyMap) {
    return calendarStreakDays(
      DateTime.now(),
      (day) => _daySeconds(dailyMap, _dateKey(day)) > 0,
    );
  }

  int _longestStreak(Map<String, dynamic> dailyMap) {
    int longest = 0, current = 0;
    final keys = dailyMap.keys.toList()..sort();
    DateTime? lastDate;
    for (final key in keys) {
      if (_daySeconds(dailyMap, key) <= 0) continue;
      final parsed = DateTime.tryParse(key);
      if (parsed == null) continue;
      // UTC, or the 23 hour day when clocks go forward ends the streak.
      final date = DateTime.utc(parsed.year, parsed.month, parsed.day);
      if (lastDate != null && date.difference(lastDate).inDays == 1) {
        current++;
      } else {
        current = 1;
      }
      longest = max(longest, current);
      lastDate = date;
    }
    return longest;
  }

  int _activeDayCount(Map<String, dynamic> dailyMap) {
    int count = 0;
    for (final key in dailyMap.keys) {
      if (_daySeconds(dailyMap, key) > 0) count++;
    }
    return count;
  }

  double _averageDailySeconds(Map<String, dynamic> dailyMap) {
    // Average over the last 30 days
    final now = DateTime.now();
    double total = 0;
    int daysWithData = 0;
    for (int i = 0; i < 30; i++) {
      final s =
          _daySeconds(dailyMap, _dateKey(now.subtract(Duration(days: i))));
      if (s > 0) {
        total += s;
        daysWithData++;
      }
    }
    return daysWithData > 0 ? total / daysWithData : 0;
  }

  List<_DayData> _lastNDays(Map<String, dynamic> dailyMap, int n) {
    final l = AppLocalizations.of(context)!;
    final now = DateTime.now();
    return List.generate(n, (i) {
      final date = now.subtract(Duration(days: n - 1 - i));
      return _DayData(
        label: n <= 7 ? _dayLabel(date, l) : '${date.day}',
        fullLabel: _dateKey(date),
        seconds: _daySeconds(dailyMap, _dateKey(date)),
      );
    });
  }

  String _dateKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  String _dayLabel(DateTime d, AppLocalizations l) {
    switch (d.weekday) {
      case 1: return l.statsScreenDayMon;
      case 2: return l.statsScreenDayTue;
      case 3: return l.statsScreenDayWed;
      case 4: return l.statsScreenDayThu;
      case 5: return l.statsScreenDayFri;
      case 6: return l.statsScreenDaySat;
      case 7: return l.statsScreenDaySun;
    }
    return '';
  }

  String _formatDuration(double seconds) {
    final l = AppLocalizations.of(context)!;
    final h = (seconds / 3600).floor();
    final m = ((seconds % 3600) / 60).floor();
    if (h > 0) return l.statsScreenDurationHm(h, m);
    if (m > 0) return l.statsScreenDurationM(m);
    if (seconds > 0) return l.statsScreenDurationLessThanMin;
    return l.statsScreenDurationZero;
  }

  String _shortDuration(double seconds) {
    final l = AppLocalizations.of(context)!;
    final h = (seconds / 3600).floor();
    final m = ((seconds % 3600) / 60).floor();
    if (h > 0) return l.statsScreenDurationShortH(h);
    return l.statsScreenDurationShortM(m);
  }

}

class _DayData {
  final String label;
  final String fullLabel;
  final double seconds;
  const _DayData(
      {required this.label, required this.fullLabel, required this.seconds});
}

/// A stat card the grid lays out two columns wide.
class _WideStat extends StatelessWidget {
  final Widget child;
  const _WideStat({required this.child});

  @override
  Widget build(BuildContext context) => child;
}

class _TopItem {
  final String title;
  final String author;
  double totalSeconds;
  int sessionCount;
  _TopItem(
      {required this.title,
      required this.author,
      required this.totalSeconds,
      required this.sessionCount});
}

class SessionDetailsSheet extends StatefulWidget {
  final Map<String, dynamic> session;
  /// Whether the listened-time / day editor is offered. Hidden when an admin is
  /// viewing another user's session (the only edit path would write to the
  /// admin's own progress).
  final bool allowEdit;
  final VoidCallback? onJumped;
  const SessionDetailsSheet({
    super.key,
    required this.session,
    this.allowEdit = true,
    this.onJumped,
  });

  @override
  State<SessionDetailsSheet> createState() => SessionDetailsSheetState();
}

class SessionDetailsSheetState extends State<SessionDetailsSheet> {
  _JumpTarget? _jumping;
  bool _saving = false;

  static double _n(dynamic v) => v is num ? v.toDouble() : 0;

  static String _two(int v) => v.toString().padLeft(2, '0');

  /// Edit the fields the server supports for an existing session.
  Future<void> _editSession() async {
    final l = AppLocalizations.of(context)!;
    final s = widget.session;
    // BookOrbit sessions are logged without an end point (one moves a book's
    // read status there), so only their length and day change.
    final withEnd = !context.read<AuthProvider>().isBookOrbit;
    final origListening = _n(s['timeListening']).round();
    final origCurrent = _n(s['currentTime']).round();
    final origUpdatedMs = s['updatedAt'] is num
        ? (s['updatedAt'] as num).toInt()
        : DateTime.now().millisecondsSinceEpoch;
    final origUpdated = DateTime.fromMillisecondsSinceEpoch(origUpdatedMs);

    final hoursCtrl =
        TextEditingController(text: '${origListening ~/ 3600}');
    final minutesCtrl =
        TextEditingController(text: '${(origListening % 3600) ~/ 60}');
    final endHoursCtrl = TextEditingController(text: '${origCurrent ~/ 3600}');
    final endMinutesCtrl = TextEditingController(
      text: '${(origCurrent % 3600) ~/ 60}',
    );
    final endSecondsCtrl = TextEditingController(text: '${origCurrent % 60}');
    var day = DateTime(origUpdated.year, origUpdated.month, origUpdated.day);

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(builder: (dialogCtx, setDialog) {
          return AlertDialog(
            scrollable: true,
            title: Text(l.sessionEditTitle),
            content: Column(mainAxisSize: MainAxisSize.min, children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l.statsScreenListened,
                  style: Theme.of(dialogCtx).textTheme.labelLarge,
                ),
              ),
              const SizedBox(height: 8),
              Row(children: [
                Expanded(
                    child: TextField(
                  controller: hoursCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: l.statsHoursUnit,
                      border: const OutlineInputBorder()),
                )),
                const SizedBox(width: 12),
                Expanded(
                    child: TextField(
                  controller: minutesCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: l.statsMinutesUnit,
                      border: const OutlineInputBorder()),
                )),
              ]),
              if (withEnd) ...[
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l.sessionEndPosition,
                  style: Theme.of(dialogCtx).textTheme.labelLarge,
                ),
              ),
              const SizedBox(height: 8),
              Row(children: [
                Expanded(
                  child: TextField(
                    controller: endHoursCtrl,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: l.statsHoursUnit,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: endMinutesCtrl,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: l.statsMinutesUnit,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: endSecondsCtrl,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: l.statsSecondsUnit,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
              ]),
              const SizedBox(height: 6),
              Text(
                l.sessionEndPositionHint,
                style: Theme.of(dialogCtx).textTheme.bodySmall?.copyWith(
                  color: Theme.of(dialogCtx).colorScheme.onSurfaceVariant,
                ),
              ),
              ],
              const SizedBox(height: 12),
              Row(children: [
                Text(l.sessionDayLabel,
                    style: Theme.of(dialogCtx).textTheme.bodyMedium),
                const Spacer(),
                TextButton.icon(
                  icon: const Icon(Icons.calendar_today_rounded, size: 16),
                  label: Text('${day.year}-${_two(day.month)}-${_two(day.day)}'),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: dialogCtx,
                      initialDate: day,
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      setDialog(() => day =
                          DateTime(picked.year, picked.month, picked.day));
                    }
                  },
                ),
              ]),
            ]),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(dialogCtx, false),
                  child: Text(l.cancel)),
              FilledButton(
                  onPressed: () => Navigator.pop(dialogCtx, true),
                  child: Text(l.save)),
            ],
          );
        });
      },
    );
    if (saved != true || !mounted) {
      hoursCtrl.dispose();
      minutesCtrl.dispose();
      endHoursCtrl.dispose();
      endMinutesCtrl.dispose();
      endSecondsCtrl.dispose();
      return;
    }

    final h = int.tryParse(hoursCtrl.text.trim()) ?? 0;
    final m = int.tryParse(minutesCtrl.text.trim()) ?? 0;
    final newListening = (h < 0 ? 0 : h) * 3600 + (m < 0 ? 0 : m) * 60;
    final endH = int.tryParse(endHoursCtrl.text.trim()) ?? 0;
    final endM = int.tryParse(endMinutesCtrl.text.trim()) ?? 0;
    final endS = int.tryParse(endSecondsCtrl.text.trim()) ?? 0;
    var newCurrent =
        (endH < 0 ? 0 : endH) * 3600 +
        (endM < 0 ? 0 : endM) * 60 +
        (endS < 0 ? 0 : endS);
    final duration = _n(s['duration']);
    if (duration > 0 && newCurrent > duration) {
      newCurrent = duration.round();
    }
    hoursCtrl.dispose();
    minutesCtrl.dispose();
    endHoursCtrl.dispose();
    endMinutesCtrl.dispose();
    endSecondsCtrl.dispose();
    // Keep the original time-of-day so only the date moves.
    final newUpdated = DateTime(day.year, day.month, day.day, origUpdated.hour,
            origUpdated.minute, origUpdated.second)
        .millisecondsSinceEpoch;

    final api = context.read<AuthProvider>().apiService;
    if (api == null) {
      showOverlayToast(context, AppLocalizations.of(context)!.bookmarksNotConnected,
          icon: Icons.error_outline_rounded);
      return;
    }
    setState(() => _saving = true);
    final edited = Map<String, dynamic>.from(s)
      ..['timeListening'] = newListening
      ..['currentTime'] = newCurrent
      ..['updatedAt'] = newUpdated;
    final ok = await api.updateListeningSession(edited);
    if (!mounted) return;
    if (ok) {
      showOverlayToast(context, l.sessionSaved, icon: Icons.check_rounded);
      Navigator.pop(context, true);
    } else {
      setState(() => _saving = false);
      showOverlayToast(context, l.sessionSaveFailed,
          icon: Icons.error_outline_rounded);
    }
  }

  Future<void> _deleteSession() async {
    final l = AppLocalizations.of(context)!;
    final id = widget.session['id'] as String?;
    if (id == null) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.sessionDeleteConfirmTitle),
        content: Text(l.sessionDeleteConfirmBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false), child: Text(l.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(c).colorScheme.error),
            onPressed: () => Navigator.pop(c, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    if (confirm != true || !mounted) return;

    final api = context.read<AuthProvider>().apiService;
    if (api == null) {
      showOverlayToast(context, AppLocalizations.of(context)!.bookmarksNotConnected,
          icon: Icons.error_outline_rounded);
      return;
    }
    setState(() => _saving = true);
    final ok = await api.deleteListeningSession(id, itemId: widget.session['libraryItemId'] as String?);
    if (!mounted) return;
    if (ok) {
      showOverlayToast(context, l.sessionDeleted, icon: Icons.delete_outline_rounded);
      Navigator.pop(context, true);
    } else {
      setState(() => _saving = false);
      showOverlayToast(context, l.sessionDeleteFailed,
          icon: Icons.error_outline_rounded);
    }
  }

  String _fmtPos(double seconds) {
    final s = seconds.round();
    final h = s ~/ 3600;
    final m = (s % 3600) ~/ 60;
    final sec = s % 60;
    if (h > 0) {
      return '$h:${m.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
    }
    return '$m:${sec.toString().padLeft(2, '0')}';
  }

  String _fmtDuration(double seconds, AppLocalizations l) {
    final h = (seconds / 3600).floor();
    final m = ((seconds % 3600) / 60).floor();
    if (h > 0) return l.statsScreenDurationHm(h, m);
    if (m > 0) return l.statsScreenDurationM(m);
    if (seconds > 0) return l.statsScreenDurationLessThanMin;
    return l.statsScreenDurationZero;
  }

  String _fmtDate(int ms, AppLocalizations l) {
    final d = DateTime.fromMillisecondsSinceEpoch(ms);
    final monthName = _monthShort(d.month, l);
    final hour12 = d.hour == 0 ? 12 : (d.hour > 12 ? d.hour - 12 : d.hour);
    final ampm = d.hour >= 12 ? l.statsScreenPmLabel : l.statsScreenAmLabel;
    final min = d.minute.toString().padLeft(2, '0');
    return l.statsScreenDateAtTime(monthName, d.day, d.year, hour12, min, ampm);
  }

  String _monthShort(int m, AppLocalizations l) {
    switch (m) {
      case 1: return l.statsScreenMonthJan;
      case 2: return l.statsScreenMonthFeb;
      case 3: return l.statsScreenMonthMar;
      case 4: return l.statsScreenMonthApr;
      case 5: return l.statsScreenMonthMay;
      case 6: return l.statsScreenMonthJun;
      case 7: return l.statsScreenMonthJul;
      case 8: return l.statsScreenMonthAug;
      case 9: return l.statsScreenMonthSep;
      case 10: return l.statsScreenMonthOct;
      case 11: return l.statsScreenMonthNov;
      case 12: return l.statsScreenMonthDec;
    }
    return '';
  }

  Future<void> _jumpToStart() => _jumpTo(_JumpTarget.start);

  Future<void> _jumpToEnd() => _jumpTo(_JumpTarget.end);

  Future<void> _jumpTo(_JumpTarget target) async {
    if (_jumping != null) return;
    final s = widget.session;
    final itemId = s['libraryItemId'] as String?;
    if (itemId == null) return;
    final episodeId = s['episodeId'] as String?;
    final position = target == _JumpTarget.end
        ? _n(s['currentTime'])
        : _n(s['startTime']);

    setState(() => _jumping = target);

    final lib = context.read<LibraryProvider>();
    final api = context.read<AuthProvider>().apiService;
    final player = AudioPlayerService();

    if (player.currentItemId == itemId &&
        player.currentEpisodeId == episodeId) {
      await player.seekTo(Duration(seconds: position.round()));
      if (!player.isPlaying) player.play();
      if (!mounted) return;
      _finishJump();
      return;
    }

    if (api == null) {
      if (mounted) {
        final l = AppLocalizations.of(context)!;
        setState(() => _jumping = null);
        showOverlayToast(context, l.bookmarksNotConnected,
            icon: Icons.error_outline_rounded);
      }
      return;
    }

    // Switch library selection if session is from a different library.
    // selectLibrary stops playback itself, so call it BEFORE playItem.
    final sessionLibraryId = s['libraryId'] as String?;
    if (sessionLibraryId != null &&
        sessionLibraryId != lib.selectedLibraryId) {
      await lib.selectLibrary(sessionLibraryId);
    }

    final fullItem = await api.getLibraryItem(itemId);
    if (fullItem == null) {
      if (mounted) {
        final l = AppLocalizations.of(context)!;
        setState(() => _jumping = null);
        showOverlayToast(context, l.statsScreenCouldNotLoadItem,
            icon: Icons.error_outline_rounded);
      }
      return;
    }

    final media = fullItem['media'] as Map<String, dynamic>? ?? {};
    final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
    final coverUrl = lib.getCoverUrl(episodeKeyFor(itemId, episodeId));

    String title;
    String author;
    double duration;
    List<dynamic> chapters;
    String? episodeTitle;

    if (episodeId != null) {
      final episodes = (media['episodes'] as List<dynamic>?) ?? [];
      final episode = episodes.firstWhere(
        (e) => e is Map<String, dynamic> && e['id'] == episodeId,
        orElse: () => null,
      );
      if (episode is! Map<String, dynamic>) {
        if (mounted) {
          final l = AppLocalizations.of(context)!;
          setState(() => _jumping = null);
          showOverlayToast(context, l.statsScreenCouldNotFindEpisode,
              icon: Icons.error_outline_rounded);
        }
        return;
      }
      episodeTitle = episode['title'] as String? ?? '';
      title = episodeTitle;
      author = metadata['title'] as String? ??
          metadata['author'] as String? ??
          '';
      duration = (episode['duration'] is num)
          ? (episode['duration'] as num).toDouble()
          : 0.0;
      chapters = (episode['chapters'] as List<dynamic>?) ?? [];
    } else {
      title = metadata['title'] as String? ?? '';
      author = metadata['authorName'] as String? ?? '';
      duration = (media['duration'] is num)
          ? (media['duration'] as num).toDouble()
          : 0.0;
      chapters = (media['chapters'] as List<dynamic>?) ?? [];
    }

    final error = await player.playItem(
      api: api,
      itemId: itemId,
      title: title,
      author: author,
      coverUrl: coverUrl,
      totalDuration: duration,
      chapters: chapters,
      startTime: position,
      forceStartTime: true,
      episodeId: episodeId,
      episodeTitle: episodeTitle,
      libraryId: sessionLibraryId ?? fullItem['libraryId'] as String?,
    );

    if (!mounted) return;
    if (error != null) {
      setState(() => _jumping = null);
      showOverlayToast(
        context,
        error,
        icon: Icons.error_outline_rounded,
      );
      return;
    }
    _finishJump();
  }

  void _finishJump() {
    Navigator.pop(context);
    widget.onJumped?.call();
    AppShell.goToAbsorbingGlobal();
  }

  Widget _jumpButton(
    AppLocalizations l, {
    required _JumpTarget target,
    required IconData icon,
    required String label,
    required double position,
    required VoidCallback onPressed,
  }) {
    final busy = _jumping == target;
    return FilledButton.icon(
      onPressed: _jumping != null ? null : onPressed,
      icon: busy
          ? const SizedBox(
              width: 16,
              height: 16,
              child: AdaptiveSpinner(strokeWidth: 2))
          : Icon(icon),
      label: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            busy ? l.statsScreenLoading : label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Opacity(
            opacity: 0.8,
            child: Text(
              _fmtPos(position),
              style: const TextStyle(
                  fontSize: 11, fontWeight: FontWeight.normal),
            ),
          ),
        ],
      ),
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final desktopMode = ModalSurface.isDesktopOf(context);
    final s = widget.session;

    final meta = s['mediaMetadata'] as Map<String, dynamic>? ?? {};
    final rawTitle = s['displayTitle'] as String?;
    final rawAuthor = s['displayAuthor'] as String?;
    final idPattern = RegExp(
      r'^([a-z]{2,4}_)?[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
      caseSensitive: false,
    );
    bool looksLikeId(String v) => idPattern.hasMatch(v);
    final title = (rawTitle != null && !looksLikeId(rawTitle))
        ? rawTitle
        : meta['title'] as String? ?? l.unknown;
    final author = (rawAuthor != null && !looksLikeId(rawAuthor))
        ? rawAuthor
        : meta['authorName'] as String? ?? '';
    final narrator = meta['narratorName'] as String? ?? '';
    final subtitle = meta['subtitle'] as String? ?? '';

    final itemId = s['libraryItemId'] as String?;
    final timeListening = _n(s['timeListening']);
    final startTime = _n(s['startTime']);
    final currentTime = _n(s['currentTime']);
    // BookOrbit does not always say where in the book a session ended.
    final hasSpot = s['currentTime'] is num;
    final totalDuration = _n(s['duration']);

    final deviceInfo = s['deviceInfo'] as Map<String, dynamic>? ?? {};
    final clientName = deviceInfo['clientName'] as String? ?? '';
    final clientVersion = deviceInfo['clientVersion'] as String? ?? '';
    final deviceModel = deviceInfo['model'] as String? ??
        deviceInfo['manufacturer'] as String? ??
        deviceInfo['deviceName'] as String? ??
        '';
    final osName = deviceInfo['osName'] as String? ?? '';
    final osVersion = deviceInfo['osVersion'] as String? ?? '';
    final playMethod = s['playMethod'];
    final startedAt = s['startedAt'];
    final updatedAt = s['updatedAt'];

    final lib = context.read<LibraryProvider>();
    final epId = s['episodeId'];
    final coverUrl = itemId != null ? lib.getCoverUrl(epId is String ? episodeKeyFor(itemId, epId) : itemId) : null;

    return AdaptiveDraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: desktopMode
                ? BorderRadius.zero
                : const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(children: [
            if (desktopMode)
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
                  child: IconButton(
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 4),
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: cs.onSurface.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                children: [
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        width: 88,
                        height: 88,
                        color: cs.onSurface.withValues(alpha: 0.06),
                        child: coverUrl != null
                            ? CachedNetworkImage(imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet, 
                                imageUrl: coverUrl,
                                fit: BoxFit.cover,
                                errorWidget: (_, __, ___) => Icon(
                                    Icons.menu_book_rounded,
                                    color: cs.onSurface.withValues(alpha: 0.3)),
                              )
                            : Icon(Icons.menu_book_rounded,
                                color: cs.onSurface.withValues(alpha: 0.3)),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          Text(title,
                              style: tt.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: cs.onSurface)),
                          if (subtitle.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(subtitle,
                                style: tt.bodySmall?.copyWith(
                                    color: cs.onSurface
                                        .withValues(alpha: 0.7))),
                          ],
                          if (author.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(l.statsScreenByAuthor(author),
                                style: tt.bodySmall?.copyWith(
                                    color: cs.onSurface
                                        .withValues(alpha: 0.6))),
                          ],
                          if (narrator.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(l.narratedBy(narrator),
                                style: tt.bodySmall?.copyWith(
                                    color: cs.onSurface
                                        .withValues(alpha: 0.5))),
                          ],
                        ])),
                  ]),
                  const SizedBox(height: 20),
                  _infoRow(cs, tt, l.statsScreenListened, _fmtDuration(timeListening, l)),
                  if (hasSpot) ...[
                    _infoRow(cs, tt, l.statsScreenStartedAtPosition, _fmtPos(startTime)),
                    _infoRow(cs, tt, l.statsScreenEndedAtPosition, _fmtPos(currentTime)),
                  ],
                  if (totalDuration > 0)
                    _infoRow(cs, tt, l.statsScreenTotalDuration,
                        _fmtPos(totalDuration)),
                  const SizedBox(height: 16),
                  if (startedAt is num)
                    _infoRow(cs, tt, l.statsScreenStarted, _fmtDate(startedAt.toInt(), l)),
                  if (updatedAt is num)
                    _infoRow(cs, tt, l.statsScreenUpdated, _fmtDate(updatedAt.toInt(), l)),
                  const SizedBox(height: 16),
                  if (clientName.isNotEmpty)
                    _infoRow(
                        cs,
                        tt,
                        l.statsScreenClient,
                        clientVersion.isNotEmpty
                            ? '$clientName $clientVersion'
                            : clientName),
                  if (deviceModel.isNotEmpty)
                    _infoRow(cs, tt, l.statsScreenDevice, deviceModel),
                  if (osName.isNotEmpty)
                    _infoRow(
                        cs,
                        tt,
                        l.statsScreenOs,
                        osVersion.isNotEmpty
                            ? '$osName $osVersion'
                            : osName),
                  if (playMethod != null)
                    _infoRow(cs, tt, l.statsScreenPlayMethod,
                        _playMethodLabel(playMethod, l)),
                  const SizedBox(height: 24),
                  if (itemId != null && hasSpot)
                    Row(children: [
                      Expanded(
                        child: _jumpButton(
                          l,
                          target: _JumpTarget.start,
                          icon: Icons.skip_previous_rounded,
                          label: l.statsScreenJumpToStart,
                          position: startTime,
                          onPressed: _jumpToStart,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _jumpButton(
                          l,
                          target: _JumpTarget.end,
                          icon: Icons.skip_next_rounded,
                          label: l.statsScreenJumpToEnd,
                          position: currentTime,
                          onPressed: _jumpToEnd,
                        ),
                      ),
                    ]),
                  const SizedBox(height: 10),
                  Row(children: [
                    if (widget.allowEdit) ...[
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _saving ? null : _editSession,
                          icon: const Icon(Icons.edit_rounded, size: 18),
                          label: Text(l.edit),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _saving ? null : _deleteSession,
                        icon: Icon(Icons.delete_outline_rounded,
                            size: 18, color: cs.error),
                        label:
                            Text(l.delete, style: TextStyle(color: cs.error)),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side:
                              BorderSide(color: cs.error.withValues(alpha: 0.4)),
                        ),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
          ]),
        );
      },
    );
  }

  Widget _infoRow(ColorScheme cs, TextTheme tt, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(children: [
        Expanded(
            child: Text(label,
                style: tt.bodyMedium?.copyWith(
                    color: cs.onSurface.withValues(alpha: 0.55)))),
        Text(value,
            style: tt.bodyMedium?.copyWith(
                color: cs.onSurface, fontWeight: FontWeight.w600)),
      ]),
    );
  }

  String _playMethodLabel(dynamic m, AppLocalizations l) {
    final i = m is num ? m.toInt() : -1;
    switch (i) {
      case 0:
        return l.statsScreenPlayMethodDirect;
      case 1:
        return l.statsScreenPlayMethodDirectStream;
      case 2:
        return l.statsScreenPlayMethodTranscode;
      case 3:
        return l.statsScreenPlayMethodLocal;
      default:
        return m.toString();
    }
  }
}

enum _JumpTarget { start, end }
