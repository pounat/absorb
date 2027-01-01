import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Brightness, Color, ColorScheme;
import 'package:flutter/services.dart';
import 'package:home_widget/home_widget.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../main.dart' show rootNavigatorKey;
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../screens/app_shell.dart';
import '../screens/widget_settings_screen.dart';

import 'audio_player_service.dart';
import 'api_service.dart';
import 'bookorbit_media_proxy.dart';
import 'server_backend.dart';
import 'download_service.dart';
import 'metadata_override_service.dart';
import 'native_tab_bar.dart';
import 'progress_sync_service.dart';
import 'scoped_prefs.dart';
import 'user_account_service.dart';
import 'wear_player_service.dart';
import 'widget_look_service.dart';
import 'sleep_timer_service.dart';
import 'android_auto_service.dart';
import 'app_icon_service.dart';
import '../utils/app_platform.dart';
import '../utils/stats_streak.dart';
import '../utils/widget_books.dart';
import '../utils/widget_options.dart';
import '../utils/widget_week_stats.dart';

const String _androidWidgetName = 'NowPlayingWidget';
const String _androidWidgetCompactName = 'NowPlayingWidgetCompact';
const String _androidWidgetTinyName = 'NowPlayingWidgetTiny';
const String _androidWidgetStatsName = 'StatsWidget';
const String _androidWidgetCardName = 'CardPlayerWidget';
const String _androidWidgetContinueName = 'ContinueWidget';
// The widgets' Kotlin package. It stays put when the dev flavor changes the
// application id, and home_widget would otherwise look the classes up under
// the new id and find nothing.
const String _androidWidgetPackage = 'com.barnabas.absorb';
const String _iOSWidgetName = 'NowPlayingWidget';
const String _iOSArtWidgetName = 'NowPlayingArtWidget';
const String _iOSStatsWidgetName = 'StatsWidget';
const String _iOSContinueWidgetName = 'ContinueWidget';
const String _appGroupId = 'group.com.barnabas.absorb';
const Duration _statsThrottle = Duration(minutes: 15);

/// The item play starts when nothing is loaded, as the app and the car show it.
class LastPlayed {
  final ApiService api;
  final String itemId;
  final String? episodeId;
  final String title;
  final String author;
  final String coverUrl;
  final double duration;
  final List<dynamic> chapters;
  final String? libraryId;

  /// The server's progress record, when it answered.
  final Map<String, dynamic>? serverProgress;
  final bool downloaded;

  /// The show is still there but no longer lists this episode.
  final bool removed;

  const LastPlayed({
    required this.api,
    required this.itemId,
    required this.episodeId,
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.duration,
    required this.chapters,
    required this.libraryId,
    this.serverProgress,
    this.downloaded = false,
    this.removed = false,
  });

  String get key => episodeId != null ? '$itemId-$episodeId' : itemId;
}

class HomeWidgetService {
  static final HomeWidgetService _instance = HomeWidgetService._();
  factory HomeWidgetService() => _instance;
  HomeWidgetService._();

  Timer? _progressTimer;
  Timer? _statsTimer;
  Timer? _heartbeatTimer;
  Timer? _pendingUpdate;
  bool _backgrounded = false;
  String? _lastCoverItemId;
  DateTime? _lastUpdate;
  DateTime? _lastStatsFetch;
  bool _initialized = false;
  bool _updating = false;
  bool _refreshingStats = false;

  // The playing card's button colors as last handed to the Android widget,
  // and the book they belong to.
  String? _controlColorsFor;
  String _controlColors = '';
  Timer? _controlColorsSave;

  static String? _playingKey(AudioPlayerService player) {
    final id = player.currentItemId;
    return id == null ? null : '$id|${player.currentEpisodeId ?? ''}';
  }

  /// The colors the playing card draws its play and skip buttons in, so the
  /// home screen widget's buttons can match. Fine to call from a build.
  void reportControlColors({
    required Color playFill,
    required Color playInk,
    required Color skipFill,
    required Color skipInk,
  }) {
    if (!AppPlatform.isAndroid) return;
    final item = _playingKey(AudioPlayerService());
    if (item == null) return;
    final colors = [playFill, playInk, skipFill, skipInk]
        .map((c) => c.toARGB32().toRadixString(16).padLeft(8, '0'))
        .join(',');
    if (_controlColorsFor == item && _controlColors == colors) return;
    _controlColorsFor = item;
    _controlColors = colors;
    // A theme change runs through many in-between colors; wait for the last.
    _controlColorsSave?.cancel();
    _controlColorsSave = Timer(const Duration(milliseconds: 400), () => unawaited(_saveControlColors()));
  }

  Future<void> _saveControlColors() async {
    try {
      await HomeWidget.saveWidgetData<String>('widget_control_colors', _controlColors);
      await HomeWidget.saveWidgetData<String>('widget_control_colors_item', _controlColorsFor ?? '');
      await _updateAllWidgets();
    } catch (e) {
      debugPrint('[WidgetDebug] control colors save failed: $e');
    }
  }

  /// What the widget still holds from the last run, so the same book keeps
  /// its colors and another book's get dropped.
  Future<void> _loadControlColors() async {
    try {
      final colors = await HomeWidget.getWidgetData<String>('widget_control_colors', defaultValue: '');
      final item = await HomeWidget.getWidgetData<String>('widget_control_colors_item', defaultValue: '');
      if (_controlColorsFor != null || _controlColors.isNotEmpty) return;
      _controlColors = colors ?? '';
      _controlColorsFor = item == null || item.isEmpty ? null : item;
    } catch (e) {
      debugPrint('[WidgetDebug] control colors load failed: $e');
    }
  }
  StreamSubscription? _clickSub;
  StreamSubscription<int?>? _serverGoalSub;
  String? _groupContainerPath;

  static const _widgetChannel = MethodChannel('com.absorb.widget');

  // Last authoritative values from the server, plus local additions since
  // then. Lets us tick the widget forward on every playback sync without a
  // network round-trip; refreshStats overwrites the base and resets the
  // accumulator so drift is corrected on every successful server fetch.
  // The base knows the day it was taken on: ticking onto one from a previous
  // day shows a total that should have reset.
  WidgetWeekStats? _statsBase;
  int _localAdded = 0;
  // Listening goal targets in minutes, 0 when off, and the yearly book goal.
  Map<String, int> _goalTargets = const {};
  int _localYearGoal = 0;
  int _serverYearGoal = 0;
  String? _savedGoals;
  int? _savedYearGoal;

  String? _widgetText;
  String? _widgetColors;
  Timer? _booksWait;
  String? _booksSig;
  LibraryProvider? _booksSource;
  // Each Continue widget book's cover as last saved, and what it was saved from.
  final Map<String, ({String from, String path})> _bookCovers = {};

  /// Call after AudioPlayerService is initialized to start pushing state.
  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    if (AppPlatform.isAndroid) await _loadControlColors();

    // Set up App Group for iOS widget data sharing.
    if (AppPlatform.isIOS) {
      await HomeWidget.setAppGroupId(_appGroupId);
      _appGroupSet = true;
      debugPrint('[WidgetDebug] setAppGroupId=$_appGroupId');
      try {
        _groupContainerPath = await _widgetChannel.invokeMethod<String>(
          'getGroupContainerPath',
        );
        debugPrint(
          '[WidgetDebug] groupContainerPath=${_groupContainerPath ?? "<null>"}',
        );
      } catch (e) {
        debugPrint('[WidgetDebug] Failed to get group container path: $e');
      }

      // Receive widget AppIntent actions (and bridged Swift log lines)
      // forwarded from AppDelegate.
      _widgetChannel.setMethodCallHandler((call) async {
        if (call.method == 'widgetAction') {
          final action = (call.arguments as Map?)?['action'] as String?;
          debugPrint('[WidgetDebug] widgetAction received: $action');
          switch (action) {
            case 'playPause':
              await _handlePlayPause();
              break;
            case 'skipBack':
              _handleSkipBack();
              break;
            case 'skipForward':
              _handleSkipForward();
              break;
          }
        } else if (call.method == 'log') {
          final msg = (call.arguments as Map?)?['msg'] as String?;
          if (msg != null) debugPrint('[WidgetDebug] $msg');
        } else if (call.method == 'reassertClaim') {
          // Native saw the session torn down with no ended event coming
          // (headphones disconnected while paused) - take the claim back so
          // the next press still reaches this app. Slight delay so the route
          // change finishes settling first.
          Future.delayed(const Duration(milliseconds: 1500), () {
            AudioPlayerService().reassertIosClaimWhilePaused(
              'route disconnected',
            );
          });
        }
        return null;
      });

      // Native buffers its early log lines (Flutter keeps only one
      // pre-handler message per channel); this tells AppDelegate the handler
      // is live so it can flush them and switch to sending directly.
      try {
        await _widgetChannel.invokeMethod('logReady');
      } catch (e) {
        debugPrint('[WidgetDebug] logReady failed: $e');
      }
    }

    final player = AudioPlayerService();
    player.addListener(_onPlayerChanged);
    SleepTimerService().addListener(_onSleepChanged);
    // A cover shape change shows another picture on BookOrbit.
    PlayerSettings.settingsChanged.addListener(_onPlayerChanged);
    PlayerSettings.settingsChanged.addListener(_onStatsSettingsChanged);
    PlayerSettings.settingsChanged.addListener(_onWidgetColorsChanged);
    _serverGoalSub?.cancel();
    _serverGoalSub = YearBookGoalResult.saved.listen(_onServerYearGoalSaved);
    // The iPhone widgets take the glass look along with the app.
    NativeTabBar.active.addListener(_scheduleUpdate);

    // Listen for widget click actions (e.g. play/pause button)
    _clickSub = HomeWidget.widgetClicked.listen(_onWidgetClicked);
    WearPlayerService.instance.listen();

    // Check if the app was cold-started from a widget tap
    final launchUri = await HomeWidget.initiallyLaunchedFromHomeWidget();
    debugPrint('[HomeWidget] initiallyLaunchedFromHomeWidget=$launchUri');
    if (launchUri != null) {
      _onWidgetClicked(launchUri);
    }

    // Push current state in case a widget already exists.
    unawaited(_saveWidgetColors());
    _scheduleUpdate();
    WidgetLookService.instance.start();
    // Fetch stats in the background so the StatsWidget renders fresh on launch.
    refreshStats();

    // Poll stats so "today" keeps ticking on the widget during long listening
    // sessions. Stopped while backgrounded-and-paused (see onAppBackgrounded)
    // so it doesn't drain battery overnight. 15-min cadence matches the
    // refresh throttle.
    _ensureStatsTimer();

