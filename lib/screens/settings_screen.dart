import 'dart:async';
import 'package:flutter/material.dart';
import 'stats_screen.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import '../services/web_address.dart';
import 'package:provider/provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:background_downloader/background_downloader.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:file_picker/file_picker.dart';
import 'package:just_audio/just_audio.dart' show AudioPlayer;
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/audio_player_service.dart';
import '../services/download_service.dart';
import '../services/home_widget_service.dart';
import '../services/android_auto_service.dart';
import '../services/siri_service.dart';
import '../services/episode_notification_service.dart';
import '../services/sleep_timer_service.dart';
import '../services/user_account_service.dart';
import '../services/log_service.dart';
import '../services/scoped_prefs.dart';
import '../services/socket_service.dart';
import '../services/start_at_login.dart';
import '../screens/login_screen.dart';
import '../screens/app_shell.dart';
import '../build_info.dart';
import '../services/update_checker_service.dart';
import '../services/window_backdrop.dart';
import '../services/audiobookshelf_update_service.dart';
import '../services/release_notice_service.dart';
import '../widgets/adaptive_modal.dart';
import '../widgets/update_dialog.dart';
import '../widgets/nav_hold_options.dart';
import '../widgets/now_playing_text_sheet.dart';
import '../screens/admin_screen.dart';
import '../screens/app_logs_screen.dart';
import '../screens/bookorbit_admin_screen.dart';
import '../screens/bookorbit_api_keys_screen.dart';
import '../screens/bookorbit_email_screen.dart';
import '../screens/book_requests_screen.dart';
import '../screens/achievements_screen.dart';
import '../screens/server_notifications_screen.dart';
import '../services/achievements.dart';
import '../services/bookorbit_notification_socket.dart';
import '../services/api_service.dart';
import '../screens/downloads_screen.dart';
import '../screens/bookmarks_screen.dart';
import '../screens/ratings_screen.dart';
import '../screens/announcements_screen.dart';
import '../screens/recommendations_screen.dart';
import '../screens/reading_now_screen.dart';
import '../screens/backup_sync_screen.dart';
import '../services/settings_sync_service.dart';
import '../screens/change_password_screen.dart';
import '../screens/auth_sessions_screen.dart';
import '../screens/read_along_settings_screen.dart';
import '../screens/transcription_settings_screen.dart';
import '../main.dart' show applyThemeMode, applyTrustAllCerts, applyFlatBackground, applyTonalBackground, applyTonalStrength, applyColorSource, applyManualSeed, applyGradientIntensity, applyUseColorEverywhere, applyTrueCoverColors, applyEinkModeTheme, applyOrientationLock, localeNotifier, flatNotifier, tonalNotifier, einkModeNotifier;
import '../services/wording.dart';
import '../services/native_tab_bar.dart';
import '../services/chromecast_service.dart';
import '../services/companion_service.dart';
import 'companion_admin_screen.dart';
import '../widgets/expressive.dart';
import '../utils/app_platform.dart';
import '../utils/tonal_scheme.dart';
import '../utils/wallpaper_color.dart';
import '../utils/share_origin.dart';
import '../widgets/settings_search.dart';
import '../widgets/reduce_motion.dart';
import '../widgets/settings_tiles.dart';
import '../widgets/grow_in.dart';
import '../services/frame_watch.dart';
import 'settings_search_index.dart';
import '../widgets/absorb_page_header.dart';
import '../widgets/theme_presets.dart';
import '../widgets/color_wheel_picker.dart';
import '../widgets/absorb_slider.dart';
import '../widgets/card_scrubber_mode_selector.dart';
import '../widgets/card_background_picker.dart';
import '../widgets/bookorbit_title_order_row.dart';
import '../widgets/bookorbit_year_goal_row.dart';
import '../widgets/overlay_toast.dart';
import '../widgets/tips_sheet.dart';
import '../widgets/feature_hint.dart';
import '../widgets/welcome_sheet.dart';
import '../widgets/whats_new_prompt.dart';
import '../widgets/rmab_config_sheet.dart';
import '../widgets/server_connection_editor.dart';
import '../widgets/server_admin_status_badges.dart';
import '../l10n/app_localizations.dart';
import '../utils/desktop_workspace.dart';
import '../widgets/desktop_wheel_scroll_region.dart';
import '../widgets/sign_in_again.dart';
import '../services/app_icon_service.dart';
import '../widgets/app_icon_picker.dart';
import 'bookorbit_library_visibility_screen.dart';
import 'widget_settings_screen.dart';
import '../widgets/cover_glow.dart';
import '../widgets/absorbing_card_preview.dart';
import '../utils/haptics.dart';

class _SettingsSectionDestination {
  final String id;
  final IconData icon;
  final String label;

  const _SettingsSectionDestination(this.id, this.icon, this.label);
}

/// Desktop: a section list on the left, the picked section's settings on
/// the right. Off the desktop workspace it is just [child].
class _SettingsAdaptiveFrame extends StatelessWidget {
  final bool desktopMode;
  final String? selectedSection;
  final List<_SettingsSectionDestination> destinations;
  final ValueChanged<String> onSectionSelected;
  final ScrollController scrollController;
  final List<Widget> footer;
  final Widget child;

  const _SettingsAdaptiveFrame({
    required this.desktopMode,
    required this.selectedSection,
    required this.destinations,
    required this.onSectionSelected,
    required this.scrollController,
    this.footer = const [],
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (!desktopMode) return child;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: 248,
          child: Material(
            color: cs.surface.withValues(alpha: 0.38),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(14, 20, 14, 20),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  child: Text(
                    AppLocalizations.of(context)!.settingsTitle,
                    style: tt.labelMedium?.copyWith(
                      color: cs.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                for (final destination in destinations)
                  _SettingsSideRow(
                    icon: destination.icon,
                    label: destination.label,
                    selected: selectedSection == destination.id,
                    onTap: () => onSectionSelected(destination.id),
                  ),
                if (footer.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                    child: Divider(
                      height: 1,
                      color: cs.outlineVariant.withValues(alpha: 0.35),
                    ),
                  ),
                  ...footer,
                ],
              ],
            ),
          ),
        ),
        VerticalDivider(
          width: 1,
          thickness: 1,
          color: cs.outlineVariant.withValues(alpha: 0.35),
        ),
        Expanded(
          child: DesktopWheelScrollRegion(
            controller: scrollController,
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: SizedBox.expand(child: child),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SettingsSideRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SettingsSideRow({
    required this.icon,
    required this.label,
    this.selected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: selected ? cs.primary.withValues(alpha: 0.14) : Colors.transparent,
        borderRadius: BorderRadius.circular(11),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 19,
                  color: selected ? cs.primary : cs.onSurfaceVariant,
                ),
                const SizedBox(width: 11),
                // A long name is drawn a little smaller instead of cut off.
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      label,
                      maxLines: 1,
                      style: tt.bodyMedium?.copyWith(
                        color: selected ? cs.onSurface : cs.onSurfaceVariant,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => SettingsScreenState();
}

class SettingsScreenState extends State<SettingsScreen> {
  static const _isPlayStoreBuild = bool.fromEnvironment('PLAYSTORE_BUILD');
  static const _isGithubBuild = bool.fromEnvironment('GITHUB_BUILD');
  static const _isDevBuild = bool.fromEnvironment('DEV_BUILD');
  // Distribution label shown next to the version. The F-Droid build passes
  // no define, so it falls through here.
  static String get _flavorLabel => AppPlatform.isWeb
      ? 'Web'
      : AppPlatform.isWindows
          ? 'Windows'
          : AppPlatform.isMacOS
              ? 'Mac'
              : AppPlatform.isLinux
                  ? 'Linux'
                  : _isDevBuild
                      ? 'Dev'
                      : _isGithubBuild ? 'GitHub' : _isPlayStoreBuild ? 'Play Store' : 'F-Droid';

  String _versionLine(AppLocalizations l) {
    final base = AppPlatform.isIOS
        ? l.appVersionFormat(_appVersion)
        : '$_flavorLabel - $_appVersion';
    final beta = betaNumberFor(_appVersion);
    return beta == null ? base : '$base (${l.betaLabel(beta)})';
  }
  AutoRewindSettings _rewindSettings = const AutoRewindSettings();
  double _defaultSpeed = 1.0;

  // A section opened as its own page rebuilds off this whenever a setting
  // changes here.
  final _rev = ValueNotifier<int>(0);

  @override
  void setState(VoidCallback fn) {
    super.setState(fn);
    _rev.value++;
  }

  void _setDefaultSpeed(double v) {
    final s = ((v * 20).round() / 20.0).clamp(0.5, 5.0);
    setState(() => _defaultSpeed = s);
    PlayerSettings.setDefaultSpeed(s);
  }

  bool _wifiOnlyDownloads = false;
  bool _autoDownloadOnStream = false;
  int _rollingDownloadCount = 3;
  bool _rollingDownloadDeleteFinished = false;
  bool _deleteFinishedElsewhere = false;
  CardScrubberMode _cardScrubberMode = CardScrubberMode.chapter;
  bool _notifChapterProgress = false;
  bool _notifSpeedBookmark = false;
  bool _duckBriefInterruptions = false;
  bool _keepPlayingWithOtherApps = false;
  bool _autoplayOnCarConnect = false;
  bool _keepScreenOnPlayer = false;
  bool _keepScreenOnCarMode = false;
  String _carBookSort = 'title';
  bool _carBookSortReverse = false;
  String _carPodcastSort = 'title';
  bool _carEpisodesOldestFirst = false;
  bool _carGroupContinue = false;
  String _siriStatus = 'notDetermined';
  bool _lockSeekBar = false;
  bool _mp3IndexSeeking = false;
  bool _speedAdjustedTime = true;
  bool _bookBarChapterMarks = false;
  bool _chapterButtonsOnBar = false;
  bool _cardTitleUnderCover = false;
  bool _cardControlShapes = true;
  int _forwardSkip = 30;
  int _backSkip = 10;
  bool _skipChapterBarrier = true;
  bool _longSkipButtons = false;
  int _longForwardSkip = 60;
  int _longBackSkip = 60;
  String _shakeMode = 'addTime';
  int _sleepRewindSeconds = 0;
  static const _maxRewindMinutes = 120;
  bool _resetSleepOnPause = false;
  bool _sleepFadeOut = true;
  int _sleepFadeDuration = 30;
  bool _sleepChime = false;
  double _sleepChimeVolume = 0.7;
  int _shakeAddMinutes = 5;
  String _shakeSensitivity = 'medium';
  String _sleepButtonMode = 'off';
  String _bookQueueMode = 'off';
  String _podcastQueueMode = 'off';
  String? _queuePlaylistId;
  // Returns the more restrictive of the two modes so the merged control
  // never shows 'Auto' if one type is still 'off' or 'manual'. Playlist
  // mode is set atomically on both, so if either is 'playlist' the merged
  // value is 'playlist'.
  String get _mergedQueueMode {
    if (_bookQueueMode == 'playlist' || _podcastQueueMode == 'playlist') {
      return 'playlist';
    }
    const order = ['off', 'manual', 'auto_next'];
    final bi = order.indexOf(_bookQueueMode);
    final pi = order.indexOf(_podcastQueueMode);
    return order[(bi < pi ? bi : pi).clamp(0, 2)];
  }
  bool _queueAutoDownload = false;
  bool _mergeAbsorbingLibraries = false;
  bool _podcastTabEnabled = false;
  String _podcastTabLibraryId = '';
  bool _statsTabShown = true;
  bool _liquidGlassNav = false;
  bool _liquidGlassSupported = false;
  bool _materialExpressive = false;
  bool _castThroughPhone = false;
  int _episodeNotifMinutes = 0;
  int _maxConcurrentDownloads = 1;
  bool _hideEbookOnly = false;
  bool _showAudibleRating = true;
  bool _showGoodreadsButton = false;
  bool _homeCardsOpenDetails = false;
  bool _showExplicitBadge = true;
  bool _showEbookBadge = true;
  bool _loggingEnabled = false;
  bool _fullScreenPlayer = false;
  bool _lockPortrait = false;
  bool _autoSeriesDownloadDefault = false;
  bool _autoShowDownloadDefault = false;
  // card button layout is now managed in the edit sheet (more menu)
  MotionLevel _motionLevel = MotionLevel.normal;
  bool _haptics = true;
  bool _classicWording = false;
  bool _startAtLogin = false;
  bool _startAtLoginBusy = false;
  AppLifecycleListener? _startAtLoginWatch;
  bool _rectangleCovers = false;
  bool _showSubtitles = false;
  String _coverSize = 'medium';
  String _cardButtonFill = 'subtle';
  String _cardButtonShape = '';
  // Per-library overrides shown in the Library section, scoped to whichever
  // library is currently selected (scales to accounts with many libraries -
  // no giant list, just "whatever you're browsing right now").
  String? _curLibId;
  String _curLibCoverShape = 'default'; // 'default' | 'square' | 'rect'
  String _curLibSubtitles = 'default'; // 'default' | 'show' | 'hide'
  bool _curLibSkipOverride = false;
  int _curLibSkipForward = 30;
  int _curLibSkipBack = 10;
  bool _curLibSpeedOverride = false;
  double _curLibSpeed = 1.0;
  bool _coverPlayButton = false;
  String _cardBackground = 'blurred';
  String _cardMotion = 'off';
  String _cardSwipeStyle = 'classic';
  double _progressTextScale = 1.0;
  String _themeMode = 'dark';
  bool _flatBackground = false;
  bool _tonalBackground = false;
  double _tonalStrength = tonalStrengthDefault;
  bool _einkMode = false;
  String _colorSource = 'dynamic';
  int _manualSeed = 0xFF7C6FBF;
  bool _manualSeedWallpaper = false;
  // Null on a device with no wallpaper color, which hides the choice.
  Color? _wallpaperColor;
  double _gradientIntensity = 0.06;
  bool _useColorEverywhere = false;
  bool _trueCoverColors = false;
  String _language = '';
  int _startScreen = 2;
  final Map<String, int> _statsGoalMinutes = {
    for (final p in PlayerSettings.statsGoalPeriods) p: 0
  };
  int _statsBookGoal = 0;
  int _statsWeekStart = 1;
  String _statsChartStyle = 'bar';
  int _statsChartRange = 7;
  List<String> _statsSectionOrder = [];
  Set<String> _statsHiddenSections = {};

  // Recent sessions is intentionally absent: it infinite-scrolls, so it is
  // pinned to the bottom of the stats page and can't be reordered or hidden.
  static const _statsSectionIds = [
    'hero', 'goals', 'periods', 'activity', 'chart', 'heatmap', 'dayofweek', 'timeofday', 'top',
    'finished', 'sources', 'habits', 'yearreview',
  ];
  // Only BookOrbit has the numbers behind these.
  static const _bookOrbitStatsSections = {'timeofday', 'finished', 'sources', 'habits'};
  int _streamingCacheSizeMb = 0;
  bool _localServerEnabled = false;
  String _localServerUrl = '';
  late final TextEditingController _localServerController;
  bool _trustAllCerts = false;
  bool _includePreReleases = false;
  String? _rmabBaseUrl;
  bool _bookRequestsOn = false;
  bool _titleOrderOffered = false;

  ApiService? _inboxApi;
  bool _boNotificationsOn = false;
  int? _boUnread;
  bool? _boAchievementsOn;
  AchievementCatalogue? _boAchievements;

  static const _kBoNotificationsTile = 'bo_tile_notifications';
  static const _kBoAchievementsTile = 'bo_tile_achievements';
  bool _boTilesRemembered = false;

  /// BookOrbit's notification badge and achievement count for the tiles under
  /// the account card. The tiles themselves come up straight away from what
  /// the server said last time; the server's answer and the numbers follow.
  Future<void> _loadBookOrbitInbox() async {
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    _inboxApi = api;
    if (api == null || !auth.isBookOrbit) {
      if (_boNotificationsOn || _boAchievementsOn != null) {
        setState(() {
          _boNotificationsOn = false;
          _boUnread = null;
          _boAchievementsOn = null;
          _boAchievements = null;
        });
      }
      return;
    }
    if (!_boTilesRemembered) {
      _boTilesRemembered = true;
      final (rememberedNotifications, rememberedAchievements) =
          await (ScopedPrefs.getBool(_kBoNotificationsTile), ScopedPrefs.getBool(_kBoAchievementsTile)).wait;
      if (!mounted || _inboxApi != api) return;
      if (rememberedNotifications != null || rememberedAchievements != null) {
        setState(() {
          _boNotificationsOn = rememberedNotifications ?? false;
          _boAchievementsOn = rememberedAchievements;
        });
      }
    }
    final (notificationsOn, achievementsOn) = await (api.hasServerNotifications(), api.achievementsEnabled()).wait;
    if (!mounted || _inboxApi != api) return;
    setState(() {
      _boNotificationsOn = notificationsOn;
      _boAchievementsOn = achievementsOn;
    });
    unawaited(ScopedPrefs.setBool(_kBoNotificationsTile, notificationsOn));
    if (achievementsOn != null) unawaited(ScopedPrefs.setBool(_kBoAchievementsTile, achievementsOn));
    final (unread, catalogue) = await (
      notificationsOn ? api.unreadNotificationCount() : Future<int?>.value(),
      achievementsOn == true ? api.achievements() : Future<AchievementCatalogue?>.value(),
    ).wait;
    if (!mounted || _inboxApi != api) return;
    if (unread != null) BookOrbitNotificationSocket.instance.unread.value = (api: api, count: unread);
    setState(() {
      _boUnread = unread;
      _boAchievements = catalogue;
    });
  }

  Future<void> _readStartAtLogin() async {
    if (_startAtLoginBusy) return;
    final on = await StartAtLogin.isOn();
    if (mounted && !_startAtLoginBusy && on != _startAtLogin) setState(() => _startAtLogin = on);
  }

  Future<void> _setStartAtLogin(bool on) async {
    if (_startAtLoginBusy) return;
    final before = _startAtLogin;
    setState(() {
      _startAtLoginBusy = true;
      _startAtLogin = on;
    });
    final now = await StartAtLogin.set(on);
    if (!mounted) return;
    setState(() {
      _startAtLoginBusy = false;
      _startAtLogin = now ?? before;
    });
    if (now != on) {
      showOverlayToast(context, AppLocalizations.of(context)!.startWithWindowsFailed,
          icon: Icons.error_outline_rounded);
    }
  }

  Future<void> _setAchievementsOn(bool on) async {
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return;
    final l = AppLocalizations.of(context)!;
    final before = _boAchievementsOn;
    setState(() => _boAchievementsOn = on);
    if (await api.setAchievementsEnabled(on)) {
      if (!mounted) return;
      showOverlayToast(context, on ? l.achievementsTurnedOn : l.achievementsTurnedOff,
          icon: Icons.check_circle_outline_rounded);
      _loadBookOrbitInbox();
      return;
    }
    if (!mounted) return;
    setState(() => _boAchievementsOn = before);
    showOverlayToast(context, l.achievementsSwitchFailed, icon: Icons.error_outline_rounded);
  }

  Widget _inboxTile(ColorScheme cs, TextTheme tt,
      {required IconData icon, required String title, required String subtitle, bool dot = false, required VoidCallback onTap}) {
    return Material(
      color: cs.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(children: [
            Badge(
              isLabelVisible: dot,
              smallSize: 8,
              child: Icon(icon, color: cs.onSurfaceVariant, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                if (subtitle.isNotEmpty)
                  Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  Future<void> _loadBookRequests() async {
    final api = context.read<AuthProvider>().apiService;
    final on = api != null && (await api.bookRequestAccess()).canRequest;
    if (mounted && on != _bookRequestsOn) setState(() => _bookRequestsOn = on);
  }

  Future<void> _loadTitleOrderOffered() async {
    final api = context.read<AuthProvider>().apiService;
    final on = api != null && await api.titleOrderOffered();
    if (mounted && on != _titleOrderOffered) setState(() => _titleOrderOffered = on);
  }
  String? _rmabApiToken;
  bool _loaded = false;
  int _adminIssueCount = 0;
  AudiobookshelfServerUpdate? _serverUpdate;
  String? _serverUpdateCheckedFor;
  bool _serverUpdateCheckRunning = false;
  ReleaseNotice? _companionUpdate;
  String? _companionUpdateFor;
  ReleaseNotice? _webUpdate;
  String? _webUpdateFor;
  String _downloadLocationLabel = 'App Internal Storage (Default)';
  bool _canPickDownloadLocation = false;
  int _totalDownloadSizeBytes = 0;
  int _deviceTotalBytes = 0;
  int _deviceAvailableBytes = 0;
  AutoSleepSettings _autoSleepSettings = const AutoSleepSettings();
  String _appVersion = '';
  // The section whose page is open, for the desktop sidebar's highlight.
  String? _expandedSection;
  Route<void>? _sectionRoute;
  NavigatorState? _sectionNavigator;
  final Map<String, GlobalKey> _sectionKeys = {};
  final TextEditingController _settingsSearchController = TextEditingController();
  String _settingsQuery = '';

  /// The desktop sidebar's account button opens the same sheet the profile
  /// card does.
  void showAccountMenu() {
    if (mounted) _showAccountSheet(context);
  }

  GlobalKey _keyFor(String section) => _sectionKeys.putIfAbsent(section, () => GlobalKey());

  final _settingsScrollController = ScrollController();

  /// The desktop sidebar shows the section beside it.
  void _jumpToSection(String section) => _openSection(section);

  String _desktopSection = 'General';

  static const _addressSections = [
    'General', 'Appearance', 'Customize Stats', 'Playback',
    'Sleep Timer', 'Downloads & Storage', 'Library', 'Issues & Support', 'Advanced',
  ];

  /// The section's part of the page address in a browser, while the
  /// sections sit beside their settings. General is the settings tab itself.
  String? get addressSection =>
      mounted && isDesktopWorkspace(context) && _desktopSection != 'General'
          ? WebLocation.slug(_desktopSection)
          : null;

  /// Shows the section an address names; General when it names none.
  void showAddressSection(String? slug) {
    if (!mounted) return;
    final id = slug == null
        ? 'General'
        : _addressSections.firstWhere((s) => WebLocation.slug(s) == slug, orElse: () => '');
    if (id.isEmpty || _sectionPage(id) == null) return;
    if (isDesktopWorkspace(context)) {
      if (id != _desktopSection) _openSection(id);
    } else if (slug != null) {
      _openSection(id);
    }
  }

  final _addressPagesOpen = <String>{};

  /// Opens one of [WebLocation.settingsPages], with its address in the
  /// browser.
  // The same checks that decide whether each page's entry shows here.
  bool _addressPageAllowed(String name) => switch (name) {
        'companion' => _companionAdmin,
        'announcements' => _companionAnnouncements,
        'recommendations' => _companionRecommendations,
        'reading-now' => _companionReading,
        'ratings' => _companionRatings,
        _ => false,
      };

  Future<void> openAddressPage(String name) async {
    if (!mounted || _addressPagesOpen.contains(name)) return;
    // Typed into the address bar, it can come before the companion is known.
    if (!_addressPageAllowed(name)) {
      await _loadCompanionAdmin();
      if (!mounted || _addressPagesOpen.contains(name) || !_addressPageAllowed(name)) return;
    }
    final Widget? page = switch (name) {
      'companion' => const CompanionAdminScreen(),
      'announcements' => const AnnouncementsScreen(),
      'recommendations' => const RecommendationsScreen(),
      'reading-now' => const ReadingNowScreen(),
      'ratings' => const RatingsScreen(),
      _ => null,
    };
    if (page == null) return;
    _addressPagesOpen.add(name);
    final route = MaterialPageRoute<void>(builder: (_) => page);
    WebAddress.instance.opened(route, name);
    unawaited(Navigator.of(context).push(route).whenComplete(() {
      _addressPagesOpen.remove(name);
      WebAddress.instance.closed(route);
    }));
  }

  bool _whatsNewOn = true;

  @override
  void initState() {
    super.initState();
    AppIconService.load();
    _localServerController = TextEditingController();
    _loadSettings();
    if (StartAtLogin.supported) {
      _readStartAtLogin();
      // It can also be switched off in Windows while the app is open.
      _startAtLoginWatch = AppLifecycleListener(onResume: _readStartAtLogin);
    }
    WhatsNewPrompt.isEnabled().then((on) {
      if (mounted) setState(() => _whatsNewOn = on);
    });
    PlayerSettings.getDeleteFinishedElsewhere().then((on) {
      if (mounted) setState(() => _deleteFinishedElsewhere = on);
    });
    _loadBookRequests();
    _loadTitleOrderOffered();
    _loadAdminIssueCount();
    CompanionService.instance.lookAgain();
    _loadCompanionAdmin();
    CompanionService.instance.offeringChanged.addListener(_loadCompanionAdmin);
    CompanionService.instance.keyRefusalChanged.addListener(_onCompanionKeyRefusal);
    _refreshSyncStatus();
    SocketService().addItemsChangedListener(_onServerItemsChanged);
    PlayerSettings.settingsChanged.addListener(_onExternalSettingsChange);
    // A sync or a restore changes the saved settings under this page.
    _prefsReloaded = context.read<LibraryProvider>().prefsReloaded..addListener(_loadSettings);
    _lookNotifiers.addListener(_onLookNotifiers);
    expressiveNotifier.addListener(_onExpressiveNotifier);
  }

  // The look can change with this page open: the E-ink shortcut, a restore or
  // a settings sync. The theme's own switches are what is on.
  static final Listenable _lookNotifiers = Listenable.merge([einkModeNotifier, flatNotifier, tonalNotifier]);

  void _onLookNotifiers() {
    if (!mounted) return;
    setState(() {
      _einkMode = einkModeNotifier.value;
      _flatBackground = flatNotifier.value;
      _tonalBackground = tonalNotifier.value;
    });
  }

  // E-ink turns the shapes off and a TV always has them, so neither says
  // which button style is picked.
  void _onExpressiveNotifier() {
    if (!mounted || PlayerSettings.einkMode || AppPlatform.isTv) return;
    setState(() => _materialExpressive = expressiveNotifier.value);
  }

  // Keep the Server Admin badge current: scans flag items missing/invalid
  // server-side and stream items_updated events, so re-count after a quiet
  // moment instead of only once at screen creation (this screen is cached in
  // the shell, so initState runs a single time per session).
  Timer? _issueBadgeDebounce;
  bool _issueCountFetched = false;

  void _onServerItemsChanged() {
    if (!mounted || !context.read<AuthProvider>().isAdmin) return;
    _issueBadgeDebounce?.cancel();
    _issueBadgeDebounce = Timer(const Duration(seconds: 3), _loadAdminIssueCount);
  }

  // True when this server runs an Absorb companion and the account is one of
  // the server's admins, as the companion sees it.
  bool _companionAdmin = false;
  bool _companionRatings = false;
  bool _companionAnnouncements = false;
  bool _companionRecommendations = false;
  bool _companionReading = false;
  String? _companionVersion;
  CompanionSession? _companionFound;
  CompanionKeyRefusal? _companionKeyRefusal;

  void _onCompanionKeyRefusal() {
    final found = _companionFound;
    final refusal = found == null ? null : CompanionService.instance.keyRefusal(found.info.base, found.headers);
    if (mounted && refusal != _companionKeyRefusal) setState(() => _companionKeyRefusal = refusal);
  }

  // Whether podcast listening on the companion counts in stats; null hides
  // the setting (not BookOrbit, or no companion podcasts).
  bool? _podcastListening;

  Future<void> _loadPodcastListening() async {
    final api = context.read<AuthProvider>().apiService;
    final on = api is BookOrbitApiService ? await api.podcastListeningRecorded() : null;
    if (mounted && on != _podcastListening) setState(() => _podcastListening = on);
  }

  Future<void> _setPodcastListening(bool on) async {
    final l = AppLocalizations.of(context)!;
    final api = context.read<AuthProvider>().apiService;
    if (api is! BookOrbitApiService) return;
    if (on) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l.podcastListeningIntroTitle),
          content: Text(l.podcastListeningIntroBody),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.podcastListeningIntroConfirm)),
          ],
        ),
      );
      if (ok != true || !mounted) return;
    }
    setState(() => _podcastListening = on);
    if (await api.setPodcastListeningRecorded(on)) return;
    if (!mounted) return;
    setState(() => _podcastListening = !on);
    showOverlayToast(context, l.podcastListeningChangeFailed, icon: Icons.error_outline_rounded);
  }
  String? _companionCheckedFor;

  Future<void> _loadCompanionAdmin() async {
    unawaited(_loadPodcastListening());
    final auth = context.read<AuthProvider>();
    _companionCheckedFor = _companionKey(auth);
    final found = await CompanionService.instance.session(auth);
    final admin = found != null && await CompanionService.instance.isAdmin(found.serverUrl, found.headers);
    final ratings = found != null && found.info.hasRatings;
    final announcements = found != null && found.info.hasAnnouncements;
    final recommendations = found != null && found.info.hasRecommendations;
    final reading = found != null && found.info.hasReading;
    final version = found?.info.version;
    _companionFound = found;
    _onCompanionKeyRefusal();
    if (!mounted ||
        (admin == _companionAdmin &&
            ratings == _companionRatings &&
            announcements == _companionAnnouncements &&
            recommendations == _companionRecommendations &&
            reading == _companionReading &&
            version == _companionVersion)) {
      return;
    }
    setState(() {
      _companionVersion = version;
      _companionReading = reading;
      _companionAdmin = admin;
      _companionRatings = ratings;
      _companionAnnouncements = announcements;
      _companionRecommendations = recommendations;
    });
  }

  static String _companionKey(AuthProvider auth) =>
      '${auth.activeServerUrl}|${auth.serverUrl}|${auth.username}';

  /// Sum missing/invalid item counts across all libraries so the Server Admin
  /// button can show a badge when there's cleanup to do, without opening admin.
  Future<void> _loadAdminIssueCount() async {
    if (!mounted) return;
    final auth = context.read<AuthProvider>();
    if (!auth.isAdmin) return;
    final api = auth.apiService;
    if (api == null) return;
    final ids = context
        .read<LibraryProvider>()
        .libraries
        .map((l) => (l as Map)['id'] as String? ?? '')
        .where((s) => s.isNotEmpty)
        .toList();
    if (ids.isEmpty) return;
    _issueCountFetched = true;
    final counts = await Future.wait(ids.map(api.getIssueItemCount));
    if (!mounted) return;
    setState(() => _adminIssueCount = counts.fold<int>(0, (a, b) => a + b));
  }

  Future<void> _loadServerUpdate(String currentVersion) async {
    _serverUpdateCheckedFor = currentVersion;
    _serverUpdateCheckRunning = true;
    final update = await AudiobookshelfUpdateService.check(currentVersion: currentVersion);
    _serverUpdateCheckRunning = false;
    if (!mounted || _serverUpdateCheckedFor != currentVersion) return;
    setState(() => _serverUpdate = update);
  }

  Future<void> _loadCompanionUpdate(String currentVersion) async {
    final notice = await ReleaseNoticeService.companion(currentVersion);
    if (!mounted || _companionUpdateFor != currentVersion) return;
    setState(() => _companionUpdate = notice);
  }

  Future<void> _loadWebUpdate(String currentVersion) async {
    final notice = await ReleaseNoticeService.web(currentVersion);
    if (!mounted || _webUpdateFor != currentVersion) return;
    setState(() => _webUpdate = notice);
  }

  ReleaseNotice? _shownCompanionUpdate(AuthProvider auth) {
    final notice = _companionUpdate;
    if (notice == null || !_companionAdmin || !_isServerAdmin(auth)) return null;
    return notice.currentVersion == _companionVersion ? notice : null;
  }

  ReleaseNotice? _shownWebUpdate(AuthProvider auth) {
    final notice = _webUpdate;
    if (notice == null || !_webUpdateWanted || !_isServerAdmin(auth)) return null;
    return notice.currentVersion == _appVersion ? notice : null;
  }

  // A browser page cannot update itself, and a dev build holds work no
  // release has yet.
  static bool get _webUpdateWanted => AppPlatform.isWeb && !const bool.fromEnvironment('DEV_BUILD');

  static bool _isServerAdmin(AuthProvider auth) => auth.isAdmin || auth.bookOrbitAdmin?.any == true;

  @override
  void dispose() {
    // A section's page is drawn from this screen, so it can't outlive it.
    // The app builds a new shell when the account changes.
    final route = _sectionRoute;
    final navigator = _sectionNavigator;
    if (route != null && navigator != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (route.isActive && navigator.mounted) navigator.removeRoute(route);
      });
    }
    CompanionService.instance.offeringChanged.removeListener(_loadCompanionAdmin);
    CompanionService.instance.keyRefusalChanged.removeListener(_onCompanionKeyRefusal);
    SocketService().removeItemsChangedListener(_onServerItemsChanged);
    _issueBadgeDebounce?.cancel();
    PlayerSettings.settingsChanged.removeListener(_onExternalSettingsChange);
    _prefsReloaded?.removeListener(_loadSettings);
    _lookNotifiers.removeListener(_onLookNotifiers);
    expressiveNotifier.removeListener(_onExpressiveNotifier);
    _localServerController.dispose();
    _startAtLoginWatch?.dispose();
    _settingsSearchController.dispose();
    _settingsScrollController.dispose();
    _rev.dispose();
    super.dispose();
  }

  void _openSearchResult(SettingSearchEntry entry) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _settingsSearchController.clear();
      _settingsQuery = '';
    });
    _openSection(entry.sectionId, highlight: entry.title);
  }

  Listenable? _prefsReloaded;

  void _onExternalSettingsChange() async {
    final bookMode = await PlayerSettings.getBookQueueMode();
    final podMode = await PlayerSettings.getPodcastQueueMode();
    final qpId = await PlayerSettings.getQueuePlaylistId();
    if (mounted) {
      setState(() {
        _bookQueueMode = bookMode;
        _podcastQueueMode = podMode;
        _queuePlaylistId = qpId;
      });
    }
  }

  Future<void> _enterPlaylistMode() async {
    final id = _queuePlaylistId;
    if (id == null) {
      if (!mounted) return;
      final l = AppLocalizations.of(context)!;
      showOverlayToast(context, l.queueModePlaylistHint,
          icon: Icons.playlist_play_rounded);
      return;
    }
    await PlayerSettings.setQueueModePlaylist(id);
    if (!mounted) return;
    setState(() {
      _bookQueueMode = 'playlist';
      _podcastQueueMode = 'playlist';
    });
    unawaited(context.read<LibraryProvider>().syncQueueAutoDownloads());
  }

  Future<void> _setBookQueueMode(String mode) async {
    if (mode == 'playlist') return _enterPlaylistMode();
    final wasPlaylist =
        _bookQueueMode == 'playlist' || _podcastQueueMode == 'playlist';
    await PlayerSettings.setBookQueueMode(mode);
    if (wasPlaylist) {
      await PlayerSettings.setPodcastQueueMode(mode);
    }
    if (!mounted) return;
    setState(() {
      _bookQueueMode = mode;
      if (wasPlaylist) _podcastQueueMode = mode;
    });
    PlayerSettings.notifySettingsChanged();
    unawaited(context.read<LibraryProvider>().syncQueueAutoDownloads());
  }

  Future<void> _setPodcastQueueMode(String mode) async {
    if (mode == 'playlist') return _enterPlaylistMode();
    final wasPlaylist =
        _bookQueueMode == 'playlist' || _podcastQueueMode == 'playlist';
    await PlayerSettings.setPodcastQueueMode(mode);
    if (wasPlaylist) {
      await PlayerSettings.setBookQueueMode(mode);
    }
    if (!mounted) return;
    setState(() {
      _podcastQueueMode = mode;
      if (wasPlaylist) _bookQueueMode = mode;
    });
    PlayerSettings.notifySettingsChanged();
    unawaited(context.read<LibraryProvider>().syncQueueAutoDownloads());
  }

  Future<void> _setMergedQueueMode(String mode) async {
    if (mode == 'playlist') return _enterPlaylistMode();
    await PlayerSettings.setBookQueueMode(mode);
    await PlayerSettings.setPodcastQueueMode(mode);
    if (!mounted) return;
    setState(() {
      _bookQueueMode = mode;
      _podcastQueueMode = mode;
    });
    PlayerSettings.notifySettingsChanged();
    unawaited(context.read<LibraryProvider>().syncQueueAutoDownloads());
  }

  void _setManualColor(int argb, {bool fromWallpaper = false}) {
    setState(() {
      _manualSeed = argb;
      _manualSeedWallpaper = fromWallpaper;
    });
    PlayerSettings.setManualSeedColor(argb);
    PlayerSettings.setManualSeedWallpaper(fromWallpaper);
    applyManualSeed(argb);
  }

  Widget _carSortPicker(TextTheme tt, String label, String value,
      List<(String, String)> options, ValueChanged<String> onChanged) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: settingsRowTitleStyle(context)),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<String>(
              showSelectedIcon: false,
              segments: [
                for (final (key, text) in options)
                  ButtonSegment(
                    value: key,
                    label: FittedBox(
                        fit: BoxFit.scaleDown, child: Text(text, maxLines: 1)),
                  ),
              ],
              selected: {value},
              onSelectionChanged:
                  _loaded ? (selected) => onChanged(selected.first) : null,
              style: const ButtonStyle(visualDensity: VisualDensity.compact),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorSwatches(ColorScheme cs) {
    final l = AppLocalizations.of(context)!;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        if (_wallpaperColor case final wallpaper?)
          _swatch(
            color: wallpaper,
            selected: _manualSeedWallpaper,
            tooltip: l.colorSourceWallpaper,
            icon: Icons.wallpaper_rounded,
            onTap: () => _setManualColor(wallpaper.toARGB32(), fromWallpaper: true),
          ),
        for (final preset in kThemePresets)
          _swatch(
            color: preset.color,
            selected: !_manualSeedWallpaper && _manualSeed == preset.color.toARGB32(),
            tooltip: preset.name,
            onTap: () => _setManualColor(preset.color.toARGB32()),
          ),
        // Custom color wheel entry
        Tooltip(
          message: l.colorSourceCustom,
          child: InkWell(
            onTap: () => _showCustomColorDialog(),
            customBorder: const CircleBorder(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const SweepGradient(colors: [
                  Color(0xFFFF0000), Color(0xFFFFFF00), Color(0xFF00FF00),
                  Color(0xFF00FFFF), Color(0xFF0000FF), Color(0xFFFF00FF), Color(0xFFFF0000),
                ]),
                border: Border.all(color: cs.outlineVariant),
              ),
              child: Icon(Icons.add_rounded, size: 20, color: Colors.white.withValues(alpha: 0.9)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _swatch({
    required Color color,
    required bool selected,
    required String tooltip,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    final cs = Theme.of(context).colorScheme;
    final onColor = ThemeData.estimateBrightnessForColor(color) == Brightness.dark ? Colors.white : Colors.black;
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? cs.onSurface : cs.outlineVariant,
              width: selected ? 3 : 1,
            ),
          ),
          child: selected
              ? Icon(Icons.check_rounded, size: 20, color: onColor)
              : (icon == null ? null : Icon(icon, size: 18, color: onColor.withValues(alpha: 0.8))),
        ),
      ),
    );
  }

  Future<void> _showNavHoldDialog() async {
    final l = AppLocalizations.of(context)!;
    final auth = context.read<AuthProvider>();
    final libraries = context.read<LibraryProvider>().libraries;
    final ids = navHoldAllIds(
      admin: NavHoldAdmin.forAccount(isAdmin: auth.isAdmin, bookOrbit: auth.bookOrbitAdmin),
      libraryIds: [
        for (final lib in libraries)
          if ((lib['id'] as String?)?.isNotEmpty == true && lib['id'] != ApiService.bookDockLibraryId)
            lib['id'] as String,
      ],
      bookRequests: context.read<AuthProvider>().apiService?.isBookOrbit == true,
    );
    final validIds = ids.toSet();
    final podcastTab = await PlayerSettings.getPodcastTabEnabled();
    final tabs = navHoldTabs
        .where((t) => t != 'podcasts' || podcastTab)
        .toList();
    final chosen = <String, String?>{};
    for (final tab in tabs) {
      final saved = await ScopedPrefs.getString(navHoldPrefKey(tab)) ??
          navHoldDefaults[tab];
      chosen[tab] = validIds.contains(saved) ? saved : null;
    }
    if (!mounted) return;
    String? libraryName(String id) {
      for (final lib in libraries) {
        if (lib['id'] == id) return lib['name'] as String?;
      }
      return null;
    }
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(l.navHoldSettingTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final tab in tabs) ...[
                  DropdownButtonFormField<String?>(
                    initialValue: chosen[tab],
                    decoration:
                        InputDecoration(labelText: navHoldTabLabel(tab, l)),
                    items: [
                      DropdownMenuItem<String?>(
                          value: null, child: Text(l.navHoldAskNextTime)),
                      for (final id in ids)
                        DropdownMenuItem<String?>(
                          value: id,
                          child: Text(
                            navHoldLabel(id, l, libraryName: libraryName),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    onChanged: (v) {
                      setDialogState(() => chosen[tab] = v);
                      // Store the ask marker rather than clearing the key:
                      // a cleared key reads as "never chose" and runs the
                      // tab's default instead of asking.
                      ScopedPrefs.setString(
                          navHoldPrefKey(tab), v ?? navHoldAskValue);
                    },
                  ),
                  if (tab != tabs.last) const SizedBox(height: 12),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () async {
                await ScopedPrefs.remove(navHoldMenuPrefKey);
                if (!ctx.mounted) return;
                Navigator.pop(ctx);
                showOverlayToast(context, l.navHoldMenuReset,
                    icon: Icons.refresh_rounded);
              },
              child: Text(l.navHoldResetMenu),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l.done),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showCustomColorDialog() async {
    var picked = Color(_manualSeed);
    final l = AppLocalizations.of(context)!;
    await showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(l.colorSourceCustom),
          content: SizedBox(
            width: 300,
            child: ColorWheelPicker(
              initialColor: picked,
              onChanged: (c) => picked = c,
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
            FilledButton(
              onPressed: () {
                _setManualColor(picked.withValues(alpha: 1.0).toARGB32());
                Navigator.pop(ctx);
              },
              child: Text(l.save),
            ),
          ],
        );
      },
    );
  }

  Widget _statsStepperRow(ColorScheme cs, TextTheme tt, String label, String value,
      {VoidCallback? onMinus, VoidCallback? onPlus, VoidCallback? onTapValue}) {
    return Row(children: [
      Expanded(child: Text(label, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant))),
      IconButton(
        onPressed: _loaded ? onMinus : null,
        icon: const Icon(Icons.remove_circle_outline_rounded),
        color: cs.primary,
        visualDensity: VisualDensity.compact,
      ),
      InkWell(
        onTap: _loaded ? onTapValue : null,
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          width: 72,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(value,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
            ),
          ),
        ),
      ),
      IconButton(
        onPressed: _loaded ? onPlus : null,
        icon: const Icon(Icons.add_circle_outline_rounded),
        color: cs.primary,
        visualDensity: VisualDensity.compact,
      ),
    ]);
  }

  String _statsMinutesLabel(AppLocalizations l, int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return h > 0 ? l.statsScreenDurationHm(h, m) : l.statsScreenDurationM(m);
  }

  /// Stepper granularity, scaled so the longer periods aren't hundreds of taps
  /// wide. Tapping the value still takes an exact number.
  int _statsGoalStepMinutes(String period) => switch (period) {
        'weekly' => 30,
        'monthly' => 60,
        _ => 5,
      };

  String _statsGoalLabel(AppLocalizations l, String period) => switch (period) {
        'weekly' => l.statsGoalWeekly,
        'monthly' => l.statsGoalMonthly,
        _ => l.statsGoalDaily,
      };

  Widget _statsGoalRow(
      ColorScheme cs, TextTheme tt, AppLocalizations l, String period) {
    final minutes = _statsGoalMinutes[period]!;
    final step = _statsGoalStepMinutes(period);
    final max = PlayerSettings.maxStatsGoalMinutes(period);
    return _statsStepperRow(
        cs, tt, _statsGoalLabel(l, period), _statsMinutesLabel(l, minutes),
        onTapValue: () => _editStatsTimeTarget(period),
        onMinus: minutes > step
            ? () => _setStatsGoalMinutes(period, minutes - step)
            : null,
        onPlus:
            minutes < max ? () => _setStatsGoalMinutes(period, minutes + step) : null);
  }

  /// Accepts plain minutes ("90") or h:mm ("1:30").
  int? _parseGoalMinutes(String input, String period) {
    final t = input.trim();
    if (t.isEmpty) return null;
    int? minutes;
    if (t.contains(':')) {
      final parts = t.split(':');
      if (parts.length != 2) return null;
      final h = int.tryParse(parts[0].trim());
      final m = int.tryParse(parts[1].trim());
      if (h == null || m == null || h < 0 || m < 0 || m >= 60) return null;
      minutes = h * 60 + m;
    } else {
      minutes = int.tryParse(t);
    }
    if (minutes == null || minutes < 1) return null;
    return minutes.clamp(1, PlayerSettings.maxStatsGoalMinutes(period));
  }

  Future<String?> _promptStatsValue(String hint, TextInputType keyboard) async {
    final l = AppLocalizations.of(context)!;
    final ctrl = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.statsGoalEnterTitle),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          keyboardType: keyboard,
          decoration: InputDecoration(hintText: hint),
          onSubmitted: (v) => Navigator.pop(ctx, v),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, ctrl.text), child: Text(l.save)),
        ],
      ),
    );
  }

  Future<void> _editStatsTimeTarget(String period) async {
    final l = AppLocalizations.of(context)!;
    final input = await _promptStatsValue(l.statsGoalEnterTimeHint, TextInputType.datetime);
    if (input == null) return;
    final minutes = _parseGoalMinutes(input, period);
    if (minutes == null) return;
    _setStatsGoalMinutes(period, minutes);
  }

  void _setStatsGoalMinutes(String period, int minutes) {
    final clamped = minutes.clamp(0, PlayerSettings.maxStatsGoalMinutes(period));
    setState(() => _statsGoalMinutes[period] = clamped);
    PlayerSettings.setStatsGoalMinutesFor(period, clamped);
  }

  /// Switching a period on reinstates whatever target it last held, so the
  /// stored value has to come back from the store rather than being assumed.
  Future<void> _toggleStatsGoal(String period, bool on) async {
    await PlayerSettings.setStatsGoalEnabled(period, on);
    final minutes = await PlayerSettings.getStatsGoalMinutesFor(period);
    if (!mounted) return;
    setState(() => _statsGoalMinutes[period] = minutes);
  }

  Future<void> _editStatsBookTarget() async {
    final input = await _promptStatsValue('', TextInputType.number);
    if (input == null) return;
    final books = int.tryParse(input.trim());
    if (books == null || books < 0) return;
    setState(() => _statsBookGoal = books.clamp(0, 500));
    PlayerSettings.setStatsBookGoal(_statsBookGoal);
  }

  List<String> get _mergedStatsOrder {
    final bookOrbit = context.read<AuthProvider>().isBookOrbit;
    final ids = [
      for (final id in _statsSectionIds)
        if (bookOrbit || !_bookOrbitStatsSections.contains(id)) id,
    ];
    return [
      ..._statsSectionOrder.where(ids.contains),
      ...ids.where((id) => !_statsSectionOrder.contains(id)),
    ];
  }

  String _statsSectionLabel(AppLocalizations l, String id) {
    switch (id) {
      case 'hero': return l.statsTotalListeningTime;
      case 'goals': return l.statsGoalTitle;
      case 'periods': return l.statsSectionTimePeriods;
      case 'activity': return l.statsActivity;
      case 'chart': return l.statsChartTitle;
      case 'heatmap': return l.statsChartHeatmap;
      case 'dayofweek': return l.statsDayOfWeek;
      case 'timeofday': return l.statsTimeOfDay;
      case 'finished': return l.statsFinishedByMonth;
      case 'sources': return l.statsWhereTitle;
      case 'habits': return l.statsHabits;
      case 'top': return l.statsMostListened;
      case 'yearreview': return 'Year in Review';
    }
    return id;
  }

  IconData _statsSectionIcon(String id) {
    switch (id) {
      case 'hero': return Icons.headphones_rounded;
      case 'goals': return Icons.flag_rounded;
      case 'periods': return Icons.date_range_rounded;
      case 'activity': return Icons.local_fire_department_rounded;
      case 'chart': return Icons.bar_chart_rounded;
      case 'heatmap': return Icons.calendar_view_month_rounded;
      case 'dayofweek': return Icons.view_week_rounded;
      case 'timeofday': return Icons.schedule_rounded;
      case 'finished': return Icons.event_available_rounded;
      case 'sources': return Icons.devices_rounded;
      case 'habits': return Icons.insights_rounded;
      case 'top': return Icons.star_outline_rounded;
      case 'yearreview': return Icons.auto_awesome_rounded;
    }
    return Icons.widgets_outlined;
  }

  Widget _statsSectionsList(ColorScheme cs, TextTheme tt, AppLocalizations l) {
    final order = _mergedStatsOrder;
    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      itemCount: order.length,
      onReorderStart: (_) => Haptics.medium(),
      onReorder: (oldIndex, newIndex) {
        final list = List<String>.from(order);
        if (newIndex > oldIndex) newIndex--;
        final item = list.removeAt(oldIndex);
        list.insert(newIndex, item);
        setState(() => _statsSectionOrder = list);
        PlayerSettings.setStatsSectionOrder(list);
      },
      itemBuilder: (context, index) {
        final id = order[index];
        final isHidden = _statsHiddenSections.contains(id);
        return Container(
          key: ValueKey(id),
          margin: const EdgeInsets.symmetric(vertical: 3),
          decoration: BoxDecoration(
            color: cs.onSurface.withValues(alpha: isHidden ? 0.02 : 0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: cs.onSurface.withValues(alpha: 0.08)),
          ),
          child: ListTile(
            dense: true,
            leading: Icon(_statsSectionIcon(id), size: 18,
                color: isHidden
                    ? cs.onSurfaceVariant.withValues(alpha: 0.3)
                    : cs.onSurfaceVariant),
            title: Text(_statsSectionLabel(l, id),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: isHidden
                      ? cs.onSurface.withValues(alpha: 0.35)
                      : cs.onSurface,
                )),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              GestureDetector(
                onTap: () {
                  final updated = Set<String>.from(_statsHiddenSections);
                  if (!updated.add(id)) updated.remove(id);
                  setState(() => _statsHiddenSections = updated);
                  PlayerSettings.setStatsHiddenSections(updated.toList());
                },
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Icon(
                    isHidden
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                    size: 18,
                    color: isHidden
                        ? cs.onSurfaceVariant.withValues(alpha: 0.3)
                        : cs.onSurfaceVariant,
                  ),
                ),
              ),
              ReorderableDragStartListener(
                index: index,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Icon(Icons.drag_handle_rounded,
                      size: 18,
                      color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                ),
              ),
            ]),
          ),
        );
      },
    );
  }

  String _episodeNotifIntervalLabel(AppLocalizations l, int minutes) {
    if (minutes <= 0) return l.notifIntervalOff;
    if (minutes < 60) return l.notifIntervalMinutes(minutes);
    if (minutes == 60) return l.notifIntervalHour;
    return l.notifIntervalHours(minutes ~/ 60);
  }

  String _episodeNotifLabel(AppLocalizations l) =>
      _episodeNotifIntervalLabel(l, _episodeNotifMinutes);

  Future<void> _pickEpisodeNotifInterval() async {
    final l = AppLocalizations.of(context)!;
    final picked = await showDialog<int>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l.settingsEpisodeNotifs),
        children: [
          for (final m in [0, 15, 30, 60, 180, 360, 720, 1440])
            RadioListTile<int>(
              value: m,
              groupValue: _episodeNotifMinutes,
              title: Text(_episodeNotifIntervalLabel(l, m)),
              onChanged: (v) => Navigator.pop(ctx, v),
            ),
        ],
      ),
    );
    if (picked == null || picked == _episodeNotifMinutes) return;
    setState(() => _episodeNotifMinutes = picked);
    await PlayerSettings.setEpisodeNotifIntervalMinutes(picked);
    await EpisodeNotificationService.syncRegistration();
    // Make sure notifications are allowed when turning the feature on.
    if (picked > 0) {
      if (AppPlatform.isIOS) {
        await EpisodeNotificationService.requestIosPermission();
      } else {
        await Permission.notification.request();
      }
    }
  }

  Future<void> _pickPodcastTabLibrary(List<Map<String, dynamic>> podcastLibs) async {
    final l = AppLocalizations.of(context)!;
    final picked = await showDialog<String>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l.settingsPodcastTabLibrary),
        children: [
          for (final p in podcastLibs)
            RadioListTile<String>(
              value: p['id'] as String,
              groupValue: _podcastTabLibraryId,
              title: Text(p['name'] as String? ?? ''),
              onChanged: (v) => Navigator.pop(ctx, v),
            ),
        ],
      ),
    );
    if (picked == null || picked == _podcastTabLibraryId) return;
    setState(() => _podcastTabLibraryId = picked);
    await PlayerSettings.setPodcastTabLibraryId(picked);
  }

  Future<void> _loadSettings() async {
    final results = await Future.wait([
      AutoRewindSettings.load(),                              // 0
      PlayerSettings.getDefaultSpeed(),                       // 1
      PlayerSettings.getWifiOnlyDownloads(),                  // 2
      PlayerSettings.getRollingDownloadCount(),                // 3
      PlayerSettings.getRollingDownloadDeleteFinished(),       // 4
      PlayerSettings.getCardScrubberMode(),                   // 5
      PlayerSettings.getNotificationChapterProgress(),        // 6
      PlayerSettings.getSpeedAdjustedTime(),                  // 7
      PlayerSettings.getForwardSkip(),                        // 8
      PlayerSettings.getBackSkip(),                           // 9
      PlayerSettings.getShakeMode(),                           // 10
      PlayerSettings.getResetSleepOnPause(),                  // 11
      PlayerSettings.getSleepFadeOut(),                       // 12
      PlayerSettings.getShakeAddMinutes(),                    // 13
      PlayerSettings.getBookQueueMode(),                      // 14
      PlayerSettings.getQueueAutoDownload(),                  // 15
      PlayerSettings.getMergeAbsorbingLibrariesRaw(),         // 16
      PlayerSettings.getMaxConcurrentDownloads(),             // 17
      PlayerSettings.getHideEbookOnly(),                      // 18
      PlayerSettings.getShowGoodreadsButton(),                // 19
      PlayerSettings.getLoggingEnabled(),                     // 20
      PlayerSettings.getFullScreenPlayer(),                   // 21
      PlayerSettings.getThemeMode(),                          // 22
      PlayerSettings.getMotionLevel(),                        // 23
      DownloadService().downloadLocationLabel,                // 24
      DownloadService().totalDownloadSize,                    // 25
      DownloadService.getDeviceStorage(),                     // 26
      AutoSleepSettings.load(),                               // 27
      UpdateCheckerService.currentInstalledVersion(),         // 29
      PlayerSettings.getStreamingCacheSizeMb(),               // 30
      PlayerSettings.getLocalServerEnabled(),                  // 31
      PlayerSettings.getLocalServerUrl(),                      // 32
      PlayerSettings.getAutoDownloadOnStream(),                  // 33
      PlayerSettings.getStartScreen(),                           // 36
      PlayerSettings.getPodcastQueueMode(),                      // 37
      Future.value(''),                                              // 38 (unused, kept for index stability)
      PlayerSettings.getRectangleCovers(),                           // 39
      PlayerSettings.getTrustAllCerts(),                               // 40
      PlayerSettings.getCoverPlayButton(),                             // 41
      PlayerSettings.getSkipChapterBarrier(),                            // 42
      PlayerSettings.getShowExplicitBadge(),                               // 43
      PlayerSettings.getIncludePreReleases(),                               // 44
      PlayerSettings.getSleepFadeDuration(),                                  // 45
      PlayerSettings.getSleepChime(),                                         // 46
      PlayerSettings.getSleepChimeVolume(),                                   // 47
      PlayerSettings.getShakeSensitivity(),                                   // 48
      PlayerSettings.getLanguage(),                                           // 49
      PlayerSettings.getClassicWording(),                                     // 50
      PlayerSettings.getQueuePlaylistId(),                                    // 51
      PlayerSettings.getMediaControlsSpeedBookmark(),                         // 52
      PlayerSettings.getLockSeekBar(),                                        // 53
      PlayerSettings.getCardBackground(),                                     // card background
      PlayerSettings.getProgressTextScale(),                                  // 54 (kept last — read via results.last)
    ]);
    final s = results[0] as AutoRewindSettings;
    final progressScale = results.last as double;
    final mp3IndexSeek = await PlayerSettings.getMp3IndexSeeking();
    final coverSize = await PlayerSettings.getCoverSize();
    final cardButtonFill = await PlayerSettings.getCardButtonFill();
    final cardButtonShape = await PlayerSettings.getCardButtonShape();
    final bookBarChapterMarks = await PlayerSettings.getBookBarChapterMarks();
    final chapterButtonsOnBar = await PlayerSettings.getChapterButtonsOnBar();
    final cardTitleUnderCover = await PlayerSettings.getCardTitleUnderCover();
    final cardControlShapes = await PlayerSettings.getCardControlShapes();
    final flatBackground = await PlayerSettings.getFlatBackground();
    final tonalStrength = await PlayerSettings.getTonalStrength();
    final manualSeedWallpaper = await PlayerSettings.getManualSeedWallpaper();
    final wallpaperColor = await WallpaperColor.read();
    final showAudibleRating = await PlayerSettings.getShowAudibleRating();
    final showSubtitles = await PlayerSettings.getShowSubtitles();
    final showEbookBadge = await PlayerSettings.getShowEbookBadge();
    final einkMode = await PlayerSettings.getEinkMode();
    final colorSource = await PlayerSettings.getColorSource();
    final manualSeed = await PlayerSettings.getManualSeedColor();
    final gradientIntensity = await PlayerSettings.getGradientIntensity();
    final useColorEverywhere = await PlayerSettings.getUseColorEverywhere();
    final trueCoverColors = await PlayerSettings.getTrueCoverColors();
    final sleepButtonMode = await PlayerSettings.getSleepButtonMode();
    final statsGoalMinutes = <String, int>{
      for (final p in PlayerSettings.statsGoalPeriods)
        p: await PlayerSettings.getStatsGoalMinutesFor(p)
    };
    final statsBookGoal = await PlayerSettings.getStatsBookGoal();
    final statsWeekStart = await PlayerSettings.getStatsWeekStart();
    final statsChartStyle = await PlayerSettings.getStatsChartStyle();
    final statsChartRange = await PlayerSettings.getStatsChartRange();
    final statsSectionOrder = await PlayerSettings.getStatsSectionOrder();
    final statsHiddenSections = await PlayerSettings.getStatsHiddenSections();
    final speed = results[1] as double;
    final wifiOnly = results[2] as bool;
    final rollingCount = results[3] as int;
    final rollingDelete = results[4] as bool;
    final cardScrubberMode = results[5] as CardScrubberMode;
    final notifChapter = results[6] as bool;
    final speedAdj = results[7] as bool;
    final fwd = results[8] as int;
    final bk = results[9] as int;
    final shake = results[10] as String;
    final resetOnPause = results[11] as bool;
    final sleepFade = results[12] as bool;
    final shakeMins = results[13] as int;
    final bookQueueMode = results[14] as String;
    final queueAutoDl = results[15] as bool;
    final mergeLibs = results[16] as bool;
    final maxConc = results[17] as int;
    final hideEbook = results[18] as bool;
    final showGoodreads = results[19] as bool;
    final logging = results[20] as bool;
    final fullScreen = results[21] as bool;
    final theme = results[22] as String;
    final motionLevel = results[23] as MotionLevel;
    final dlLabel = results[24] as String;
    final dlSize = results[25] as int;
    final deviceStorage = results[26] as Map<String, int>?;
    final autoSleep = results[27] as AutoSleepSettings;
    final appVersion = results[28] as String;
    final cacheSizeMb = results[29] as int;
    final localEnabled = results[30] as bool;
    final localUrl = results[31] as String;
    final autoDlStream = results[32] as bool;
    final startScreen = results[33] as int;
    final podcastQueueMode = results[34] as String;
    // results[35] was cardButtonLayout, now unused
    final rectCovers = results[36] as bool;
    final trustCerts = results[37] as bool;
    final coverPlay = results[38] as bool;
    final skipBarrier = results[39] as bool;
    final showExplicit = results[40] as bool;
    final preReleases = results[41] as bool;
    final fadeDur = results[42] as int;
    final chime = results[43] as bool;
    final chimeVol = results[44] as double;
    final shakeSens = results[45] as String;
    final language = results[46] as String;
    final classicWording = results[47] as bool;
    final qpId = results[48] as String?;
    final notifSpeedBookmark = results[49] as bool;
    final lockSeek = results[50] as bool;
    final cardBg = results[51] as String;
    final cardSwipeStyle = await PlayerSettings.getCardSwipeStyle();
    final cardMotion = await PlayerSettings.getCardMotion();
    final rmabBaseUrl = await ScopedPrefs.getString(kRmabBaseUrlKey);
    final rmabApiToken = await ScopedPrefs.getString(kRmabApiTokenKey);
    final sleepRewind = await PlayerSettings.getSleepRewindSeconds();
    final lockPortrait = await PlayerSettings.getLockPortrait();
    final autoSeriesDownload = await PlayerSettings.getAutoSeriesDownloadDefault();
    final autoShowDownload = await PlayerSettings.getAutoShowDownloadDefault();
    final longSkipButtons = await PlayerSettings.getLongSkipButtons();
    final longFwd = await PlayerSettings.getLongForwardSkip();
    final longBack = await PlayerSettings.getLongBackSkip();
    final podcastTabEnabled = await PlayerSettings.getPodcastTabEnabled();
    final podcastTabLibraryId = await PlayerSettings.getPodcastTabLibraryId();
    final statsTabShown = await PlayerSettings.getStatsTabShown();
    final liquidGlassNav = await PlayerSettings.getLiquidGlassNav();
    final materialExpressive = await PlayerSettings.getMaterialExpressive();
    final tonalBackground = await PlayerSettings.getTonalBackground();
    final castThroughPhone = await PlayerSettings.getCastThroughPhone();
    final liquidGlassSupported = await NativeTabBar.isSupported();
    final episodeNotifMinutes = await PlayerSettings.getEpisodeNotifIntervalMinutes();
    final duckBriefInterruptions = await PlayerSettings.getDuckBriefInterruptions();
    final keepPlayingWithOtherApps = await PlayerSettings.getKeepPlayingWithOtherApps();
    final autoplayOnCarConnect = await PlayerSettings.getAutoplayOnCarConnect();
    final keepScreenOnPlayer = await PlayerSettings.getKeepScreenOnInPlayer();
    final keepScreenOnCarMode = await PlayerSettings.getKeepScreenOnInCarMode();
    final carBookSort = await PlayerSettings.getCarBookSort();
    final carBookSortReverse = await PlayerSettings.getCarBookSortReverse();
    final carPodcastSort = await PlayerSettings.getCarPodcastSort();
    final carEpisodesOldestFirst = await PlayerSettings.getCarEpisodesOldestFirst();
    final carGroupContinue = await PlayerSettings.getCarGroupContinue();
    if (mounted) setState(() {
      _podcastTabEnabled = podcastTabEnabled;
      _podcastTabLibraryId = podcastTabLibraryId;
      _statsTabShown = statsTabShown;
      _liquidGlassNav = liquidGlassNav;
      _materialExpressive = materialExpressive;
      _castThroughPhone = castThroughPhone;
      _liquidGlassSupported = liquidGlassSupported;
      _episodeNotifMinutes = episodeNotifMinutes;
      _sleepRewindSeconds = sleepRewind;
      _lockPortrait = lockPortrait;
      _autoSeriesDownloadDefault = autoSeriesDownload;
      _autoShowDownloadDefault = autoShowDownload;
      _rmabBaseUrl = rmabBaseUrl;
      _rmabApiToken = rmabApiToken;
      _rewindSettings = s;
      _defaultSpeed = speed;
      _wifiOnlyDownloads = wifiOnly;
      _autoDownloadOnStream = autoDlStream;
      _rollingDownloadCount = rollingCount;
      _rollingDownloadDeleteFinished = rollingDelete;
      _cardScrubberMode = cardScrubberMode;
      _notifChapterProgress = notifChapter;
      _notifSpeedBookmark = notifSpeedBookmark;
      _duckBriefInterruptions = duckBriefInterruptions;
      _keepPlayingWithOtherApps = keepPlayingWithOtherApps;
      _autoplayOnCarConnect = autoplayOnCarConnect;
      _keepScreenOnPlayer = keepScreenOnPlayer;
      _keepScreenOnCarMode = keepScreenOnCarMode;
      _carBookSort = carBookSort;
      _carBookSortReverse = carBookSortReverse;
      _carPodcastSort = carPodcastSort;
      _carEpisodesOldestFirst = carEpisodesOldestFirst;
      _carGroupContinue = carGroupContinue;
      _lockSeekBar = lockSeek;
      _speedAdjustedTime = speedAdj;
      _forwardSkip = fwd;
      _backSkip = bk;
      _shakeMode = shake;
      _resetSleepOnPause = resetOnPause;
      _sleepFadeOut = sleepFade;
      _shakeAddMinutes = shakeMins;
      _bookQueueMode = bookQueueMode;
      _podcastQueueMode = podcastQueueMode;
      _queuePlaylistId = qpId;
      _queueAutoDownload = queueAutoDl;
      _mergeAbsorbingLibraries = mergeLibs;
      _maxConcurrentDownloads = maxConc;
      _hideEbookOnly = hideEbook;
      _showAudibleRating = showAudibleRating;
      _showGoodreadsButton = showGoodreads;
      _loggingEnabled = logging;
      _fullScreenPlayer = fullScreen;
      _motionLevel = motionLevel;
      _haptics = PlayerSettings.haptics;
      _classicWording = classicWording;
      _mp3IndexSeeking = mp3IndexSeek;
      _themeMode = theme == 'oled' ? 'dark' : theme;
      _flatBackground = flatBackground;
      _tonalBackground = tonalBackground;
      _tonalStrength = tonalStrength.clamp(0.0, 1.0);
      _manualSeedWallpaper = manualSeedWallpaper && wallpaperColor != null;
      _wallpaperColor = wallpaperColor;
      _einkMode = einkMode;
      _colorSource = colorSource == 'manual' ? 'manual' : 'dynamic';
      _manualSeed = manualSeed;
      _gradientIntensity = gradientIntensity;
      _useColorEverywhere = useColorEverywhere;
      _trueCoverColors = trueCoverColors;
      _downloadLocationLabel = dlLabel;
      _totalDownloadSizeBytes = dlSize;
      if (deviceStorage != null) {
        _deviceTotalBytes = deviceStorage['totalBytes']!;
        _deviceAvailableBytes = deviceStorage['availableBytes']!;
      }
      _autoSleepSettings = autoSleep;
      _appVersion = appVersion;
      _streamingCacheSizeMb = cacheSizeMb;
      _localServerEnabled = localEnabled;
      _localServerUrl = localUrl;
      _localServerController.text = localUrl;
      _startScreen = startScreen;
      // cardBtnLayout removed (now managed in edit sheet)
      _rectangleCovers = rectCovers;
      _showSubtitles = showSubtitles;
      _coverSize = coverSize;
      _cardButtonFill = cardButtonFill;
      _cardButtonShape = cardButtonShape;
      _bookBarChapterMarks = bookBarChapterMarks;
      _chapterButtonsOnBar = chapterButtonsOnBar;
      _cardTitleUnderCover = cardTitleUnderCover;
      _cardControlShapes = cardControlShapes;
      _coverPlayButton = coverPlay;
      _cardBackground = cardBg;
      _cardMotion = cardMotion;
      _cardSwipeStyle = cardSwipeStyle;
      _progressTextScale = progressScale;
      _skipChapterBarrier = skipBarrier;
      _longSkipButtons = longSkipButtons;
      _longForwardSkip = longFwd;
      _longBackSkip = longBack;
      _trustAllCerts = trustCerts;
      _showExplicitBadge = showExplicit;
      _showEbookBadge = showEbookBadge;
      _includePreReleases = preReleases;
      _sleepFadeDuration = fadeDur;
      _sleepChime = chime;
      _sleepChimeVolume = chimeVol;
      _shakeSensitivity = shakeSens;
      _sleepButtonMode = sleepButtonMode;
      _language = language;
      _canPickDownloadLocation = true;
      _statsGoalMinutes
        ..clear()
        ..addAll(statsGoalMinutes);
      _statsBookGoal = statsBookGoal;
      _statsWeekStart = statsWeekStart;
      _statsChartStyle = statsChartStyle;
      _statsChartRange = statsChartRange;
      _statsSectionOrder = statsSectionOrder;
      _statsHiddenSections = statsHiddenSections.toSet();

      _loaded = true;
    });
    final cardsOpenDetails = await PlayerSettings.getHomeCardsOpenDetails();
    if (mounted) setState(() => _homeCardsOpenDetails = cardsOpenDetails);
    final libId = mounted ? context.read<LibraryProvider>().selectedLibraryId : null;
    if (libId != null) _loadCurrentLibraryOverrides(libId);
    if (AppPlatform.isIOS) _refreshSiriStatus();
  }

  Future<void> _refreshSiriStatus() async {
    final status = await SiriService().authorizationStatus();
    if (mounted) setState(() => _siriStatus = status);
  }

  /// (Re)loads the cover-shape + skip overrides for whichever library is
  /// currently selected. Called on load and again whenever the user picks a
  /// different library from the list in this same section.
  Future<void> _loadCurrentLibraryOverrides(String libraryId) async {
    final shape = await PlayerSettings.getRectangleCoversOverride(libraryId);
    final subtitles = await PlayerSettings.getShowSubtitlesOverride(libraryId);
    final skip = await PlayerSettings.getSkipOverride(libraryId);
    final speed = await PlayerSettings.getSpeedOverride(libraryId);
    if (mounted) setState(() {
      _curLibId = libraryId;
      _curLibSpeedOverride = speed != null;
      _curLibSpeed = speed ?? _defaultSpeed;
      _curLibCoverShape = shape ?? 'default';
      _curLibSubtitles = subtitles ?? 'default';
      _curLibSkipOverride = skip != null;
      _curLibSkipForward = skip?.forward ?? 30;
      _curLibSkipBack = skip?.back ?? 10;
    });
  }

  String _subtitleVisibilityValueLabel(AppLocalizations l, String value) {
    switch (value) {
      case 'show': return l.subtitleVisibilityShow;
      case 'hide': return l.subtitleVisibilityHide;
      default: return l.subtitleVisibilityDefault;
    }
  }

  /// Default/Show/Hide picker for the currently selected library.
  Future<void> _pickCurrentLibrarySubtitles() async {
    final libId = _curLibId;
    if (libId == null) return;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;

    final picked = await showAppSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: cs.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: cs.onSurface.withValues(alpha: 0.24),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(l.subtitleVisibilityLabel, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            RadioListTile<String>(
              value: 'default',
              groupValue: _curLibSubtitles,
              onChanged: (v) => Navigator.pop(ctx, v),
              title: Text(l.subtitleVisibilityDefault),
              subtitle: Text(_showSubtitles ? l.subtitleVisibilityShow : l.subtitleVisibilityHide),
            ),
            RadioListTile<String>(
              value: 'show',
              groupValue: _curLibSubtitles,
              onChanged: (v) => Navigator.pop(ctx, v),
              title: Text(l.subtitleVisibilityShow),
            ),
            RadioListTile<String>(
              value: 'hide',
              groupValue: _curLibSubtitles,
              onChanged: (v) => Navigator.pop(ctx, v),
              title: Text(l.subtitleVisibilityHide),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (picked == null || picked == _curLibSubtitles) return;
    setState(() => _curLibSubtitles = picked);
    await PlayerSettings.setShowSubtitlesOverride(libId, picked == 'default' ? null : picked);
  }

  String _coverShapeValueLabel(AppLocalizations l, String value) {
    switch (value) {
      case 'rect': return l.coverShapeRectangle;
      case 'square': return l.coverShapeSquare;
      default: return l.coverShapeDefault;
    }
  }

  /// Default/Square/Rectangle picker for the currently selected library,
  /// same bottom-sheet pattern as the language picker.
  Future<void> _pickCurrentLibraryCoverShape() async {
    final libId = _curLibId;
    if (libId == null) return;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;

    final picked = await showAppSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: cs.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: cs.onSurface.withValues(alpha: 0.24),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(l.coverShapeLabel, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            RadioListTile<String>(
              value: 'default',
              groupValue: _curLibCoverShape,
              onChanged: (v) => Navigator.pop(ctx, v),
              title: Text(l.coverShapeDefault),
              subtitle: Text(_rectangleCovers ? l.coverShapeRectangle : l.coverShapeSquare),
            ),
            RadioListTile<String>(
              value: 'square',
              groupValue: _curLibCoverShape,
              onChanged: (v) => Navigator.pop(ctx, v),
              title: Text(l.coverShapeSquare),
            ),
            RadioListTile<String>(
              value: 'rect',
              groupValue: _curLibCoverShape,
              onChanged: (v) => Navigator.pop(ctx, v),
              title: Text(l.coverShapeRectangle),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (picked == null || picked == _curLibCoverShape) return;
    setState(() => _curLibCoverShape = picked);
    await PlayerSettings.setRectangleCoversOverride(libId, picked == 'default' ? null : picked);
  }

  static const _shakeSensitivityKeys = ['veryLow', 'low', 'medium', 'high', 'veryHigh'];

  int _shakeSensitivityIndex(String key) {
    final i = _shakeSensitivityKeys.indexOf(key);
    return i < 0 ? 2 : i;
  }

  String _shakeSensitivityKey(int index) =>
      _shakeSensitivityKeys[index.clamp(0, _shakeSensitivityKeys.length - 1)];

  String _shakeSensitivityLabel(AppLocalizations l, String key) {
    switch (key) {
      case 'veryLow': return l.shakeSensitivityVeryLow;
      case 'low': return l.shakeSensitivityLow;
      case 'high': return l.shakeSensitivityHigh;
      case 'veryHigh': return l.shakeSensitivityVeryHigh;
      case 'medium':
      default: return l.shakeSensitivityMedium;
    }
  }

  /// Display name for a language code, in that language's own script.
  /// Empty string => "System default" in the active locale.
  String _languageDisplayName(String code, AppLocalizations l) {
    switch (code) {
      case 'en': return 'English';
      case 'de': return 'Deutsch';
      case 'fr': return 'Français';
      case 'ja': return '日本語';
      case 'pl': return 'Polski';
      case 'ru': return 'Русский';
      case 'zh': return '中文';
      default: return l.languageSystemDefault;
    }
  }

  Future<void> _pickLanguage() async {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    const codes = ['', 'en', 'de', 'fr', 'ja', 'pl', 'ru', 'zh'];

    final picked = await showAppSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: cs.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: cs.onSurface.withValues(alpha: 0.24),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(l.languageLabel,
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            for (final code in codes)
              RadioListTile<String>(
                value: code,
                groupValue: _language,
                onChanged: (v) => Navigator.pop(ctx, v),
                title: Text(_languageDisplayName(code, l)),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: InkWell(
                onTap: () => launchUrl(
                  Uri.parse('https://crowdin.com/project/absorb'),
                  mode: LaunchMode.externalApplication,
                ),
                child: Text(
                  l.languageHelpTranslateInvite,
                  style: tt.bodySmall?.copyWith(
                    color: cs.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: cs.primary.withValues(alpha: 0.6),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (picked == null || picked == _language) return;
    setState(() => _language = picked);
    await PlayerSettings.setLanguage(picked);
    localeNotifier.value = picked.isEmpty ? null : Locale(picked);
  }

  IconData _autoDownloadSourceIcon(String? kind) {
    switch (kind) {
      case 'playlist':
        return Icons.playlist_play_rounded;
      case 'collection':
        return Icons.collections_bookmark_rounded;
      case 'series':
        return Icons.auto_stories_rounded;
      case 'podcast':
        return Icons.podcasts_rounded;
      default:
        return Icons.help_outline_rounded;
    }
  }

  bool _autoDownloadSourcesExpanded = false;

  /// Auto-download is switched on per source from that source's own page, so
  /// without this there is nowhere to see what it's on for - a list left
  /// enabled keeps stocking itself with nothing pointing at it.
  Widget _buildAutoDownloadSources(
      LibraryProvider lib, AppLocalizations l, ColorScheme cs, TextTheme tt) {
    final sources = lib.enabledAutoDownloadSources();
    // Entries enabled before names were stored resolve against the server.
    if (sources.any((s) => s['name'] == null)) {
      lib.resolveAutoDownloadSourceNames();
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: sources.isEmpty
                ? null
                : () => setState(() => _autoDownloadSourcesExpanded =
                    !_autoDownloadSourcesExpanded),
            child: Row(
              children: [
                Text(
                    sources.isEmpty
                        ? l.autoDownloadEnabledFor
                        : '${l.autoDownloadEnabledFor} (${sources.length})',
                    style: settingsRowTitleStyle(context)),
                if (sources.isNotEmpty)
                  AnimatedRotation(
                    turns: _autoDownloadSourcesExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 150),
                    child: Icon(Icons.keyboard_arrow_down_rounded,
                        size: 20, color: cs.onSurfaceVariant),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          if (sources.isEmpty)
            Text(l.autoDownloadEnabledForNone,
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant))
          else if (_autoDownloadSourcesExpanded)
            ...sources.map((source) {
              final name = source['name'];
              return Row(children: [
                Icon(_autoDownloadSourceIcon(source['kind']),
                    size: 18, color: cs.onSurfaceVariant),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    name ?? l.autoDownloadSourceUnnamed,
                    style: tt.bodySmall?.copyWith(
                        color: name == null ? cs.onSurfaceVariant : cs.onSurface,
                        fontStyle: name == null ? FontStyle.italic : null),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 18),
                  tooltip: l.turnAutoDownloadOff,
                  visualDensity: VisualDensity.compact,
                  onPressed: () => lib.disableRollingDownload(source['id']!),
                ),
              ]);
            }),
        ],
      ),
    );
  }

  void _showInfo(String title, String content) {
    final l = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.gotIt))],
      ),
    );
  }

  Widget _infoIcon(String title, String content) {
    final cs = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () => _showInfo(title, content),
      child: Padding(
        padding: const EdgeInsets.only(left: 4),
        child: Icon(Icons.info_outline_rounded, size: 16, color: cs.onSurfaceVariant),
      ),
    );
  }

  Future<void> _saveRewind(AutoRewindSettings s) async {
    setState(() => _rewindSettings = s);
    await s.save();
  }

  String _rewindLabel(int seconds, AppLocalizations l) {
    if (seconds == 0) return l.off;
    if (seconds < 60) return l.sleepTimerSheetSecondsShort(seconds);
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return s > 0
        ? l.sleepTimerSheetMinSecShort(m, s)
        : l.sleepTimerSheetMinShort(m);
  }

  Future<void> _saveLocalServerUrl(AuthProvider auth, AppLocalizations l) async {
    final url = _localServerController.text.trim();
    if (url.isEmpty) return;
    _localServerUrl = url;
    await auth.setLocalServerConfig(enabled: _localServerEnabled, url: _localServerUrl);
    if (!mounted) return;
    FocusScope.of(context).unfocus();
    showOverlayToast(context, l.localServerUrlSetSnackbar,
        icon: Icons.check_circle_outline_rounded);
    await auth.checkLocalServer();
    if (mounted) setState(() {});
  }

  // On iPhone the switches are drawn the iOS way, which is green unless told
  // otherwise. This keeps them on the app's own accent color.
  @override
  Widget build(BuildContext context) => _switchTheme(context, Builder(builder: _buildSettings));

  Widget _switchTheme(BuildContext context, Widget child) {
    final primary = Theme.of(context).colorScheme.primary;
    return SwitchTheme(
      data: SwitchTheme.of(context).copyWith(
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) &&
                  !states.contains(WidgetState.disabled)
              ? primary
              : null,
        ),
        // Expressive switches carry a tick or a cross in the thumb.
        thumbIcon: expressiveNotifier.value
            ? WidgetStateProperty.resolveWith(
                (states) => Icon(
                  states.contains(WidgetState.selected)
                      ? Icons.check_rounded
                      : Icons.close_rounded,
                ),
              )
            : null,
      ),
      child: child,
    );
  }

  Widget _buildSettings(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final auth = context.watch<AuthProvider>();
    // A changed address or a switched account can have a companion the last
    // one did not, and this page is often still open when that happens.
    if (_companionCheckedFor != null && _companionCheckedFor != _companionKey(auth)) {
      _companionCheckedFor = _companionKey(auth);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadCompanionAdmin();
      });
    }
    final lib = context.watch<LibraryProvider>();
    final l = AppLocalizations.of(context)!;
    // Libraries may not have loaded yet when initState fetched the admin issue
    // badge; retry once they arrive.
    if (!_issueCountFetched && auth.isAdmin && lib.libraries.isNotEmpty) {
      _issueCountFetched = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadAdminIssueCount();
      });
    }
    final serverVersion = auth.serverVersion?.trim();
    final serverAdmin = _isServerAdmin(auth);
    if (serverAdmin && serverVersion != null && serverVersion.isNotEmpty &&
        !_serverUpdateCheckRunning && _serverUpdateCheckedFor != serverVersion) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadServerUpdate(serverVersion);
      });
    }
    final companionVersion = _companionVersion;
    if (serverAdmin && _companionAdmin && companionVersion != null && _companionUpdateFor != companionVersion) {
      _companionUpdateFor = companionVersion;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadCompanionUpdate(companionVersion);
      });
    }
    final appVersion = _appVersion;
    if (serverAdmin && _webUpdateWanted && appVersion.isNotEmpty && _webUpdateFor != appVersion) {
      _webUpdateFor = appVersion;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadWebUpdate(appVersion);
      });
    }
    final companionUpdate = _shownCompanionUpdate(auth);
    final webUpdate = _shownWebUpdate(auth);
    if (lib.selectedLibraryId != null && lib.selectedLibraryId != _curLibId) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadCurrentLibraryOverrides(lib.selectedLibraryId!);
      });
    }
    if (auth.apiService != _inboxApi) {
      _inboxApi = auth.apiService;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadBookOrbitInbox();
      });
    }

    final isDesktopSettings = isDesktopWorkspace(context);
    // Media controls and permissions are phone matters; the rest is what
    // the desktop sidebar lists.
    final destinations = <_SettingsSectionDestination>[
      _SettingsSectionDestination('General', Icons.settings_outlined, l.sectionGeneral),
      _SettingsSectionDestination('Appearance', Icons.palette_outlined, l.sectionAppearance),
      _SettingsSectionDestination('Customize Stats', Icons.bar_chart_rounded, l.settingsCustomizeStats),
      _SettingsSectionDestination('Playback', Icons.play_circle_outline_rounded, l.sectionPlayback),
      _SettingsSectionDestination('Sleep Timer', Icons.bedtime_outlined, l.sectionSleepTimer),
      if (AppPlatform.isWindows)
        _SettingsSectionDestination('Downloads & Storage', Icons.download_outlined, l.sectionDownloadsAndStorage),
      _SettingsSectionDestination('Library', Icons.auto_stories_outlined, l.sectionLibrary),
      _SettingsSectionDestination('Issues & Support', Icons.support_agent_rounded, l.sectionIssuesAndSupport),
      _SettingsSectionDestination('Advanced', Icons.tune_rounded, l.sectionAdvanced),
    ];
    return Scaffold(
      backgroundColor: DesktopWorkspaceScope.pageColorOf(context),
      body: Stack(
        children: [
          if (!flatNotifier.value)
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _settingsScrollController,
                builder: (context, _) => CoverGlow(
                  scrolled: _settingsScrollController.hasClients ? _settingsScrollController.offset : 0,
                ),
              ),
            ),
          SafeArea(
        // Under the glass tab bar the settings scroll beneath it.
        bottom: !NativeTabBar.overPage,
        child: _SettingsAdaptiveFrame(
        desktopMode: isDesktopSettings,
        selectedSection: isDesktopSettings ? _desktopSection : _expandedSection,
        destinations: destinations,
        scrollController: _settingsScrollController,
        onSectionSelected: _jumpToSection,
        footer: isDesktopSettings ? _desktopSideLinks(context, auth) : const [],
        child: CustomScrollView(
        controller: _settingsScrollController,
        slivers: [
          SliverToBoxAdapter(
            child: AbsorbPageHeader(
              title: isDesktopSettings
                  ? _sectionPage(_desktopSection)?.$1 ?? l.settingsTitle
                  : l.settingsTitle,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(children: [
                  const SizedBox(width: 14),
                  Icon(Icons.search_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _settingsSearchController,
                      onChanged: (v) => setState(() => _settingsQuery = v),
                      decoration: InputDecoration(
                        hintText: l.settingsSearchHint,
                        border: InputBorder.none,
                        isDense: true,
                      ),
                      style: tt.bodyMedium,
                    ),
                  ),
                  if (_settingsQuery.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.close_rounded, size: 18),
                      color: cs.onSurfaceVariant,
                      onPressed: () => setState(() {
                        _settingsSearchController.clear();
                        _settingsQuery = '';
                      }),
                    ),
                  const SizedBox(width: 4),
                ]),
              ),
            ),
          ),
          if (_settingsQuery.trim().isEmpty)
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 8),

                // ── Tips & Tricks ──
                if (!isDesktopSettings)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: GestureDetector(
                    onTap: () => showTipsSheet(context),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(12, 14, 16, 14),
                      decoration: BoxDecoration(
                        color: cs.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 40,
                            child: Icon(Icons.auto_awesome_rounded, color: cs.onSurface, size: 22),
                          ),
                          const SizedBox(width: 14),
                          Expanded(child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l.tipsAndHiddenFeatures, style: tt.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600, color: cs.onSurface)),
                              const SizedBox(height: 2),
                              Text(l.tipsSubtitle, style: tt.bodySmall?.copyWith(
                                color: cs.onSurfaceVariant)),
                            ],
                          )),
                          Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.7)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // ── User Profile ──
                if (!isDesktopSettings)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: GestureDetector(
                    onTap: () => auth.isSignedOut ? openSignInAgain(context) : _showAccountSheet(context),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(12, 16, 16, 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: cs.surfaceContainerHigh,
                        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
                      ),
                      child: Row(children: [
                        Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(
                            color: cs.onSurface.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.person_rounded, size: 22, color: cs.onSurface),
                        ),
                        const SizedBox(width: 14),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(children: [
                            Flexible(child: Text(auth.username ?? l.userFallback, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                              overflow: TextOverflow.ellipsis)),
                            const SizedBox(width: 8),
                            _serverKindTag(cs, tt, auth.isBookOrbit),
                            if (auth.isAdmin) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                decoration: BoxDecoration(
                                  color: auth.isRoot ? Colors.amber.withValues(alpha: 0.12) : cs.onSurface.withValues(alpha: 0.06),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(auth.isRoot ? l.root : l.admin, style: tt.labelSmall?.copyWith(
                                  color: auth.isRoot ? Colors.amber : cs.onSurfaceVariant, fontWeight: FontWeight.w600, fontSize: 9)),
                              ),
                            ],
                          ]),
                          const SizedBox(height: 2),
                          Text(
                            auth.serverUrl?.replaceAll(RegExp(r'^https?://'), '').replaceAll(RegExp(r'/+$'), '') ?? '',
                            maxLines: 1, overflow: TextOverflow.ellipsis,
                            style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant.withValues(alpha: 0.6))),
                          if (auth.isSignedOut) ...[
                            const SizedBox(height: 2),
                            Text(l.signedOutTapToSignIn,
                              style: tt.labelSmall?.copyWith(color: cs.error, fontWeight: FontWeight.w600)),
                          ],
                        ])),
                        Icon(Icons.chevron_right_rounded, size: 20, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                      ]),
                    ),
                  ),
                ),

                // On a computer every section is a page with this area over
                // it, so the two tiles show on the first page only.
                if (auth.isBookOrbit &&
                    (_boNotificationsOn || _boAchievementsOn == true) &&
                    (!isDesktopSettings || _desktopSection == 'General'))
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: Row(children: [
                      if (_boNotificationsOn)
                        Expanded(
                          child: ValueListenableBuilder(
                            valueListenable: BookOrbitNotificationSocket.instance.unread,
                            builder: (context, _, _) {
                              final unread =
                                  BookOrbitNotificationSocket.instance.unreadFor(auth.apiService) ?? _boUnread;
                              return _inboxTile(cs, tt,
                                  icon: Icons.notifications_rounded,
                                  title: l.notifications,
                                  subtitle: unread == null ? '' : l.boNotificationsUnread(unread),
                                  dot: (unread ?? 0) > 0,
                                  onTap: () async {
                                    await ServerNotificationsScreen.open(context);
                                    if (mounted) _loadBookOrbitInbox();
                                  });
                            },
                          ),
                        ),
                      if (_boNotificationsOn && _boAchievementsOn == true) const SizedBox(width: 10),
                      if (_boAchievementsOn == true)
                        Expanded(
                          child: _inboxTile(cs, tt,
                              icon: Icons.emoji_events_rounded,
                              title: l.achievementsTitle,
                              subtitle: _boAchievements == null
                                  ? ''
                                  : l.achievementsEarnedSummary(
                                      _boAchievements!.totalEarned, _boAchievements!.totalAvailable),
                              onTap: () async {
                                await AchievementsScreen.open(context);
                                if (mounted) _loadBookOrbitInbox();
                              }),
                        ),
                    ]),
                  ),

                // ── Admin Controls ──
                // The desktop sidebar carries the admin button instead.
                if (auth.isAdmin && !isDesktopWorkspace(context))
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Material(
                      color: cs.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () async {
                          await Navigator.push(context, MaterialPageRoute(
                            builder: (_) => const AdminScreen(),
                          ));
                          _loadAdminIssueCount();
                        },
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 14, 16, 14),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 40,
                                child: Icon(Icons.admin_panel_settings_rounded, color: cs.onSurfaceVariant, size: 22),
                              ),
                              const SizedBox(width: 14),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l.serverAdmin, style: tt.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600)),
                                  Text(l.serverAdminSubtitle,
                                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                                ],
                              )),
                              if (_adminIssueCount > 0 || _serverUpdate != null) ...[
                                ServerAdminStatusBadges(
                                  issueCount: _adminIssueCount,
                                  updateVersion: _serverUpdate?.latestVersion,
                                  updateTooltip: _serverUpdate == null
                                      ? ''
                                      : l.serverUpdateAvailable(_serverUpdate!.latestVersion),
                                  releaseUrl: _serverUpdate?.releaseUrl,
                                ),
                                const SizedBox(width: 10),
                              ],
                              Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                if (auth.bookOrbitAdmin?.any == true && !isDesktopWorkspace(context))
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Material(
                      color: cs.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => Navigator.push(context, MaterialPageRoute(
                          builder: (_) => const BookOrbitAdminScreen(),
                        )),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 14, 16, 14),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 40,
                                child: Icon(Icons.admin_panel_settings_rounded, color: cs.onSurfaceVariant, size: 22),
                              ),
                              const SizedBox(width: 14),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l.serverAdmin, style: tt.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600)),
                                  Text(l.boAdminSubtitle,
                                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                                ],
                              )),
                              if (_serverUpdate != null) ...[
                                ServerAdminStatusBadges(
                                  issueCount: 0,
                                  updateVersion: _serverUpdate!.latestVersion,
                                  updateTooltip: l.serverUpdateAvailable(_serverUpdate!.latestVersion),
                                  releaseUrl: _serverUpdate!.releaseUrl,
                                ),
                                const SizedBox(width: 10),
                              ],
                              Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                if (_companionAdmin && (!isDesktopSettings || _desktopSection == 'General'))
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Material(
                      color: cs.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => openAddressPage('companion'),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 14, 16, 14),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 40,
                                child: Icon(Icons.hub_rounded, color: cs.onSurfaceVariant, size: 22),
                              ),
                              const SizedBox(width: 14),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l.companionAdmin, style: tt.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600)),
                                  Text(l.companionAdminSubtitle,
                                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                                ],
                              )),
                              if (_companionVersion != null) ...[
                                const SizedBox(width: 8),
                                Text(_companionVersion!,
                                  style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant.withValues(alpha: 0.7))),
                                const SizedBox(width: 6),
                              ],
                              GrowIn(
                                axis: Axis.horizontal,
                                show: companionUpdate != null,
                                child: Padding(
                                  padding: const EdgeInsetsDirectional.only(end: 6),
                                  child: ServerAdminStatusBadges(
                                    issueCount: 0,
                                    updateVersion: companionUpdate?.latestVersion,
                                    updateTooltip: companionUpdate == null
                                        ? ''
                                        : l.companionUpdateAvailable(companionUpdate.latestVersion),
                                    releaseUrl: companionUpdate?.releaseUrl,
                                  ),
                                ),
                              ),
                              Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                GrowIn(
                  show: _companionKeyRefusal != null && (!isDesktopSettings || _desktopSection == 'General'),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Material(
                      color: cs.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(14),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(12, 14, 16, 14),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 40,
                              child: Icon(Icons.hub_rounded, color: cs.onSurfaceVariant, size: 22),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                _companionKeyRefusal == CompanionKeyRefusal.unchecked
                                    ? l.companionSignInKeyUnchecked
                                    : l.companionSignInKeyReadOnly,
                                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.3),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // On desktop the sidebar lists the sections, so the one it
                // picked is laid out here in place of the list of them.
                if (isDesktopSettings)
                  _switchTheme(
                    context,
                    Builder(
                      builder: (sectionContext) => Column(
                        key: _keyFor('body:$_desktopSection'),
                        children: _sectionPage(_desktopSection)?.$2(sectionContext) ?? const [],
                      ),
                    ),
                  )
                else ...[
                // ── General ──
                SettingsSectionTile(
                  key: _keyFor('General'),
                  icon: Icons.settings_outlined,
                  title: l.sectionGeneral,
                  summary: _languageDisplayName(_language, l),
                  onTap: () => _openSection('General'),
                ),
                const SizedBox(height: 16),

                // ── Appearance ──
                SettingsSectionTile(
                  key: _keyFor('Appearance'),
                  icon: Icons.palette_outlined,
                  title: l.sectionAppearance,
                  summary: _einkMode
                      ? l.einkModeLabel
                      : '${_backgroundName(l, _background)}, ${switch (_themeMode) { 'light' => l.themeLight, 'system' => l.themeAuto, _ => l.themeDark }}, ${_appColorName(l)}',
                  onTap: () => _openSection('Appearance'),
                ),
                const SizedBox(height: 16),

                // ── Customize Stats ──
                SettingsSectionTile(
                  key: _keyFor('Customize Stats'),
                  icon: Icons.bar_chart_rounded,
                  title: l.settingsCustomizeStats,
                  onTap: () => _openSection('Customize Stats'),
                ),
                const SizedBox(height: 16),

                // ── Playback ──
                SettingsSectionTile(
                  key: _keyFor('Playback'),
                  icon: Icons.play_circle_outline_rounded,
                  title: l.sectionPlayback,
                  summary: l.playbackSummary(_speedLabel(_defaultSpeed), _backSkip, _forwardSkip),
                  onTap: () => _openSection('Playback'),
                ),
                const SizedBox(height: 16),

                // ── Media Controls ──
                if (!isDesktopSettings)
                SettingsSectionTile(
                  key: _keyFor('Media Controls'),
                  icon: Icons.dvr_rounded,
                  title: l.sectionMediaControls,
                  onTap: () => _openSection('Media Controls'),
                ),
                const SizedBox(height: 16),

                // ── Car ──
                if (!AppPlatform.lacksPhonePlugins)
                SettingsSectionTile(
                  key: _keyFor('Car'),
                  icon: Icons.directions_car_rounded,
                  title: AppPlatform.isIOS ? l.sectionCarIos : l.sectionCar,
                  onTap: () => _openSection('Car'),
                ),
                if (!AppPlatform.lacksPhonePlugins) const SizedBox(height: 16),

                if (AppPlatform.isIOS) ...[
                  // ── Siri ──
                  SettingsSectionTile(
                    key: _keyFor('Siri'),
                    icon: Icons.mic_rounded,
                    title: l.sectionSiri,
                    onTap: () => _openSection('Siri'),
                  ),
                  const SizedBox(height: 16),
                ],

                // ── Sleep Timer ──
                SettingsSectionTile(
                  key: _keyFor('Sleep Timer'),
                  icon: Icons.bedtime_outlined,
                  title: l.sectionSleepTimer,
                  onTap: () => _openSection('Sleep Timer'),
                ),
                const SizedBox(height: 16),

                // ── Downloads & Storage ──
                if (!AppPlatform.lacksDownloads && (!isDesktopSettings || AppPlatform.isWindows))
                SettingsSectionTile(
                  key: _keyFor('Downloads & Storage'),
                  icon: Icons.download_outlined,
                  title: l.sectionDownloadsAndStorage,
                  onTap: () => _openSection('Downloads & Storage'),
                ),
                const SizedBox(height: 16),

                // ── Library ──
                SettingsSectionTile(
                  key: _keyFor('Library'),
                  icon: Icons.auto_stories_outlined,
                  title: l.sectionLibrary,
                  onTap: () => _openSection('Library'),
                ),
                const SizedBox(height: 16),

                // ── Permissions ──
                if (!isDesktopSettings)
                SettingsSectionTile(
                  key: _keyFor('Permissions'),
                  icon: Icons.shield_outlined,
                  title: l.sectionPermissions,
                  onTap: () => _openSection('Permissions'),
                ),
                const SizedBox(height: 16),

                // ── Issues & Support ──
                SettingsSectionTile(
                  key: _keyFor('Issues & Support'),
                  icon: Icons.support_agent_rounded,
                  title: l.sectionIssuesAndSupport,
                  onTap: () => _openSection('Issues & Support'),
                ),
                const SizedBox(height: 16),

                // ── Advanced ──
                SettingsSectionTile(
                  key: _keyFor('Advanced'),
                  icon: Icons.tune_rounded,
                  title: l.sectionAdvanced,
                  onTap: () => _openSection('Advanced'),
                ),
                const SizedBox(height: 16),

                // ── Support the Dev ──
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      Card(
                        color: cs.surfaceContainerHigh,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        clipBehavior: Clip.antiAlias,
                        child: ListTile(
                          leading: Icon(Icons.menu_book_rounded,
                              color: Colors.amber.shade600),
                          title: Text(l.supportTheDev),
                          titleTextStyle: settingsRowTitleStyle(context),
                          subtitle: Text(l.buyMeACoffee,
                              style: tt.bodySmall
                                  ?.copyWith(color: cs.onSurfaceVariant)),
                          trailing: Icon(Icons.favorite_rounded,
                              size: 18, color: Colors.amber.shade600),
                          onTap: () => launchUrl(
                              Uri.parse(
                                  'https://www.buymeacoffee.com/BarnabasApps'),
                              mode: LaunchMode.externalApplication),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // ── Backup and sync ──
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Card(
                    elevation: 0,
                    color: cs.surfaceContainerHigh,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    child: ListTile(
                      leading: Icon(Icons.cloud_sync_rounded, color: cs.onSurfaceVariant),
                      title: Text(l.backupAndSync),
                      titleTextStyle: settingsRowTitleStyle(context),
                      subtitle: Text(_backupSyncStatus(l),
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                      trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      onTap: () async {
                        await Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const BackupSyncScreen()));
                        if (mounted) await _refreshSyncStatus();
                      },
                      // Shortcut for the impatient: push straight from here
                      // rather than opening the screen for one button. Only
                      // offered while sync is on, since there is nowhere to
                      // send it otherwise.
                      onLongPress: _syncOn ? () => _uploadSyncNow(l) : null,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // ── All Bookmarks ──
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Card(
                    elevation: 0,
                    color: cs.surfaceContainerHigh,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    child: ListTile(
                      leading: Icon(Icons.bookmarks_rounded, color: cs.onSurfaceVariant),
                      title: Text(l.allBookmarks),
                      titleTextStyle: settingsRowTitleStyle(context),
                      subtitle: Text(l.allBookmarksSubtitle,
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                      trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const BookmarksScreen())),
                    ),
                  ),
                ),

                if (_companionAnnouncements) ...[
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Card(
                      elevation: 0,
                      color: cs.surfaceContainerHigh,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      child: ListTile(
                        leading: Icon(Icons.campaign_rounded, color: cs.onSurfaceVariant),
                        title: Text(l.announcementsTitle),
                        subtitle: Text(l.announcementsSubtitle,
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                        trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        onTap: () => openAddressPage('announcements'),
                      ),
                    ),
                  ),
                ],

                if (_companionRecommendations) ...[
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Card(
                      elevation: 0,
                      color: cs.surfaceContainerHigh,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      child: ListTile(
                        leading: Icon(Icons.recommend_rounded, color: cs.onSurfaceVariant),
                        title: Text(l.recommendationsTitle),
                        subtitle: Text(l.recommendationsSubtitle,
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                        trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        onTap: () => openAddressPage('recommendations'),
                      ),
                    ),
                  ),
                ],

                if (_companionReading) ...[
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Card(
                      elevation: 0,
                      color: cs.surfaceContainerHigh,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      child: ListTile(
                        leading: Icon(Icons.groups_rounded, color: cs.onSurfaceVariant),
                        title: Text(l.readingNowTitle),
                        subtitle: Text(l.readingNowSubtitle,
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                        trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        onTap: () => openAddressPage('reading-now'),
                      ),
                    ),
                  ),
                ],

                if (_companionRatings) ...[
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Card(
                      elevation: 0,
                      color: cs.surfaceContainerHigh,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      child: ListTile(
                        leading: Icon(Icons.star_rounded, color: cs.onSurfaceVariant),
                        title: Text(l.ratingsTitle),
                        subtitle: Text(l.ratingsSubtitle,
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                        trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        onTap: () => openAddressPage('ratings'),
                      ),
                    ),
                  ),
                ],

                // ── Version Info ──
                Center(child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      // Flavor prefix is an Android distribution concept
                      // (GitHub / Play Store / F-Droid). iOS has no flavor, so
                      // it keeps the plain version. Beta builds add which
                      // beta of the cycle this is; full releases show nothing.
                      _versionLine(l),
                      style: tt.bodySmall?.copyWith(
                          color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      _isGithubBuild || AppPlatform.isWindows ? Icons.code_rounded : Icons.store_rounded,
                      size: 14,
                      color: cs.onSurfaceVariant.withValues(alpha: 0.3),
                    ),
                    if (auth.serverVersion != null)
                      Text(
                        l.appVersionServerSuffix(auth.serverVersion!),
                        style: tt.bodySmall?.copyWith(
                            color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
                      ),
                  ],
                )),

                if (UpdateCheckerService.updatesFromGitHub) ...[
                  const SizedBox(height: 4),
                  Center(child: TextButton.icon(
                    onPressed: _checkForUpdate,
                    icon: const Icon(Icons.system_update_rounded, size: 16),
                    label: Text(l.checkForUpdate),
                  )),
                ],
                GrowIn(
                  show: webUpdate != null,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Center(child: TextButton.icon(
                      onPressed: webUpdate == null ? null : () => _openReleasePage(webUpdate.releaseUrl),
                      icon: const Icon(Icons.system_update_alt_rounded, size: 16),
                      label: Text(webUpdate == null ? '' : l.webUpdateAvailable(webUpdate.latestVersion)),
                    )),
                  ),
                ),
                ],

                const SizedBox(height: 100),
              ],
            ),
          )
          else
            SliverToBoxAdapter(
              child: SettingsSearchResults(
                results: filterSettingEntries(
                    settingsSearchEntries(context, expressive: _materialExpressive, background: _background, eink: _einkMode, ownColor: _colorSource == 'manual', podcasts: lib.hasPodcastLibrary, titleOrder: _titleOrderOffered),
                    _settingsQuery),
                onOpen: _openSearchResult,
              ),
            ),
        if (NativeTabBar.overPage)
            SliverToBoxAdapter(
              child: SizedBox(height: MediaQuery.paddingOf(context).bottom),
            ),
        ],
      ),
      ),
      ),
        ],
      ),
    );
  }

  /// 1.00 reads as 1, 1.50 as 1.5.
  String _speedLabel(double speed) => speed.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');

  void _showKeyboardShortcuts() {
    final l = AppLocalizations.of(context)!;
    final mac = AppPlatform.isMacOS ||
        (AppPlatform.isWeb && defaultTargetPlatform == TargetPlatform.macOS);
    final mod = mac ? 'Cmd' : 'Ctrl';
    final rows = <(String, String)>[
      (l.shortcutPlayPause, l.shortcutKeysPlayPause),
      (l.shortcutSkip, l.shortcutKeysSkip(mod)),
      (l.shortcutChapter, l.shortcutKeysChapter(mod)),
      (l.shortcutTabs, l.shortcutKeysTabs(AppPlatform.isWeb ? 'Alt' : mod)),
      (l.shortcutSearch, l.shortcutKeysSearch(mod)),
      (l.settingsTitle, l.shortcutKeysSettings(mod)),
      (l.shortcutBack, l.shortcutKeysBack),
    ];
    showDialog<void>(
      context: context,
      builder: (ctx) {
        final cs = Theme.of(ctx).colorScheme;
        final tt = Theme.of(ctx).textTheme;
        return AlertDialog(
          title: Text(l.keyboardShortcuts),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (what, keys) in rows)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: Text(what, style: tt.bodyMedium)),
                        const SizedBox(width: 16),
                        Flexible(
                          child: Text(
                            keys,
                            textAlign: TextAlign.end,
                            style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.ok))],
        );
      },
    );
  }

  void _openReleasePage(String url) =>
      unawaited(launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication));

  Future<void> _checkForUpdate() async {
    final l = AppLocalizations.of(context)!;
    final info = await UpdateCheckerService.check(force: true, includePreReleases: _includePreReleases);
    if (!mounted) return;
    if (info == null || !info.hasUpdate) {
      showOverlayToast(context, l.onLatestVersion,
          icon: Icons.check_circle_outline_rounded);
      return;
    }
    await UpdateDialog.show(context, info);
  }

  /// What the phone lists under its sections, for the foot of the desktop
  /// sidebar.
  List<Widget> _desktopSideLinks(BuildContext context, AuthProvider auth) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final version = auth.serverVersion == null
        ? _versionLine(l)
        : '${_versionLine(l)}${l.appVersionServerSuffix(auth.serverVersion!)}';
    final webUpdate = _shownWebUpdate(auth);
    return [
      _SettingsSideRow(
        icon: Icons.cloud_sync_rounded,
        label: l.backupAndSync,
        onTap: () async {
          await Navigator.push(context,
              MaterialPageRoute(builder: (_) => const BackupSyncScreen()));
          if (mounted) await _refreshSyncStatus();
        },
      ),
      _SettingsSideRow(
        icon: Icons.bookmarks_rounded,
        label: l.allBookmarks,
        onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const BookmarksScreen())),
      ),
      if (_companionAnnouncements)
        _SettingsSideRow(
          icon: Icons.campaign_rounded,
          label: l.announcementsTitle,
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const AnnouncementsScreen())),
        ),
      if (_companionRecommendations)
        _SettingsSideRow(
          icon: Icons.recommend_rounded,
          label: l.recommendationsTitle,
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const RecommendationsScreen())),
        ),
      if (_companionReading)
        _SettingsSideRow(
          icon: Icons.groups_rounded,
          label: l.readingNowTitle,
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const ReadingNowScreen())),
        ),
      if (_companionRatings)
        _SettingsSideRow(
          icon: Icons.star_rounded,
          label: l.ratingsTitle,
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const RatingsScreen())),
        ),
      _SettingsSideRow(
        icon: Icons.menu_book_rounded,
        label: l.supportTheDev,
        onTap: () => launchUrl(
            Uri.parse('https://www.buymeacoffee.com/BarnabasApps'),
            mode: LaunchMode.externalApplication),
      ),
      if (UpdateCheckerService.updatesFromGitHub)
        _SettingsSideRow(
          icon: Icons.system_update_rounded,
          label: l.checkForUpdate,
          onTap: _checkForUpdate,
        ),
      GrowIn(
        show: webUpdate != null,
        child: _SettingsSideRow(
          icon: Icons.system_update_alt_rounded,
          label: webUpdate == null ? '' : l.webUpdateAvailable(webUpdate.latestVersion),
          selected: true,
          onTap: () {
            if (webUpdate != null) _openReleasePage(webUpdate.releaseUrl);
          },
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
        child: Text(
          version,
          style: tt.bodySmall?.copyWith(
              color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
        ),
      ),
    ];
  }

  /// A section's page title and what goes on it.
  (String, List<Widget> Function(BuildContext))? _sectionPage(String id) {
    final l = AppLocalizations.of(context)!;
    return switch (id) {
      'General' => (l.sectionGeneral, _generalGroups),
      'Appearance' => (l.sectionAppearance, _appearanceGroups),
      'Customize Stats' => (l.settingsCustomizeStats, _statsGroups),
      'Playback' => (l.sectionPlayback, _playbackGroups),
      'Media Controls' => (l.sectionMediaControls, _mediaControlsGroups),
      'Car' => (AppPlatform.isIOS ? l.sectionCarIos : l.sectionCar, _carGroups),
      'Siri' => (l.sectionSiri, _siriGroups),
      'Sleep Timer' => (l.sectionSleepTimer, _sleepTimerGroups),
      'Downloads & Storage' => (l.sectionDownloadsAndStorage, _downloadsGroups),
      'Library' => (l.sectionLibrary, _libraryGroups),
      'Permissions' => (l.sectionPermissions, _permissionsGroups),
      'Issues & Support' => (l.sectionIssuesAndSupport, _issuesGroups),
      'Advanced' => (l.sectionAdvanced, _advancedGroups),
      _ => null,
    };
  }

  /// Opens a section as its own page. [highlight] is a setting's title to
  /// pulse once the page is in, for a search result.
  void _openSection(String id, {String? highlight}) {
    final page = _sectionPage(id);
    if (page == null) return;
    final (title, groups) = page;
    if (id == 'Siri') _refreshSiriStatus();
    if (isDesktopWorkspace(context)) {
      setState(() => _desktopSection = id);
      WebAddress.instance.tabShown('settings', section: addressSection);
      if (_settingsScrollController.hasClients) {
        _settingsScrollController.jumpTo(0);
      }
      if (highlight == null) return;
      Future.delayed(const Duration(milliseconds: 250), () {
        final ctx = _keyFor('body:$id').currentContext;
        if (ctx != null) highlightSettingInSection(sectionContext: ctx, title: highlight);
      });
      return;
    }
    // Only the desktop layout shows which section is open, so the phone
    // list isn't rebuilt under the page as it slides in.
    _expandedSection = id;
    FrameWatch.opening(id);
    final body = GlobalKey();
    final navigator = Navigator.of(context);
    final route = MaterialPageRoute<void>(
      builder: (_) => !mounted
          ? const SizedBox.shrink()
          : _switchTheme(
              context,
              SettingsPage(
                title: title,
                // The preview is the phone's card, which the desktop layout
                // never shows.
                pinned: switch (id) {
                  'Appearance' when !isDesktopWorkspace(context) =>
                    const AbsorbingCardPreview(),
                  _ => null,
                },
                pinnedHeight: AbsorbingCardPreview.height,
                child: ListenableBuilder(
                  listenable: _rev,
                  builder: (pageContext, _) => RestOnceOpen(key: body, children: groups(pageContext)),
                ),
              ),
            ),
    );
    _sectionRoute = route;
    _sectionNavigator = navigator;
    navigator.push(route).then((_) {
      if (_expandedSection == id) _expandedSection = null;
      if (identical(_sectionRoute, route)) _sectionRoute = null;
    });
    if (highlight == null) return;
    unawaited(() async {
      // The page builds its lower settings a group at a time once it has
      // slid in, and the one to find can be the last of them.
      BuildContext? page;
      for (var i = 0; i < 30 && page == null; i++) {
        await WidgetsBinding.instance.endOfFrame;
        page = body.currentContext;
      }
      if (page == null || !page.mounted) return;
      await RestOnceOpen.allIn(page);
      await WidgetsBinding.instance.endOfFrame;
      final ctx = body.currentContext;
      if (ctx != null && ctx.mounted) highlightSettingInSection(sectionContext: ctx, title: highlight);
    }());
  }

  /// The three color choices as one pick: the playing book's cover toned
  /// down, the cover as it is, or a color chosen here.
  String get _appColor => _colorSource == 'manual' ? 'mine' : (_trueCoverColors ? 'true' : 'soft');

  void _setAppColor(String choice) {
    final source = choice == 'mine' ? 'manual' : 'dynamic';
    setState(() {
      _colorSource = source;
      if (choice != 'mine') _trueCoverColors = choice == 'true';
    });
    PlayerSettings.setColorSource(source);
    applyColorSource(source);
    if (choice == 'mine') return;
    PlayerSettings.setTrueCoverColors(choice == 'true');
    applyTrueCoverColors(choice == 'true');
  }

  /// The background: gray pages with a glow of color ('glow'), every surface
  /// a shade of the color ('tonal'), or plain with no color at all ('flat').
  /// Plain wins when both are stored, as it does in the theme.
  String get _background => _flatBackground ? 'flat' : _tonalBackground ? 'tonal' : 'glow';

  /// The Tonal background in use, which E-ink lies over.
  bool get _tonalShown => !_einkMode && _background == 'tonal';

  void _setAppStyle(String choice) {
    final flat = choice == 'flat';
    final tonal = choice == 'tonal';
    setState(() {
      _flatBackground = flat;
      _tonalBackground = tonal;
    });
    PlayerSettings.setFlatBackground(flat);
    PlayerSettings.setTonalBackground(tonal);
    applyFlatBackground(flat);
    applyTonalBackground(tonal);
    // Tonal strength stands in for Soft and True cover on the Tonal background.
    if (tonal && _appColor == 'soft') _setAppColor('true');
  }

  String _backgroundName(AppLocalizations l, String background) => switch (background) {
        'tonal' => l.appStyleTonal,
        'flat' => l.backgroundPlain,
        _ => l.appStyleGlow,
      };

  /// Whether E-ink is offered here: a phone, or E-ink already on.
  bool get _einkOffered => !AppPlatform.lacksPhonePlugins || _einkMode;

  /// The button style only: rounder shapes that squish, or the standard ones.
  void _setExpressiveShapes(bool on) {
    setState(() => _materialExpressive = on);
    PlayerSettings.setMaterialExpressive(on);
    setExpressiveLook(AppPlatform.isTv || on);
  }

  Future<void> _askEink() async {
    final l = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.einkModeLabel),
        content: Text(l.einkModeIntroBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.einkModeIntroConfirm)),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    _setEink(true);
  }

  /// E-ink lies over the shapes and background, which come back as they were
  /// when it is off.
  void _setEink(bool on) {
    setState(() => _einkMode = on);
    PlayerSettings.setEinkMode(on);
    applyEinkModeTheme(on);
    context.read<LibraryProvider>().applyEinkMode(on);
  }

  String _appColorName(AppLocalizations l) => switch (_appColor) {
        'mine' => l.appColorMine,
        _ when _tonalShown => l.appColorCover,
        'true' => l.appColorTrueCover,
        _ => l.appColorSoftCover,
      };

  List<Widget> _generalGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    return [
      SettingsGroup(
        label: l.settingsGroupApp,
        children: [
          InkWell(
            onTap: _loaded ? () => _pickLanguage() : null,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Row(
                children: [
                  Expanded(child: Text(l.languageLabel, style: settingsRowTitleStyle(context))),
                  Text(
                    _languageDisplayName(_language, l),
                    style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                  ),
                  Icon(Icons.chevron_right_rounded,
                      color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                ],
              ),
            ),
          ),
          if (context.read<AuthProvider>().isBookOrbit) ...[
            InkWell(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const BookOrbitLibraryVisibilityScreen(),
              )),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Row(
                  children: [
                    Expanded(child: Text(l.boLibraryVisibilityTitle, style: settingsRowTitleStyle(context))),
                    Icon(Icons.chevron_right_rounded,
                        color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                  ],
                ),
              ),
            ),
          ],
          if (AppIconService.supported) ...[
            InkWell(
              onTap: () => showAppIconPicker(context),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                child: Row(
                  children: [
                    Expanded(child: Text(l.appIconLabel, style: settingsRowTitleStyle(context))),
                    ValueListenableBuilder<String>(
                      valueListenable: AppIconService.current,
                      builder: (context, id, _) => Row(children: [
                        Text(appIconName(l, id),
                            style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                        const SizedBox(width: 8),
                        AppIconPreview(option: appIconOption(id), size: 28),
                      ]),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                  ],
                ),
              ),
            ),
          ],
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.startScreenLabel, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 4),
                Text(
                  l.startScreenSubtitle,
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<int>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: 0, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.startScreenHome, maxLines: 1))),
                      ButtonSegment(value: 1, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.startScreenLibrary, maxLines: 1))),
                      ButtonSegment(value: 2, label: FittedBox(fit: BoxFit.scaleDown, child: Text(Wording.of(context).startScreenAbsorb, maxLines: 1))),
                      if (_statsTabShown)
                        ButtonSegment(value: 3, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.startScreenStats, maxLines: 1))),
                    ],
                    selected: {_statsTabShown || _startScreen != 3 ? _startScreen : 0},
                    onSelectionChanged: _loaded ? (selected) {
                      final idx = selected.first;
                      setState(() => _startScreen = idx);
                      PlayerSettings.setStartScreen(idx);
                    } : null,
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.animationsLabel, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 4),
                Text(
                  switch (_motionLevel) {
                    MotionLevel.normal => l.animationsDefaultSubtitle,
                    MotionLevel.faster => l.animationsFasterSubtitle,
                    MotionLevel.off => l.animationsOffSubtitle,
                  },
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<MotionLevel>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: MotionLevel.normal, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.animationsDefault, maxLines: 1))),
                      ButtonSegment(value: MotionLevel.faster, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.animationsFaster, maxLines: 1))),
                      ButtonSegment(value: MotionLevel.off, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.animationsOff, maxLines: 1))),
                    ],
                    selected: {_motionLevel},
                    onSelectionChanged: _loaded ? (selected) {
                      final level = selected.first;
                      setState(() => _motionLevel = level);
                      PlayerSettings.setMotionLevel(level);
                      motionLevelNotifier.value = level;
                    } : null,
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (!AppPlatform.lacksPhonePlugins)
            SettingsSwitchTile(
              title: l.hapticFeedback,
              subtitle: _haptics ? l.hapticFeedbackOnSubtitle : l.hapticFeedbackOffSubtitle,
              value: _haptics,
              onChanged: _loaded ? (v) {
                setState(() => _haptics = v);
                PlayerSettings.setHaptics(v);
                if (v) Haptics.light();
              } : null,
            ),
          if (StartAtLogin.supported)
            SettingsSwitchTile(
              title: l.startWithWindowsLabel,
              subtitle: l.startWithWindowsSubtitle,
              value: _startAtLogin,
              onChanged: _startAtLoginBusy ? null : _setStartAtLogin,
            ),
          SettingsSwitchTile(
            title: l.settingsClassicWording,
            subtitle: _classicWording
                  ? l.settingsClassicWordingOnSubtitle
                  : l.settingsClassicWordingOffSubtitle,
            value: _classicWording,
            onChanged: _loaded ? (v) {
              setState(() => _classicWording = v);
              PlayerSettings.setClassicWording(v);
              classicWordingNotifier.value = v;
            } : null,
          ),
          // iPadOS ignores orientation preferences for multitasking
          // apps, so the lock can't work there - hide it on iPad.
          if (AppPlatform.lacksPhonePlugins)
            SettingsTile(
              title: l.keyboardShortcuts,
              trailing: Icon(Icons.chevron_right_rounded,
                  color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
              onTap: _showKeyboardShortcuts,
            ),
          if (!AppPlatform.lacksPhonePlugins &&
              !(AppPlatform.isIOS && MediaQuery.sizeOf(context).shortestSide >= 600)) ...[
            SettingsSwitchTile(
              title: l.settingsLockRotation,
              subtitle: _lockPortrait
                    ? l.settingsLockRotationOnSubtitle
                    : l.settingsLockRotationOffSubtitle,
              value: _lockPortrait,
              onChanged: _loaded ? (v) {
                setState(() => _lockPortrait = v);
                PlayerSettings.setLockPortrait(v);
                applyOrientationLock();
              } : null,
            ),
          ],
        ],
      ),
    ];
  }

  List<Widget> _appearanceGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final groups = <Widget>[
      SettingsGroup(
        label: l.settingsGroupLook,
        children: [
          // A TV always has these shapes, so a switch there would do nothing.
          if (!AppPlatform.isTv)
            GrowIn(
              show: !_einkMode,
              child: SettingsSwitchTile(
                title: l.expressiveShapesLabel,
                subtitle: _materialExpressive ? l.expressiveShapesOnSubtitle : l.expressiveShapesOffSubtitle,
                value: _materialExpressive,
                onChanged: _loaded && !_einkMode ? _setExpressiveShapes : null,
              ),
            ),
          GrowIn(
            show: !_einkMode,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.backgroundLabel, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 12),
                SizedBox(width: double.infinity, child: SegmentedButton<String>(
                  showSelectedIcon: false,
                  segments: [
                    for (final background in const ['glow', 'tonal', 'flat'])
                      ButtonSegment(value: background, label: FittedBox(fit: BoxFit.scaleDown, child: Text(_backgroundName(l, background), maxLines: 1))),
                  ],
                  selected: {_background},
                  onSelectionChanged: _loaded && !_einkMode ? (s) => _setAppStyle(s.first) : null,
                  style: const ButtonStyle(visualDensity: VisualDensity.compact),
                )),
                const SizedBox(height: 6),
                Text(
                  switch (_background) {
                    'tonal' => l.appStyleTonalDescription,
                    'flat' => l.flatBackgroundSubtitle,
                    _ => l.appStyleGlowDescription,
                  },
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
              ]),
            ),
          ),
            GrowIn(
              show: _tonalShown,
              child: SettingsSliderTile(
                title: l.tonalStrengthLabel,
                value: '${(_tonalStrength * 100).round()}%',
                slider: Slider(
                  value: _tonalStrength,
                  onChanged: _loaded ? (v) {
                    setState(() => _tonalStrength = v);
                    applyTonalStrength(v);
                  } : null,
                  onChangeEnd: (v) => PlayerSettings.setTonalStrength(v),
                ),
              ),
            ),
            GrowIn(
              show: !_einkMode && _background == 'glow',
              child: SettingsSliderTile(
                title: l.glowStrengthLabel,
                value: _gradientIntensity <= 0
                    ? l.off
                    : '${(_gradientIntensity.clamp(0.0, 0.45) / 0.45 * 100).round()}%',
                slider: Slider(
                  value: _gradientIntensity.clamp(0.0, 0.45),
                  min: 0.0,
                  max: 0.45,
                  onChanged: _loaded ? (v) {
                    setState(() => _gradientIntensity = v);
                    applyGradientIntensity(v);
                  } : null,
                  onChangeEnd: (v) => PlayerSettings.setGradientIntensity(v),
                ),
              ),
            ),
          if (_liquidGlassSupported)
            SettingsSwitchTile(
              title: l.liquidGlassNavLabel,
              subtitle: l.liquidGlassNavSubtitle,
              value: _liquidGlassNav,
              onChanged: _loaded ? (v) {
                setState(() => _liquidGlassNav = v);
                PlayerSettings.setLiquidGlassNav(v);
              } : null,
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.themeLabel, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: 'dark', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.themeDark, maxLines: 1))),
                      ButtonSegment(value: 'light', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.themeLight, maxLines: 1))),
                      ButtonSegment(value: 'system', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.themeAuto, maxLines: 1))),
                    ],
                    selected: {_themeMode},
                    onSelectionChanged: _loaded && !_einkMode ? (selected) {
                      final mode = selected.first;
                      setState(() => _themeMode = mode);
                      PlayerSettings.setThemeMode(mode);
                      applyThemeMode(mode);
                    } : null,
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Off a phone it is only here to be turned off, then it goes.
          GrowIn(
            show: _einkOffered,
            child: SettingsSwitchTile(
              title: l.einkModeLabel,
              subtitle: l.einkModeSubtitle,
              value: _einkMode,
              onChanged: _loaded ? (v) => v ? _askEink() : _setEink(false) : null,
            ),
          ),
          if ((AppPlatform.isWindows || AppPlatform.isWeb) &&
              WindowBackdrop.supported)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppPlatform.isWeb ? l.popupLook : l.windowBackground,
                    style: settingsRowTitleStyle(context),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppPlatform.isWeb
                        ? l.popupLookSubtitle
                        : l.windowBackgroundSubtitle,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<WindowBackdropStyle>(
                      showSelectedIcon: false,
                      segments: [
                        ButtonSegment(value: WindowBackdropStyle.solid, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.windowBackgroundSolid, maxLines: 1))),
                        if (!AppPlatform.isWeb)
                          ButtonSegment(value: WindowBackdropStyle.mica, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.windowBackgroundMica, maxLines: 1))),
                        ButtonSegment(value: WindowBackdropStyle.frosted, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.windowBackgroundFrosted, maxLines: 1))),
                      ],
                      selected: {
                        AppPlatform.isWeb &&
                                WindowBackdrop.chosen != WindowBackdropStyle.frosted
                            ? WindowBackdropStyle.solid
                            : WindowBackdrop.chosen,
                      },
                      onSelectionChanged: (selected) {
                        WindowBackdrop.choose(selected.first);
                        setState(() {});
                      },
                      style: const ButtonStyle(
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupColor,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.appColorLabel, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    // On the Tonal background Tonal strength says how much of
                    // the cover's color is kept, so there is just the cover.
                    segments: [
                      if (_tonalShown)
                        ButtonSegment(value: 'true', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.appColorCover, maxLines: 1)))
                      else ...[
                        ButtonSegment(value: 'soft', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.appColorSoftCover, maxLines: 1))),
                        ButtonSegment(value: 'true', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.appColorTrueCover, maxLines: 1))),
                      ],
                      ButtonSegment(value: 'mine', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.appColorMine, maxLines: 1))),
                    ],
                    selected: {_tonalShown && _appColor == 'soft' ? 'true' : _appColor},
                    onSelectionChanged: _loaded ? (selected) => _setAppColor(selected.first) : null,
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  switch (_appColor) {
                    'mine' => l.appColorMineDescription,
                    _ when _tonalShown => l.appColorCoverDescription,
                    'true' => l.appColorTrueCoverDescription,
                    _ => l.appColorSoftCoverDescription,
                  },
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                if (_colorSource == 'manual') ...[
                  const SizedBox(height: 14),
                  _buildColorSwatches(cs),
                ],
              ],
            ),
          ),
          if (_colorSource == 'manual')
            SettingsSwitchTile(
              title: l.useColorEverywhereLabel,
              subtitle: l.useColorEverywhereSubtitle,
              value: _useColorEverywhere,
              onChanged: _loaded ? (v) {
                setState(() => _useColorEverywhere = v);
                PlayerSettings.setUseColorEverywhere(v);
                applyUseColorEverywhere(v);
              } : null,
            ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupPlayerCard,
        children: [
          // The workspace player has its own backdrop and no card behind it,
          // and on the Tonal background the card is always Tonal, but on a TV.
          if (!isDesktopWorkspace(context)) GrowIn(show: !_einkMode && (_background != 'tonal' || AppPlatform.isTv), child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.bookCardsBackground, style: settingsRowTitleStyle(context)),
              const SizedBox(height: 4),
              Text(l.bookCardsBackgroundSubtitle, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              const SizedBox(height: 12),
              CardBackgroundPicker(
                value: _cardBackground,
                onChanged: _loaded
                    ? (v) {
                        setState(() => _cardBackground = v);
                        PlayerSettings.setCardBackground(v);
                      }
                    : null,
              ),
            ]),
          )),
          if (!isDesktopWorkspace(context) && !AppPlatform.isTv)
            GrowIn(
              show: !_einkMode,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.cardMotionTitle, style: settingsRowTitleStyle(context)),
                  const SizedBox(height: 4),
                  Text(l.cardMotionSubtitle, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  const SizedBox(height: 12),
                  CardMotionPicker(
                    value: _cardMotion,
                    onChanged: _loaded
                        ? (v) {
                            setState(() => _cardMotion = v);
                            PlayerSettings.setCardMotion(v);
                          }
                        : null,
                  ),
                ]),
              ),
            ),
          GrowIn(show: !_einkMode, child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.cardButtonFill, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 4),
                Text(
                  l.cardButtonFillSubtitle,
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: 'clear', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.cardButtonFillClear, maxLines: 1))),
                      ButtonSegment(value: 'subtle', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.cardButtonFillSubtle, maxLines: 1))),
                      ButtonSegment(value: 'solid', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.cardButtonFillSolid, maxLines: 1))),
                    ],
                    selected: {_cardButtonFill},
                    onSelectionChanged: _loaded ? (selected) {
                      final v = selected.first;
                      setState(() => _cardButtonFill = v);
                      PlayerSettings.setCardButtonFill(v);
                    } : null,
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              ],
            ),
          )),
          if (!isDesktopWorkspace(context)) Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.cardSwipeStyle, style: settingsRowTitleStyle(context)),
              const SizedBox(height: 8),
              SizedBox(width: double.infinity, child: SegmentedButton<String>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: 'classic', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.cardSwipeStyleClassic, maxLines: 1))),
                  ButtonSegment(value: 'carousel', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.cardSwipeStyleCarousel, maxLines: 1))),
                  ButtonSegment(value: 'stack', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.cardSwipeStyleStack, maxLines: 1))),
                ],
                selected: {_cardSwipeStyle},
                onSelectionChanged: _loaded ? (s) {
                  if (s.isEmpty) return;
                  setState(() => _cardSwipeStyle = s.first);
                  PlayerSettings.setCardSwipeStyle(s.first);
                } : null,
                style: const ButtonStyle(visualDensity: VisualDensity.compact),
              )),
            ]),
          ),
          // A TV has its own row of buttons.
          if (!AppPlatform.isTv)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.cardButtonShape, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 4),
                Text(
                  l.cardButtonShapeSubtitle,
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: 'pills', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.cardButtonShapePills, maxLines: 1))),
                      ButtonSegment(value: 'round', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.cardButtonShapeRound, maxLines: 1))),
                      ButtonSegment(value: 'bar', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.cardButtonShapeBar, maxLines: 1))),
                    ],
                    selected: {
                      _cardButtonShape.isEmpty
                          ? (isDesktopWorkspace(context) ? 'round' : 'pills')
                          : _cardButtonShape,
                    },
                    onSelectionChanged: _loaded ? (selected) {
                      final v = selected.first;
                      setState(() => _cardButtonShape = v);
                      PlayerSettings.setCardButtonShape(v);
                    } : null,
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (!AppPlatform.isTv)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Center(child: TextButton.icon(
              onPressed: _loaded ? () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(l.resetButtonGridQuestion),
                    content: Text(l.resetButtonGridContent),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
                      TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.reset)),
                    ],
                  ),
                );
                if (confirmed != true || !mounted) return;
                await PlayerSettings.setCardButtonOrder(PlayerSettings.defaultButtonOrder);
                await PlayerSettings.setCardButtonVisibleCount(PlayerSettings.defaultButtonVisibleCount);
                await PlayerSettings.setCardIconsOnly(false);
                await PlayerSettings.setCardMoreInline(false);
                await PlayerSettings.setCardButtonShape('');
                if (mounted) setState(() => _cardButtonShape = '');
                if (mounted) showOverlayToast(context, l.buttonGridReset, icon: Icons.restart_alt_rounded);
              } : null,
              icon: Icon(Icons.restart_alt_rounded, size: 16, color: cs.onSurfaceVariant),
              label: Text(l.resetButtonGrid, style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant)),
            )),
          ),
          SettingsSwitchTile(
            title: l.bookBarChapterMarks,
            subtitle: l.bookBarChapterMarksSubtitle,
            value: _bookBarChapterMarks,
            onChanged: _loaded ? (v) {
              setState(() => _bookBarChapterMarks = v);
              PlayerSettings.setBookBarChapterMarks(v);
            } : null,
          ),
          // The Expressive look draws these shapes, and the desktop player
          // has plain ones.
          if (_materialExpressive || isDesktopWorkspace(context))
            SettingsSwitchTile(
              title: l.cardControlShapes,
              subtitle: l.cardControlShapesSubtitle,
              value: _cardControlShapes,
              onChanged: _loaded ? (v) {
                setState(() => _cardControlShapes = v);
                PlayerSettings.setCardControlShapes(v);
              } : null,
            ),
          SettingsSwitchTile(
            title: l.cardTitleUnderCover,
            subtitle: l.cardTitleUnderCoverSubtitle,
            value: _cardTitleUnderCover,
            onChanged: _loaded ? (v) {
              setState(() => _cardTitleUnderCover = v);
              PlayerSettings.setCardTitleUnderCover(v);
            } : null,
          ),
          SettingsSwitchTile(
            title: l.chapterButtonsOnBar,
            subtitle: l.chapterButtonsOnBarSubtitle,
            value: _chapterButtonsOnBar,
            onChanged: _loaded ? (v) {
              setState(() => _chapterButtonsOnBar = v);
              PlayerSettings.setChapterButtonsOnBar(v);
            } : null,
          ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupCoversAndText,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.coverSize, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 4),
                Text(
                  l.coverSizeSubtitle,
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: 'small', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.coverSizeSmall, maxLines: 1))),
                      ButtonSegment(value: 'medium', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.coverSizeMedium, maxLines: 1))),
                      ButtonSegment(value: 'large', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.coverSizeLarge, maxLines: 1))),
                    ],
                    selected: {_coverSize},
                    onSelectionChanged: _loaded ? (selected) {
                      final v = selected.first;
                      setState(() => _coverSize = v);
                      PlayerSettings.setCoverSize(v);
                    } : null,
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SettingsSwitchTile(
            title: l.rectangleBookCovers,
            subtitle: _rectangleCovers ? l.rectangleBookCoversOnSubtitle : l.rectangleBookCoversOffSubtitle,
            value: _rectangleCovers,
            onChanged: _loaded ? (v) {
              setState(() => _rectangleCovers = v);
              PlayerSettings.setRectangleCovers(v);
            } : null,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.progressTextSize, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<double>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(value: 1.0, label: Text('A', style: TextStyle(fontSize: 13))),
                      ButtonSegment(value: 1.5, label: Text('A', style: TextStyle(fontSize: 17))),
                      ButtonSegment(value: 2.0, label: Text('A', style: TextStyle(fontSize: 21))),
                    ],
                    selected: {_progressTextScale},
                    onSelectionChanged: _loaded ? (selected) {
                      final v = selected.first;
                      setState(() => _progressTextScale = v);
                      PlayerSettings.setProgressTextScale(v);
                    } : null,
                    style: const ButtonStyle(
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SettingsSwitchTile(
            title: l.showSubtitles,
            subtitle: _showSubtitles ? l.showSubtitlesOnSubtitle : l.showSubtitlesOffSubtitle,
            value: _showSubtitles,
            onChanged: _loaded ? (v) {
              setState(() => _showSubtitles = v);
              PlayerSettings.setShowSubtitles(v);
            } : null,
          ),
        ],
      ),
    ];
    if (!_einkMode) return groups;
    // E-ink picks the colors itself, so they have nothing to change while
    // it is on.
    return [
      for (var i = 0; i < groups.length; i++)
        i == 1 ? IgnorePointer(child: Opacity(opacity: 0.4, child: groups[i])) : groups[i],
    ];
  }

  List<Widget> _statsGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    return [
      SettingsGroup(
        children: [
          SettingsSwitchTile(
            title: l.settingsStatsTab,
            subtitle: l.settingsStatsTabDesc,
            value: _statsTabShown,
            onChanged: _loaded ? (v) async {
              setState(() => _statsTabShown = v);
              await PlayerSettings.setStatsTabShown(v);
              // A hidden tab cannot be the start screen.
              if (!v && _startScreen == 3) {
                setState(() => _startScreen = 0);
                await PlayerSettings.setStartScreen(0);
              }
            } : null,
          ),
          if (!_statsTabShown)
            SettingsTile(
              icon: Icons.bar_chart_rounded,
              title: l.settingsOpenStats,
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StatsScreen(pushed: true)),
              ),
            ),
          if (_podcastListening != null)
            SettingsSwitchTile(
              title: l.settingsPodcastListening,
              subtitle: l.settingsPodcastListeningDesc,
              value: _podcastListening!,
              onChanged: _setPodcastListening,
            ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupGoals,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.statsGoalTitle, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    multiSelectionEnabled: true,
                    emptySelectionAllowed: true,
                    segments: [
                      for (final p in PlayerSettings.statsGoalPeriods)
                        ButtonSegment(
                            value: p,
                            label: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(_statsGoalLabel(l, p), maxLines: 1))),
                    ],
                    selected: {
                      for (final e in _statsGoalMinutes.entries)
                        if (e.value > 0) e.key
                    },
                    onSelectionChanged: _loaded ? (selected) {
                      for (final p in PlayerSettings.statsGoalPeriods) {
                        final on = selected.contains(p);
                        if (on == (_statsGoalMinutes[p]! > 0)) continue;
                        _toggleStatsGoal(p, on);
                      }
                    } : null,
                    style: const ButtonStyle(visualDensity: VisualDensity.compact),
                  ),
                ),
                if (_statsGoalMinutes.values.every((m) => m == 0))
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(l.statsGoalOff,
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  ),
                for (final p in PlayerSettings.statsGoalPeriods)
                  if (_statsGoalMinutes[p]! > 0)
                    _statsGoalRow(cs, tt, l, p),
              ],
            ),
          ),
          // On BookOrbit the book goal is the account's yearly goal on the server.
          if (context.read<AuthProvider>().isBookOrbit)
            const BookOrbitYearGoalRow()
          else
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.statsBookChallengeTitle, style: settingsRowTitleStyle(context)),
                  _statsStepperRow(cs, tt, l.statsBookChallengeDesc,
                      _statsBookGoal == 0 ? l.statsGoalOff : l.statsBooksShort(_statsBookGoal),
                      onTapValue: _editStatsBookTarget,
                      onMinus: _statsBookGoal > 0
                          ? () {
                              setState(() => _statsBookGoal--);
                              PlayerSettings.setStatsBookGoal(_statsBookGoal);
                            }
                          : null,
                      onPlus: _statsBookGoal < 500
                          ? () {
                              setState(() => _statsBookGoal++);
                              PlayerSettings.setStatsBookGoal(_statsBookGoal);
                            }
                          : null),
                ],
              ),
            ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupCharts,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.statsChartTitle, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: 'bar', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.statsChartBar, maxLines: 1))),
                      ButtonSegment(value: 'line', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.statsChartLine, maxLines: 1))),
                    ],
                    selected: {_statsChartStyle},
                    onSelectionChanged: _loaded ? (selected) {
                      setState(() => _statsChartStyle = selected.first);
                      PlayerSettings.setStatsChartStyle(_statsChartStyle);
                    } : null,
                    style: const ButtonStyle(visualDensity: VisualDensity.compact),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<int>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: 7, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.statsChartDays7, maxLines: 1))),
                      ButtonSegment(value: 30, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.statsChartDays30, maxLines: 1))),
                    ],
                    selected: {_statsChartRange},
                    onSelectionChanged: _loaded ? (selected) {
                      setState(() => _statsChartRange = selected.first);
                      PlayerSettings.setStatsChartRange(_statsChartRange);
                    } : null,
                    style: const ButtonStyle(visualDensity: VisualDensity.compact),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(children: [
              Expanded(
                  child: Text(l.statsWeekStartsOn,
                      style: tt.bodyMedium
                          ?.copyWith(color: cs.onSurfaceVariant))),
              DropdownButton<int>(
                value: _statsWeekStart,
                underline: const SizedBox.shrink(),
                items: [
                  DropdownMenuItem(value: 0, child: Text(l.absorbingSharedSunday)),
                  DropdownMenuItem(value: 1, child: Text(l.absorbingSharedMonday)),
                  DropdownMenuItem(value: 6, child: Text(l.absorbingSharedSaturday)),
                ],
                onChanged: _loaded
                    ? (v) {
                        if (v == null) return;
                        setState(() => _statsWeekStart = v);
                        PlayerSettings.setStatsWeekStart(v);
                      }
                    : null,
              ),
            ]),
          ),
        ],
      ),
      SettingsGroup(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.statsSectionsTitle, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 4),
                Text(
                  l.dragToReorderTapEye,
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 8),
                _statsSectionsList(cs, tt, l),
              ],
            ),
          ),
        ],
      ),
    ];
  }

  /// The player's settings that are about how it behaves, at the top of
  /// Playback.
  List<Widget> _playerGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final lib = context.watch<LibraryProvider>();
    // The desktop layout shows one card with its own backdrop and no full
    // screen player, so the settings for those have nothing to change there.
    final desktop = isDesktopWorkspace(context);
    return [
      SettingsGroup(
        label: l.settingsGroupPlayer,
        children: [
          if (!desktop) SettingsSwitchTile(
            title: l.fullScreenPlayer,
            subtitle: _fullScreenPlayer ? l.fullScreenPlayerOnSubtitle : l.fullScreenPlayerOffSubtitle,
            value: _fullScreenPlayer,
            onChanged: _loaded ? (v) {
              setState(() => _fullScreenPlayer = v);
              PlayerSettings.setFullScreenPlayer(v);
            } : null,
          ),
          SettingsSwitchTile(
            title: l.coverPlayPause,
            subtitle: _coverPlayButton ? l.coverPlayPauseOnSubtitle : l.coverPlayPauseOffSubtitle,
            value: _coverPlayButton,
            onChanged: _loaded ? (v) {
              setState(() => _coverPlayButton = v);
              PlayerSettings.setCoverPlayButton(v);
            } : null,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.cardScrubbers,
                  style: settingsRowTitleStyle(context),
                ),
                const SizedBox(height: 4),
                Text(
                  switch (_cardScrubberMode) {
                    CardScrubberMode.both =>
                      l.cardScrubbersBothSubtitle,
                    CardScrubberMode.chapter =>
                      l.cardScrubbersChapterSubtitle,
                    CardScrubberMode.locked =>
                      l.cardScrubbersLockedSubtitle,
                  },
                  style: tt.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 10),
                CardScrubberModeSelector(
                  mode: _cardScrubberMode,
                  enabled: _loaded,
                  onChanged: (mode) {
                    setState(() => _cardScrubberMode = mode);
                    PlayerSettings.setCardScrubberMode(mode);
                  },
                ),
              ],
            ),
          ),
          SettingsSwitchTile(
            title: l.speedAdjustedTime,
            subtitle: _speedAdjustedTime ? l.speedAdjustedTimeOnSubtitle : l.speedAdjustedTimeOffSubtitle,
            value: _speedAdjustedTime,
            onChanged: _loaded ? (v) {
              setState(() => _speedAdjustedTime = v);
              PlayerSettings.setSpeedAdjustedTime(v);
            } : null,
          ),
          if (!AppPlatform.lacksPhonePlugins) SettingsSwitchTile(
            title: l.keepScreenOnPlayer,
            subtitle: l.keepScreenOnPlayerSubtitle,
            value: _keepScreenOnPlayer,
            onChanged: _loaded ? (v) {
              setState(() => _keepScreenOnPlayer = v);
              PlayerSettings.setKeepScreenOnInPlayer(v);
            } : null,
          ),
          // Media Controls is hidden on desktop, and the bottom bar reads this.
          if (desktop) _chapterProgressTile(context),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupQueue,
        children: [
          ValueListenableBuilder<bool>(
            valueListenable: classicWordingNotifier,
            builder: (context, _, __) {
              final w = Wording.of(context);
              // The dedicated Podcasts tab implies merged libraries;
              // show it locked on rather than a toggle that snaps back.
              final effectiveMerge =
                  _mergeAbsorbingLibraries || _podcastTabEnabled;
              return SettingsSwitchTile(
                title: w.mergeLibraries,
                onInfo: () => _showInfo(w.mergeLibrariesInfoTitle, w.mergeLibrariesInfoContent),
                subtitle: _podcastTabEnabled
                    ? l.settingsMergeImpliedByPodcastTab
                    : effectiveMerge
                        ? w.mergeLibrariesOnSubtitle
                        : w.mergeLibrariesOffSubtitle,
                value: effectiveMerge,
                onChanged: (_loaded && !_podcastTabEnabled) ? (v) async {
                  setState(() => _mergeAbsorbingLibraries = v);
                  await PlayerSettings.setMergeAbsorbingLibraries(v);
                  unawaited(lib.syncQueueAutoDownloads());
                } : null,
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text(l.queueMode, style: settingsRowTitleStyle(context)),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: () => showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: Text(l.queueModeInfoTitle),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.queueModeInfoOff, style: const TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(l.queueModeInfoOffDesc),
                          const SizedBox(height: 12),
                          Text(l.queueModeInfoManual, style: const TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(Wording.of(ctx).queueModeInfoManualDesc),
                          const SizedBox(height: 12),
                          Text(l.queueModeInfoSeries, style: const TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(l.queueModeInfoSeriesDesc),
                          const SizedBox(height: 12),
                          Text(l.queueModeInfoPlaylist, style: const TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(l.queueModeInfoPlaylistDesc),
                        ],
                      ),
                      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.gotIt))],
                    ),
                  ),
                  child: Icon(Icons.info_outline_rounded, size: 16, color: cs.onSurfaceVariant),
                ),
              ]),
              const SizedBox(height: 8),
              // When libraries are merged, show a single unified control
              if (_mergeAbsorbingLibraries || _podcastTabEnabled) ...[
                Text(l.queueModeMergedSubtitle,
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                const SizedBox(height: 8),
                SizedBox(width: double.infinity, child: SegmentedButton<String>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: 'off', icon: const Icon(Icons.stop_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModeOff))),
                    ButtonSegment(value: 'manual', icon: const Icon(Icons.queue_music_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModeManual))),
                    ButtonSegment(value: 'auto_next', icon: const Icon(Icons.skip_next_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModeAuto))),
                    if (!context.read<AuthProvider>().isBookOrbit || _mergedQueueMode == 'playlist')
                      ButtonSegment(value: 'playlist', icon: const Icon(Icons.playlist_play_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModePlaylist))),
                  ],
                  selected: {_mergedQueueMode},
                  onSelectionChanged: _loaded
                      ? (s) { if (s.isNotEmpty) _setMergedQueueMode(s.first); }
                      : null,
                  style: const ButtonStyle(visualDensity: VisualDensity.compact),
                )),
              ] else ...[
                // Separate controls per type
                Text(l.queueModeBooks, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                SizedBox(width: double.infinity, child: SegmentedButton<String>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: 'off', icon: const Icon(Icons.stop_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModeOff))),
                    ButtonSegment(value: 'manual', icon: const Icon(Icons.queue_music_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModeManual))),
                    ButtonSegment(value: 'auto_next', icon: const Icon(Icons.skip_next_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModeSeriesLabel))),
                    if (!context.read<AuthProvider>().isBookOrbit || _bookQueueMode == 'playlist')
                      ButtonSegment(value: 'playlist', icon: const Icon(Icons.playlist_play_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModePlaylist))),
                  ],
                  selected: {_bookQueueMode},
                  onSelectionChanged: _loaded
                      ? (s) { if (s.isNotEmpty) _setBookQueueMode(s.first); }
                      : null,
                  style: const ButtonStyle(visualDensity: VisualDensity.compact),
                )),
                if (lib.libraries.any((lib) => lib['mediaType'] == 'podcast')) ...[
                  const SizedBox(height: 8),
                  Text(l.queueModePodcasts, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  SizedBox(width: double.infinity, child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: 'off', icon: const Icon(Icons.stop_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModeOff))),
                      ButtonSegment(value: 'manual', icon: const Icon(Icons.queue_music_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModeManual))),
                      ButtonSegment(value: 'auto_next', icon: const Icon(Icons.skip_next_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModeShowLabel))),
                      if (!context.read<AuthProvider>().isBookOrbit || _podcastQueueMode == 'playlist')
                        ButtonSegment(value: 'playlist', icon: const Icon(Icons.playlist_play_rounded, size: 18), label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.queueModePlaylist))),
                    ],
                    selected: {_podcastQueueMode},
                    onSelectionChanged: _loaded
                        ? (s) { if (s.isNotEmpty) _setPodcastQueueMode(s.first); }
                        : null,
                    style: const ButtonStyle(visualDensity: VisualDensity.compact),
                  )),
                ],
              ],
            ]),
          ),
          if (_bookQueueMode != 'off' || _podcastQueueMode != 'off')
            SettingsSwitchTile(
              title: l.autoDownloadQueue,
              subtitle: _queueAutoDownload
                  ? l.autoDownloadQueueOnSubtitle(_rollingDownloadCount)
                  : l.autoDownloadQueueOffSubtitle,
              value: _queueAutoDownload,
              onChanged: _loaded ? (v) async {
                setState(() => _queueAutoDownload = v);
                await PlayerSettings.setQueueAutoDownload(v);
                unawaited(lib.syncQueueAutoDownloads());
              } : null,
            ),
        ],
      ),
    ];
  }

  Widget _chapterProgressTile(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    // On a computer this switch is about the player along the bottom.
    final bottomPlayer = isDesktopWorkspace(context);
    return SettingsSwitchTile(
      title: bottomPlayer
          ? l.chapterProgressInNowPlayingBar
          : AppPlatform.isIOS
              ? l.chapterProgressInNotificationIos
              : l.chapterProgressInNotification,
      subtitle: bottomPlayer
          ? (_notifChapterProgress
              ? l.chapterProgressInNowPlayingBarOnSubtitle
              : l.chapterProgressInNowPlayingBarOffSubtitle)
          : _notifChapterProgress
            ? (AppPlatform.isIOS
                ? l.chapterProgressOnSubtitleIos
                : l.chapterProgressOnSubtitle)
            : l.chapterProgressOffSubtitle,
      value: _notifChapterProgress,
      onChanged: _loaded ? (v) {
        setState(() => _notifChapterProgress = v);
        PlayerSettings.setNotificationChapterProgress(v);
      } : null,
    );
  }

  List<Widget> _mediaControlsGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    return [
      SettingsGroup(
        label: l.settingsGroupLockScreen,
        children: [
          _chapterProgressTile(context),
          SettingsTile(
            title: l.nowPlayingText,
            subtitle: l.nowPlayingTextSubtitle,
            trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
            onTap: () => NowPlayingTextSheet.show(context),
          ),
          // Cross-platform: drops the seek action so the scrubber in the
          // notification / lockscreen / car can't be dragged.
          SettingsSwitchTile(
            title: l.lockSeekBar,
            subtitle: _lockSeekBar ? l.lockSeekBarOnSubtitle : l.lockSeekBarOffSubtitle,
            value: _lockSeekBar,
            onChanged: _loaded ? (v) {
              setState(() => _lockSeekBar = v);
              PlayerSettings.setLockSeekBar(v);
            } : null,
          ),
        ],
      ),
      SettingsGroup(
        children: [
          // Android only: chooses which pair fills the phone media
          // player's two extra slots. iOS uses CarPlay's own buttons.
          if (AppPlatform.isAndroid) ...[
            SettingsSwitchTile(
              title: l.settingsDuckInterruptions,
              subtitle: _duckBriefInterruptions
                    ? l.settingsDuckInterruptionsOnSubtitle
                    : l.settingsDuckInterruptionsOffSubtitle,
              value: _duckBriefInterruptions,
              onChanged: _loaded ? (v) {
                setState(() => _duckBriefInterruptions = v);
                PlayerSettings.setDuckBriefInterruptions(v);
              } : null,
            ),
            SettingsSwitchTile(
              title: 'Play with other audio',
              subtitle: _keepPlayingWithOtherApps
                    ? 'Keeps playing when another app starts its own audio'
                    : 'Pauses when another app starts its own audio',
              value: _keepPlayingWithOtherApps,
              onChanged: _loaded ? (v) {
                setState(() => _keepPlayingWithOtherApps = v);
                PlayerSettings.setKeepPlayingWithOtherApps(v);
              } : null,
            ),
            SettingsSwitchTile(
              title: l.speedBookmarkInControls,
              subtitle: _notifSpeedBookmark
                    ? l.speedBookmarkOnSubtitle
                    : l.speedBookmarkOffSubtitle,
              value: _notifSpeedBookmark,
              onChanged: _loaded ? (v) {
                setState(() => _notifSpeedBookmark = v);
                PlayerSettings.setMediaControlsSpeedBookmark(v);
              } : null,
            ),
          ],
        ],
      ),
      if (AppPlatform.isAndroid && !AppPlatform.isTv)
        SettingsGroup(
          children: [
            SettingsTile(
              icon: Icons.widgets_outlined,
              title: l.homeScreenWidgets,
              subtitle: l.homeScreenWidgetsSubtitle,
              trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (_) => const HomeWidgetsScreen()),
              ),
            ),
          ],
        ),
      // BookOrbit always casts through the phone, so there is nothing to pick.
      if (AppPlatform.isAndroid &&
          !AppPlatform.isTv &&
          ChromecastService.castSupported &&
          !context.read<AuthProvider>().isBookOrbit)
        SettingsGroup(
          label: l.settingsGroupCasting,
          children: [
            SettingsSwitchTile(
              title: l.castThroughPhoneLabel,
              subtitle: l.castThroughPhoneSubtitle,
              value: _castThroughPhone,
              onChanged: _loaded ? (v) {
                setState(() => _castThroughPhone = v);
                PlayerSettings.setCastThroughPhone(v);
              } : null,
            ),
          ],
        ),
    ];
  }

  List<Widget> _carGroups(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    return [
      SettingsGroup(
        children: [
          SettingsSwitchTile(
            title: AppPlatform.isIOS
                ? l.carConnectAutoplayIos
                : l.carConnectAutoplay,
            subtitle: _autoplayOnCarConnect
                  ? l.carConnectAutoplayOnSubtitle
                  : l.carConnectAutoplayOffSubtitle,
            value: _autoplayOnCarConnect,
            onChanged: _loaded ? (v) {
              setState(() => _autoplayOnCarConnect = v);
              PlayerSettings.setAutoplayOnCarConnect(v);
            } : null,
          ),
          SettingsSwitchTile(
            title: l.keepScreenOnCarMode,
            subtitle: l.keepScreenOnCarModeSubtitle,
            value: _keepScreenOnCarMode,
            onChanged: _loaded ? (v) {
              setState(() => _keepScreenOnCarMode = v);
              PlayerSettings.setKeepScreenOnInCarMode(v);
            } : null,
          ),
          SettingsSwitchTile(
            title: l.carGroupContinue,
            subtitle: l.carGroupContinueSubtitle,
            value: _carGroupContinue,
            onChanged: _loaded ? (v) {
              setState(() => _carGroupContinue = v);
              PlayerSettings.setCarGroupContinue(v)
                  .then((_) => AndroidAutoService.browseOrderChanged());
            } : null,
          ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupSorting,
        children: [
          _carSortPicker(
            tt,
            l.carBookOrder,
            _carBookSort,
            [('title', l.title), ('author', l.author), ('added', l.dateAdded)],
            (v) {
              setState(() => _carBookSort = v);
              PlayerSettings.setCarBookSort(v)
                  .then((_) => AndroidAutoService.browseOrderChanged());
            },
          ),
          SettingsSwitchTile(
            title: l.carBookOrderReverse,
            subtitle: l.carBookOrderReverseSubtitle,
            value: _carBookSortReverse,
            onChanged: _loaded ? (v) {
              setState(() => _carBookSortReverse = v);
              PlayerSettings.setCarBookSortReverse(v)
                  .then((_) => AndroidAutoService.browseOrderChanged());
            } : null,
          ),
          _carSortPicker(
            tt,
            l.carPodcastOrder,
            _carPodcastSort,
            [('title', l.title), ('added', l.dateAdded)],
            (v) {
              setState(() => _carPodcastSort = v);
              PlayerSettings.setCarPodcastSort(v)
                  .then((_) => AndroidAutoService.browseOrderChanged());
            },
          ),
          SettingsSwitchTile(
            title: l.carEpisodesOldestFirst,
            subtitle: l.carEpisodesOldestFirstSubtitle,
            value: _carEpisodesOldestFirst,
            onChanged: _loaded ? (v) {
              setState(() => _carEpisodesOldestFirst = v);
              PlayerSettings.setCarEpisodesOldestFirst(v)
                  .then((_) => AndroidAutoService.browseOrderChanged());
            } : null,
          ),
        ],
      ),
    ];
  }

  List<Widget> _siriGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    return [
      SettingsGroup(
        children: [
          SettingsTile(
            title: l.siriUseWithSiri,
            subtitle: switch (_siriStatus) {
                'authorized' => l.siriStatusOn,
                'denied' || 'restricted' => l.siriStatusOff,
                _ => l.siriStatusAsk,
              },
            trailing: _siriStatus == 'authorized'
                ? Icon(Icons.check_circle_rounded, color: cs.primary)
                : FilledButton.tonal(
                    onPressed: () async {
                      if (_siriStatus == 'notDetermined') {
                        await SiriService().requestAuthorization();
                      } else {
                        await SiriService().openSystemSettings();
                      }
                      await _refreshSiriStatus();
                    },
                    child: Text(_siriStatus == 'notDetermined'
                        ? l.siriAllow
                        : l.siriOpenSettings),
                  ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SettingsTile(
                title: l.siriThingsToSay,
                subtitle: l.siriExamples,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Text(l.siriShortcutsNote,
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ),
            ],
          ),
        ],
      ),
    ];
  }

  List<Widget> _sleepTimerGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    return [
      SettingsGroup(
        label: l.settingsGroupSleepTriggers,
        children: [
          // Browsers and computers have no motion sensor to shake.
          if (!AppPlatform.lacksPhonePlugins) Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(l.shakeDuringSleepTimer, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<String>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: 'off', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.shakeOff))),
                    ButtonSegment(value: 'addTime', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.shakeAddTime))),
                    ButtonSegment(value: 'resetTimer', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.shakeReset))),
                  ],
                  selected: {_shakeMode},
                  onSelectionChanged: _loaded ? (v) {
                    setState(() => _shakeMode = v.first);
                    PlayerSettings.setShakeMode(v.first);
                    SleepTimerService().restartShakeDetection();
                  } : null,
                ),
              ),
            ),
            if (_shakeMode != 'off') ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l.shakeSensitivity, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                    Text(_shakeSensitivityLabel(l, _shakeSensitivity),
                      style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: cs.onSurface)),
                  ],
                ),
              ),
              AbsorbSlider(
                value: _shakeSensitivityIndex(_shakeSensitivity).toDouble(),
                min: 0, max: 4, divisions: 4,
                onChanged: _loaded ? (v) {
                  final key = _shakeSensitivityKey(v.round());
                  setState(() => _shakeSensitivity = key);
                  PlayerSettings.setShakeSensitivity(key);
                  SleepTimerService().restartShakeDetection();
                } : null,
              ),
              const SizedBox(height: 4),
            ],
          ]),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Text(l.buttonDuringSleepTimer, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: 'off', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.shakeOff))),
                      ButtonSegment(value: 'addTime', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.shakeAddTime))),
                      ButtonSegment(value: 'resetTimer', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.shakeReset))),
                    ],
                    selected: {_sleepButtonMode},
                    onSelectionChanged: _loaded ? (v) {
                      setState(() => _sleepButtonMode = v.first);
                      PlayerSettings.setSleepButtonMode(v.first);
                    } : null,
                  ),
                ),
              ),
              if (_sleepButtonMode != 'off')
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: Text(l.buttonDuringSleepTimerHint,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant.withValues(alpha: 0.7), fontSize: 11)),
                ),
            ],
          ),
          // Shared by shake and button add-time modes, so it shows
          // whenever either trigger needs it
          if ((!AppPlatform.lacksPhonePlugins && _shakeMode == 'addTime') || _sleepButtonMode == 'addTime') ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(l.sleepAddAmount, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                  Text(l.shakeAddsValue(_shakeAddMinutes),
                    style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: cs.onSurface)),
                ],
              ),
            ),
            AbsorbSlider(
              value: _shakeAddMinutes.toDouble(),
              min: 1, max: 30, divisions: 29,
              onChanged: _loaded ? (v) {
                setState(() => _shakeAddMinutes = v.round());
                PlayerSettings.setShakeAddMinutes(v.round());
              } : null,
            ),
            const SizedBox(height: 4),
          ],
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupSleepEnd,
        children: [
          SettingsSwitchTile(
            title: l.resetTimerOnPause,
            subtitle: _resetSleepOnPause
                  ? l.resetTimerOnPauseOnSubtitle
                  : l.resetTimerOnPauseOffSubtitle,
            value: _resetSleepOnPause,
            onChanged: _loaded ? (v) {
              setState(() => _resetSleepOnPause = v);
              PlayerSettings.setResetSleepOnPause(v);
            } : null,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Row(children: [
                  Icon(Icons.replay_rounded, size: 18,
                    color: _sleepRewindSeconds > 0 ? cs.primary : cs.onSurfaceVariant),
                  const SizedBox(width: 10),
                  Expanded(child: Text(l.sleepTimerSheetRewindOnSleep,
                    style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant))),
                  Text(_rewindLabel(_sleepRewindSeconds, l),
                    style: tt.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: _sleepRewindSeconds > 0 ? cs.primary : cs.onSurfaceVariant)),
                ]),
              ),
              AbsorbSlider(
                value: (_sleepRewindSeconds / 60).clamp(0.0, _maxRewindMinutes.toDouble()),
                min: 0,
                max: _maxRewindMinutes.toDouble(),
                divisions: _maxRewindMinutes,
                onChanged: _loaded ? (v) {
                  final seconds = (v * 60).round();
                  setState(() => _sleepRewindSeconds = seconds);
                  PlayerSettings.setSleepRewindSeconds(seconds);
                } : null,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 0, 28, 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l.off, style: TextStyle(color: cs.onSurface.withValues(alpha: 0.3), fontSize: 11)),
                    Text(l.sleepTimerSheetMinShort(_maxRewindMinutes),
                      style: TextStyle(color: cs.onSurface.withValues(alpha: 0.3), fontSize: 11)),
                  ],
                ),
              ),
              if (_sleepRewindSeconds > 0)
                Padding(
                  padding: const EdgeInsets.fromLTRB(28, 0, 28, 10),
                  child: Text(
                    l.sleepRewindUndoNote(
                        SleepTimerService.sleepRewindUndoWindow.inMinutes),
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ),
            ],
          ),
          SettingsSwitchTile(
            title: l.fadeVolumeBeforeSleep,
            subtitle: _sleepFadeOut
                  ? l.fadeVolumeOnSubtitleDynamic(_sleepFadeDuration)
                  : l.fadeVolumeOffSubtitle,
            value: _sleepFadeOut,
            onChanged: _loaded ? (v) {
              setState(() => _sleepFadeOut = v);
              PlayerSettings.setSleepFadeOut(v).then((_) => HomeWidgetService().republishToWatch());
            } : null,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SettingsSwitchTile(
                title: l.chimeBeforeSleep,
                subtitle: _sleepChime
                      ? l.chimeBeforeSleepOnSubtitle
                      : l.chimeBeforeSleepOffSubtitle,
                value: _sleepChime,
                onChanged: _loaded ? (v) {
                  setState(() => _sleepChime = v);
                  PlayerSettings.setSleepChime(v).then((_) => HomeWidgetService().republishToWatch());
                } : null,
              ),
              if (_sleepChime) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(children: [
                    Icon(Icons.volume_down_rounded, size: 18, color: cs.onSurfaceVariant),
                    Expanded(child: Slider(
                      value: _sleepChimeVolume,
                      min: 0.5, max: 3.0, divisions: 10,
                      label: '${(_sleepChimeVolume * 100 / 3).round()}%',
                      onChanged: _loaded ? (v) {
                        setState(() => _sleepChimeVolume = v);
                        PlayerSettings.setSleepChimeVolume(v);
                      } : null,
                      onChangeEnd: (_) => HomeWidgetService().republishToWatch(),
                    )),
                    Icon(Icons.volume_up_rounded, size: 18, color: cs.onSurfaceVariant),
                  ]),
                ),
              ],
            ],
          ),
          if (_sleepFadeOut || _sleepChime) ...[
            SettingsTile(
              title: l.windDownDuration,
              subtitle: l.windDownDurationSubtitle(_sleepFadeDuration),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(children: [
                Text(l.secondsValue(_sleepFadeDuration.toString()), style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                Expanded(child: Slider(
                  value: _sleepFadeDuration.toDouble(),
                  min: 10, max: 60, divisions: 10,
                  label: l.secondsValue(_sleepFadeDuration.toString()),
                  onChanged: _loaded ? (v) {
                    setState(() => _sleepFadeDuration = v.round());
                    PlayerSettings.setSleepFadeDuration(v.round());
                  } : null,
                  onChangeEnd: (_) => HomeWidgetService().republishToWatch(),
                )),
              ]),
            ),
          ],
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupSleepSchedule,
        children: [
          // ── Auto Sleep Timer ──
          SettingsSwitchTile(
            title: l.autoSleepTimer,
            subtitle: !_autoSleepSettings.enabled
                  ? l.autoSleepTimerOffSubtitle
                  : _autoSleepSettings.alwaysOn
                  ? l.autoSleepTimerAlwaysSubtitle(
                      _autoSleepSettings.useEndOfChapter
                          ? l.endOfChapterShort
                          : l.shakeAddsValue(_autoSleepSettings.durationMinutes))
                  : l.autoSleepTimerEnabledSubtitle(
                      _autoSleepSettings.startLabel,
                      _autoSleepSettings.endLabel,
                      _autoSleepSettings.useEndOfChapter
                          ? l.endOfChapterShort
                          : l.shakeAddsValue(_autoSleepSettings.durationMinutes)),
            value: _autoSleepSettings.enabled,
            onChanged: _loaded ? (v) {
              final updated = _autoSleepSettings.copyWith(enabled: v);
              setState(() => _autoSleepSettings = updated);
              updated.save();
              SleepTimerService().updateAutoSleepSettings(updated);
            } : null,
          ),
          if (_autoSleepSettings.enabled) ...[
            // Always on toggle, in place of the window
            SettingsSwitchTile(
              title: l.autoSleepAlwaysOn,
              subtitle: _autoSleepSettings.alwaysOn
                    ? l.autoSleepAlwaysOnOnSubtitle
                    : l.autoSleepAlwaysOnOffSubtitle,
              value: _autoSleepSettings.alwaysOn,
              onChanged: _loaded ? (v) {
                final updated = _autoSleepSettings.copyWith(alwaysOn: v);
                setState(() => _autoSleepSettings = updated);
                updated.save();
                SleepTimerService().updateAutoSleepSettings(updated);
              } : null,
            ),
            // Start time picker
            if (!_autoSleepSettings.alwaysOn) SettingsTile(
              title: l.windowStart,
              trailing: Text(_autoSleepSettings.startLabel,
                style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: cs.onSurface)),
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay(hour: _autoSleepSettings.startHour, minute: _autoSleepSettings.startMinute),
                );
                if (picked != null) {
                  final updated = _autoSleepSettings.copyWith(startHour: picked.hour, startMinute: picked.minute);
                  setState(() => _autoSleepSettings = updated);
                  updated.save();
                  SleepTimerService().updateAutoSleepSettings(updated);
                }
              },
            ),
            // End time picker
            if (!_autoSleepSettings.alwaysOn) SettingsTile(
              title: l.windowEnd,
              trailing: Text(_autoSleepSettings.endLabel,
                style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: cs.onSurface)),
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay(hour: _autoSleepSettings.endHour, minute: _autoSleepSettings.endMinute),
                );
                if (picked != null) {
                  final updated = _autoSleepSettings.copyWith(endHour: picked.hour, endMinute: picked.minute);
                  setState(() => _autoSleepSettings = updated);
                  updated.save();
                  SleepTimerService().updateAutoSleepSettings(updated);
                }
              },
            ),
            // End of chapter toggle
            SettingsSwitchTile(
              title: l.endOfChapterShort,
              subtitle: _autoSleepSettings.useEndOfChapter
                    ? l.endOfChapterOnSubtitle
                    : l.endOfChapterOffSubtitle,
              value: _autoSleepSettings.useEndOfChapter,
              onChanged: _loaded ? (v) {
                final updated = _autoSleepSettings.copyWith(useEndOfChapter: v);
                setState(() => _autoSleepSettings = updated);
                updated.save();
                SleepTimerService().updateAutoSleepSettings(updated);
              } : null,
            ),
            // Duration slider (only for timed mode)
            if (!_autoSleepSettings.useEndOfChapter) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l.timerDuration, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                    Text(l.shakeAddsValue(_autoSleepSettings.durationMinutes),
                      style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: cs.onSurface)),
                  ],
                ),
              ),
              AbsorbSlider(
                value: _autoSleepSettings.durationMinutes.toDouble(),
                min: 5, max: 120, divisions: 23,
                onChanged: _loaded ? (v) {
                  final updated = _autoSleepSettings.copyWith(durationMinutes: v.round());
                  setState(() => _autoSleepSettings = updated);
                  updated.save();
                  SleepTimerService().updateAutoSleepSettings(updated);
                } : null,
              ),
            ],
            const SizedBox(height: 4),
          ],
        ],
      ),
    ];
  }

  List<Widget> _downloadsGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final lib = context.watch<LibraryProvider>();
    return [
      SettingsGroup(
        label: l.settingsGroupDownloading,
        children: [
          if (!AppPlatform.isDesktop)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Text(l.downloadOverWifiOnly, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 8),
                SizedBox(width: double.infinity, child: SegmentedButton<bool>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: true, label: Text(l.downloadOverWifiOnSubtitle)),
                    ButtonSegment(value: false, label: Text(l.downloadOverWifiOffSubtitle)),
                  ],
                  selected: {_wifiOnlyDownloads},
                  onSelectionChanged: _loaded ? (v) {
                    setState(() => _wifiOnlyDownloads = v.first);
                    PlayerSettings.setWifiOnlyDownloads(v.first);
                  } : null,
                )),
                const SizedBox(height: 8),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Text(l.concurrentDownloads, style: settingsRowTitleStyle(context)),
                const SizedBox(height: 8),
                SizedBox(width: double.infinity, child: SegmentedButton<int>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: 1, label: Text('1')),
                    ButtonSegment(value: 2, label: Text('2')),
                    ButtonSegment(value: 3, label: Text('3')),
                    ButtonSegment(value: 4, label: Text('4')),
                    ButtonSegment(value: 5, label: Text('5')),
                  ],
                  selected: {_maxConcurrentDownloads},
                  onSelectionChanged: (v) {
                    setState(() => _maxConcurrentDownloads = v.first);
                    PlayerSettings.setMaxConcurrentDownloads(v.first);
                  },
                )),
                const SizedBox(height: 8),
              ],
            ),
          ),
          SettingsSwitchTile(
            title: l.autoDownloadOnWifi,
            subtitle: _autoDownloadOnStream
                  ? l.autoDownloadOnWifiOnSubtitle
                  : l.autoDownloadOnWifiOffSubtitle,
            value: _autoDownloadOnStream,
            onInfo: () => _showInfo(l.autoDownloadOnWifiInfoTitle, l.autoDownloadOnWifiInfoContent),
            onChanged: _loaded ? (v) {
              setState(() => _autoDownloadOnStream = v);
              PlayerSettings.setAutoDownloadOnStream(v);
            } : null,
          ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupAutoDownloads,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SettingsTile(
                icon: Icons.downloading_rounded,
                title: l.autoDownload,
                subtitle: l.autoDownloadSubtitle,
              ),
              _buildAutoDownloadSources(lib, l, cs, tt),
            ],
          ),
          SettingsSwitchTile(
            title: l.settingsAutoDownloadSeries,
            subtitle: _autoSeriesDownloadDefault
                  ? l.settingsAutoDownloadSeriesOnSubtitle
                  : l.settingsAutoDownloadSeriesOffSubtitle,
            value: _autoSeriesDownloadDefault,
            onChanged: _loaded ? (v) {
              setState(() => _autoSeriesDownloadDefault = v);
              PlayerSettings.setAutoSeriesDownloadDefault(v);
            } : null,
          ),
          if (lib.hasPodcastLibrary)
            SettingsSwitchTile(
              title: l.settingsAutoDownloadShows,
              subtitle: _autoShowDownloadDefault
                  ? l.settingsAutoDownloadShowsOnSubtitle
                  : l.settingsAutoDownloadShowsOffSubtitle,
              value: _autoShowDownloadDefault,
              onChanged: _loaded ? (v) {
                setState(() => _autoShowDownloadDefault = v);
                PlayerSettings.setAutoShowDownloadDefault(v);
              } : null,
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text(l.keepNext, style: settingsRowTitleStyle(context)),
                  _infoIcon(l.keepNextInfoTitle, l.keepNextInfoContent),
                ]),
                const SizedBox(height: 8),
                SizedBox(width: double.infinity, child: SegmentedButton<int>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: 2, label: Text('2')),
                    ButtonSegment(value: 3, label: Text('3')),
                    ButtonSegment(value: 4, label: Text('4')),
                    ButtonSegment(value: 5, label: Text('5')),
                  ],
                  selected: {_rollingDownloadCount},
                  onSelectionChanged: (v) async {
                    setState(() => _rollingDownloadCount = v.first);
                    await PlayerSettings.setRollingDownloadCount(v.first);
                    if (_queueAutoDownload) {
                      unawaited(lib.syncQueueAutoDownloads());
                    }
                  },
                )),
                const SizedBox(height: 8),
              ],
            ),
          ),
          SettingsSwitchTile(
            title: Wording.of(context).deleteAbsorbedDownloads,
            subtitle: _rollingDownloadDeleteFinished
                  ? l.deleteAbsorbedOnSubtitle
                  : l.deleteAbsorbedOffSubtitle,
            value: _rollingDownloadDeleteFinished,
            onInfo: () => _showInfo(Wording.of(context).deleteAbsorbedDownloadsInfoTitle, l.deleteAbsorbedDownloadsInfoContent),
            onChanged: _loaded ? (v) {
              setState(() => _rollingDownloadDeleteFinished = v);
              PlayerSettings.setRollingDownloadDeleteFinished(v)
                  .then((_) => HomeWidgetService().republishToWatch());
            } : null,
          ),
          if (_rollingDownloadDeleteFinished)
            SettingsSwitchTile(
              title: l.deleteFinishedElsewhere,
              subtitle: l.deleteFinishedElsewhereSubtitle,
              value: _deleteFinishedElsewhere,
              onChanged: _loaded ? (v) {
                setState(() => _deleteFinishedElsewhere = v);
                PlayerSettings.setDeleteFinishedElsewhere(v);
                if (v) unawaited(context.read<LibraryProvider>().refreshProgressOnly());
              } : null,
            ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupStorage,
        children: [
          if (!AppPlatform.isIOS && _canPickDownloadLocation)
          SettingsTile(
            icon: Icons.folder_outlined,
            title: l.downloadLocation,
            subtitle: _downloadLocationLabel,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _pickDownloadLocation(context, cs, tt),
          ),
          if (_totalDownloadSizeBytes > 0 || _deviceTotalBytes > 0) ...[
            SettingsTile(
              icon: Icons.data_usage_rounded,
              title: l.storageUsed,
              subtitle: [
                if (_totalDownloadSizeBytes > 0) l.storageUsedByDownloads(_formatBytes(_totalDownloadSizeBytes)),
                if (_deviceTotalBytes > 0) l.storageFreeOfTotal(_formatBytes(_deviceAvailableBytes), _formatBytes(_deviceTotalBytes)),
              ].join('\n'),
            ),
          ],
          SettingsTile(
            icon: Icons.storage_rounded,
            title: l.manageDownloads,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const DownloadsScreen())),
          ),
          if (!AppPlatform.isDesktop)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Row(children: [
                  Text(l.streamingCache, style: settingsRowTitleStyle(context)),
                  _infoIcon(l.streamingCacheInfoTitle, l.streamingCacheInfoContent),
                ]),
                const SizedBox(height: 4),
                Text(
                  _streamingCacheSizeMb == 0
                      ? l.streamingCacheOffSubtitle
                      : l.streamingCacheOnSubtitle(_streamingCacheSizeMb),
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                const SizedBox(height: 8),
                SizedBox(width: double.infinity, child: SegmentedButton<int>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: 0, label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.streamingCacheOff))),
                    const ButtonSegment(value: 128, label: FittedBox(fit: BoxFit.scaleDown, child: Text('128 MB'))),
                    const ButtonSegment(value: 256, label: FittedBox(fit: BoxFit.scaleDown, child: Text('256 MB'))),
                    const ButtonSegment(value: 512, label: FittedBox(fit: BoxFit.scaleDown, child: Text('512 MB'))),
                  ],
                  selected: {_streamingCacheSizeMb},
                  onSelectionChanged: (v) {
                    setState(() => _streamingCacheSizeMb = v.first);
                    PlayerSettings.setStreamingCacheSizeMb(v.first);
                  },
                )),
                if (_streamingCacheSizeMb > 0) ...[
                  const SizedBox(height: 8),
                  TextButton.icon(
                    icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                    label: Text(l.clearCache),
                    onPressed: () async {
                      try {
                        await AudioPlayer.clearStreamingCache();
                      } catch (_) {}
                      if (mounted) {
                        showOverlayToast(context, l.streamingCacheCleared,
                            icon: Icons.delete_outline_rounded);
                      }
                    },
                  ),
                ],
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    ];
  }

  List<Widget> _libraryGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final lib = context.watch<LibraryProvider>();
    return [
      SettingsGroup(
        label: l.settingsGroupBrowsing,
        children: [
          SettingsSwitchTile(
            title: l.homeCardsOpenDetails,
            subtitle: _homeCardsOpenDetails
                  ? l.homeCardsOpenDetailsOnSubtitle
                  : l.homeCardsOpenDetailsOffSubtitle,
            value: _homeCardsOpenDetails,
            onChanged: _loaded ? (v) {
              setState(() => _homeCardsOpenDetails = v);
              PlayerSettings.setHomeCardsOpenDetails(v);
            } : null,
          ),
          SettingsSwitchTile(
            title: l.hideEbookOnlyTitles,
            subtitle: _hideEbookOnly
                  ? l.hideEbookOnlyOnSubtitle
                  : l.hideEbookOnlyOffSubtitle,
            value: _hideEbookOnly,
            onChanged: _loaded ? (v) {
              setState(() => _hideEbookOnly = v);
              PlayerSettings.setHideEbookOnly(v);
            } : null,
          ),
          if (_titleOrderOffered) const BookOrbitTitleOrderRow(),
          Consumer<LibraryProvider>(builder: (context, lib, _) {
            final podcastLibs = lib.libraries
                .whereType<Map<String, dynamic>>()
                .where((l) => (l['mediaType'] as String? ?? 'book') == 'podcast')
                .toList();
            if (podcastLibs.isEmpty) return const SizedBox.shrink();
            final currentName = podcastLibs.firstWhere(
              (p) => p['id'] == _podcastTabLibraryId,
              orElse: () => podcastLibs.first,
            )['name'] as String? ?? '';
            return Column(children: [
              SettingsSwitchTile(
                title: l.settingsPodcastTab,
                subtitle: l.settingsPodcastTabDesc,
                value: _podcastTabEnabled,
                onChanged: _loaded ? (v) async {
                  var libId = _podcastTabLibraryId;
                  if (v && !podcastLibs.any((p) => p['id'] == libId)) {
                    libId = podcastLibs.first['id'] as String;
                    await PlayerSettings.setPodcastTabLibraryId(libId);
                  }
                  setState(() {
                    _podcastTabEnabled = v;
                    _podcastTabLibraryId = libId;
                  });
                  await PlayerSettings.setPodcastTabEnabled(v);
                } : null,
              ),
              if (_podcastTabEnabled && podcastLibs.length > 1)
                SettingsTile(
                  title: l.settingsPodcastTabLibrary,
                  subtitle: currentName,
                  trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                  onTap: () => _pickPodcastTabLibrary(podcastLibs),
                ),
            ]);
          }),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupBadges,
        children: [
          // BookOrbit sends ratings with the book, so the switch
          // only applies to Audiobookshelf's live Audible lookup.
          if (!context.read<AuthProvider>().isBookOrbit) ...[
            SettingsSwitchTile(
              title: l.audibleRatings,
              subtitle: _showAudibleRating
                    ? l.audibleRatingsOnSubtitle
                    : l.audibleRatingsOffSubtitle,
              value: _showAudibleRating,
              onChanged: _loaded ? (v) {
                setState(() => _showAudibleRating = v);
                PlayerSettings.setShowAudibleRating(v);
              } : null,
            ),
          ],
          SettingsSwitchTile(
            title: l.showGoodreadsButton,
            subtitle: _showGoodreadsButton
                  ? l.showGoodreadsOnSubtitle
                  : l.showGoodreadsOffSubtitle,
            value: _showGoodreadsButton,
            onChanged: _loaded ? (v) {
              setState(() => _showGoodreadsButton = v);
              PlayerSettings.setShowGoodreadsButton(v);
            } : null,
          ),
          SettingsSwitchTile(
            title: l.showExplicitBadge,
            subtitle: _showExplicitBadge
                  ? l.showExplicitBadgeOnSubtitle
                  : l.showExplicitBadgeOffSubtitle,
            value: _showExplicitBadge,
            onChanged: _loaded ? (v) {
              setState(() => _showExplicitBadge = v);
              PlayerSettings.setShowExplicitBadge(v);
            } : null,
          ),
          SettingsSwitchTile(
            title: l.showEbookBadge,
            subtitle: _showEbookBadge
                  ? l.showEbookBadgeOnSubtitle
                  : l.showEbookBadgeOffSubtitle,
            value: _showEbookBadge,
            onChanged: _loaded ? (v) {
              setState(() => _showEbookBadge = v);
              PlayerSettings.setShowEbookBadge(v);
            } : null,
          ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupLibraries,
        children: [
          if (lib.libraries.length > 1) ...[
            ...lib.libraries
              .map((library) {
              final id = library['id'] as String;
              final name = library['name'] as String? ?? l.libraryFallback;
              final mediaType = library['mediaType'] as String? ?? 'book';
              final isSelected = id == lib.selectedLibraryId;
              return SettingsTile(
                icon: mediaType == 'podcast' ? Icons.podcasts_rounded : Icons.auto_stories_rounded,
                iconColor: isSelected ? cs.primary : null,
                title: name,
                trailing: isSelected ? Icon(Icons.check_circle_rounded, color: cs.primary) : null,
                onTap: () { if (!isSelected) lib.selectLibrary(id); },
              );
            }),
          ],
          if (_curLibId != null) Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 2),
              child: Text(
                l.currentLibrarySettingsTitle(lib.selectedLibrary?['name'] as String? ?? l.libraryFallback),
                style: tt.titleSmall,
              ),
            ),
            InkWell(
              onTap: _loaded ? () => _pickCurrentLibraryCoverShape() : null,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Row(children: [
                  Expanded(child: Text(l.coverShapeLabel, style: settingsRowTitleStyle(context))),
                  Text(_coverShapeValueLabel(l, _curLibCoverShape),
                      style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                  Icon(Icons.chevron_right_rounded,
                      color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                ]),
              ),
            ),
            InkWell(
              onTap: _loaded ? () => _pickCurrentLibrarySubtitles() : null,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Row(children: [
                  Expanded(child: Text(l.subtitleVisibilityLabel, style: settingsRowTitleStyle(context))),
                  Text(_subtitleVisibilityValueLabel(l, _curLibSubtitles),
                      style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                  Icon(Icons.chevron_right_rounded,
                      color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                ]),
              ),
            ),
            SettingsSwitchTile(
              title: l.currentLibrarySkipOverride,
              subtitle: _curLibSkipOverride
                    ? l.currentLibrarySkipOverrideOnSubtitle
                    : l.currentLibrarySkipOverrideOffSubtitle,
              value: _curLibSkipOverride,
              onChanged: _loaded ? (v) {
                setState(() => _curLibSkipOverride = v);
                if (v) {
                  PlayerSettings.setSkipOverride(_curLibId!,
                      forward: _curLibSkipForward, back: _curLibSkipBack);
                } else {
                  PlayerSettings.setSkipOverride(_curLibId!, forward: null, back: null);
                }
              } : null,
            ),
            if (_curLibSkipOverride) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l.currentLibrarySkipBack, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                    Text(l.secondsValue(_curLibSkipBack.toString()), style: tt.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600, color: cs.onSurface)),
                  ],
                ),
              ),
              AbsorbSlider(
                value: _curLibSkipBack.toDouble(),
                min: 5, max: 60, divisions: 11,
                onChanged: _loaded ? (v) {
                  setState(() => _curLibSkipBack = v.round());
                  PlayerSettings.setSkipOverride(_curLibId!,
                      forward: _curLibSkipForward, back: v.round());
                } : null,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l.currentLibrarySkipForward, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                    Text(l.secondsValue(_curLibSkipForward.toString()), style: tt.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600, color: cs.onSurface)),
                  ],
                ),
              ),
              AbsorbSlider(
                value: _curLibSkipForward.toDouble(),
                min: 5, max: 60, divisions: 11,
                onChanged: _loaded ? (v) {
                  setState(() => _curLibSkipForward = v.round());
                  PlayerSettings.setSkipOverride(_curLibId!,
                      forward: v.round(), back: _curLibSkipBack);
                } : null,
              ),
            ],
            SettingsSwitchTile(
              title: l.currentLibrarySpeedOverride,
              subtitle: _curLibSpeedOverride
                    ? l.currentLibrarySpeedOverrideOnSubtitle
                    : l.currentLibrarySpeedOverrideOffSubtitle,
              value: _curLibSpeedOverride,
              onChanged: _loaded ? (v) {
                setState(() => _curLibSpeedOverride = v);
                PlayerSettings.setSpeedOverride(_curLibId!, v ? _curLibSpeed : null);
              } : null,
            ),
            if (_curLibSpeedOverride) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l.currentLibrarySpeed, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                    Text(l.speedValue(_curLibSpeed.toStringAsFixed(2)), style: tt.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600, color: cs.onSurface)),
                  ],
                ),
              ),
              AbsorbSlider(
                value: _curLibSpeed,
                min: 0.5, max: 5.0, divisions: 90,
                onChanged: _loaded ? (v) {
                  final s = (v * 20).round() / 20.0;
                  setState(() => _curLibSpeed = s);
                  PlayerSettings.setSpeedOverride(_curLibId!, s);
                } : null,
              ),
            ],
          ]),
        ],
      ),
    ];
  }

  List<Widget> _permissionsGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    return [
      SettingsGroup(
        children: [
          SettingsTile(
            icon: Icons.notifications_outlined,
            title: l.notifications,
            subtitle: l.notificationsSubtitle,
            trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
            onTap: () async {
              final status = await Permission.notification.status;
              if (status.isGranted) {
                if (mounted) {
                  showOverlayToast(context, l.notificationsAlreadyEnabled,
                      icon: Icons.notifications_active_outlined);
                }
              } else {
                final result = await Permission.notification.request();
                if (result.isPermanentlyDenied && mounted) await openAppSettings();
              }
            },
          ),
          if (AppPlatform.isMobile) ...[
          SettingsTile(
            icon: Icons.notifications_active_outlined,
            title: l.settingsEpisodeNotifs,
            subtitle: '${l.settingsEpisodeNotifsDesc} - ${_episodeNotifLabel(l)}',
            trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
            onTap: _loaded ? _pickEpisodeNotifInterval : null,
          ),
          ],
          if (AppPlatform.isAndroid) ...[
          SettingsTile(
            icon: Icons.battery_saver_outlined,
            title: l.unrestrictedBattery,
            subtitle: l.unrestrictedBatterySubtitle,
            trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
            onTap: () async {
              final status = await Permission.ignoreBatteryOptimizations.status;
              if (status.isGranted) {
                if (mounted) {
                  showOverlayToast(context, l.batteryAlreadyUnrestricted,
                      icon: Icons.battery_saver_outlined);
                }
              } else {
                final result = await Permission.ignoreBatteryOptimizations.request();
                if (result.isPermanentlyDenied && mounted) await openAppSettings();
              }
            },
          ),
          ],
        ],
      ),
    ];
  }

  List<Widget> _issuesGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    final auth = context.watch<AuthProvider>();
    return [
      SettingsGroup(
        label: l.settingsGroupHelp,
        children: [
          SettingsTile(
            icon: Icons.lightbulb_outline_rounded,
            title: l.showTipsAgain,
            subtitle: l.showTipsAgainSubtitle,
            onTap: () async {
              await FeatureHint.resetAll();
              if (!mounted) return;
              showOverlayToast(context, l.tipsRestored,
                  icon: Icons.lightbulb_outline_rounded);
              // Re-trigger the welcome dialog without an app
              // restart. resetAll() already cleared the flag.
              WelcomeSheet.showIfNeeded(context);
            },
          ),
          SettingsSwitchTile(
            icon: Icons.new_releases_outlined,
            title: l.settingsWhatsNew,
            subtitle: l.settingsWhatsNewSubtitle,
            value: _whatsNewOn,
            onChanged: (v) {
              setState(() => _whatsNewOn = v);
              WhatsNewPrompt.setEnabled(v);
            },
          ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupContact,
        children: [
          SettingsTile(
            icon: Icons.bug_report_outlined,
            title: l.bugsAndFeatureRequests,
            subtitle: l.bugsAndFeatureRequestsSubtitle,
            trailing: Icon(Icons.open_in_new_rounded,
                size: 18, color: cs.onSurfaceVariant),
            onTap: () => launchUrl(
                Uri.parse('https://github.com/pounat/absorb/issues'),
                mode: LaunchMode.externalApplication),
          ),
          SettingsTile(
            icon: Icons.discord,
            title: l.joinDiscord,
            subtitle: l.joinDiscordSubtitle,
            trailing: Icon(Icons.open_in_new_rounded,
                size: 18, color: cs.onSurfaceVariant),
            onTap: () => launchUrl(
                Uri.parse('https://discord.gg/vkEg8w7RUd'),
                mode: LaunchMode.externalApplication),
          ),
          SettingsTile(
            icon: Icons.email_outlined,
            title: l.contact,
            subtitle: l.contactSubtitle,
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () {
              LogService().contactEmail(
                serverVersion: auth.serverVersion,
              );
            },
          ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupLogs,
        children: [
          SettingsSwitchTile(
            title: l.enableLogging,
            subtitle: _loggingEnabled
                  ? l.enableLoggingOnSubtitle
                  : l.enableLoggingOffSubtitle,
            value: _loggingEnabled,
            onChanged: _loaded ? (v) {
              setState(() => _loggingEnabled = v);
              PlayerSettings.setLoggingEnabled(v);
              showOverlayToast(
                context,
                v
                    ? l.loggingEnabledSnackbar
                    : l.loggingDisabledSnackbar,
                icon: Icons.article_outlined,
              );
            } : null,
          ),
          SettingsTile(
            icon: Icons.article_outlined,
            title: l.appLogsView,
            subtitle: l.appLogsViewSubtitle,
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.push(context, MaterialPageRoute(
              builder: (_) => const AppLogsScreen())),
          ),
          if (_loggingEnabled && LogService().enabled) ...[
            SettingsTile(
              icon: Icons.attach_file_rounded,
              title: l.sendLogs,
              subtitle: l.sendLogsSubtitle,
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () async {
                try {
                  await LogService().shareLogs(
                    serverVersion: auth.serverVersion,
                    sharePositionOrigin: shareOriginFor(context),
                  );
                } catch (e) {
                  if (mounted) {
                    showOverlayToast(
                      context,
                      l.failedToShare(e.toString()),
                      icon: Icons.error_outline_rounded,
                    );
                  }
                }
              },
            ),
            SettingsTile(
              icon: Icons.delete_outline_rounded,
              title: l.clearLogs,
              onTap: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(l.clearLogsQuestion),
                    content: Text(l.clearLogsContent),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
                      TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.clear)),
                    ],
                  ),
                );
                if (confirmed != true || !mounted) return;
                await LogService().clearLogs();
                if (mounted) {
                  showOverlayToast(context, l.logsCleared,
                      icon: Icons.delete_outline_rounded);
                }
              },
            ),
          ],
        ],
      ),
    ];
  }

  List<Widget> _advancedGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    final auth = context.watch<AuthProvider>();
    return [
      SettingsGroup(
        label: l.settingsGroupConnection,
        children: [
          // The page origin is the server and the browser owns TLS, so
          // neither a LAN switch nor a certificate override applies.
          if (!AppPlatform.isWeb) ...[
          SettingsSwitchTile(
            title: l.localServer,
            subtitle: _localServerEnabled
                  ? (auth.useLocalServer
                      ? l.localServerOnConnectedSubtitle
                      : l.localServerOnRemoteSubtitle)
                  : l.localServerOffSubtitle,
            value: _localServerEnabled,
            onInfo: () => _showInfo(l.localServerInfoTitle, l.localServerInfoContent),
            onChanged: _loaded ? (v) {
              setState(() => _localServerEnabled = v);
              auth.setLocalServerConfig(enabled: v, url: _localServerUrl);
            } : null,
          ),
          if (_localServerEnabled) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: TextField(
                controller: _localServerController,
                decoration: InputDecoration(
                  labelText: l.localServerUrlLabel,
                  hintText: l.localServerUrlHint,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onSubmitted: (_) => _saveLocalServerUrl(auth, l),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  icon: const Icon(Icons.check_rounded, size: 18),
                  label: Text(l.setTooltip),
                  onPressed: () => _saveLocalServerUrl(auth, l),
                ),
              ),
            ),
            if (auth.useLocalServer) ...[
              SettingsTile(
                icon: Icons.check_circle_rounded,
                iconColor: Colors.greenAccent.shade400,
                title: l.localServerOnConnectedSubtitle,
                subtitle: _localServerUrl,
              ),
            ],
          ],
          SettingsSwitchTile(
            title: l.trustAllCertificates,
            subtitle: _trustAllCerts
                  ? l.trustAllCertificatesOnSubtitle
                  : l.trustAllCertificatesOffSubtitle,
            value: _trustAllCerts,
            onInfo: () => _showInfo(l.trustAllCertificatesInfoTitle, l.trustAllCertificatesInfoContent),
            onChanged: _loaded ? (v) async {
              setState(() => _trustAllCerts = v);
              await PlayerSettings.setTrustAllCerts(v);
              applyTrustAllCerts(v);
            } : null,
          ),
          ],
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupApp,
        children: [
          // The workspace has no bottom tabs to hold.
          if (!isDesktopWorkspace(context))
            SettingsTile(
              title: l.navHoldSettingTitle,
              subtitle: l.navHoldSettingSubtitle,
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: _showNavHoldDialog,
            ),
          if (AppPlatform.isAndroid) ...[
            SettingsSwitchTile(
              title: l.mp3IndexSeeking,
              subtitle: _mp3IndexSeeking
                    ? l.mp3IndexSeekingOnSubtitle
                    : l.mp3IndexSeekingOffSubtitle,
              value: _mp3IndexSeeking,
              onInfo: () => _showInfo(l.mp3IndexSeekingInfoTitle, l.mp3IndexSeekingInfoContent),
              onChanged: _loaded ? (v) {
                setState(() => _mp3IndexSeeking = v);
                PlayerSettings.setMp3IndexSeeking(v);
              } : null,
            ),
          ],
          if (UpdateCheckerService.updatesFromGitHub) ...[
            SettingsSwitchTile(
              title: l.includePreReleases,
              subtitle: _includePreReleases
                    ? l.includePreReleasesOnSubtitle
                    : l.includePreReleasesOffSubtitle,
              value: _includePreReleases,
              onInfo: () => _showInfo(l.preReleaseUpdatesInfoTitle, l.preReleaseUpdatesInfoContent),
              onChanged: _loaded ? (v) async {
                setState(() => _includePreReleases = v);
                await PlayerSettings.setIncludePreReleases(v);
              } : null,
            ),
          ],
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupTools,
        children: [
          if (_bookRequestsOn) ...[
            SettingsTile(
              icon: Icons.playlist_add_rounded,
              title: l.breqTitle,
              subtitle: l.breqSettingsSubtitle,
              trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
              onTap: () => BookRequestsScreen.open(context, openList: true),
            ),
          ],
          SettingsTile(
            icon: Icons.menu_book_rounded,
            title: l.adminRmab,
            subtitle: ((_rmabBaseUrl ?? '').isNotEmpty && (_rmabApiToken ?? '').isNotEmpty)
                  ? l.adminRmabConnected
                  : l.adminRmabAskAdmin,
            trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
            onTap: _openRmabSheetFromSettings,
          ),
          SettingsTile(
            icon: Icons.auto_stories_rounded,
            title: l.readAlong,
            subtitle: l.readAlongSettingsSubtitle,
            trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
            onTap: () => Navigator.push(context, MaterialPageRoute(
              builder: (_) => const ReadAlongSettingsScreen())),
          ),
          // Transcription runs on-device; the web build only has a stub.
          if (!AppPlatform.isWeb) ...[
          SettingsTile(
            icon: Icons.record_voice_over_rounded,
            title: l.transcriptionTitle,
            subtitle: l.transcriptionAdvancedSubtitle,
            trailing: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
            onTap: () => Navigator.push(context, MaterialPageRoute(
              builder: (_) => const TranscriptionSettingsScreen())),
          ),
          ],
        ],
      ),
    ];
  }

  List<Widget> _playbackGroups(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final r = _rewindSettings;

    void info(String title, String body) => showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(title),
            content: Text(body),
            actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.gotIt))],
          ),
        );

    AutoRewindSettings rewind({bool? enabled, double? min, double? max, double? delay, bool? barrier, bool? sessionStart}) =>
        AutoRewindSettings(
          enabled: enabled ?? r.enabled,
          minRewind: min ?? r.minRewind,
          maxRewind: max ?? r.maxRewind,
          activationDelay: delay ?? r.activationDelay,
          chapterBarrier: barrier ?? r.chapterBarrier,
          sessionStartRewind: sessionStart ?? r.sessionStartRewind,
        );

    Widget step(IconData icon, VoidCallback? onTap) => IconButton.filledTonal(
          onPressed: onTap,
          icon: Icon(icon, size: 20),
          visualDensity: VisualDensity.compact,
        );

    Widget hint(String text) => Padding(
          padding: const EdgeInsets.fromLTRB(4, 2, 4, 6),
          child: Text(text, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.35)),
        );

    bool isSpeed(double s) => (_defaultSpeed - s).abs() < 0.01;

    return [
      ..._playerGroups(context),
      SettingsGroup(
        label: l.settingsGroupSpeed,
        children: [
          SettingsSliderTile(
            title: l.defaultSpeed,
            value: l.speedValue(_defaultSpeed.toStringAsFixed(2)),
            subtitle: l.defaultSpeedSubtitle,
            slider: Row(children: [
              step(Icons.remove_rounded, _loaded ? () => _setDefaultSpeed(_defaultSpeed - 0.05) : null),
              Expanded(
                child: AbsorbSlider(
                  value: _defaultSpeed,
                  min: 0.5,
                  max: 5.0,
                  divisions: 90,
                  onChanged: _loaded ? _setDefaultSpeed : null,
                ),
              ),
              step(Icons.add_rounded, _loaded ? () => _setDefaultSpeed(_defaultSpeed + 0.05) : null),
            ]),
            below: Padding(
              padding: const EdgeInsets.only(top: 4, bottom: 8),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final s in const [0.75, 1.0, 1.25, 1.5, 1.75, 2.0, 2.5, 3.0, 4.0, 5.0])
                    ChoiceChip(
                      label: Text(l.speedValue(s.toString())),
                      selected: isSpeed(s),
                      showCheckmark: false,
                      shape: const StadiumBorder(),
                      side: BorderSide.none,
                      backgroundColor: cs.surfaceContainerHighest,
                      selectedColor: cs.primary,
                      labelStyle: TextStyle(
                        fontSize: 12,
                        fontWeight: isSpeed(s) ? FontWeight.w700 : FontWeight.w500,
                        color: isSpeed(s) ? cs.onPrimary : cs.onSurface,
                      ),
                      onSelected: _loaded ? (_) => _setDefaultSpeed(s) : null,
                    ),
                ],
              ),
            ),
          ),
          SettingsTile(
            icon: Icons.refresh_rounded,
            title: l.resetSpeedPresets,
            subtitle: l.resetSpeedPresetsSubtitle,
            onTap: () async {
              await PlayerSettings.resetSpeedPresets();
              if (!context.mounted) return;
              showOverlayToast(context, l.speedPresetsReset, icon: Icons.refresh_rounded);
            },
          ),
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupSkipping,
        children: [
          SettingsSliderTile(
            title: l.skipBack,
            value: l.secondsValue(_backSkip.toString()),
            slider: AbsorbSlider(
              value: _backSkip.toDouble(),
              min: 5,
              max: 60,
              divisions: 11,
              onChanged: _loaded
                  ? (v) {
                      setState(() => _backSkip = v.round());
                      PlayerSettings.setBackSkip(v.round());
                    }
                  : null,
            ),
          ),
          SettingsSliderTile(
            title: l.skipForward,
            value: l.secondsValue(_forwardSkip.toString()),
            slider: AbsorbSlider(
              value: _forwardSkip.toDouble(),
              min: 5,
              max: 60,
              divisions: 11,
              onChanged: _loaded
                  ? (v) {
                      setState(() => _forwardSkip = v.round());
                      PlayerSettings.setForwardSkip(v.round());
                    }
                  : null,
            ),
            below: AppPlatform.isIOS ? hint(l.iosLockScreenSkipHint) : null,
          ),
          SettingsSwitchTile(
            title: l.chapterBarrierOnRewind,
            subtitle: _skipChapterBarrier ? l.chapterBarrierOnRewindOnSubtitle : l.chapterBarrierOnRewindOffSubtitle,
            value: _skipChapterBarrier,
            onInfo: () => info(l.chapterBarrierInfoTitle, l.chapterBarrierInfoContent),
            onChanged: _loaded
                ? (v) {
                    setState(() => _skipChapterBarrier = v);
                    PlayerSettings.setSkipChapterBarrier(v);
                  }
                : null,
          ),
          // Long skip pair (GH #242)
          SettingsSwitchTile(
            title: l.longSkipButtons,
            subtitle: _longSkipButtons ? l.longSkipButtonsOnSubtitle : l.longSkipButtonsOffSubtitle,
            value: _longSkipButtons,
            onChanged: _loaded
                ? (v) {
                    setState(() => _longSkipButtons = v);
                    PlayerSettings.setLongSkipButtons(v);
                  }
                : null,
          ),
          if (_longSkipButtons) ...[
            if (_loaded && !_chapterButtonsOnBar)
              SettingsTile(
                icon: Icons.lightbulb_outline_rounded,
                title: l.chapterButtonsOnBarHint,
                subtitle: l.chapterButtonsOnBarHintSubtitle,
                trailing: FilledButton.tonal(
                  onPressed: () {
                    setState(() => _chapterButtonsOnBar = true);
                    PlayerSettings.setChapterButtonsOnBar(true);
                  },
                  child: Text(l.chapterButtonsOnBarHintAction),
                ),
              ),
            SettingsSliderTile(
              title: l.longSkipBack,
              value: l.minutesValue(_longBackSkip ~/ 60),
              slider: AbsorbSlider(
                value: (_longBackSkip ~/ 60).toDouble(),
                min: 1,
                max: 10,
                divisions: 9,
                onChanged: _loaded
                    ? (v) {
                        setState(() => _longBackSkip = v.round() * 60);
                        PlayerSettings.setLongBackSkip(v.round() * 60);
                      }
                    : null,
              ),
            ),
            SettingsSliderTile(
              title: l.longSkipForward,
              value: l.minutesValue(_longForwardSkip ~/ 60),
              slider: AbsorbSlider(
                value: (_longForwardSkip ~/ 60).toDouble(),
                min: 1,
                max: 10,
                divisions: 9,
                onChanged: _loaded
                    ? (v) {
                        setState(() => _longForwardSkip = v.round() * 60);
                        PlayerSettings.setLongForwardSkip(v.round() * 60);
                      }
                    : null,
              ),
            ),
          ],
        ],
      ),
      SettingsGroup(
        label: l.settingsGroupRewind,
        children: [
          SettingsSwitchTile(
            title: l.autoRewindOnResume,
            subtitle: r.enabled
                ? l.autoRewindOnSubtitleFormat(r.minRewind.round().toString(), r.maxRewind.round().toString())
                : l.autoRewindOffSubtitle,
            value: r.enabled,
            onChanged: _loaded ? (v) => _saveRewind(rewind(enabled: v)) : null,
          ),
          if (r.enabled) ...[
            SettingsSliderTile(
              title: l.rewindRange,
              value: l.rewindRangeValue(r.minRewind.round().toString(), r.maxRewind.round().toString()),
              slider: AbsorbRangeSlider(
                values: RangeValues(r.minRewind, r.maxRewind),
                min: 0,
                max: 60,
                divisions: 60,
                onChanged: (v) => _saveRewind(rewind(min: v.start, max: v.end)),
              ),
            ),
            SettingsSliderTile(
              title: l.rewindAfterPausedFor,
              value: r.activationDelay == 0
                  ? l.rewindAnyPause
                  : l.rewindActivationDelayValue(r.activationDelay.round().toString()),
              slider: AbsorbSlider(
                value: r.activationDelay,
                min: 0,
                max: 10,
                divisions: 10,
                onChanged: (v) => _saveRewind(rewind(delay: v)),
              ),
              below: hint(r.activationDelay == 0
                  ? l.rewindAlwaysDescription
                  : l.rewindAfterDescription(r.activationDelay.round().toString())),
            ),
            SettingsSwitchTile(
              title: l.chapterBarrier,
              subtitle: l.chapterBarrierSubtitle,
              value: r.chapterBarrier,
              onChanged: (v) => _saveRewind(rewind(barrier: v)),
            ),
            SettingsSwitchTile(
              title: l.rewindOnSessionStart,
              subtitle: r.sessionStartRewind
                  ? l.rewindOnSessionStartOnSubtitle(r.maxRewind.round().toString())
                  : l.autoRewindOffSubtitle,
              value: r.sessionStartRewind,
              onInfo: () => info(l.rewindOnSessionStart, l.rewindOnSessionStartInfoContent),
              onChanged: (v) => _saveRewind(rewind(sessionStart: v)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.preview, style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
                  const SizedBox(height: 4),
                  ..._buildRewindPreviews(cs, tt, l),
                ],
              ),
            ),
          ],
        ],
      ),
    ];
  }

  List<Widget> _buildRewindPreviews(ColorScheme cs, TextTheme tt, AppLocalizations l) {
    final s = _rewindSettings;
    final delay = s.activationDelay.round();

    // Build dynamic preview durations starting from the delay value
    final durations = <int, String>{};

    String pauseLabel(int seconds) {
      if (seconds < 60) return l.rewindSecondsPause(seconds.toString());
      if (seconds < 3600) {
        final m = seconds ~/ 60;
        return l.rewindMinPause(m.toString());
      }
      final h = seconds ~/ 3600;
      if (h == 1) return l.rewindOneHrPause;
      return l.rewindHrPause(h.toString());
    }

    // First row: the activation delay itself (or instant if 0)
    if (delay == 0) {
      durations[0] = l.rewindInstant;
    } else {
      durations[delay] = pauseLabel(delay);
    }

    // Add useful reference points above the delay, spread across the full range
    for (final secs in [30, 120, 600, 1800, 3600]) {
      if (secs > delay && durations.length < 5) {
        durations[secs] = pauseLabel(secs);
      }
    }

    // Always include 1 hour as the max reference
    if (!durations.containsKey(3600)) {
      durations[3600] = l.rewindOneHrPause;
    }

    final rows = <Widget>[];
    for (final entry in durations.entries) {
      final rewind = AudioPlayerService.calculateAutoRewind(
        Duration(seconds: entry.key), s.minRewind, s.maxRewind,
        activationDelay: s.activationDelay);
      rows.add(_rewindPreviewRow(entry.value, rewind, cs, tt, l));
    }

    return rows;
  }

  Widget _rewindPreviewRow(
      String label, double rewind, ColorScheme cs, TextTheme tt, AppLocalizations l) {
    final isSkipped = rewind < 0;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: tt.bodySmall?.copyWith(
            color: isSkipped ? cs.onSurfaceVariant.withValues(alpha: 0.4) : cs.onSurfaceVariant)),
          Text(isSkipped ? '→ ${l.rewindNoRewind}' : '→ ${l.rewindSeconds(rewind.toStringAsFixed(1))}',
            style: tt.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: isSkipped ? cs.onSurfaceVariant.withValues(alpha: 0.3) : cs.onSurface)),
        ],
      ),
    );
  }

  static String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }

  Future<void> _pickDownloadLocation(BuildContext context, ColorScheme cs, TextTheme tt) async {
    final l = AppLocalizations.of(context)!;
    final dl = DownloadService();
    final hasExistingDownloads = dl.downloadedItems.isNotEmpty;
    final api = context.read<AuthProvider>().apiService;
    final legacyCount = dl.legacyExternalDownloads.length;

    showAppSheet(
      context: context,
      backgroundColor: cs.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4,
              decoration: BoxDecoration(
                color: cs.onSurfaceVariant.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            Text(l.downloadLocationSheetTitle,
              style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(l.downloadLocationSheetSubtitle,
              style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
            const SizedBox(height: 20),

            // Current location display
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.2)),
              ),
              child: Row(children: [
                Icon(Icons.folder_rounded, color: cs.onSurfaceVariant, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.currentLocation,
                        style: tt.labelSmall?.copyWith(
                          color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text(_downloadLocationLabel,
                        style: tt.bodySmall?.copyWith(color: cs.onSurface),
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 16),

            if (legacyCount > 0) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: cs.errorContainer.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: cs.error.withValues(alpha: 0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Icon(Icons.warning_amber_rounded, size: 18, color: cs.error),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(l.legacyDownloadsNotice(legacyCount),
                          style: tt.bodySmall?.copyWith(color: cs.onSurface)),
                      ),
                    ]),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () async {
                            Navigator.pop(ctx);
                            await dl.dismissLegacyDownloads();
                            if (mounted) setState(() {});
                          },
                          child: Text(l.dismiss),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: api == null
                              ? null
                              : () async {
                                  Navigator.pop(ctx);
                                  await dl.redownloadAllLegacy(api);
                                  if (mounted) {
                                    showOverlayToast(context, l.redownloadStarted,
                                        icon: Icons.download_rounded);
                                  }
                                },
                          child: Text(l.redownload),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            if (hasExistingDownloads)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: cs.errorContainer.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: cs.error.withValues(alpha: 0.2)),
                  ),
                  child: Row(children: [
                    Icon(Icons.info_outline_rounded, size: 16, color: cs.error),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l.existingDownloadsWarning,
                        style: tt.bodySmall?.copyWith(
                          color: cs.error.withValues(alpha: 0.8), fontSize: 11),
                      ),
                    ),
                  ]),
                ),
              ),

            // Choose folder button
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                icon: const Icon(Icons.folder_open_rounded),
                label: Text(l.chooseFolder),
                onPressed: () async {
                  Navigator.pop(ctx);
                  if (AppPlatform.isWindows) {
                    final picked = await FilePicker.platform.getDirectoryPath(
                        initialDirectory: _downloadLocationLabel);
                    if (picked == null) return;
                    if (!await DownloadService.canWriteTo(picked)) {
                      if (mounted) {
                        showOverlayToast(context, l.cannotWriteToFolder,
                            icon: Icons.error_outline_rounded);
                      }
                      return;
                    }
                    await dl.setCustomDownloadFolder(picked);
                    final label = await dl.downloadLocationLabel;
                    if (mounted) {
                      setState(() => _downloadLocationLabel = label);
                      showOverlayToast(context, l.downloadLocationSetTo(label),
                          icon: Icons.folder_outlined);
                    }
                    return;
                  }
                  // Storage Access Framework: the user grants a folder through
                  // the system picker, no storage permission needed.
                  Uri? treeUri;
                  try {
                    treeUri = await FileDownloader().uri.pickDirectory(
                      startLocation: SharedStorage.downloads,
                      persistedUriPermission: true,
                    );
                  } catch (e) {
                    if (mounted) {
                      showOverlayToast(context, l.cannotWriteToFolder,
                          icon: Icons.error_outline_rounded);
                    }
                    return;
                  }
                  if (treeUri == null) return; // user cancelled
                  // Verify we can actually create files in the chosen folder.
                  try {
                    final probe = await FileDownloader()
                        .uri
                        .createDirectory(treeUri, '.absorb_write_test');
                    await FileDownloader().uri.deleteFile(probe);
                  } catch (e) {
                    if (mounted) {
                      showOverlayToast(context, l.cannotWriteToFolder,
                          icon: Icons.error_outline_rounded);
                    }
                    return;
                  }
                  await dl.setCustomDownloadUri(treeUri);
                  final label = await dl.downloadLocationLabel;
                  if (mounted) {
                    setState(() => _downloadLocationLabel = label);
                    showOverlayToast(context, l.downloadLocationSetTo(label),
                        icon: Icons.folder_outlined);
                  }
                },
              ),
            ),
            const SizedBox(height: 8),

            if (AppPlatform.isWindows) ...[
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.open_in_new_rounded),
                  label: Text(l.openFolder),
                  onPressed: () {
                    Navigator.pop(ctx);
                    dl.openDownloadFolder();
                  },
                ),
              ),
              const SizedBox(height: 8),
            ],

            // Reset to default button
            if (dl.customDownloadUri != null || dl.customDownloadFolder != null)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.restart_alt_rounded),
                  label: Text(l.resetToDefault),
                  onPressed: () async {
                    Navigator.pop(ctx);
                    if (AppPlatform.isWindows) {
                      await dl.setCustomDownloadFolder(null);
                    } else {
                      await dl.setCustomDownloadUri(null);
                    }
                    final label = await dl.downloadLocationLabel;
                    if (mounted) {
                      setState(() => _downloadLocationLabel = label);
                      showOverlayToast(context, l.resetToDefaultStorage,
                          icon: Icons.restart_alt_rounded);
                    }
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  bool _syncUploading = false;

  /// Long-press upload from the settings row. Goes through the content check
  /// rather than forcing a push: an upload that changes nothing still bumps the
  /// file's timestamp, which wakes the other device to apply an identical copy.
  Future<void> _uploadSyncNow(AppLocalizations l) async {
    if (_syncUploading) return;
    _syncUploading = true;
    Haptics.medium();
    try {
      final result =
          await SettingsSyncService().pushIfChanged(ignoreBackoff: true);
      if (!mounted) return;
      await _refreshSyncStatus();
      if (!mounted) return;
      final message = result.ok
          ? (result.message == 'unchanged'
              ? l.syncSettingsUpToDate
              : l.syncSettingsUploaded)
          : l.syncSettingsNetworkError;
      showOverlayToast(
        context,
        message,
        icon: result.ok
            ? Icons.check_circle_outline_rounded
            : Icons.error_outline_rounded,
      );
    } finally {
      _syncUploading = false;
    }
  }

  DateTime? _syncLastAt;
  bool _syncOn = false;

  /// Live status for the settings row, so the common question - is it syncing,
  /// and when did it last manage it - is answered without opening the screen.
  String _backupSyncStatus(AppLocalizations l) {
    if (!_syncOn) return l.backupAndSyncSubtitle;
    final at = _syncLastAt;
    final status =
        at == null ? l.syncSettingsNever : l.syncSettingsLastSynced(_syncTimeAgo(l, at));
    // A long-press nobody is told about is a long-press nobody uses, and this
    // row is the only place it could be discovered.
    return '$status  ·  ${l.syncSettingsHoldToUpload}';
  }

  static String _syncTimeAgo(AppLocalizations l, DateTime dt) {
    final d = DateTime.now().difference(dt);
    if (d.inSeconds < 60) return l.justNow.toLowerCase();
    if (d.inMinutes < 60) return l.minutesAgo(d.inMinutes);
    if (d.inHours < 24) return l.hoursAgo(d.inHours);
    return l.daysAgo(d.inDays);
  }

  Future<void> _refreshSyncStatus() async {
    final on = await SettingsSyncService().getEnabled();
    final at = await SettingsSyncService().getLastSyncTime();
    if (!mounted) return;
    setState(() {
      _syncOn = on;
      _syncLastAt = at;
    });
  }

  void _showAccountSheet(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final auth = context.read<AuthProvider>();
    final lib = context.read<LibraryProvider>();
    final accounts = UserAccountService().accounts;
    final otherAccounts = accounts.where((a) =>
      !(a.serverUrl == auth.serverUrl && a.username == auth.username)
    ).toList();
    SavedAccount? activeAccount;
    for (final a in accounts) {
      if (a.serverUrl == auth.serverUrl && a.username == auth.username) {
        activeAccount = a;
        break;
      }
    }

    final shortServer = auth.serverUrl?.replaceAll(RegExp(r'^https?://'), '').replaceAll(RegExp(r'/+$'), '') ?? '';
    final userType = auth.isRoot ? l.rootAdmin : auth.isAdmin ? l.admin : l.userFallback;
    final libraryCount = lib.libraries.length;

    showAdaptiveActionMenu(
      desktopScrollWrap: false,
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: cs.surfaceContainerHigh,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            if (!ModalSurface.isDesktopOf(ctx)) Center(child: Container(margin: const EdgeInsets.only(top: 12), width: 36, height: 4,
              decoration: BoxDecoration(color: cs.onSurface.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
          // Current user info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Flexible(child: Text(auth.username ?? l.userFallback, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  overflow: TextOverflow.ellipsis)),
                const SizedBox(width: 8),
                _serverKindTag(cs, tt, auth.isBookOrbit),
              ]),
              const SizedBox(height: 6),
              Row(children: [
                Icon(Icons.dns_rounded, size: 13, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
                const SizedBox(width: 6),
                Expanded(child: Text(shortServer, style: tt.labelSmall?.copyWith(
                  color: cs.onSurfaceVariant.withValues(alpha: 0.5)), maxLines: 1, overflow: TextOverflow.ellipsis)),
                if (activeAccount != null)
                  InkResponse(
                    onTap: () { Navigator.pop(ctx); _editServerConnection(context, activeAccount!); },
                    radius: 22,
                    child: Padding(padding: const EdgeInsets.all(6),
                      child: Icon(Icons.edit_rounded, size: 18, color: cs.onSurfaceVariant.withValues(alpha: 0.7))),
                  ),
              ]),
              const SizedBox(height: 3),
              Row(children: [
                Icon(Icons.shield_rounded, size: 13, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
                const SizedBox(width: 6),
                Text(userType, style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant.withValues(alpha: 0.5))),
                const SizedBox(width: 12),
                Icon(Icons.library_books_rounded, size: 13, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
                const SizedBox(width: 6),
                Text(libraryCount == 1 ? l.libraryCountOne(libraryCount) : l.libraryCountOther(libraryCount),
                  style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant.withValues(alpha: 0.5))),
              ]),
              if (auth.serverVersion != null) ...[
                const SizedBox(height: 3),
                Row(children: [
                  Icon(Icons.info_outline_rounded, size: 13, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
                  const SizedBox(width: 6),
                  Text(l.serverVersionLabel(auth.serverVersion!), style: tt.labelSmall?.copyWith(
                    color: cs.onSurfaceVariant.withValues(alpha: 0.5))),
                ]),
              ],
            ]),
          ),
          const SizedBox(height: 12),
          Divider(height: 1, indent: 20, endIndent: 20, color: cs.onSurface.withValues(alpha: 0.06)),
          if (auth.bookOrbitSignedInWithKey)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: Row(children: [
                Icon(Icons.vpn_key_rounded, size: 20, color: cs.onSurfaceVariant),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.boAccountKeySession, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                  Text(BookOrbitApiService.keyIsReadOnly ? l.boAccountKeyReadOnly : l.boAccountKeySessionSubtitle,
                    style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                ])),
              ]),
            ),
          if (!auth.isBookOrbit || auth.canChangeBookOrbitPassword) ...[
          InkWell(
            onTap: () {
              Navigator.pop(ctx);
              Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const ChangePasswordScreen(),
              ));
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(children: [
                Icon(Icons.password_rounded, size: 20, color: cs.onSurfaceVariant),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.changePasswordTitle, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                  Text(auth.isBookOrbit ? l.boChangePasswordSubtitle : l.changePasswordSubtitle,
                    style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                ])),
                Icon(Icons.chevron_right_rounded, size: 18, color: cs.onSurfaceVariant),
              ]),
            ),
          ),
          if (!auth.isBookOrbit)
          InkWell(
            onTap: () {
              Navigator.pop(ctx);
              Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const AuthSessionsScreen(),
              ));
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(children: [
                Icon(Icons.devices_rounded, size: 20, color: cs.onSurfaceVariant),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.manageSessionsTitle, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                  Text(l.manageSessionsSubtitle, style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                ])),
                Icon(Icons.chevron_right_rounded, size: 18, color: cs.onSurfaceVariant),
              ]),
            ),
          ),
          Divider(height: 1, indent: 20, endIndent: 20, color: cs.onSurface.withValues(alpha: 0.06)),
          ],
          if (auth.bookOrbitCanMakeApiKeys) ...[
            InkWell(
              onTap: () {
                Navigator.pop(ctx);
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => const BookOrbitApiKeysScreen(),
                ));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(children: [
                  Icon(Icons.vpn_key_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(l.boApiKeysTitle, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                    Text(l.boAccountApiKeysSubtitle, style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                  ])),
                  Icon(Icons.chevron_right_rounded, size: 18, color: cs.onSurfaceVariant),
                ]),
              ),
            ),
            Divider(height: 1, indent: 20, endIndent: 20, color: cs.onSurface.withValues(alpha: 0.06)),
          ],
          if (auth.bookOrbitAdmin?.email == true) ...[
            InkWell(
              onTap: () {
                Navigator.pop(ctx);
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => const BookOrbitEmailScreen(),
                ));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(children: [
                  Icon(Icons.forward_to_inbox_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(l.boEmailTitle, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                    Text(l.boEmailSubtitle, style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                  ])),
                  Icon(Icons.chevron_right_rounded, size: 18, color: cs.onSurfaceVariant),
                ]),
              ),
            ),
            Divider(height: 1, indent: 20, endIndent: 20, color: cs.onSurface.withValues(alpha: 0.06)),
          ],
          if (auth.isBookOrbit && (_boAchievementsOn != null || _boNotificationsOn)) ...[
            if (_boNotificationsOn)
              InkWell(
                onTap: () {
                  Navigator.pop(ctx);
                  NotificationSettingsSheet.show(context);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(children: [
                    Icon(Icons.notifications_active_rounded, size: 20, color: cs.onSurfaceVariant),
                    const SizedBox(width: 14),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(l.boNotificationsSettings, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                      Text(l.boNotificationsSettingsIntro, style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                    ])),
                    Icon(Icons.chevron_right_rounded, size: 18, color: cs.onSurfaceVariant),
                  ]),
                ),
              ),
            if (_boAchievementsOn != null)
              StatefulBuilder(
                builder: (sheetContext, setSheet) {
                  Future<void> toggle(bool on) async {
                    final change = _setAchievementsOn(on);
                    setSheet(() {});
                    await change;
                    if (sheetContext.mounted) setSheet(() {});
                  }
                  return InkWell(
                    onTap: () => toggle(!(_boAchievementsOn ?? true)),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 12, 8),
                      child: Row(children: [
                        Icon(Icons.emoji_events_rounded, size: 20, color: cs.onSurfaceVariant),
                        const SizedBox(width: 14),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(l.achievementsSwitch, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                          Text(l.achievementsSwitchSubtitle, style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                        ])),
                        Switch.adaptive(value: _boAchievementsOn ?? true, onChanged: toggle),
                      ]),
                    ),
                  );
                },
              ),
            Divider(height: 1, indent: 20, endIndent: 20, color: cs.onSurface.withValues(alpha: 0.06)),
          ],
          // Other accounts
          if (otherAccounts.isNotEmpty) ...[
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              child: Align(alignment: Alignment.centerLeft,
                child: Text(l.switchAccount, style: tt.labelSmall?.copyWith(
                  color: cs.onSurfaceVariant.withValues(alpha: 0.4), fontWeight: FontWeight.w600, letterSpacing: 0.5))),
            ),
            ...otherAccounts.map((account) {
              final host = account.serverUrl
                  .replaceAll(RegExp(r'^https?://'), '')
                  .replaceAll(RegExp(r'/+$'), '');
              final shortUrl = account.backend.isBookOrbit
                  ? '$host - ${account.backend.displayName}'
                  : host;
              return InkWell(
                onTap: () { Navigator.pop(ctx); _switchAccount(context, account); },
                onLongPress: () { Navigator.pop(ctx); _accountOptions(context, account); },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(children: [
                    Icon(Icons.person_rounded, size: 20, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(account.username, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                      Text(shortUrl, style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    ])),
                    Icon(Icons.swap_horiz_rounded, size: 18, color: cs.onSurface.withValues(alpha: 0.15)),
                  ]),
                ),
              );
            }),
            const SizedBox(height: 4),
            Divider(height: 1, indent: 20, endIndent: 20, color: cs.onSurface.withValues(alpha: 0.06)),
          ],
          // Add account
          InkWell(
            onTap: () { Navigator.pop(ctx); _addAccount(context); },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(children: [
                Icon(Icons.person_add_rounded, size: 20, color: cs.primary),
                const SizedBox(width: 14),
                Text(l.addAccount, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: cs.primary)),
              ]),
            ),
          ),
          // Sign out
          InkWell(
            onTap: () { Navigator.pop(ctx); _confirmLogout(context); },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(children: [
                Icon(Icons.logout_rounded, size: 20, color: cs.error),
                const SizedBox(width: 14),
                Text(l.signOut, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: cs.error)),
              ]),
            ),
          ),
          const SizedBox(height: 12),
        ]),
        ),
      ),
    );
  }

  /// Stop any active playback and sync progress to the server before
  /// switching users, adding an account, or signing out.
  Future<void> _stopAndSyncPlayback() async {
    final player = AudioPlayerService();
    if (player.hasBook) {
      await player.pause();
      await player.stop();
    }
  }

  Future<void> _openRmabSheetFromSettings() async {
    final l = AppLocalizations.of(context)!;
    final isAdmin = context.read<AuthProvider>().isAdmin;
    final result =
        await showRmabConfigSheet(context, isAdminContext: isAdmin);
    if (!mounted || result == null) return;
    if (result.changed || result.disconnected) {
      final base = await ScopedPrefs.getString(kRmabBaseUrlKey);
      final token = await ScopedPrefs.getString(kRmabApiTokenKey);
      if (!mounted) return;
      setState(() {
        _rmabBaseUrl = base;
        _rmabApiToken = token;
      });
      showOverlayToast(
        context,
        result.disconnected
            ? l.rmabConfigDisconnectedSnackbar
            : l.rmabConfigSavedSnackbar,
        icon: result.disconnected
            ? Icons.link_off_rounded
            : Icons.check_circle_outline_rounded,
      );
    }
  }

  void _confirmLogout(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.logout_rounded),
        title: Text(l.logOutTitle),
        content: Text(l.logOutContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l.stay),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await _stopAndSyncPlayback();
              if (context.mounted) {
                await context.read<AuthProvider>().logout(
                  keepServer: true,
                  revokeServerSession: true,
                );
              }
            },
            style: FilledButton.styleFrom(backgroundColor: cs.error),
            child: Text(l.signOut),
          ),
        ],
      ),
    );
  }

  Future<void> _addAccount(
    BuildContext context, {
    SavedAccount? prefillAccount,
  }) async {
    // Stop playback and sync before navigating to login
    await _stopAndSyncPlayback();
    if (!context.mounted) return;
    final currentServer = context.read<AuthProvider>().serverUrl;
    // Navigate to login screen as a pushed route (not replacing current)
    await Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder: (_) => LoginScreen(
          prefillAccount: prefillAccount,
          prefillServerUrl: prefillAccount == null ? currentServer : null,
        ),
      ),
    );
    // After login, refresh the library for the newly active account
    if (!context.mounted) return;
    final auth = context.read<AuthProvider>();
    final lib = context.read<LibraryProvider>();
    if (auth.isAuthenticated) {
      lib.updateAuth(auth);
      await lib.refresh();
      if (context.mounted) AppShell.goToAbsorbingGlobal();
    }
  }

  /// Long-press menu for a saved (non-active) account: edit its server
  /// address or remove it.
  void _accountOptions(BuildContext context, SavedAccount account) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    showAppSheet(
      context: context,
      backgroundColor: cs.surfaceContainerHigh,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(child: Column(mainAxisSize: MainAxisSize.min, children: [
        const SizedBox(height: 10),
        Center(child: Container(width: 36, height: 4,
          decoration: BoxDecoration(color: cs.onSurface.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(2)))),
        const SizedBox(height: 8),
        ListTile(
          leading: Icon(Icons.dns_rounded, color: cs.onSurfaceVariant),
          title: Text(l.editServerConnectionAction),
          onTap: () { Navigator.pop(ctx); _editServerConnection(context, account); }),
        ListTile(
          leading: Icon(Icons.delete_outline_rounded, color: cs.error),
          title: Text(l.removeAccountAction, style: TextStyle(color: cs.error)),
          onTap: () { Navigator.pop(ctx); _removeAccount(context, account); }),
        const SizedBox(height: 8),
      ])),
    );
  }

  /// Edit the URL and custom proxy headers for one saved account without
  /// losing its scoped data.
  Future<void> _editServerConnection(
      BuildContext context, SavedAccount account) async {
    final l = AppLocalizations.of(context)!;
    final result = await showDialog<ServerConnectionSettings>(
      context: context,
      builder: (_) => ServerConnectionEditor(
        username: account.username,
        serverUrl: account.serverUrl,
        customHeaders: account.customHeaders,
      ),
    );
    if (result == null || !context.mounted) return;

    final auth = context.read<AuthProvider>();
    final wasActive = account.serverUrl == auth.serverUrl &&
        account.username == auth.username;
    final ok = await auth.editServerConnection(
      account,
      result.serverUrl,
      result.customHeaders,
    );
    if (!context.mounted) return;
    if (ok && wasActive) context.read<LibraryProvider>().refresh();
    setState(() {});
    showOverlayToast(
      context,
      ok
          ? l.editServerConnectionUpdated
          : l.editServerConnectionFailed,
      icon: ok
          ? Icons.check_circle_outline_rounded
          : Icons.error_outline_rounded,
    );
  }

  void _removeAccount(BuildContext context, SavedAccount account) async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.removeAccountTitle),
        content: Text(l.removeAccountContent(
          account.username,
          account.serverUrl.replaceAll(RegExp(r'^https?://'), ''),
        )),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel)),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error),
            child: Text(l.remove)),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await UserAccountService().removeAccount(account.serverUrl, account.username);
    if (context.mounted) setState(() {});
  }

  void _switchAccount(BuildContext context, SavedAccount account) async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.switchAccountTitle),
        content: Text(l.switchAccountContent(
          account.username,
          account.serverUrl.replaceAll(RegExp(r'^https?://'), ''),
        )),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel)),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.switchButton)),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    if (account.token.isEmpty) {
      await _addAccount(context, prefillAccount: account);
      return;
    }

    final auth = context.read<AuthProvider>();
    final lib = context.read<LibraryProvider>();
    auth.beginAccountSwitch();
    try {
      // The startup view is visible now, so none of the previous account's
      // Settings or Stats state remains on screen during the transition.
      await _stopAndSyncPlayback();
      final switched = await auth.switchToAccount(account);
      if (!switched) return;

      // Re-init the library provider with the new user and keep the startup
      // view up until its first account-specific data refresh completes.
      lib.updateAuth(auth);
      await lib.waitForActiveAccountReady();
    } finally {
      auth.finishAccountSwitch();
    }
  }
}

/// The kind of server the account is on, spelled to show where the app's
/// name comes from: ABS and orb, or abs and BookOrbit's ORB.
Widget _serverKindTag(ColorScheme cs, TextTheme tt, bool bookOrbit) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: cs.onSurface.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        bookOrbit ? 'absORB' : 'ABSorb',
        style: tt.labelSmall?.copyWith(
          color: cs.onSurfaceVariant,
          fontWeight: FontWeight.w600,
          fontSize: 9,
          letterSpacing: 0.4,
        ),
      ),
    );