    // Phase 1.4 hand-off heartbeat. The iOS native player core checks this
    // before driving audio: a recent timestamp means this process's Flutter
    // is alive and owns playback, so the native side bails. Stale or missing
    // means Flutter is dead and the widget can take over. The key is
    // pid-scoped: a widget intent can launch a second, headless copy of the
    // app whose Flutter also heartbeats, and on a shared key that made every
    // process think its own Flutter was alive (#285).
    if (AppPlatform.isIOS) {
      _writeOwnerHeartbeat();
      _heartbeatTimer?.cancel();
      _heartbeatTimer = Timer.periodic(
        const Duration(seconds: 10),
        (_) => _writeOwnerHeartbeat(),
      );
    }
  }

  Future<void> _writeOwnerHeartbeat() async {
    try {
      await HomeWidget.saveWidgetData<int>(
        'flutter_alive_at_$pid',
        DateTime.now().millisecondsSinceEpoch,
      );
    } catch (e) {
      debugPrint('[WidgetDebug] heartbeat write failed: $e');
    }
  }

  @visibleForTesting
  static bool supportsStashedNowPlayingPosition(TargetPlatform platform) =>
      platform == TargetPlatform.android || platform == TargetPlatform.iOS;

  static double? newerStashedNowPlayingPosition(
    double startTime,
    double? stashedPosition,
  ) => stashedPosition != null && stashedPosition > startTime + 1.0
      ? stashedPosition
      : null;

  static const _markerScopeKey = 'widget_item_scope';

  /// The book or episode played last, or null when there is none or another
  /// account played it. The record is kept for the whole phone, and on a
  /// different BookOrbit server the same number is a different book.
  static ({String itemId, String? episodeId})? lastPlayedMarker(SharedPreferences prefs) {
    final itemId = prefs.getString('widget_item_id');
    if (itemId == null || itemId.isEmpty) return null;
    final accounts = UserAccountService();
    final playedOn = prefs.getString(_markerScopeKey) ?? '';
    final current = accounts.activeScopeKey;
    if (current.isNotEmpty && playedOn != current) {
      final bookOrbitId = int.tryParse(itemId) != null;
      if (bookOrbitId != ServerBackend.active.isBookOrbit) return null;
      if (playedOn.isNotEmpty) {
        final me = accounts.accounts.where((a) => a.scopeKey == current).firstOrNull;
        final samePerson = me != null && playedOn.endsWith('_${me.username}');
        // One Audiobookshelf server is often saved under two addresses. An
        // address no account has any more was this one's before it changed.
        final moved = !accounts.accounts.any((a) => a.scopeKey == playedOn);
        if (!samePerson || (bookOrbitId && !moved)) return null;
      }
    }
    return (itemId: itemId, episodeId: prefs.getString('widget_episode_id'));
  }

  /// Whether the local progress record for the last-played item says it is
  /// done: flagged finished, or saved within a second of the end, which is
  /// the same cut-off the play path uses to start a book over.
  static bool lastPlayedIsFinished(Map<String, dynamic>? local) {
    if (local == null) return false;
    if (local['isFinished'] == true) return true;
    final duration = (local['duration'] as num?)?.toDouble() ?? 0;
    final currentTime = (local['currentTime'] as num?)?.toDouble() ?? 0;
    return duration > 0 && currentTime >= duration - 1.0;
  }

  /// Whether the server holds the last-played item as finished. The phone
  /// only knows a book is done when it finished here, so one finished on
  /// another device or marked finished on the server still read as something
  /// to resume. Offline, slow or no record reads as not finished and leaves
  /// the local answer standing.
  static Future<bool> finishedOnServer(
    Future<Map<String, dynamic>?> Function() fetch, {
    Duration wait = const Duration(seconds: 3),
  }) async {
    try {
      return lastPlayedIsFinished(await fetch().timeout(wait));
    } catch (_) {
      return false;
    }
  }

  /// The stash readers/writers below can run before [init] (the boot-time
  /// engine adopt fires right after the player service starts), and the
  /// HomeWidget plugin throws on iOS until it has been told the app group.
  /// Idempotent, so calling it again from [init] is fine.
  bool _appGroupSet = false;
  Future<void> _ensureAppGroupId() async {
    if (_appGroupSet || !AppPlatform.isIOS) return;
    await HomeWidget.setAppGroupId(_appGroupId);
    _appGroupSet = true;
  }

  /// Overwrite the stashed position with a live engine reading, so a restore
  /// that prefers the stash resumes exactly where the audio actually is
  /// instead of jumping back to an older save.
  Future<void> stashLivePosition(double seconds) async {
    try {
      await _ensureAppGroupId();
      await HomeWidget.saveWidgetData<double>('np_position_s', seconds);
    } catch (e) {
      debugPrint('[WidgetDebug] stashLivePosition failed: $e');
    }
  }

  /// Read the last stashed playback position for an item. On iOS the native
  /// player may have advanced it while Flutter was dead. On Android it is an
  /// independent fallback when a headless Android Auto launch has stale
  /// SharedPreferences or browse-tree state.
  Future<double?> getStashedNowPlayingPosition(
    String itemId,
    String? episodeId,
  ) async {
    if (!supportsStashedNowPlayingPosition(defaultTargetPlatform)) return null;
    try {
      await _ensureAppGroupId();
      final stashedItem = await HomeWidget.getWidgetData<String>('np_item_id');
      if (stashedItem != itemId) return null;
      final stashedEpisode = await HomeWidget.getWidgetData<String>(
        'np_episode_id',
      );
      if (stashedEpisode != episodeId) return null;
      final pos = await HomeWidget.getWidgetData<double>('np_position_s');
      return pos;
    } catch (e) {
      debugPrint('[WidgetDebug] getStashedNowPlayingPosition failed: $e');
      return null;
    }
  }

  /// Forget the stashed position for [itemId] when progress is reset or the
  /// item is marked not finished. Otherwise the next play resumes from the
  /// stash and the first sync writes the old spot straight back to the server.
  Future<void> clearStashedNowPlayingPosition(
    String itemId,
    String? episodeId,
  ) async {
    if (!supportsStashedNowPlayingPosition(defaultTargetPlatform)) return;
    try {
      await _ensureAppGroupId();
      final stashedItem = await HomeWidget.getWidgetData<String>('np_item_id');
      if (stashedItem != itemId) return;
      final stashedEpisode =
          await HomeWidget.getWidgetData<String>('np_episode_id');
      if (stashedEpisode != episodeId) return;
      await HomeWidget.saveWidgetData<double>('np_position_s', 0.0);
      debugPrint('[WidgetDebug] Cleared stashed position for $itemId ep=$episodeId');
    } catch (e) {
      debugPrint('[WidgetDebug] clearStashedNowPlayingPosition failed: $e');
    }
  }

  void dispose() {
    _progressTimer?.cancel();
    _statsTimer?.cancel();
    _heartbeatTimer?.cancel();
    _pendingUpdate?.cancel();
    _clickSub?.cancel();
    AudioPlayerService().removeListener(_onPlayerChanged);
    SleepTimerService().removeListener(_onSleepChanged);
    PlayerSettings.settingsChanged.removeListener(_onStatsSettingsChanged);
    PlayerSettings.settingsChanged.removeListener(_onWidgetColorsChanged);
    _serverGoalSub?.cancel();
    _serverGoalSub = null;
    _booksWait?.cancel();
    _booksSource?.removeListener(_scheduleBooksWrite);
  }

  void _onWidgetClicked(Uri? uri) {
    debugPrint('[HomeWidget] widgetClicked: $uri');
    if (uri == null) return;
    if (uri.host == 'widget') {
      switch (uri.path) {
        case '/play_pause':
          _handlePlayPause();
          break;
        case '/skip_back':
          _handleSkipBack();
          break;
        case '/skip_forward':
          _handleSkipForward();
          break;
        case '/play_item':
          // Triggered by WearPlayerCommandListenerService when the watch
          // taps an item in Continue Listening. Unconditional — replaces
          // any current session (the watch already knows what it picked).
          final itemId = uri.queryParameters['itemId'];
          final rawEpisode = uri.queryParameters['episodeId'];
          final episodeId = (rawEpisode == null || rawEpisode.isEmpty)
              ? null
              : rawEpisode;
          final position = double.tryParse(uri.queryParameters['position'] ?? '');
          if (itemId != null && itemId.isNotEmpty) {
            _handlePlayItem(
              itemId,
              episodeId,
              position: position != null && position.isFinite && position > 0 ? position : null,
            );
          }
          break;
        case '/next_chapter':
        case '/prev_chapter':
        case '/bookmark':
        case '/stop':
        case '/sleep':
        case '/seek':
        case '/speed':
          // The watch asked while the app was down, so it was started with
          // the request in its launch URI.
          WearCommands.handle(
            uri.path.substring(1),
            Map<String, dynamic>.from(uri.queryParameters),
          );
          break;
        case '/stats':
          _handleOpenStats();
          break;
        case '/open_item':
          final itemId = uri.queryParameters['itemId'];
          final rawEpisode = uri.queryParameters['episodeId'];
          if (itemId != null && itemId.isNotEmpty) {
            _handleOpenItem(itemId, rawEpisode == null || rawEpisode.isEmpty ? null : rawEpisode);
          }
          break;
        case '/configure':
          final id = int.tryParse(uri.queryParameters['id'] ?? '');
          final kind = WidgetKind.fromId(uri.queryParameters['kind']);
          if (id != null && id > 0 && kind != null) unawaited(_handleConfigure(id, kind));
          break;
      }
    }
  }

  Future<void> _handleOpenStats() async {
    for (int i = 0; i < 20; i++) {
      if (AppShell.openStatsGlobal()) return;
      await Future.delayed(const Duration(milliseconds: 250));
    }
    debugPrint('[StatsWidget] open stats: app shell never became ready');
  }

  Future<void> _handleOpenItem(String itemId, String? episodeId) async {
    for (int i = 0; i < 20; i++) {
      if (AppShell.openItemGlobal(itemId, episodeId: episodeId)) return;
      await Future.delayed(const Duration(milliseconds: 250));
    }
    debugPrint('[HomeWidget] open item: app shell never became ready');
  }

  Future<void> _handleConfigure(int appWidgetId, WidgetKind kind) async {
    for (int i = 0; i < 20; i++) {
      final nav = rootNavigatorKey.currentState;
      if (AppShell.isReady && nav != null) {
        // An options page left open from last time gives way to this one.
        nav.popUntil((route) => route.settings.name != WidgetSettingsScreen.routeName);
        unawaited(nav.push(WidgetSettingsScreen.route(appWidgetId, kind)));
        return;
      }
      await Future.delayed(const Duration(milliseconds: 250));
    }
    debugPrint('[HomeWidget] configure: app shell never became ready');
  }

  /// Draws one kind of Android widget again, for changed options.
  Future<void> redrawAndroidWidget(WidgetKind kind) async {
    if (!AppPlatform.isAndroid) return;
    try {
      await HomeWidget.updateWidget(
        name: kind.className,
        qualifiedAndroidName: '$_androidWidgetPackage.${kind.className}',
      );
    } catch (e) {
      debugPrint('[WidgetDebug] ${kind.className} redraw failed: $e');
    }
  }

  /// Public entry point for cold-start resume of the last-played item.
  ///
  /// Wraps the original widget play/pause handler so the same restore path
  /// can be invoked from elsewhere (for example from AudioPlayerService when
  /// a media button press hits the service before the UI has bootstrapped
  /// the current item).
  Future<void> resumeLastPlayedIfAvailable() => _handlePlayPause();

  /// When [itemId]'s cover last changed, as best this phone knows: the
  /// newest of the server's last change to the book, the saved cover file,
  /// and a refresh this run. The watch uses it to stop showing a cover it
  /// kept from before.
  int _coverVersion(String itemId) {
    var version = AndroidAutoService.coverTsFor(itemId) ?? 0;
    final context = rootNavigatorKey.currentContext;
    if (context != null) {
      try {
        final updated = Provider.of<LibraryProvider>(context, listen: false).itemUpdatedAt(itemId);
        if (updated != null && updated > version) version = updated;
      } catch (_) {}
    }
    final path = DownloadService().getInfo(itemId).localCoverPath;
    if (path != null && path.isNotEmpty) {
      try {
        final saved = File(path).lastModifiedSync().millisecondsSinceEpoch;
        if (saved > version) version = saved;
      } catch (_) {}
    }
    return version;
  }

  /// The watch picked a book to play on this phone.
  Future<void> playItemFromWatch(String itemId, String? episodeId, {double? position}) =>
      _handlePlayItem(itemId, episodeId, position: position);

  void _handleSkipBack() {
    final player = AudioPlayerService();
    debugPrint('[WidgetDebug] _handleSkipBack hasBook=${player.hasBook}');
    if (!player.hasBook) return;
    player.skipBackward();
  }

  void _handleSkipForward() {
    final player = AudioPlayerService();
    debugPrint('[WidgetDebug] _handleSkipForward hasBook=${player.hasBook}');
    if (!player.hasBook) return;
    player.skipForward();
  }

  /// Start playback of a specific item. Used by the watch's Continue
  /// Listening tap → WearPlayerCommandListenerService → /play_item URI.
  /// Always plays (no toggle path) — the watch already chose which book
  /// it wants and the user expects an immediate switch. A [position] is
  /// where the watch was in it, so the phone carries on from there instead
  /// of from its own or the server's older spot.
  Future<void> _handlePlayItem(String itemId, String? episodeId, {double? position}) async {
    debugPrint(
      '[HomeWidget] _handlePlayItem itemId=$itemId episodeId=$episodeId position=$position',
    );
    final player = AudioPlayerService();

    final prefs = await SharedPreferences.getInstance();
    final serverUrl = prefs.getString('server_url');
    final token = prefs.getString('token');
    if (serverUrl == null || token == null) {
      debugPrint('[HomeWidget] play_item: no session in prefs');
      return;
    }
    final refreshToken = prefs.getString('refresh_token');
    final username = prefs.getString('username');

    Map<String, String>? customHeaders;
    final headersJson = prefs.getString('custom_headers');
    if (headersJson != null) {
      try {
        customHeaders = Map<String, String>.from(
          jsonDecode(headersJson) as Map,
        );
      } catch (_) {}
    }

    final api = ApiService.forSession(
      backend: ServerBackend.loadActive(prefs),
      baseUrl: serverUrl,
      token: token,
      refreshToken: refreshToken,
      isLegacyToken: refreshToken == null,
      customHeaders: customHeaders ?? const {},
      loadPersistedTokens: () =>
          UserAccountService().loadPersistedTokens(serverUrl, username),
      onTokensRefreshed: (access, refresh) =>
          UserAccountService().persistRefreshedTokens(
            access,
            refresh,
            serverUrl: serverUrl,
            username: username,
          ),
    );
    await api.ensureMediaReady();

    try {
      final fullItem = await api.getLibraryItem(itemId);
      if (fullItem == null) {
        debugPrint('[HomeWidget] play_item: getLibraryItem returned null');
        return;
      }
      final media = fullItem['media'] as Map<String, dynamic>? ?? {};
      final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
      final title = metadata['title'] as String? ?? '';
      final author = metadata['authorName'] as String? ?? '';
      final coverUrl = api.getCoverUrl(itemId);
      final duration = (media['duration'] is num)
          ? (media['duration'] as num).toDouble()
          : 0.0;
      final chapters = (media['chapters'] as List<dynamic>?) ?? [];

      if (episodeId != null) {
        final episodes = (media['episodes'] as List<dynamic>?) ?? [];
        final episode = episodes.cast<Map<String, dynamic>>().firstWhere(
          (e) => e['id'] == episodeId,
          orElse: () => <String, dynamic>{},
        );
        final epTitle = episode['title'] as String? ?? title;
        final epDuration =
            (episode['duration'] as num?)?.toDouble() ?? duration;
        await player.playItem(
          api: api,
          itemId: itemId,
          title: epTitle,
          author: title,
          coverUrl: coverUrl,
          totalDuration: epDuration,
          chapters: const [],
          startTime: position ?? 0,
          forceStartTime: position != null,
          episodeId: episodeId,
          episodeTitle: epTitle,
          libraryId: fullItem['libraryId'] as String?,
        );
      } else {
        await player.playItem(
          api: api,
          itemId: itemId,
          title: title,
          author: author,
          coverUrl: coverUrl,
          totalDuration: duration,
          chapters: chapters,
          startTime: position ?? 0,
          forceStartTime: position != null,
          libraryId: fullItem['libraryId'] as String?,
        );
      }
    } catch (e) {
      debugPrint('[HomeWidget] play_item failed: $e');
    }
  }

  Future<void> _handlePlayPause() async {
    final player = AudioPlayerService();
    debugPrint(
      '[WidgetDebug] _handlePlayPause hasBook=${player.hasBook} isPlaying=${player.isPlaying}\n'
      'Caller:\n${StackTrace.current}',
    );

    // A session can already be loaded when this fires: iOS always routes
    // widget links here, and on Android the launch path races the session
    // restore (or arrives from stale widget wiring after a process death).
    // A play tap must never be a silent no-op, so toggle rather than assume
    // the MediaSession broadcast handled it.
    if (player.hasBook) {
      if (player.isPlaying) {
        debugPrint('[WidgetDebug]   -> pause()');
        player.pause();
      } else {
        debugPrint('[WidgetDebug]   -> play()');
        player.play();
      }
      return;
    }

    // No active session — cold resume (app stays open for initial setup)
    final cancels = player.coldStartCancels;
    try {
      final last = await findLastPlayed();
      if (last == null) return;
      if (player.coldStartCancels != cancels) {
        debugPrint('[HomeWidget] play_pause: called off while getting ready');
        return;
      }
      await player.playItem(
        api: last.api,
        itemId: last.itemId,
        title: last.title,
        author: last.author,
        coverUrl: last.coverUrl,
        totalDuration: last.duration,
        chapters: last.chapters,
        episodeId: last.episodeId,
        episodeTitle: last.episodeId != null ? last.title : null,
        libraryId: last.libraryId,
      );
    } catch (e) {
      debugPrint('[HomeWidget] Resume playback failed: $e');
    }
  }

  /// What play starts when nothing is loaded, or null when there is nothing
  /// to resume or it can't be reached. [offline] looks at downloads only.
  Future<LastPlayed?> findLastPlayed({bool offline = false}) async {
    final prefs = await SharedPreferences.getInstance();
    final marker = lastPlayedMarker(prefs);
    debugPrint('[HomeWidget] play_pause: cold resume, itemId=${marker?.itemId}');
    if (marker == null) return null;
    final (:itemId, :episodeId) = marker;

    // The last-played marker still names an item after it finishes with
    // nothing queued behind it. A headset or car play press then restarted
    // it from the top (the play path treats a saved position at the end as
    // "start over") and the first sync un-finished it on the server
    // (GH #374). A finished item is nothing to resume.
    final progressKey = episodeId != null ? '$itemId-$episodeId' : itemId;
    if (lastPlayedIsFinished(
      await ProgressSyncService().getLocal(progressKey),
    )) {
      debugPrint(
        '[HomeWidget] play_pause: last played $progressKey is finished - '
        'nothing to resume',
      );
      return null;
    }

    final api = _apiFromPrefs(prefs);
    debugPrint(
      '[HomeWidget] play_pause: api=${api != null}',
    );
    if (api == null) return null;

    // A car that sends play as it connects then started a book finished
    // elsewhere from the top, and the first sync un-finished it.
    Map<String, dynamic>? serverProgress;
    if (!offline &&
        await finishedOnServer(
          () async => serverProgress = await api.getItemProgress(progressKey),
        )) {
      debugPrint(
        '[HomeWidget] play_pause: last played $progressKey is finished on '
        'the server - nothing to resume',
      );
      return null;
    }

    // A downloaded item needs nothing from the server to start: the download
    // record already carries title/author/duration/chapters, so play it now
    // instead of holding a headphone / widget press behind getLibraryItem
    // (15s timeout, and no playback at all if it failed - GH #321).
    final downloaded =
        _lastFromDownloadRecord(api, itemId, episodeId, serverProgress);
    if (downloaded != null || offline) return downloaded;

    debugPrint(
      '[HomeWidget] play_pause: fetching item $itemId (episode=$episodeId)',
    );
    final fullItem = await api.getLibraryItem(itemId);
    if (fullItem == null) {
      debugPrint('[HomeWidget] play_pause: getLibraryItem returned null');
      return null;
    }

    final media = fullItem['media'] as Map<String, dynamic>? ?? {};
    final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
    final title = metadata['title'] as String? ?? '';
    final duration = (media['duration'] is num)
        ? (media['duration'] as num).toDouble()
        : 0.0;
    Map<String, dynamic>? episode;
    if (episodeId != null) {
      for (final e in (media['episodes'] as List<dynamic>?) ?? const []) {
        if (e is Map<String, dynamic> && e['id'] == episodeId) episode = e;
      }
    }
    return LastPlayed(
      api: api,
      itemId: itemId,
      episodeId: episodeId,
      title: episode?['title'] as String? ?? title,
      author: episodeId != null
          ? title
          : metadata['authorName'] as String? ?? '',
      coverUrl: api.coverForEpisode(itemId, episodeId),
      duration: (episode?['duration'] as num?)?.toDouble() ?? duration,
      chapters: episodeId != null
          ? const []
          : (media['chapters'] as List<dynamic>?) ?? [],
      libraryId: fullItem['libraryId'] as String?,
      serverProgress: serverProgress,
      removed: episodeId != null && episode == null,
    );
  }

  /// A saved session rebuilt from prefs, for paths that run before (or
  /// without) the providers - the widget cold resume and the launch-time
  /// load-paused. Null when no server credentials are saved.
  ApiService? _apiFromPrefs(SharedPreferences prefs) {
    final serverUrl = prefs.getString('server_url');
    final token = prefs.getString('token');
    if (serverUrl == null || token == null) return null;
    final refreshToken = prefs.getString('refresh_token');
    final username = prefs.getString('username');
    Map<String, String>? customHeaders;
    final headersJson = prefs.getString('custom_headers');
    if (headersJson != null) {
      try {
        customHeaders = Map<String, String>.from(
          jsonDecode(headersJson) as Map,
        );
      } catch (_) {}
    }
    return ApiService.forSession(
      backend: ServerBackend.loadActive(prefs),
      baseUrl: serverUrl,
      token: token,
      refreshToken: refreshToken,
      isLegacyToken: refreshToken == null,
      customHeaders: customHeaders ?? const {},
      loadPersistedTokens: () =>
          UserAccountService().loadPersistedTokens(serverUrl, username),
      onTokensRefreshed: (access, refresh) =>
          UserAccountService().persistRefreshedTokens(
            access,
            refresh,
            serverUrl: serverUrl,
            username: username,
          ),
    );
  }

  LastPlayed? _lastFromDownloadRecord(
    ApiService api,
    String itemId,
    String? episodeId,
    Map<String, dynamic>? serverProgress,
  ) {
    final downloads = DownloadService();
    final dlKey = episodeId != null ? '$itemId-$episodeId' : itemId;
    if (!downloads.isDownloaded(dlKey)) return null;
    final info = downloads.getInfo(dlKey);
    if (info.localPaths.isEmpty) return null;
    double duration = 0;
    List<dynamic> chapters = const [];
    final sessionJson = info.sessionData;
    if (sessionJson != null) {
      try {
        final session = jsonDecode(sessionJson) as Map<String, dynamic>;
        duration = (session['duration'] as num?)?.toDouble() ?? 0;
        chapters = session['chapters'] as List<dynamic>? ?? const [];
      } catch (_) {}
    }
    final title = info.title ?? '';
    debugPrint(
      '[HomeWidget] play_pause: downloaded, resuming from record (title="$title" episode=$episodeId dur=${duration.toStringAsFixed(0)}s)',
    );
    // Episode downloads store the episode as title and the show as author,
    // which is exactly what playItem wants for a podcast episode.
    return LastPlayed(
      api: api,
      itemId: itemId,
      episodeId: episodeId,
      title: title,
      author: info.author ?? '',
      coverUrl: api.coverForEpisode(itemId, episodeId),
      duration: duration,
      chapters: episodeId != null ? const [] : chapters,
      libraryId: info.libraryId,
      serverProgress: serverProgress,
      downloaded: true,
    );
  }

  void _onPlayerChanged() {
    // Throttle to max once per 2 seconds, but never drop an update —
    // schedule a deferred one so the final state always gets pushed.
    final now = DateTime.now();
    if (_lastUpdate != null &&
        now.difference(_lastUpdate!).inMilliseconds < 2000) {
      _pendingUpdate?.cancel();
      _pendingUpdate = Timer(const Duration(seconds: 2), _scheduleUpdate);
      return;
    }
    _scheduleUpdate();
  }

  // The timer ticks every second and the watch counts down by itself, so
  // only a timer set, added to, cancelled or down another minute goes out.
  String? _sleepSig;

  void _onSleepChanged() {
    final sleep = SleepTimerService();
    final sig = switch (sleep.mode) {
      SleepTimerMode.time => 'time:${sleep.timeRemaining.inMinutes}',
      SleepTimerMode.chapters => 'chapters:${sleep.chaptersRemaining}',
      SleepTimerMode.episodes => 'episodes',
      SleepTimerMode.off => null,
    };
    if (sig == _sleepSig) return;
    _sleepSig = sig;
    _onPlayerChanged();
  }

  /// Sends the watch the current state again, for a change it should see
  /// right away even with nothing playing, such as a new app icon.
  void republishToWatch() => _scheduleUpdate();

  /// Schedule an update on the next microtask so we never do async work
  /// inside the synchronous ChangeNotifier callback.
  void _scheduleUpdate() {
    if (_updating) return;
    _updating = true;
    Future.microtask(() async {
      try {
        await _updateWidgetData();
      } catch (e) {
        debugPrint('[HomeWidget] Update failed: $e');
      } finally {
        _updating = false;
      }
    });
  }

  Future<void> _updateWidgetData() async {
    _lastUpdate = DateTime.now();
    final player = AudioPlayerService();
    final hasBook = player.hasBook;

    debugPrint(
      '[WidgetDebug] _updateWidgetData hasBook=$hasBook isPlaying=${player.isPlaying} title="${player.currentTitle ?? ""}" itemId=${player.currentItemId}',
    );

    await HomeWidget.saveWidgetData<bool>('widget_has_book', hasBook);
    await HomeWidget.saveWidgetData<bool>('widget_glass', NativeTabBar.active.value);

    // Push user's skip durations so the widget shows them on the buttons.
    final skipBack = await PlayerSettings.getEffectiveBackSkip(
      libraryId: player.currentLibraryId,
    );
    final skipForward = await PlayerSettings.getEffectiveForwardSkip(
      libraryId: player.currentLibraryId,
    );
    await HomeWidget.saveWidgetData<int>('widget_skip_back', skipBack);
    await HomeWidget.saveWidgetData<int>('widget_skip_forward', skipForward);

    if (hasBook) {
      // GH #298: the widget is a now-playing surface too — show the chapter as
      // the title and "Author · Book" beneath, same as the lock screen. The
      // separate chapter line is cleared so the large widget doesn't repeat it.
      await HomeWidget.saveWidgetData<String>(
        'widget_title',
        player.nowPlayingTitle,
      );
      await HomeWidget.saveWidgetData<String>(
        'widget_author',
        player.nowPlayingSubtitle,
      );
      await HomeWidget.saveWidgetData<String>('widget_chapter', '');
      await HomeWidget.saveWidgetData<bool>(
        'widget_is_playing',
        player.isPlaying,
      );

      final totalDur = player.totalDuration;
      final posSec = player.position.inMilliseconds / 1000.0;
      int progress = 0;
      if (player.notifChapterMode) {
        // Chapter-progress mode: fill the widget bar over the current chapter,
        // matching the notification and Android Auto (same setting drives all).
        final chStart = player.currentChapterStart;
        final chLen = player.currentChapterEnd - chStart;
        if (chLen > 0) {
          progress = (((posSec - chStart) / chLen) * 1000).round().clamp(
            0,
            1000,
          );
        }
      } else if (totalDur > 0) {
        progress = ((posSec / totalDur) * 1000).round().clamp(0, 1000);
      }
      await HomeWidget.saveWidgetData<int>('widget_progress', progress);

      // Base state for the Android widget's live clock: the native side
      // extrapolates position from the last pushed position + wall-clock
      // timestamp + speed, so it can tick every second between these
      // (throttled) pushes. Chapter bounds come from np_chapters_json.
      await HomeWidget.saveWidgetData<int>(
        'widget_pos_abs_ms',
        player.position.inMilliseconds,
      );
      await HomeWidget.saveWidgetData<int>(
        'widget_total_ms',
        (totalDur * 1000).round(),
      );
      await HomeWidget.saveWidgetData<int>(
        'widget_pos_at_s',
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
      );
      await HomeWidget.saveWidgetData<int>(
        'widget_speed_x100',
        (player.speed * 100).round(),
      );
      await HomeWidget.saveWidgetData<bool>(
        'widget_chapter_mode',
        player.notifChapterMode,
      );
      final episodeId = player.currentEpisodeId;
      await HomeWidget.saveWidgetData<String>(
        'widget_np_item',
        episodeId == null ? player.currentItemId! : '${player.currentItemId}|$episodeId',
      );

      // Persist item/episode ID so the widget can resume after app kill
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('widget_item_id', player.currentItemId!);
      await prefs.setString(_markerScopeKey, UserAccountService().activeScopeKey);
      if (player.currentEpisodeId != null) {
        await prefs.setString('widget_episode_id', player.currentEpisodeId!);
      } else {
        await prefs.remove('widget_episode_id');
      }

      // Phase 1.1: stash the playback state the iOS native player core needs
      // to resume audio without going through Flutter. AbsorbPlayerCore reads
      // these from the app group on widget tap. Keys are `np_*` (Now Playing)
      // to keep them separate from `widget_*` UI fields.
      await _stashPlaybackStateForNativeCore(player);

      // Cover art - fire-and-forget so it doesn't block the update.
      _updateCoverArt(player.currentItemId!);

      if (player.isPlaying) {
        _startProgressTimer();
      } else {
        _stopProgressTimer();
      }
    } else {
      // No active book — just mark as paused but keep the last book's data
      // so the widget still shows it after app close / force stop.
      await HomeWidget.saveWidgetData<bool>('widget_is_playing', false);
      _stopProgressTimer();
    }

    if (AppPlatform.isAndroid) {
      // Colors handed over for another book are the wrong cover's.
      final playing = _playingKey(player);
      if (hasBook && playing != null && _controlColorsFor != playing && _controlColors.isNotEmpty) {
        _controlColorsSave?.cancel();
        _controlColors = '';
        _controlColorsFor = null;
        await HomeWidget.saveWidgetData<String>('widget_control_colors', '');
        await HomeWidget.saveWidgetData<String>('widget_control_colors_item', '');
      }
      await HomeWidget.saveWidgetData<String>('widget_motion', (await PlayerSettings.getMotionLevel()).name);
      await HomeWidget.saveWidgetData<bool>('widget_speed_adjusted', await PlayerSettings.getSpeedAdjustedTime());
      await _saveWidgetText();
      // A new book, or the spreading soak a step further.
      if (hasBook) WidgetLookService.instance.refresh();
      _scheduleBooksWrite();
    } else if (AppPlatform.isIOS) {
      await _saveWidgetText();
      _scheduleBooksWrite();
    }

    await _updateAllWidgets();
    final rewind = await AutoRewindSettings.load();
    final skipBarrier = await PlayerSettings.getSkipChapterBarrier();
    final speedAdjusted = await PlayerSettings.getSpeedAdjustedTime();
    final sleepAddMinutes = await PlayerSettings.getShakeAddMinutes();
    final speedPresets = await PlayerSettings.getSpeedPresets();
    // The app's colour, picked or taken from the playing cover, so the
    // watch can wear it too.
    final manualColor = await PlayerSettings.getColorSource() == 'manual';
    final themeColor = manualColor
        ? await PlayerSettings.getManualSeedColor()
        : (await PlayerSettings.getCoverSeedColor() ?? 0xFF7C6FBF);
    final tonal = (
      on: await PlayerSettings.getTonalBackground() &&
          !await PlayerSettings.getFlatBackground() &&
          !await PlayerSettings.getEinkMode(),
      strength: await PlayerSettings.getTonalStrength(),
      soft: !manualColor && !await PlayerSettings.getTrueCoverColors(),
    );
    final deleteFinished = await PlayerSettings.getRollingDownloadDeleteFinished();
    final windDown = (
      fadeOut: await PlayerSettings.getSleepFadeOut(),
      fadeSec: await PlayerSettings.getSleepFadeDuration(),
      chime: await PlayerSettings.getSleepChime(),
      chimeVolume: await PlayerSettings.getSleepChimeVolume(),
    );
    _pushToWear(player, hasBook, skipBack, skipForward, rewind, skipBarrier, speedAdjusted, sleepAddMinutes, speedPresets, themeColor, tonal, deleteFinished, windDown);
  }

  /// Mirror the same snapshot we just wrote to the home widget to the
  /// paired Wear OS companion. No-op off Android / when no watch is
  /// connected; cost is negligible (one MethodChannel call).
  void _pushToWear(
    AudioPlayerService player,
    bool hasBook,
    int skipBack,
    int skipForward,
    AutoRewindSettings rewind,
    bool skipChapterBarrier,
    bool speedAdjustedTime,
    int sleepAddMinutes,
    List<double> speedPresets,
    int themeColor,
    ({bool on, double strength, bool soft}) tonal,
    bool deleteFinished,
    ({bool fadeOut, int fadeSec, bool chime, double chimeVolume}) windDown,
  ) {
    if (!AppPlatform.isAndroid) return;
    final chapterTitle = player.currentChapter?['title'] as String?;
    final chapters = hasBook ? player.chapters : const <dynamic>[];
    var chapterIndex = -1;
    if (hasBook && chapters.isNotEmpty) {
      final posS = player.position.inMilliseconds / 1000.0;
      for (var i = chapters.length - 1; i >= 0; i--) {
        final start = ((chapters[i] as Map)['start'] as num?)?.toDouble() ?? 0;
        if (posS >= start) {
          chapterIndex = i;
          break;
        }
      }
    }
    final sleep = SleepTimerService();
    final sleepMode = switch (sleep.mode) {
      SleepTimerMode.time => 'time',
      SleepTimerMode.chapters => 'chapters',
      SleepTimerMode.episodes => 'episodes',
      SleepTimerMode.off => null,
    };
    WearPlayerService.instance.publishChapters(hasBook ? player.currentItemId : null, chapters);
    WearPlayerService.instance.publishBookmarks(
        hasBook && player.currentEpisodeId == null ? player.currentItemId : null);
    WearPlayerService.instance.publish(
      hasBook: hasBook,
      itemId: hasBook ? player.currentItemId : null,
      title: hasBook ? player.currentTitle : null,
      author: hasBook ? player.currentAuthor : null,
      chapter: hasBook ? chapterTitle : null,
      episodeId: hasBook ? player.currentEpisodeId : null,
      isPlaying: player.isPlaying,
      positionMs: player.position.inMilliseconds,
      durationMs: (player.totalDuration * 1000).round(),
      speed: player.speed.toDouble(),
      skipBackSec: skipBack,
      skipForwardSec: skipForward,
      chapterStartMs: hasBook ? (player.currentChapterStart * 1000).round() : 0,
      chapterEndMs: hasBook ? (player.currentChapterEnd * 1000).round() : 0,
      autoRewindEnabled: rewind.enabled,
      autoRewindMinSec: rewind.minRewind,
      autoRewindMaxSec: rewind.maxRewind,
      autoRewindDelaySec: rewind.activationDelay,
      autoRewindChapterBarrier: rewind.chapterBarrier,
      autoRewindSessionStart: rewind.sessionStartRewind,
      skipChapterBarrier: skipChapterBarrier,
      speedAdjustedTime: speedAdjustedTime,
      chapterIndex: chapterIndex,
      chapterCount: chapters.length,
      sleepMode: sleepMode,
      sleepAddMinutes: sleepAddMinutes,
      speedPresets: speedPresets,
      sleepEndsAtMs: sleep.mode == SleepTimerMode.time
          ? DateTime.now().millisecondsSinceEpoch + sleep.timeRemaining.inMilliseconds
          : 0,
      sleepChaptersLeft: sleep.mode == SleepTimerMode.chapters ? sleep.chaptersRemaining : 0,
      themeColor: themeColor,
      tonal: tonal.on,
      tonalStrength: tonal.strength,
      tonalSoft: tonal.soft,
      coverVersion: hasBook && player.currentItemId != null ? _coverVersion(player.currentItemId!) : 0,
      appIcon: AppIconService.supported ? AppIconService.current.value : null,
      deleteFinished: deleteFinished,
      sleepFadeOut: windDown.fadeOut,
      sleepFadeSec: windDown.fadeSec,
      sleepChime: windDown.chime,
      sleepChimeVolume: windDown.chimeVolume,
    );
  }

  /// Phase 1.1: write everything the iOS native player core needs to resume
  /// playback without Flutter being alive. Lives in the same app group so
  /// `AbsorbPlayerCore` (Swift) can read it via `UserDefaults(suiteName:)`.
  ///
  /// Streaming case (Phase 2) will need the server URL + auth token too;
  /// for now we only stash the file paths so Phase 1.3 (downloaded books)
  /// can play.
  Future<void> _stashPlaybackStateForNativeCore(
    AudioPlayerService player,
  ) async {
    final itemId = player.currentItemId;
    if (itemId == null) return;
    // While a new item is loading the ids already point at it but the
    // player's position still belongs to the previous source. Stamping that
    // pair leaves the new episode carrying the old one's position when the
    // load fails (GH #385: a podcast auto-advance whose session never
    // started resumed the next episode from the end of the previous one).
    // The stash catches up on the update that follows a finished load.
    if (player.isLoadingNewItem) {
      debugPrint('[WidgetDebug] Skipping np stash while $itemId is loading');
      return;
    }
    await HomeWidget.saveWidgetData<String>('np_item_id', itemId);
    await HomeWidget.saveWidgetData<String?>(
      'np_episode_id',
      player.currentEpisodeId,
    );

    final posSec = player.position.inMilliseconds / 1000.0;
    await HomeWidget.saveWidgetData<double>('np_position_s', posSec);
    await HomeWidget.saveWidgetData<double>('np_total_s', player.totalDuration);
    // The metadata total the in-app cards display - can differ from the
    // session total above by minutes, and the widget must show the same
    // numbers as the app.
    await HomeWidget.saveWidgetData<double>(
      'np_display_total_s',
      player.displayDuration,
    );
    await HomeWidget.saveWidgetData<double>('np_speed', player.speed);
    // The iOS cover art widget divides its remaining time by the speed only
    // when the in-app player does, so the two always show the same number.
    await HomeWidget.saveWidgetData<bool>(
      'np_speed_adjusted',
      await PlayerSettings.getSpeedAdjustedTime(),
    );

    // Chapters serialize as a JSON array of {start, end, title} maps. The
    // native side decodes lazily; if decoding fails we fall back to no
    // chapter info and play the file straight through.
    try {
      await HomeWidget.saveWidgetData<String>(
        'np_chapters_json',
        jsonEncode(player.chapters),
      );
    } catch (e) {
      debugPrint('[WidgetDebug] chapter encode failed: $e');
      await HomeWidget.saveWidgetData<String>('np_chapters_json', '[]');
    }

    // Downloaded audio file paths (one per track for multi-file books).
    final download = DownloadService().getInfo(itemId);
    final paths = download.localPaths;
    await HomeWidget.saveWidgetData<String>(
      'np_audio_paths_json',
      jsonEncode(paths),
    );
    await HomeWidget.saveWidgetData<bool>('np_is_downloaded', paths.isNotEmpty);

    // Streaming endpoints (token already in URL, plus any reverse-proxy
    // headers like Cloudflare Access). Native picks these up when
    // np_is_downloaded is false.
    await HomeWidget.saveWidgetData<String>(
      'np_stream_urls_json',
      jsonEncode(player.activeStreamUrls),
    );
    await HomeWidget.saveWidgetData<String>(
      'np_stream_headers_json',
      jsonEncode(player.activeStreamHeaders),
    );

    // Multi-track support: cumulative track start offsets so the native
    // core can figure out which track contains a given absolute position
    // (e.g. saved-position 4500s in a 3-file book might fall in track 2).
    await HomeWidget.saveWidgetData<String>(
      'np_track_offsets_json',
      jsonEncode(player.trackStartOffsets),
    );

    // Server URL + API token so the native core can push progress updates
    // directly to ABS while Flutter is dead. Lets users listen for hours
    // via the widget without their server progress falling behind.
    final api = player.currentApi;
    if (api != null) {
      // The native core only knows the Audiobookshelf progress endpoint. With
      // no token it skips the push, and the app syncs on its next start.
      await HomeWidget.saveWidgetData<String>('np_server_url', api.baseUrl);
      await HomeWidget.saveWidgetData<String>(
          'np_api_token', api.isBookOrbit ? '' : api.token);
    }

    // EQ-enabled flag in the app group so a cold widget-launch (engine never
    // loaded this process) applies the user's EQ. `eq_enabled` itself lives in
    // the default (non-group) prefs, so mirror it here as `np_eq_enabled`.
    final eqEnabled = await ScopedPrefs.getBool('eq_enabled') ?? false;
    await HomeWidget.saveWidgetData<bool>('np_eq_enabled', eqEnabled);

    // Cover path piggybacks on the existing widget_cover_path entry, but
    // expose it under the np_ namespace too for clarity on the native side.
    final coverPath = await HomeWidget.getWidgetData<String>(
      'widget_cover_path',
    );
    if (coverPath != null) {
      await HomeWidget.saveWidgetData<String>('np_cover_path', coverPath);
    }
    // GH #298: iOS native now-playing (AbsorbPlayerCore) reads these — feed it
    // the same chapter-as-title / "Author · Book" treatment as the lock screen.
    await HomeWidget.saveWidgetData<String>('np_title', player.nowPlayingTitle);
    await HomeWidget.saveWidgetData<String>(
      'np_author',
      player.nowPlayingSubtitle,
    );
    // The native core can play on through chapter changes and keep chapter
    // progress mode: give it each chapter's lines, the book title (the
    // album, which audio_service sets too) and the mode.
    try {
      await HomeWidget.saveWidgetData<String>(
        'np_chapter_lines_json',
        jsonEncode(player.nowPlayingLinesByChapter()),
      );
    } catch (e) {
      debugPrint('[WidgetDebug] chapter lines encode failed: $e');
      await HomeWidget.saveWidgetData<String>('np_chapter_lines_json', '[]');
    }
    await HomeWidget.saveWidgetData<String>(
      'np_album',
      player.currentTitle ?? '',
    );
    await HomeWidget.saveWidgetData<bool>(
      'np_chapter_mode',
      player.notifChapterMode,
    );

    debugPrint(
      '[WidgetDebug] [NativeCore] Stashed: item=$itemId ep=${player.currentEpisodeId} '
      'pos=${posSec.toStringAsFixed(1)}s tot=${player.totalDuration.toStringAsFixed(0)}s '
      'speed=${player.speed} dl=${paths.isNotEmpty} '
      'streams=${player.activeStreamUrls.length} '
      'tracks=${player.trackStartOffsets.length} '
      'server=${api?.baseUrl ?? "none"}',
    );
  }

  Future<void> _updateAllWidgets() async {
    if (AppPlatform.isAndroid) {
      for (final name in [
        _androidWidgetName,
        _androidWidgetCompactName,
        _androidWidgetTinyName,
        _androidWidgetStatsName,
        _androidWidgetCardName,
        _androidWidgetContinueName,
      ]) {
        await HomeWidget.updateWidget(
          name: name,
          qualifiedAndroidName: '$_androidWidgetPackage.$name',
        );
      }
    } else if (AppPlatform.isIOS) {
      await HomeWidget.updateWidget(iOSName: _iOSWidgetName);
      await HomeWidget.updateWidget(iOSName: _iOSArtWidgetName);
      await HomeWidget.updateWidget(iOSName: _iOSStatsWidgetName);
      await HomeWidget.updateWidget(iOSName: _iOSContinueWidgetName);
    }
  }

  /// Draws the widgets that wear the card's look again, for a new look.
  Future<void> updateLookWidgets() async {
    if (!AppPlatform.isAndroid) return;
    for (final name in [_androidWidgetCardName, _androidWidgetContinueName]) {
      try {
        await HomeWidget.updateWidget(name: name, qualifiedAndroidName: '$_androidWidgetPackage.$name');
      } catch (e) {
        debugPrint('[WidgetDebug] $name update failed: $e');
      }
    }
  }

  void _onWidgetColorsChanged() => unawaited(_saveWidgetColors());

  /// Hands the black widgets' colors setting to Android and draws every
  /// widget again when it changed.
  Future<void> _saveWidgetColors() async {
    if (!AppPlatform.isAndroid) return;
    try {
      final value = await PlayerSettings.getWidgetColors();
      if (value == _widgetColors) return;
      final saved = await HomeWidget.getWidgetData<Object>('widget_colors');
      if (widgetColorsValue(saved is String ? saved : null) != value) {
        await HomeWidget.saveWidgetData<String>('widget_colors', value);
        await _updateAllWidgets();
      }
      _widgetColors = value;
    } catch (e) {
      debugPrint('[WidgetDebug] widget colors save failed: $e');
    }
  }

  Future<void> _updateContinueWidget() async {
    if (AppPlatform.isIOS) {
      await HomeWidget.updateWidget(iOSName: _iOSContinueWidgetName);
      return;
    }
    if (!AppPlatform.isAndroid) return;
    await HomeWidget.updateWidget(
      name: _androidWidgetContinueName,
      qualifiedAndroidName: '$_androidWidgetPackage.$_androidWidgetContinueName',
    );
  }

  /// The few words the Android widgets and the iPhone Continue widget show,
  /// in the app's language. The widgets fall back to English while this is
  /// missing.
  Future<void> _saveWidgetText() async {
    if (!AppPlatform.isAndroid && !AppPlatform.isIOS) return;
    final context = rootNavigatorKey.currentContext;
    final l = context == null ? null : AppLocalizations.of(context);
    if (l == null) return;
    final text = jsonEncode({
      'left': l.widgetTimeLeft('{time}'),
      'chapter_left': l.widgetChapterTimeLeft('{time}'),
      'empty': l.widgetNothingToContinue,
      'continue': l.widgetContinueListening,
      'today': l.statsToday,
      'week': l.statsThisWeek,
      'avg': l.statsDailyAverage,
      'streak': l.widgetDayStreak,
      'books': l.statsBooksThisYear,
      'change': l.widgetChangeOnLastWeek('{percent}'),
      'goal_daily': l.statsDailyGoal,
      'goal_weekly': l.statsWeeklyGoal,
      'goal_monthly': l.statsMonthlyGoal,
      'goal_year': l.statsBookChallengeTitle,
      'goal_progress': l.statsGoalProgress('{done}', '{target}'),
      'goal_reached': l.statsGoalReached,
    });
    if (text == _widgetText) return;
    try {
      await HomeWidget.saveWidgetData<String>('widget_text', text);
      _widgetText = text;
    } catch (e) {
      debugPrint('[WidgetDebug] widget text save failed: $e');
    }
  }

  Future<void> _updateStatsWidget() async {
    if (AppPlatform.isAndroid) {
      await HomeWidget.updateWidget(
        name: _androidWidgetStatsName,
        qualifiedAndroidName: '$_androidWidgetPackage.$_androidWidgetStatsName',
      );
    } else if (AppPlatform.isIOS) {
      await HomeWidget.updateWidget(iOSName: _iOSStatsWidgetName);
    }
  }

  /// Wipe stats values so a stale user's numbers don't linger on the widget
  /// during an account switch. Call before refreshStats so the widget shows
  /// zeros for the few hundred ms until the new user's data arrives.
  Future<void> clearStats() async {
    try {
      final zeros = List.filled(7, 0).join(',');
      await HomeWidget.saveWidgetData<int>('widget_stats_today', 0);
      await HomeWidget.saveWidgetData<int>('widget_stats_week', 0);
      await HomeWidget.saveWidgetData<int>('widget_stats_streak', 0);
      await HomeWidget.saveWidgetData<int>('widget_stats_books_year', 0);
      await HomeWidget.saveWidgetData<String>('widget_stats_days', zeros);
      await HomeWidget.saveWidgetData<String>('widget_stats_prev_days', zeros);
      await HomeWidget.saveWidgetData<int>('widget_stats_prev_week', 0);
      await HomeWidget.saveWidgetData<int>('widget_stats_avg', 0);
      await HomeWidget.saveWidgetData<String>('widget_stats_goals', '[]');
      await HomeWidget.saveWidgetData<int>('widget_stats_year_goal', 0);
      _statsBase = null;
      _localAdded = 0;
      _serverYearGoal = 0;
      _savedGoals = null;
      _savedYearGoal = null;
      await _updateStatsWidget();
      _lastStatsFetch = null;
      debugPrint('[StatsWidget] Cleared (account switch or logout)');
    } catch (e) {
      debugPrint('[StatsWidget] Clear failed: $e');
    }
  }

  /// Fetch listening stats from the server and push them to the StatsWidget.
  /// Throttled to once per 15 minutes since stats drift slowly. Pass `force`
  /// to bypass the throttle (e.g. on app foreground after a long gap).
  Future<void> refreshStats({bool force = false}) async {
    if (_refreshingStats) {
      debugPrint('[StatsWidget] Skipping refresh: already in flight');
      return;
    }
    if (!force && _lastStatsFetch != null) {
      final since = DateTime.now().difference(_lastStatsFetch!);
      if (since < _statsThrottle) {
        debugPrint(
          '[StatsWidget] Skipping refresh: ${since.inSeconds}s since last (throttle=${_statsThrottle.inSeconds}s)',
        );
        return;
      }
    }
    _refreshingStats = true;
    try {
      final api = await _buildApiService();
      if (api == null) {
        debugPrint('[StatsWidget] Skipping refresh: no server/token in prefs');
        return;
      }

      debugPrint('[StatsWidget] Fetching listening-stats and progress');
      final stats = await api.getListeningStats();
      final progress = await api.getAllProgress();

      if (stats == null)
        debugPrint('[StatsWidget] listening-stats returned null');
      if (progress == null) debugPrint('[StatsWidget] progress returned null');

      // Both calls failed - the server is unreachable. Don't blow away the
      // widget with zeros; leave whatever it was showing in place.
      if (stats == null && progress == null) {
        debugPrint('[StatsWidget] Both fetches failed - keeping last values');
        return;
      }
      _lastStatsFetch = DateTime.now();

      final dailyMap = _extractDailyMap(stats);
      final weekStart = await PlayerSettings.getStatsWeekStart();
      final week = widgetWeekStats(dailyMap, now: DateTime.now(), weekStart: weekStart);
      final streak = _currentStreak(dailyMap);
      final hidden = (await ScopedPrefs.getStringList(
        'year_hidden_ids',
      )).toSet();
      final booksYear = _countBooksFinishedThisYear(progress, hidden);
      if (stats != null) {
        final bo = stats['bookOrbit'];
        final goalBooks = bo is Map ? bo['goalBooks'] : null;
        _serverYearGoal = goalBooks is num && goalBooks.isFinite && goalBooks > 0 ? goalBooks.round() : 0;
      }

      debugPrint(
        '[StatsWidget] Computed: today=${week.today}s week=${week.week}s prevWeek=${week.prevWeek}s streak=${streak}d booksThisYear=$booksYear (dailyMapKeys=${dailyMap.length})',
      );

      _statsBase = week;
      _localAdded = 0;
      await _loadGoalTargets();

      await HomeWidget.saveWidgetData<int>('widget_stats_streak', streak);
      await HomeWidget.saveWidgetData<int>(
        'widget_stats_books_year',
        booksYear,
      );
      await _saveWeekStats(week);
      await _saveWidgetText();
      await _updateStatsWidget();
      debugPrint('[StatsWidget] Pushed and updateWidget(StatsWidget) called');
    } catch (e) {
      debugPrint('[StatsWidget] Refresh failed: $e');
    } finally {
      _refreshingStats = false;
    }
  }

  Future<void> _saveWeekStats(WidgetWeekStats s) async {
    await HomeWidget.saveWidgetData<int>('widget_stats_today', s.today);
    await HomeWidget.saveWidgetData<int>('widget_stats_week', s.week);
    await HomeWidget.saveWidgetData<String>('widget_stats_days', s.days.join(','));
    await HomeWidget.saveWidgetData<int>('widget_stats_day_index', s.todayIndex);
    await HomeWidget.saveWidgetData<String>('widget_stats_day_key', s.dayKey);
    await HomeWidget.saveWidgetData<String>('widget_stats_prev_days', s.prevDays.join(','));
    await HomeWidget.saveWidgetData<int>('widget_stats_prev_week', s.prevWeek);
    await HomeWidget.saveWidgetData<int>('widget_stats_avg', s.average);
    await HomeWidget.saveWidgetData<int>('widget_stats_accent', await _statsAccent());
    await _saveGoals(s);
  }

  /// Reads the listening goals and the book goal, and says whether they
  /// changed since the last read.
  Future<bool> _loadGoalTargets() async {
    final targets = {
      for (final p in PlayerSettings.statsGoalPeriods) p: await PlayerSettings.getStatsGoalMinutesFor(p),
    };
    final books = await PlayerSettings.getStatsBookGoal();
    final changed = !mapEquals(targets, _goalTargets) || books != _localYearGoal;
    _goalTargets = targets;
    _localYearGoal = books;
    return changed;
  }

  /// Saves the goals with what [s] has done of them, when that changed.
  Future<bool> _saveGoals(WidgetWeekStats s) async {
    var changed = false;
    final goals = encodeWidgetGoals(widgetGoals(_goalTargets, s));
    if (goals != _savedGoals) {
      await HomeWidget.saveWidgetData<String>('widget_stats_goals', goals);
      _savedGoals = goals;
      changed = true;
    }
    // Absorb's own book goal, or the yearly goal set on the server. On
    // BookOrbit the server's goal is the only one.
    final yearGoal =
        _localYearGoal > 0 && !ServerBackend.active.isBookOrbit ? _localYearGoal : _serverYearGoal;
    if (yearGoal != _savedYearGoal) {
      await HomeWidget.saveWidgetData<int>('widget_stats_year_goal', yearGoal);
      _savedYearGoal = yearGoal;
      changed = true;
    }
    return changed;
  }

  void _onStatsSettingsChanged() => unawaited(_refreshGoals());

  void _onServerYearGoalSaved(int? books) {
    _serverYearGoal = books ?? 0;
    final base = _statsBase;
    if (base == null) return;
    unawaited(() async {
      try {
        if (await _saveGoals(base.plus(_localAdded))) await _updateStatsWidget();
      } catch (e) {
        debugPrint('[StatsWidget] year goal update failed: $e');
      }
    }());
  }

  Future<void> _refreshGoals() async {
    final base = _statsBase;
    if (base == null) return;
    try {
      if (!await _loadGoalTargets()) return;
      if (await _saveGoals(base.plus(_localAdded))) await _updateStatsWidget();
    } catch (e) {
      debugPrint('[StatsWidget] goals update failed: $e');
    }
  }

  /// Tick the widget's "today" and "this week" totals forward without hitting
  /// the server. Called from the player's sync path after real playing time
  /// accumulates, so the widget stays fresh while the app is backgrounded and
  /// the 15-min stats timer is throttled by Android Doze.
  Future<void> addLocalListeningSeconds(int seconds) async {
    if (seconds <= 0) return;
    final base = _statsBase;
    // Crossed midnight since the base was taken: it belongs to yesterday's
    // "today" and possibly last week. Drop the tick and let a refresh reset
    // it - not forced, so an offline night can't turn every sync into an
    // unthrottled fetch. Worst case the widget stops ticking until the 15-min
    // timer lands, which beats showing a total that should have reset.
    if (base != null && base.dayKey != statsDateKey(DateTime.now())) {
      debugPrint('[StatsWidget] Base is from ${base.dayKey}, refreshing before tick');
      await refreshStats();
      return;
    }
    _localAdded += seconds;
    try {
      if (base == null) {
        // With no fetch yet this run there is nothing to add today onto, and
        // writing the days would wipe the earlier ones the widget still shows.
        await HomeWidget.saveWidgetData<int>('widget_stats_today', _localAdded);
        await HomeWidget.saveWidgetData<int>('widget_stats_week', _localAdded);
      } else {
        await _saveWeekStats(base.plus(_localAdded));
      }
      await _updateStatsWidget();
    } catch (e) {
      debugPrint('[StatsWidget] Local add failed: $e');
    }
  }

  /// The app's accent as the dark theme shows it, to sit on the widget's
  /// dark card.
  Future<int> _statsAccent() async {
    final seed = await PlayerSettings.getColorSource() == 'manual'
        ? await PlayerSettings.getManualSeedColor()
        : (await PlayerSettings.getCoverSeedColor() ?? 0xFF7C6FBF);
    final accent = ColorScheme.fromSeed(
      seedColor: Color(seed),
      brightness: Brightness.dark,
    ).primary;
    // Signed, or Android stores an opaque color as a long and getInt throws.
    return accent.toARGB32().toSigned(32);
  }

  Future<ApiService?> _buildApiService() async {
    final prefs = await SharedPreferences.getInstance();
    final remoteUrl = prefs.getString('server_url');
    final token = prefs.getString('token');
    if (remoteUrl == null || token == null) return null;
    final refreshToken = prefs.getString('refresh_token');
    final username = prefs.getString('username');

    Map<String, String>? customHeaders;
    final headersJson = prefs.getString('custom_headers');
    if (headersJson != null) {
      try {
        customHeaders = Map<String, String>.from(
          jsonDecode(headersJson) as Map,
        );
      } catch (_) {}
    }
    final headers = customHeaders ?? const <String, String>{};

    // Prefer the local server if the user has it enabled and it's reachable -
    // when the device is on home WiFi, the remote URL (reverse proxy) may not
    // route, so always-using-remote would write zeros to the widget.
    String baseUrl = remoteUrl;
    final localEnabled = await PlayerSettings.getLocalServerEnabled();
    final localUrl = await PlayerSettings.getLocalServerUrl();
    if (localEnabled && localUrl.isNotEmpty) {
      final localReachable = await ApiService.pingServer(
        localUrl,
        customHeaders: headers,
        backend: ServerBackend.loadActive(prefs),
      ).timeout(const Duration(seconds: 3), onTimeout: () => false);
      if (localReachable) baseUrl = localUrl;
    }

    return ApiService.forSession(
      backend: ServerBackend.loadActive(prefs),
      baseUrl: baseUrl,
      token: token,
      refreshToken: refreshToken,
      isLegacyToken: refreshToken == null,
      customHeaders: headers,
      loadPersistedTokens: () =>
          UserAccountService().loadPersistedTokens(remoteUrl, username),
      onTokensRefreshed: (access, refresh) =>
          UserAccountService().persistRefreshedTokens(
            access,
            refresh,
            serverUrl: remoteUrl,
            username: username,
          ),
    ).withMediaReady();
  }

  Map<String, dynamic> _extractDailyMap(Map<String, dynamic>? stats) {
    if (stats == null) return {};
    for (final key in ['dayListeningMap', 'days']) {
      final val = stats[key];
      if (val is Map<String, dynamic>) return val;
    }
    return {};
  }

  int _currentStreak(Map<String, dynamic> dailyMap) {
    return calendarStreakDays(
      DateTime.now(),
      (day) => statsDaySeconds(dailyMap, statsDateKey(day)) > 0,
    );
  }

  int _countBooksFinishedThisYear(
    List<Map<String, dynamic>>? progress,
    Set<String> hidden,
  ) {
    if (progress == null) return 0;
    final year = DateTime.now().year;
    var count = 0;
    for (final entry in progress) {
      if (entry['isFinished'] != true) continue;
      // episodeId is non-null for podcast entries — exclude so the "books"
      // count doesn't inflate with every finished podcast episode.
      final episodeId = entry['episodeId'];
      if (episodeId is String && episodeId.isNotEmpty) continue;
      final id = entry['libraryItemId'];
      if (id is String && hidden.contains(id)) continue;
      final raw = entry['finishedAt'];
      if (raw is! num) continue;
      final dt = DateTime.fromMillisecondsSinceEpoch(raw.toInt());
      if (dt.year == year) count++;
    }
    return count;
  }

  /// Width requested from the server for the widget's copy of the cover.
  /// Larger than the player's 400 because the widget can be far bigger than a
  /// notification icon; the Kotlin side downscales to its own safe ceiling
  /// before handing anything to RemoteViews.
  static const int _widgetCoverWidth = 1000;

  Future<void> _updateCoverArt(String itemId) async {
    final player = AudioPlayerService();
    var coverUrl = player.currentCoverUrl;
    // BookOrbit has a picture for each cover shape, and the player's own
    // address keeps the shape the book started with.
    final api = player.currentApi;
    final shaped = api != null && coverUrl != null && BookOrbitMediaProxy.instance.owns(coverUrl);
    if (shaped) coverUrl = api.getCoverUrl(itemId);
    // The version moves when the cover is replaced on the server.
    final cacheKey = '$itemId|$coverUrl|${_coverVersion(itemId)}';
    if (_lastCoverItemId == cacheKey) {
      debugPrint('[WidgetDebug] cover unchanged, skipping (key=$cacheKey)');
      return;
    }
    _lastCoverItemId = cacheKey;

    String? coverPath;
    String source = 'none';
    var sharedName = '$itemId.jpg';
    var fetched = false;

    try {
      // A cover picked on this device wins. Then the server's on BookOrbit,
      // so the widget shows the shape the app does, then a downloaded one.
      final overrides = MetadataOverrideService();
      final downloadService = DownloadService();
      if (await overrides.saveCover(itemId)) {
        coverPath = overrides.coverFileFor(itemId);
        if (coverPath != null) sharedName = coverPath.split('/').last;
        source = 'picked';
      } else {
        if (shaped) {
          coverPath = await _fetchWidgetCover(itemId, coverUrl!);
          fetched = coverPath != null;
        }
        if (coverPath == null && downloadService.isDownloaded(itemId)) {
          coverPath = await downloadService.getLocalCoverPath(itemId);
          source = 'download';
        }
        if (coverPath == null && !shaped && coverUrl != null && coverUrl.isNotEmpty) {
          coverPath = await _fetchWidgetCover(itemId, coverUrl);
          fetched = coverPath != null;
        }
        if (fetched) {
          source = 'network';
        } else if (coverPath == null) {
          source = 'network_failed';
        }
      }

      if (coverPath != null && !fetched && AppPlatform.isIOS && _groupContainerPath != null) {
        // On iOS, local cover is in the app sandbox - copy to shared container.
        final sharedDir = await _getCoverDirectory();
        final sharedFile = File('${sharedDir.path}/$sharedName');
        if (!sharedFile.existsSync()) {
          await File(coverPath).copy(sharedFile.path);
        }
        coverPath = sharedFile.path;
        source = 'download_copied_to_group';
      }
    } catch (e) {
      debugPrint('[WidgetDebug] cover update failed: $e');
    }

    final pathInGroup =
        coverPath != null &&
        _groupContainerPath != null &&
        coverPath.startsWith(_groupContainerPath!);
    final exists = coverPath != null && File(coverPath).existsSync();
    debugPrint(
      '[WidgetDebug] cover source=$source path=$coverPath exists=$exists inAppGroup=$pathInGroup',
    );

    try {
      await HomeWidget.saveWidgetData<String?>('widget_cover_path', coverPath);
      await _updateAllWidgets();
    } catch (e) {
      debugPrint('[WidgetDebug] cover save failed: $e');
    }
    if (AppPlatform.isAndroid) WidgetLookService.instance.coverReady(itemId, exists ? coverPath : null);
  }

  /// The server's cover saved for the widget, or null when it could not be
  /// had. The player's address asks for 400px, which a large widget would
  /// stretch, so a bigger one is asked for; the widget caps what it draws.
  Future<String?> _fetchWidgetCover(String itemId, String coverUrl) async {
    try {
      var url = coverUrl.replaceAllMapped(
        RegExp(r'([?&])width=\d+'),
        (m) => '${m[1]}width=$_widgetCoverWidth',
      );
      if (BookOrbitMediaProxy.instance.owns(url)) {
        await BookOrbitMediaProxy.instance.ensureRunning();
        url = url.replaceFirst('/thumbnail?', '/cover?');
      }
      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));
      if (response.statusCode != 200 || response.bodyBytes.isEmpty) {
        debugPrint('[WidgetDebug] cover fetch refused: ${response.statusCode}');
        return null;
      }
      final dir = await _getCoverDirectory();
      final file = File('${dir.path}/$itemId.jpg');
      await file.writeAsBytes(response.bodyBytes);
      return file.path;
    } catch (e) {
      debugPrint('[WidgetDebug] cover fetch failed: $e');
      return null;
    }
  }

  /// Saves the Continue widget's books soon, folding many calls into one.
  /// [now] saves straight away, for the app going to the background.
  void _scheduleBooksWrite({bool now = false}) {
    if (!AppPlatform.isAndroid && !AppPlatform.isIOS) return;
    // Joins the wait already running, so a steady stream of calls still saves.
    if (!now && _booksWait?.isActive == true) return;
    _booksWait?.cancel();
    _booksWait = Timer(now ? Duration.zero : const Duration(seconds: 2), () => unawaited(_writeWidgetBooks()));
  }

  bool _writingBooks = false;
  bool _booksAgain = false;

  Future<void> _writeWidgetBooks() async {
    if (_writingBooks) {
      _booksAgain = true;
      return;
    }
    _writingBooks = true;
    try {
      await _saveWidgetBooks();
    } catch (e) {
      debugPrint('[WidgetDebug] widget books failed: $e');
    } finally {
      _writingBooks = false;
      if (_booksAgain) {
        _booksAgain = false;
        _scheduleBooksWrite();
      }
    }
  }

  Future<void> _saveWidgetBooks() async {
    final context = rootNavigatorKey.currentContext;
    if (context == null) return;
    final LibraryProvider lib;
    final ApiService? api;
    try {
      lib = Provider.of<LibraryProvider>(context, listen: false);
      api = Provider.of<AuthProvider>(context, listen: false).apiService;
    } catch (_) {
      return;
    }
    if (!identical(_booksSource, lib)) {
      _booksSource?.removeListener(_scheduleBooksWrite);
      _booksSource = lib;
      lib.addListener(_scheduleBooksWrite);
    }

    final player = AudioPlayerService();
    final liveId = player.hasBook ? player.currentItemId : null;
    final liveEp = liveId == null ? null : player.currentEpisodeId;
    final liveKey = liveId == null ? null : (liveEp == null ? liveId : '$liveId|$liveEp');
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    Map<String, dynamic>? progressOf(String id, String? ep) {
      final data = ep == null ? lib.getProgressData(id) : lib.getEpisodeProgressData(id, ep);
      if (id != liveId || ep != liveEp) return data;
      // The loaded book is ahead of its saved progress, and the last played.
      final duration = player.totalDuration;
      return {
        ...?data,
        'currentTime': player.position.inMilliseconds / 1000.0,
        if (duration > 0) 'duration': duration,
        'lastUpdate': nowMs,
      };
    }

    final pinnedRaw = await HomeWidget.getWidgetData<String>('widget_continue_pinned');
    final pinned = {
      for (final k in (pinnedRaw ?? '').split(','))
        if (k.trim().isNotEmpty) k.trim(),
    };
    final keys = List<String>.of(lib.absorbingBookIds);
    final items = Map<String, Map<String, dynamic>>.of(lib.absorbingItemCache);
    final speedAdjusted = await PlayerSettings.getSpeedAdjustedTime();
    // Speeds are only looked up for the books that make the list.
    final firstPass = buildWidgetBooks(keys: keys, items: items, progressOf: progressOf, speedAdjusted: false, pinned: pinned);
    final speeds = <String, double>{};
    if (speedAdjusted) {
      for (final b in firstPass) {
        if (speeds.containsKey(b.id)) continue;
        speeds[b.id] = b.id == liveId
            ? player.speed
            : (await PlayerSettings.getBookSpeed(b.id) ??
                await PlayerSettings.defaultSpeedFor(libraryId: lib.libraryIdOf(b.id)));
      }
    }
    final books = speedAdjusted
        ? buildWidgetBooks(
            keys: keys,
            items: items,
            progressOf: progressOf,
            speedOf: (id) => speeds[id] ?? 1.0,
            pinned: pinned,
          )
        : firstPass;

    final withCovers = <WidgetBook>[];
    for (final b in books) {
      final cover = await _bookCoverPath(b.id, lib, api) ?? '';
      withCovers.add(b.withCover(AppPlatform.isIOS ? await _coverInGroup(b.id, cover) : cover));
    }
    final sig = widgetBooksSignature(withCovers, liveKey: player.isPlaying ? liveKey : null);
    if (sig == _booksSig) return;
    await HomeWidget.saveWidgetData<String>('widget_books', encodeWidgetBooks(withCovers));
    _booksSig = sig;
    await _saveWidgetText();
    await _updateContinueWidget();
    debugPrint('[WidgetDebug] widget books saved: ${withCovers.length}');
  }

  /// A cover file for [itemId] for the Continue widget. Fetched only when
  /// there is none yet or the book changed on the server since.
  Future<String?> _bookCoverPath(String itemId, LibraryProvider lib, ApiService? api) async {
    try {
      final overrides = MetadataOverrideService();
      if (await overrides.saveCover(itemId)) {
        final picked = overrides.coverFileFor(itemId);
        if (picked != null && File(picked).existsSync()) return picked;
      }
      final downloads = DownloadService();
      if (downloads.isDownloaded(itemId)) {
        final local = await downloads.getLocalCoverPath(itemId);
        if (local != null && File(local).existsSync()) return local;
      }
      if (api == null) return null;
      final coverUrl = api.getCoverUrl(itemId);
      final from = '$coverUrl|${_coverVersion(itemId)}';
      final known = _bookCovers[itemId];
      if (known != null && known.from == from && File(known.path).existsSync()) return known.path;
      final file = File('${(await _getCoverDirectory()).path}/$itemId.jpg');
      if (known == null && file.existsSync()) {
        final changed = lib.itemUpdatedAt(itemId) ?? 0;
        if (file.lastModifiedSync().millisecondsSinceEpoch >= changed) {
          _bookCovers[itemId] = (from: from, path: file.path);
          return file.path;
        }
      }
      final fetched = await _fetchWidgetCover(itemId, coverUrl);
      if (fetched != null) _bookCovers[itemId] = (from: from, path: fetched);
      return fetched ?? (file.existsSync() ? file.path : null);
    } catch (e) {
      debugPrint('[WidgetDebug] book cover failed for $itemId: $e');
      return null;
    }
  }

  /// The iPhone widget can only read files in the App Group, so a cover kept
  /// anywhere else is copied there. Empty when there is no readable copy.
  Future<String> _coverInGroup(String itemId, String path) async {
    final group = _groupContainerPath;
    if (path.isEmpty || group == null) return '';
    if (path.startsWith(group)) return path;
    try {
      final source = File(path);
      if (!source.existsSync()) return '';
      final name = path.split('/').last;
      final dot = name.lastIndexOf('.');
      final ext = dot > 0 && name.length - dot <= 6 ? name.substring(dot) : '.jpg';
      final safeId = itemId.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
      final copy = File('${(await _getCoverDirectory()).path}/book_$safeId$ext');
      if (!copy.existsSync() || copy.lastModifiedSync().isBefore(source.lastModifiedSync())) {
        await source.copy(copy.path);
      }
      return copy.path;
    } catch (e) {
      debugPrint('[WidgetDebug] cover copy failed for $itemId: $e');
      return '';
    }
  }

  /// Returns the directory for widget cover art.
  /// On iOS, uses the App Group shared container so the widget extension can
  /// read the files. On Android, uses the app's temp directory.
  Future<Directory> _getCoverDirectory() async {
    if (AppPlatform.isIOS && _groupContainerPath != null) {
      final dir = Directory('$_groupContainerPath/widget_covers');
      if (!dir.existsSync()) dir.createSync(recursive: true);
      return dir;
    }
    final cacheDir = await getTemporaryDirectory();
    final dir = Directory('${cacheDir.path}/widget_covers');
    if (!dir.existsSync()) dir.createSync(recursive: true);
    return dir;
  }

  void _startProgressTimer() {
    if (_progressTimer?.isActive == true) return;
    _progressTimer = Timer.periodic(const Duration(seconds: 60), (_) {
      if (_backgrounded && !AppPlatform.isAndroid) {
        // Off-screen, widget reloads are budgeted by iOS and pointless, but
        // the np_* stash must keep tracking background playback: it is what
        // the cold-launch Now Playing primer and the post-kill resume read.
        // Without this, a process killed during a long background listen
        // leaves them minutes stale.
        final player = AudioPlayerService();
        if (!player.isPlaying) {
          _stopProgressTimer();
          return;
        }
        _stashPlaybackStateForNativeCore(player);
        return;
      }
      // On Android the home screen is in view exactly while the app is in
      // the background, and a widget update is cheap, so the text that moves
      // (time left, percent, chapter) keeps up by the minute there.
      if (_backgrounded && !AudioPlayerService().isPlaying) {
        _stopProgressTimer();
        return;
      }
      _scheduleUpdate();
      // Piggyback a stats refresh; the 15-min throttle inside refreshStats
      // keeps this cheap even though the timer ticks every 2 minutes.
      refreshStats();
    });
  }

  void _stopProgressTimer() {
    _progressTimer?.cancel();
    _progressTimer = null;
  }

  void _ensureStatsTimer() {
    if (_statsTimer?.isActive == true) return;
    _statsTimer = Timer.periodic(_statsThrottle, (_) => refreshStats());
  }

  void onAppBackgrounded() {
    _backgrounded = true;
    _scheduleBooksWrite(now: true);
    // While playing, the progress timer stays alive in stash-only mode (see
    // _startProgressTimer) so the position the primer and post-kill resume
    // read keeps up with background playback.
    if (!AudioPlayerService().isPlaying) {
      _stopProgressTimer();
    }
    // Stop polling stats while backgrounded-and-paused - nothing is accruing.
    // Keep it running if we're still playing so the widget's "today" total
    // keeps ticking during long background listening sessions.
    if (!AudioPlayerService().isPlaying) {
      _statsTimer?.cancel();
      _statsTimer = null;
    }
  }

  void onAppForegrounded() {
    _backgrounded = false;
    if (AudioPlayerService().isPlaying) {
      _startProgressTimer();
      _scheduleUpdate();
    }
    _ensureStatsTimer();
    refreshStats();
  }
}
