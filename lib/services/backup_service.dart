import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../utils/episode_key.dart';
import '../widgets/reduce_motion.dart';
import '../widgets/nav_hold_options.dart'
    show navHoldTabs, navHoldPrefKey, navHoldMenuPrefKey;
import 'audio_player_service.dart';
import 'reader_font_service.dart';
import 'saved_words.dart';
import 'scoped_prefs.dart';
import 'sleep_timer_service.dart';
import 'user_account_service.dart';

class BackupService {
  static Future<Map<String, dynamic>> exportSettings({
    required bool includeAccounts,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final pkgInfo = await PackageInfo.fromPlatform();

    // PlayerSettings (all scoped per-user now)
    final settings = <String, dynamic>{
      'defaultSpeed': await PlayerSettings.getDefaultSpeed(),
      'wifiOnlyDownloads': await PlayerSettings.getWifiOnlyDownloads(),
      'queueMode': await PlayerSettings.getQueueMode(),
      'bookQueueMode': await PlayerSettings.getBookQueueMode(),
      'podcastQueueMode': await PlayerSettings.getPodcastQueueMode(),
      // Legacy keys for backward compat with older app versions
      'autoPlayNextBook': (await PlayerSettings.getQueueMode()) == 'auto_next',
      'autoPlayNextPodcast': (await PlayerSettings.getQueueMode()) == 'auto_next',
      'cardScrubberMode': (await PlayerSettings.getCardScrubberMode()).name,
      'showBookSlider': await PlayerSettings.getShowBookSlider(),
      'speedAdjustedTime': await PlayerSettings.getSpeedAdjustedTime(),
      'keepScreenOnPlayer': await PlayerSettings.getKeepScreenOnInPlayer(),
      'keepScreenOnCarMode': await PlayerSettings.getKeepScreenOnInCarMode(),
      'forwardSkip': await PlayerSettings.getForwardSkip(),
      'backSkip': await PlayerSettings.getBackSkip(),
      'longSkipButtons': await PlayerSettings.getLongSkipButtons(),
      'longForwardSkip': await PlayerSettings.getLongForwardSkip(),
      'longBackSkip': await PlayerSettings.getLongBackSkip(),
      'shakeMode': await PlayerSettings.getShakeMode(),
      'sleepButtonMode': await PlayerSettings.getSleepButtonMode(),
      'shakeAddMinutes': await PlayerSettings.getShakeAddMinutes(),
      'shakeSensitivity': await PlayerSettings.getShakeSensitivity(),
      'resetSleepOnPause': await PlayerSettings.getResetSleepOnPause(),
      'sleepFadeOut': await PlayerSettings.getSleepFadeOut(),
      'sleepFadeDuration': await PlayerSettings.getSleepFadeDuration(),
      'sleepChime': await PlayerSettings.getSleepChime(),
      'sleepChimeVolume': await PlayerSettings.getSleepChimeVolume(),
      'hideEbookOnly': await PlayerSettings.getHideEbookOnly(),
      'homeCardsOpenDetails': await PlayerSettings.getHomeCardsOpenDetails(),
      'collapseSeries': await PlayerSettings.getCollapseSeries(),
      'librarySort': await PlayerSettings.getLibrarySort(),
      'librarySortAsc': await PlayerSettings.getLibrarySortAsc(),
      'libraryFilter': await PlayerSettings.getLibraryFilter(),
      'libraryGenreFilter': await PlayerSettings.getLibraryGenreFilter(),
      'podcastSort': await PlayerSettings.getPodcastSort(),
      'podcastSortAsc': await PlayerSettings.getPodcastSortAsc(),
      'showGoodreadsButton': await PlayerSettings.getShowGoodreadsButton(),
      'loggingEnabled': await PlayerSettings.getLoggingEnabled(),
      'fullScreenPlayer': await PlayerSettings.getFullScreenPlayer(),
      'themeMode': await PlayerSettings.getThemeMode(),
      'cardButtonOrder': await PlayerSettings.getCardButtonOrderForBackup(),
      'rollingDownloadCount': await PlayerSettings.getRollingDownloadCount(),
      'rollingDownloadDeleteFinished': await PlayerSettings.getRollingDownloadDeleteFinished(),
      'deleteFinishedElsewhere': await PlayerSettings.getDeleteFinishedElsewhere(),
      'queueAutoDownload': await PlayerSettings.getQueueAutoDownload(),
      'mergeAbsorbingLibraries': await PlayerSettings.getMergeAbsorbingLibrariesRaw(),
      'podcastTabEnabled': await PlayerSettings.getPodcastTabEnabled(),
      'statsTabShown': await PlayerSettings.getStatsTabShown(),
      'podcastTabLibraryId': await PlayerSettings.getPodcastTabLibraryId(),
      'episodeNotifIntervalMinutes': await PlayerSettings.getEpisodeNotifIntervalMinutes(),
      'maxConcurrentDownloads': await PlayerSettings.getMaxConcurrentDownloads(),
      'colorSource': await PlayerSettings.getColorSource(),
      'flatBackground': await PlayerSettings.getFlatBackground(),
      'tonalBackground': await PlayerSettings.getTonalBackground(),
      'tonalStrength': await PlayerSettings.getTonalStrength(),
      'manualSeedColor': await PlayerSettings.getManualSeedColor(),
      'manualSeedWallpaper': await PlayerSettings.getManualSeedWallpaper(),
      'gradientIntensity': await PlayerSettings.getGradientIntensity(),
      'useColorEverywhere': await PlayerSettings.getUseColorEverywhere(),
      'trueCoverColors': await PlayerSettings.getTrueCoverColors(),
      'motionLevel': (await PlayerSettings.getMotionLevel()).name,
      'snappyTransitions': await PlayerSettings.getMotionLevel() == MotionLevel.off,
      'haptics': await PlayerSettings.getHaptics(),
      'bookmarkSort': await PlayerSettings.getBookmarkSort(),
      'autoDownloadOnStream': await PlayerSettings.getAutoDownloadOnStream(),
      'notificationChapterProgress': await PlayerSettings.getNotificationChapterProgress(),
      'nowPlayingLayout': await PlayerSettings.getNowPlayingLayout(),
      'sleepTimerMinutes': await PlayerSettings.getSleepTimerMinutes(),
      'sleepTimerChapters': await PlayerSettings.getSleepTimerChapters(),
      'streamingCacheSizeMb': await PlayerSettings.getStreamingCacheSizeMb(),
      'seriesSort': await PlayerSettings.getSeriesSort(),
      'seriesSortAsc': await PlayerSettings.getSeriesSortAsc(),
      'authorSort': await PlayerSettings.getAuthorSort(),
      'authorSortAsc': await PlayerSettings.getAuthorSortAsc(),
      'trustAllCerts': await PlayerSettings.getTrustAllCerts(),
      'localServerEnabled': await PlayerSettings.getLocalServerEnabled(),
      'localServerUrl': await PlayerSettings.getLocalServerUrl(),
      'startScreen': await PlayerSettings.getStartScreen(),
      'cardButtonVisibleCount': await PlayerSettings.getCardButtonVisibleCount(),
      'cardIconsOnly': await PlayerSettings.getCardIconsOnly(),
      'cardSingleRow': await PlayerSettings.getCardSingleRow(),
      'cardMoreInline': await PlayerSettings.getCardMoreInline(),
      'rectangleCovers': await PlayerSettings.getRectangleCovers(),
      'coverSize': await PlayerSettings.getCoverSize(),
      'cardButtonFill': await PlayerSettings.getCardButtonFill(),
      'cardButtonShape': await PlayerSettings.getCardButtonShape(),
      'bookBarChapterMarks': await PlayerSettings.getBookBarChapterMarks(),
      'chapterButtonsOnBar': await PlayerSettings.getChapterButtonsOnBar(),
      'cardTitleUnderCover': await PlayerSettings.getCardTitleUnderCover(),
      'cardControlShapes': await PlayerSettings.getCardControlShapes(),
      'coverPlayButton': await PlayerSettings.getCoverPlayButton(),
      'whenFinished': await PlayerSettings.getWhenFinished(),
      'sleepRewindSeconds': await PlayerSettings.getSleepRewindSeconds(),
      'sleepTimerTab': await PlayerSettings.getSleepTimerTab(),
      'sheetGridView': await PlayerSettings.getSheetGridView(),
      'libraryListView': await PlayerSettings.getLibraryListView(),
      'libraryRows': await PlayerSettings.getLibraryRows(),
      'libraryAlphabetBar': await PlayerSettings.getLibraryAlphabetBar(),
      'libraryShelfRows': await PlayerSettings.getLibraryShelfRows(),
      'sheetCollapseSeries': await PlayerSettings.getSheetCollapseSeries(),
      'skipChapterBarrier': await PlayerSettings.getSkipChapterBarrier(),
      'audibleRegion': await PlayerSettings.getAudibleRegion(),
      'upcomingReleasesSortByDate': await PlayerSettings.getUpcomingReleasesSortByDate(),
      'upcomingFinishedAfterYears': await PlayerSettings.getUpcomingFinishedAfterYears(),
      'libraryTagFilter': await PlayerSettings.getLibraryTagFilter(),
      'librarySeriesFilter': await PlayerSettings.getLibrarySeriesFilter(),
      'narratorSort': await PlayerSettings.getNarratorSort(),
      'narratorSortAsc': await PlayerSettings.getNarratorSortAsc(),
      'classicWording': await PlayerSettings.getClassicWording(),
      'sectionGridView': await PlayerSettings.getSectionGridView(),
      'collapseBookSeries': await PlayerSettings.getCollapseBookSeries(),
      'showExplicitBadge': await PlayerSettings.getShowExplicitBadge(),
      'showEbookBadge': await PlayerSettings.getShowEbookBadge(),
      'includePreReleases': await PlayerSettings.getIncludePreReleases(),
      'language': await PlayerSettings.getLanguage(),
      'showUpNextLabel': await PlayerSettings.getShowUpNextLabel(),
      'queuePlaylistId': await PlayerSettings.getQueuePlaylistId(),
      'queueCollectionId': await PlayerSettings.getQueueCollectionId(),
      'queueCollectionName': await PlayerSettings.getQueueCollectionName(),
      'coverSeedColor': await PlayerSettings.getCoverSeedColor(),
      'speedPresets': await PlayerSettings.getSpeedPresets(),
      'cardBackground': await PlayerSettings.getCardBackgroundRaw(),
      'cardMotion': await PlayerSettings.getCardMotionRaw(),
      'lockSeekBar': await PlayerSettings.getLockSeekBar(),
      'mediaControlsSpeedBookmark': await PlayerSettings.getMediaControlsSpeedBookmark(),
      'progressTextScale': await PlayerSettings.getProgressTextScale(),
      'lockPortrait': await PlayerSettings.getLockPortrait(),
      'autoSeriesDownloadDefault': await PlayerSettings.getAutoSeriesDownloadDefault(),
      'autoShowDownloadDefault': await PlayerSettings.getAutoShowDownloadDefault(),
      'statsGoalDailyMinutes': await PlayerSettings.getStatsGoalMinutesFor('daily'),
      'statsGoalWeeklyMinutes': await PlayerSettings.getStatsGoalMinutesFor('weekly'),
      'statsGoalMonthlyMinutes': await PlayerSettings.getStatsGoalMinutesFor('monthly'),
      'statsBookGoal': await PlayerSettings.getStatsBookGoal(),
      'statsWeekStart': await PlayerSettings.getStatsWeekStart(),
      'statsChartStyle': await PlayerSettings.getStatsChartStyle(),
      'statsChartRange': await PlayerSettings.getStatsChartRange(),
      'statsSectionOrder': await PlayerSettings.getStatsSectionOrder(),
      'statsHiddenSections': await PlayerSettings.getStatsHiddenSections(),
      'materialExpressive': await PlayerSettings.getMaterialExpressive(),
      'liquidGlassNav': await PlayerSettings.getLiquidGlassNav(),
      'cardSwipeStyle': await PlayerSettings.getCardSwipeStyle(),
      'bookshelfCoverSize': await PlayerSettings.getBookshelfCoverSize(),
      'showAudibleRating': await PlayerSettings.getShowAudibleRating(),
      'showSubtitles': await PlayerSettings.getShowSubtitles(),
      'keepPlayingWithOtherApps': await PlayerSettings.getKeepPlayingWithOtherApps(),
      'duckBriefInterruptions': await PlayerSettings.getDuckBriefInterruptions(),
      'autoplayOnCarConnect': await PlayerSettings.getAutoplayOnCarConnect(),
      'castThroughPhone': await PlayerSettings.getCastThroughPhone(),
      'mp3IndexSeeking': await PlayerSettings.getMp3IndexSeeking(),
      'deleteFromFileSystem': await PlayerSettings.getDeleteFromFileSystem(),
      'carBookSort': await PlayerSettings.getCarBookSort(),
      'carBookSortReverse': await PlayerSettings.getCarBookSortReverse(),
      'carPodcastSort': await PlayerSettings.getCarPodcastSort(),
      'carEpisodesOldestFirst': await PlayerSettings.getCarEpisodesOldestFirst(),
      'carGroupContinue': await PlayerSettings.getCarGroupContinue(),
      'listsSort': await PlayerSettings.getListsSort(),
      'listsSortAsc': await PlayerSettings.getListsSortAsc(),
      'libraryTab': await PlayerSettings.getLibraryTab(),
      'podcastView': await PlayerSettings.getPodcastView(),
      'syncReadingListening': await PlayerSettings.getSyncReadingListening(),
      'findInAudiobookAfter': await PlayerSettings.getFindInAudiobookAfter(),
      'readAlongColor': await PlayerSettings.getReadAlongColor(),
      'readAlongMode': await PlayerSettings.getReadAlongMode(),
      'readAlongStyle': await PlayerSettings.getReadAlongStyle(),
      'widgetColors': await PlayerSettings.getWidgetColors(),
      'readAlongAsReading': await PlayerSettings.getReadAlongAsReading(),
      'lyricsFontSize': await PlayerSettings.getLyricsFontSize(),
      'readAlongInReader': await PlayerSettings.getReadAlongInReader(),
      'transcriptionEnabled': await PlayerSettings.getTranscriptionEnabled(),
      'transcriptionWindowSeconds': await PlayerSettings.getTranscriptionWindowSeconds(),
      'transcriptOffset': await PlayerSettings.getTranscriptOffsetMs(bluetooth: false),
      'transcriptOffsetBt': await PlayerSettings.getTranscriptOffsetMs(bluetooth: true),
      'ereaderAutoScrollWpm': await PlayerSettings.getEreaderAutoScrollWpm(),
      'ereaderAutoScrollSleepMinutes': await PlayerSettings.getEreaderAutoScrollSleepMinutes(),
      'ereaderTranslateWith': await PlayerSettings.getEreaderTranslateWith(),
      'statsTimeSaved': await PlayerSettings.getStatsTimeSaved(),
      'statsTimeSavedSince': (await PlayerSettings.getStatsTimeSavedSince())?.millisecondsSinceEpoch,
    };

    // AutoRewind (scoped)
    final rewind = await AutoRewindSettings.load();
    final autoRewind = <String, dynamic>{
      'enabled': rewind.enabled,
      'min': rewind.minRewind,
      'max': rewind.maxRewind,
      'delay': rewind.activationDelay,
      'chapterBarrier': rewind.chapterBarrier,
      'sessionStartRewind': rewind.sessionStartRewind,
    };

    // AutoSleep (scoped)
    final sleep = await AutoSleepSettings.load();
    final autoSleep = <String, dynamic>{
      'enabled': sleep.enabled,
      'startHour': sleep.startHour,
      'startMinute': sleep.startMinute,
      'endHour': sleep.endHour,
      'endMinute': sleep.endMinute,
      'durationMinutes': sleep.durationMinutes,
    };

    // Equalizer (scoped)
    final equalizer = <String, dynamic>{
      'enabled': await ScopedPrefs.getBool('eq_enabled') ?? false,
      'preset': await ScopedPrefs.getString('eq_preset') ?? 'flat',
      'bassBoost': await ScopedPrefs.getDouble('eq_bassBoost') ?? 0.0,
      'virtualizer': await ScopedPrefs.getDouble('eq_virtualizer') ?? 0.0,
      'loudnessGain': await ScopedPrefs.getDouble('eq_loudnessGain') ?? 0.0,
      'bands': await ScopedPrefs.getString('eq_bands'),
      'mono': await ScopedPrefs.getBool('eq_mono') ?? false,
      'skipSilence': await ScopedPrefs.getBool('eq_skipSilence') ?? false,
      'perItem': await ScopedPrefs.getBool('eq_perItem') ?? false,
    };

    // Per-book speeds (scoped - scan scoped keys)
    final bookSpeeds = <String, double>{};
    final scope = UserAccountService().activeScopeKey;
    final speedPrefix = scope.isNotEmpty ? '$scope:bookSpeed_' : 'bookSpeed_';
    for (final key in prefs.getKeys()) {
      if (key.startsWith(speedPrefix)) {
        final itemId = key.substring(speedPrefix.length);
        // Read loosely: the browser store hands a whole number back as an int.
        final speed = prefs.get(key);
        if (speed is num) bookSpeeds[itemId] = speed.toDouble();
      }
    }

    // Per-book sleep timer rewind (scoped)
    final bookSleepRewinds = <String, int>{};
    final sleepRewindPrefix = scope.isNotEmpty ? '$scope:sleepRewind_' : 'sleepRewind_';
    for (final key in prefs.getKeys()) {
      if (key.startsWith(sleepRewindPrefix)) {
        final seconds = prefs.getInt(key);
        if (seconds != null) bookSleepRewinds[key.substring(sleepRewindPrefix.length)] = seconds;
      }
    }

    // Offline mode (global)
    final offlineMode = prefs.getBool('manual_offline_mode') ?? false;

    // Notes for current account (scoped)
    final notes = <String, String>{};
    final notesPrefix = scope.isNotEmpty ? '$scope:notes_' : 'notes_';
    for (final key in prefs.getKeys()) {
      if (key.startsWith(notesPrefix)) {
        final itemId = key.substring(notesPrefix.length);
        final value = prefs.getString(key);
        if (value != null && value.isNotEmpty) notes[itemId] = value;
      }
    }

    // Saved ebooks (scoped)
    final savedEbooks = await ScopedPrefs.getStringList('saved_ebooks');

    // Rolling download series (scoped). The id set carries no type, so the
    // companion name map has to come along or the auto-download list restores
    // as a column of unnamed ids until the caches happen to repopulate.
    final rollingDownloadSeries = await ScopedPrefs.getStringList('rolling_download_series');
    final rollingDownloadSourceNames =
        await ScopedPrefs.getString('rolling_download_source_names');

    // Upcoming-scan per-series overrides + removed-books list (scoped)
    final upcomingAlwaysScan = await ScopedPrefs.getStringList('upcoming_always_scan_series');
    final upcomingNeverScan = await ScopedPrefs.getStringList('upcoming_never_scan_series');
    final upcomingIgnoredBooks = await ScopedPrefs.getString('upcomingReleasesIgnoredBooks');

    // Podcast subscriptions + manually-curated Absorbing list (scoped)
    final subscribedPodcasts = await ScopedPrefs.getStringList('subscribed_podcasts');
    final absorbingManualAdds = await ScopedPrefs.getStringList('absorbing_manual_adds');
    final absorbingFinishedManualAdds =
        await ScopedPrefs.getStringList('absorbing_finished_manual_adds');
    final absorbingManualRemoves = await ScopedPrefs.getStringList('absorbing_manual_removes');
    final absorbingOrder = await ScopedPrefs.getStringList('absorbing_seen_ids');
    // Books hidden from the local "finished this year" count and list
    final yearHiddenIds = await ScopedPrefs.getStringList('year_hidden_ids');

    // Pending offline state (scoped) - server hasn't received these yet
    final pendingSyncs = await ScopedPrefs.getStringList('pending_syncs');
    final pendingOfflineListening = await ScopedPrefs.getStringList('pending_offline_listening');
    final bookmarksPendingCreates = await ScopedPrefs.getString('bookmarks_pending_creates');
    final bookmarksPendingDeletes = await ScopedPrefs.getString('bookmarks_pending_deletes');
    final pendingEbookProgress = await ScopedPrefs.getString('pending_ebook_progress');

    // Offline listening accumulators (scoped) - keyed by itemId
    final offlineListening = <String, int>{};
    final offlinePrefix = scope.isNotEmpty ? '$scope:offline_listening_' : 'offline_listening_';
    for (final key in prefs.getKeys()) {
      if (key.startsWith(offlinePrefix)) {
        final itemId = key.substring(offlinePrefix.length);
        final seconds = prefs.getInt(key);
        if (seconds != null && seconds > 0) offlineListening[itemId] = seconds;
      }
    }

    // RMAB integration config (scoped)
    final rmab = <String, dynamic>{
      'baseUrl': await ScopedPrefs.getString('rmab_base_url'),
      'apiToken': await ScopedPrefs.getString('rmab_api_token'),
      'legacyUrl': await ScopedPrefs.getString('rmab_url'),
      'customHeaders': await ScopedPrefs.getString('rmab_custom_headers'),
    };

    // Home screen layout per library (scoped, keyed by libraryId)
    final homeLayouts = <String, Map<String, List<String>>>{};
    final scopePrefix = scope.isNotEmpty ? '$scope:' : '';
    void collectHome(String shortPrefix, String bucket) {
      final fullPrefix = '$scopePrefix$shortPrefix';
      for (final key in prefs.getKeys()) {
        if (!key.startsWith(fullPrefix)) continue;
        final libId = key.substring(fullPrefix.length);
        final list = prefs.getStringList(key);
        if (list == null) continue;
        homeLayouts.putIfAbsent(libId, () => {})[bucket] = list;
      }
    }
    collectHome('home_section_order_', 'order');
    collectHome('home_hidden_sections_', 'hidden');
    collectHome('home_genre_sections_', 'genres');

    final librarySettings = <String, Map<String, dynamic>>{};
    void collectLibrarySetting(String shortPrefix, String field) {
      final fullPrefix = '$scopePrefix$shortPrefix';
      for (final key in prefs.getKeys()) {
        if (!key.startsWith(fullPrefix)) continue;
        final libraryId = key.substring(fullPrefix.length);
        final value = prefs.get(key);
        if (value is! String && value is! int && value is! double) continue;
        librarySettings.putIfAbsent(libraryId, () => {})[field] = value;
      }
    }
    collectLibrarySetting('rectangleCovers_', 'coverShape');
    collectLibrarySetting('skipOverrideForward_', 'skipForward');
    collectLibrarySetting('skipOverrideBack_', 'skipBack');
    collectLibrarySetting('speedOverride_', 'speed');
    collectLibrarySetting('showSubtitles_', 'showSubtitles');

    // Per-item metadata overrides (scoped, keyed by itemId)
    final metadataOverrides = <String, String>{};
    final metaPrefix = '${scopePrefix}metadata_override_';
    for (final key in prefs.getKeys()) {
      if (!key.startsWith(metaPrefix)) continue;
      final itemId = key.substring(metaPrefix.length);
      final value = prefs.getString(key);
      if (value != null && value.isNotEmpty) metadataOverrides[itemId] = value;
    }

    // Podcast bookmarks (scoped, keyed 'showId-episodeId'). An ABS bookmark
    // has no episode id, so these never go to the server - the backup is the
    // only way they reach another device. Book bookmarks are left out: they
    // round-trip through ABS already.
    final podcastBookmarks = <String, List<String>>{};
    final bookmarkPrefix = '${scopePrefix}bookmarks_';
    for (final key in prefs.getKeys()) {
      if (!key.startsWith(bookmarkPrefix)) continue;
      final itemKey = key.substring(bookmarkPrefix.length);
      if (!isEpisodeKey(itemKey)) continue;
      final List<String> stored;
      try {
        stored = prefs.getStringList(key) ?? const [];
      } catch (_) {
        continue; // the pending-create/delete keys are Strings, not lists
      }
      if (stored.isNotEmpty) podcastBookmarks[itemKey] = stored;
    }

    // Ebook annotations (scoped, keyed by itemId). Highlights, bookmarks and
    // their notes live only on-device (ABS has no ebook annotation API), so
    // the backup is their only way to survive a reinstall.
    final savedWords = await ScopedPrefs.getString(SavedWords.prefsKey);
    final ebookAnnotations = <String, String>{};
    final annotPrefix = '${scopePrefix}ebook_annotations_';
    for (final key in prefs.getKeys()) {
      if (!key.startsWith(annotPrefix)) continue;
      final itemId = key.substring(annotPrefix.length);
      final value = prefs.getString(key);
      if (value != null && value.isNotEmpty) ebookAnnotations[itemId] = value;
    }

    // E-reader appearance + behavior (scoped)
    final ereader = <String, dynamic>{
      'fontSize': await ScopedPrefs.getInt('ereader_fontSize'),
      'lineHeight': await ScopedPrefs.getDouble('ereader_lineHeight'),
      'alignLeft': await ScopedPrefs.getBool('ereader_alignLeft'),
      'marginH': await ScopedPrefs.getInt('ereader_margin_h'),
      'marginV': await ScopedPrefs.getInt('ereader_margin_v'),
      'spread': await ScopedPrefs.getInt('ereader_spread'),
      'theme': await ScopedPrefs.getString('ereader_theme'),
      'font': await ScopedPrefs.getString('ereader_font'),
      'barAction': await ScopedPrefs.getString('ereader_bar_action'),
      'volumeNav': await PlayerSettings.getEreaderVolumeNav(),
      'volumeNavWhilePlaying': await PlayerSettings.getEreaderVolumeNavWhilePlaying(),
    };

    // Nav-tab hold shortcuts (scoped): one entry per tab plus the arrangement
    // of the hold menu. A shortcut that means nothing on the receiving device
    // (an admin page, ReadMeABook) is filtered out when the menu is drawn, so
    // travelling is safe.
    final navHold = <String, dynamic>{};
    for (final tab in navHoldTabs) {
      final v = await ScopedPrefs.getString(navHoldPrefKey(tab));
      if (v != null && v.isNotEmpty) navHold[tab] = v;
    }
    final navHoldMenu = await ScopedPrefs.getString(navHoldMenuPrefKey);
    if (navHoldMenu != null && navHoldMenu.isNotEmpty) {
      navHold['menuIds'] = navHoldMenu;
    }

    // Per-podcast UI prefs (GLOBAL, not scoped - keyed by itemId)
    final podcastPrefs = <String, Map<String, dynamic>>{};
    void collectPodcast(String prefix, String bucket, Object? Function(String) read) {
      for (final key in prefs.getKeys()) {
        if (!key.startsWith(prefix)) continue;
        final itemId = key.substring(prefix.length);
        final value = read(key);
        if (value == null) continue;
        podcastPrefs.putIfAbsent(itemId, () => {})[bucket] = value;
      }
    }
    collectPodcast('podcast_sort_newest_', 'sortNewest', (k) => prefs.getBool(k));
    collectPodcast('podcast_sort_mode_', 'sortMode', (k) => prefs.getString(k));
    collectPodcast('podcast_hide_finished_', 'hideFinished', (k) => prefs.getBool(k));
    collectPodcast('podcast_advance_dir_', 'advanceDir', (k) => prefs.getString(k));
    collectPodcast('podcast_new_ep_pos_', 'newEpisodePosition', (k) => prefs.getString(k));

    // Custom download path (GLOBAL)
    final customDownloadPath = prefs.getString('custom_download_path');

    // Settings-sync setup (scoped). This lives in the backup file but never in
    // the synced payload itself - a sync config that synced itself would be
    // circular, and the point of putting it here is that restoring a backup on
    // a second phone leaves the two already keeping each other in step.
    //
    // The WebDAV password rides with `includeAccounts` for the same reason the
    // server tokens do: a settings-only backup is a file people hand around,
    // and it should not carry the key to their Nextcloud.
    final settingsSync = <String, dynamic>{
      'url': await ScopedPrefs.getString('settingsSyncUrl'),
      'username': await ScopedPrefs.getString('settingsSyncUser'),
      'headers': await ScopedPrefs.getString('settingsSyncHeaders'),
      'enabled': await ScopedPrefs.getBool('settingsSyncEnabled'),
      // Where the settings are kept: a WebDAV folder, or the Absorb companion
      // on the server's own address.
      'target': await ScopedPrefs.getString('settingsSyncTarget'),
      'includeRmab': await ScopedPrefs.getBool('settingsSyncIncludeRmab'),
      if (includeAccounts)
        'password': await ScopedPrefs.getString('settingsSyncPass'),
    }..removeWhere((_, v) => v == null);

    // Accounts & custom headers (optional - contain auth data)
    List<Map<String, dynamic>>? accounts;
    Map<String, String>? customHeaders;
    if (includeAccounts) {
      accounts = UserAccountService()
          .accounts
          .map((a) => a.toJson())
          .toList();
      final headersJson = prefs.getString('custom_headers');
      if (headersJson != null) {
        try {
          customHeaders = Map<String, String>.from(jsonDecode(headersJson) as Map);
        } catch (_) {}
      }
    }

    return {
      'version': 3,
      'createdAt': DateTime.now().toIso8601String(),
      'appVersion': pkgInfo.version,
      'settings': settings,
      'autoRewind': autoRewind,
      'autoSleep': autoSleep,
      'equalizer': equalizer,
      'bookSpeeds': bookSpeeds,
      if (bookSleepRewinds.isNotEmpty) 'bookSleepRewinds': bookSleepRewinds,
      'offlineMode': offlineMode,
      'notes': notes,
      'savedEbooks': savedEbooks,
      'rollingDownloadSeries': rollingDownloadSeries,
      if (rollingDownloadSourceNames != null &&
          rollingDownloadSourceNames.isNotEmpty)
        'rollingDownloadSourceNames': rollingDownloadSourceNames,
      'upcomingAlwaysScan': upcomingAlwaysScan,
      'upcomingNeverScan': upcomingNeverScan,
      if (upcomingIgnoredBooks != null && upcomingIgnoredBooks.isNotEmpty)
        'upcomingIgnoredBooks': upcomingIgnoredBooks,
      'subscribedPodcasts': subscribedPodcasts,
      'absorbingManualAdds': absorbingManualAdds,
      'absorbingFinishedManualAdds': absorbingFinishedManualAdds,
      'absorbingManualRemoves': absorbingManualRemoves,
      // Only when there is one: an empty list from a device that has not
      // loaded its shelf yet must not wipe the order everywhere else.
      if (absorbingOrder.isNotEmpty) 'absorbingOrder': absorbingOrder,
      'yearHiddenIds': yearHiddenIds,
      'pendingSyncs': pendingSyncs,
      'pendingOfflineListening': pendingOfflineListening,
      'bookmarksPendingCreates': bookmarksPendingCreates,
      'bookmarksPendingDeletes': bookmarksPendingDeletes,
      'pendingEbookProgress': pendingEbookProgress,
      'offlineListening': offlineListening,
      'rmab': rmab,
      'homeLayouts': homeLayouts,
      'librarySettings': librarySettings,
      'metadataOverrides': metadataOverrides,
      'ebookAnnotations': ebookAnnotations,
      'podcastBookmarks': podcastBookmarks,
      if (savedWords != null) 'savedWords': savedWords,
      'ereader': ereader,
      if (navHold.isNotEmpty) 'navHold': navHold,
      'podcastPrefs': podcastPrefs,
      'customDownloadPath': customDownloadPath,
      if (settingsSync.isNotEmpty) 'settingsSync': settingsSync,
      'accounts': accounts,
      // Which of them everything above belongs to. It is not always the
      // first: switching accounts leaves the list in sign-in order.
      if (accounts != null && scope.isNotEmpty) 'activeAccount': scope,
      'customHeaders': customHeaders,
    };
  }

  /// Build a minimal setup file for provisioning a new user: a single account
  /// whose token is an API key minted for them, plus any custom headers needed
  /// to reach the server. Importing it from the login screen signs them in.
  /// The token has no refresh counterpart, so it is flagged legacy and used as
  /// a standing bearer key.
  static Future<Map<String, dynamic>> buildSetupFile({
    required String serverUrl,
    required String username,
    required String token,
    String? userId,
    Map<String, String>? customHeaders,
  }) async {
    final pkgInfo = await PackageInfo.fromPlatform();
    return {
      'version': 3,
      'setup': true,
      'createdAt': DateTime.now().toIso8601String(),
      'appVersion': pkgInfo.version,
      'accounts': [
        {
          'serverUrl': serverUrl,
          'username': username,
          'token': token,
          'userId': userId,
          'isLegacyToken': true,
        },
      ],
      if (customHeaders != null && customHeaders.isNotEmpty) 'customHeaders': customHeaders,
    };
  }

  static Future<void> importSettings(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();

    final customHeaders = data['customHeaders'] as Map<String, dynamic>?;
    final restoredCustomHeaders = customHeaders == null
        ? const <String, String>{}
        : Map<String, String>.from(customHeaders);

    // Restore accounts FIRST so ScopedPrefs has the right scope
    // when we write settings below. saveAccount() sets the active scope key.
    final accounts = data['accounts'] as List<dynamic>?;
    if (accounts != null) {
      // saveAccount inserts at the front and makes the account active.
      // Restore in reverse so the list keeps its order, with the account the
      // backup was made on last: it ends up first and active, and owns the
      // scoped settings below. Older backups do not say which one that was,
      // and their first account is taken.
      final madeOn = data['activeAccount'] as String?;
      final restored = [
        for (final a in accounts.reversed)
          SavedAccount.fromJson(a as Map<String, dynamic>, legacyCustomHeaders: restoredCustomHeaders),
      ];
      final owner = restored.where((a) => a.scopeKey == madeOn).firstOrNull;
      for (final account in restored) {
        if (!identical(account, owner)) await UserAccountService().saveAccount(account);
      }
      if (owner != null) await UserAccountService().saveAccount(owner);
      // Restored while signed in, the settings belong to the account that is
      // signed in, which need not be the backup's first one.
      await UserAccountService().alignScopeWithSession();
    }

    // Custom headers (restore early, before any API calls)
    if (customHeaders != null) {
      await prefs.setString('custom_headers', jsonEncode(customHeaders));
    }

    // PlayerSettings (all go through scoped setters now)
    final s = data['settings'] as Map<String, dynamic>? ?? {};
    if (s['defaultSpeed'] != null) PlayerSettings.setDefaultSpeed((s['defaultSpeed'] as num).toDouble());
    if (s['wifiOnlyDownloads'] != null) PlayerSettings.setWifiOnlyDownloads(s['wifiOnlyDownloads'] as bool);
    if (s['queueMode'] != null) {
      PlayerSettings.setQueueMode(s['queueMode'] as String);
    } else {
      // Legacy backup - migrate the old booleans
      final autoBook = s['autoPlayNextBook'] as bool? ?? false;
      final autoPod = s['autoPlayNextPodcast'] as bool? ?? false;
      PlayerSettings.setQueueMode((autoBook || autoPod) ? 'auto_next' : 'off');
    }
    if (s['bookQueueMode'] != null) PlayerSettings.setBookQueueMode(s['bookQueueMode'] as String);
    if (s['podcastQueueMode'] != null) PlayerSettings.setPodcastQueueMode(s['podcastQueueMode'] as String);
    if (s['whenFinished'] != null) PlayerSettings.setWhenFinished(s['whenFinished'] as String);
    final cardScrubberMode = s['cardScrubberMode'] as String?;
    if (cardScrubberMode != null) {
      final mode = CardScrubberMode.values.firstWhere(
        (value) => value.name == cardScrubberMode,
        orElse: () => CardScrubberMode.chapter,
      );
      await PlayerSettings.setCardScrubberMode(mode);
    } else if (s['showBookSlider'] != null) {
      await PlayerSettings.setShowBookSlider(s['showBookSlider'] as bool);
    }
    if (s['speedAdjustedTime'] != null) PlayerSettings.setSpeedAdjustedTime(s['speedAdjustedTime'] as bool);
    if (s['keepScreenOnPlayer'] != null) PlayerSettings.setKeepScreenOnInPlayer(s['keepScreenOnPlayer'] as bool);
    if (s['keepScreenOnCarMode'] != null) PlayerSettings.setKeepScreenOnInCarMode(s['keepScreenOnCarMode'] as bool);
    if (s['forwardSkip'] != null) PlayerSettings.setForwardSkip(s['forwardSkip'] as int);
    if (s['backSkip'] != null) PlayerSettings.setBackSkip(s['backSkip'] as int);
    if (s['shakeMode'] != null) PlayerSettings.setShakeMode(s['shakeMode'] as String);
    if (s['sleepButtonMode'] != null) PlayerSettings.setSleepButtonMode(s['sleepButtonMode'] as String);
    // Migrate old bool setting
    if (s['shakeMode'] == null && s['shakeToResetSleep'] != null) {
      PlayerSettings.setShakeMode(s['shakeToResetSleep'] as bool ? 'addTime' : 'off');
    }
    if (s['shakeAddMinutes'] != null) PlayerSettings.setShakeAddMinutes(s['shakeAddMinutes'] as int);
    if (s['shakeSensitivity'] != null) PlayerSettings.setShakeSensitivity(s['shakeSensitivity'] as String);
    if (s['resetSleepOnPause'] != null) PlayerSettings.setResetSleepOnPause(s['resetSleepOnPause'] as bool);
    if (s['sleepFadeOut'] != null) PlayerSettings.setSleepFadeOut(s['sleepFadeOut'] as bool);
    if (s['sleepFadeDuration'] != null) PlayerSettings.setSleepFadeDuration(s['sleepFadeDuration'] as int);
    if (s['sleepChime'] != null) PlayerSettings.setSleepChime(s['sleepChime'] as bool);
    if (s['sleepChimeVolume'] != null) PlayerSettings.setSleepChimeVolume((s['sleepChimeVolume'] as num).toDouble());
    if (s['hideEbookOnly'] != null) PlayerSettings.setHideEbookOnly(s['hideEbookOnly'] as bool);
    if (s['homeCardsOpenDetails'] != null) PlayerSettings.setHomeCardsOpenDetails(s['homeCardsOpenDetails'] as bool);
    if (s['collapseSeries'] != null) PlayerSettings.setCollapseSeries(s['collapseSeries'] as bool);
    if (s['librarySort'] != null) PlayerSettings.setLibrarySort(s['librarySort'] as String);
    if (s['librarySortAsc'] != null) PlayerSettings.setLibrarySortAsc(s['librarySortAsc'] as bool);
    if (s['libraryFilter'] != null) PlayerSettings.setLibraryFilter(s['libraryFilter'] as String);
    if (s.containsKey('libraryGenreFilter')) PlayerSettings.setLibraryGenreFilter(s['libraryGenreFilter'] as String?);
    if (s['podcastSort'] != null) PlayerSettings.setPodcastSort(s['podcastSort'] as String);
    if (s['podcastSortAsc'] != null) PlayerSettings.setPodcastSortAsc(s['podcastSortAsc'] as bool);
    if (s['showGoodreadsButton'] != null) PlayerSettings.setShowGoodreadsButton(s['showGoodreadsButton'] as bool);
    if (s['loggingEnabled'] != null) PlayerSettings.setLoggingEnabled(s['loggingEnabled'] as bool);
    if (s['fullScreenPlayer'] != null) PlayerSettings.setFullScreenPlayer(s['fullScreenPlayer'] as bool);
    if (s['themeMode'] != null) PlayerSettings.setThemeMode(s['themeMode'] as String);
    if (s['cardButtonOrder'] != null) {
      PlayerSettings.setCardButtonOrder(
        (s['cardButtonOrder'] as List<dynamic>).cast<String>(),
      );
    }
    if (s['rollingDownloadCount'] != null) PlayerSettings.setRollingDownloadCount(s['rollingDownloadCount'] as int);
    if (s['rollingDownloadDeleteFinished'] != null) PlayerSettings.setRollingDownloadDeleteFinished(s['rollingDownloadDeleteFinished'] as bool);
    if (s['deleteFinishedElsewhere'] is bool) PlayerSettings.setDeleteFinishedElsewhere(s['deleteFinishedElsewhere'] as bool);
    if (s['queueAutoDownload'] != null) PlayerSettings.setQueueAutoDownload(s['queueAutoDownload'] as bool);
    if (s['mergeAbsorbingLibraries'] != null) PlayerSettings.setMergeAbsorbingLibraries(s['mergeAbsorbingLibraries'] as bool);
    if (s['podcastTabLibraryId'] != null) {
      await ScopedPrefs.setString(
        'podcastTabLibraryId',
        s['podcastTabLibraryId'] as String,
      );
    }
    if (s['podcastTabEnabled'] != null) {
      await ScopedPrefs.setBool(
        'podcastTabEnabled',
        s['podcastTabEnabled'] as bool,
      );
    }
    if (s['statsTabShown'] != null) PlayerSettings.setStatsTabShown(s['statsTabShown'] as bool);
    if (s['episodeNotifIntervalMinutes'] != null) PlayerSettings.setEpisodeNotifIntervalMinutes(s['episodeNotifIntervalMinutes'] as int);
    if (s['maxConcurrentDownloads'] != null) PlayerSettings.setMaxConcurrentDownloads(s['maxConcurrentDownloads'] as int);
    if (s['colorSource'] != null) PlayerSettings.setColorSource(s['colorSource'] as String);
    if (s['flatBackground'] != null) PlayerSettings.setFlatBackground(s['flatBackground'] as bool);
    if (s['tonalBackground'] is bool) PlayerSettings.setTonalBackground(s['tonalBackground'] as bool);
    if (s['tonalStrength'] is num) PlayerSettings.setTonalStrength((s['tonalStrength'] as num).toDouble().clamp(0.0, 1.0));
    if (s['manualSeedColor'] != null) PlayerSettings.setManualSeedColor(s['manualSeedColor'] as int);
    if (s['manualSeedWallpaper'] is bool) PlayerSettings.setManualSeedWallpaper(s['manualSeedWallpaper'] as bool);
    if (s['gradientIntensity'] != null) PlayerSettings.setGradientIntensity((s['gradientIntensity'] as num).toDouble());
    if (s['useColorEverywhere'] != null) PlayerSettings.setUseColorEverywhere(s['useColorEverywhere'] as bool);
    if (s['trueCoverColors'] is bool) PlayerSettings.setTrueCoverColors(s['trueCoverColors'] as bool);
    if (s['motionLevel'] is String) {
      await PlayerSettings.setMotionLevel(MotionLevel.fromName(s['motionLevel'] as String));
    } else if (s['snappyTransitions'] is bool) {
      await PlayerSettings.setMotionLevel(s['snappyTransitions'] as bool ? MotionLevel.off : MotionLevel.normal);
    }
    if (s['haptics'] is bool) PlayerSettings.setHaptics(s['haptics'] as bool);
    if (s['bookmarkSort'] != null) PlayerSettings.setBookmarkSort(s['bookmarkSort'] as String);
    if (s['autoDownloadOnStream'] != null) PlayerSettings.setAutoDownloadOnStream(s['autoDownloadOnStream'] as bool);
    if (s['notificationChapterProgress'] != null) PlayerSettings.setNotificationChapterProgress(s['notificationChapterProgress'] as bool);
    if (s['nowPlayingLayout'] is String) PlayerSettings.setNowPlayingLayout(s['nowPlayingLayout'] as String);
    if (s['sleepTimerMinutes'] != null) PlayerSettings.setSleepTimerMinutes(s['sleepTimerMinutes'] as int);
    if (s['sleepTimerChapters'] != null) PlayerSettings.setSleepTimerChapters(s['sleepTimerChapters'] as int);
    if (s['streamingCacheSizeMb'] != null) PlayerSettings.setStreamingCacheSizeMb(s['streamingCacheSizeMb'] as int);
    if (s['seriesSort'] != null) PlayerSettings.setSeriesSort(s['seriesSort'] as String);
    if (s['seriesSortAsc'] != null) PlayerSettings.setSeriesSortAsc(s['seriesSortAsc'] as bool);
    if (s['authorSort'] != null) PlayerSettings.setAuthorSort(s['authorSort'] as String);
    if (s['authorSortAsc'] != null) PlayerSettings.setAuthorSortAsc(s['authorSortAsc'] as bool);
    if (s['trustAllCerts'] != null) PlayerSettings.setTrustAllCerts(s['trustAllCerts'] as bool);
    if (s['localServerEnabled'] != null) PlayerSettings.setLocalServerEnabled(s['localServerEnabled'] as bool);
    if (s['localServerUrl'] != null) PlayerSettings.setLocalServerUrl(s['localServerUrl'] as String);
    if (s['startScreen'] != null) PlayerSettings.setStartScreen(s['startScreen'] as int);
    if (s['cardButtonVisibleCount'] != null) PlayerSettings.setCardButtonVisibleCount(s['cardButtonVisibleCount'] as int);
    if (s['cardIconsOnly'] != null) PlayerSettings.setCardIconsOnly(s['cardIconsOnly'] as bool);
    if (s['cardSingleRow'] != null) PlayerSettings.setCardSingleRow(s['cardSingleRow'] as bool);
    if (s['cardMoreInline'] != null) PlayerSettings.setCardMoreInline(s['cardMoreInline'] as bool);
    if (s['rectangleCovers'] != null) PlayerSettings.setRectangleCovers(s['rectangleCovers'] as bool);
    if (s['coverSize'] != null) PlayerSettings.setCoverSize(s['coverSize'] as String);
    if (s['cardButtonFill'] != null) PlayerSettings.setCardButtonFill(s['cardButtonFill'] as String);
    if (s['cardButtonShape'] is String) PlayerSettings.setCardButtonShape(s['cardButtonShape'] as String);
    if (s['bookBarChapterMarks'] is bool) PlayerSettings.setBookBarChapterMarks(s['bookBarChapterMarks'] as bool);
    if (s['chapterButtonsOnBar'] is bool) PlayerSettings.setChapterButtonsOnBar(s['chapterButtonsOnBar'] as bool);
    if (s['cardTitleUnderCover'] is bool) PlayerSettings.setCardTitleUnderCover(s['cardTitleUnderCover'] as bool);
    if (s['cardControlShapes'] is bool) PlayerSettings.setCardControlShapes(s['cardControlShapes'] as bool);
    if (s['coverPlayButton'] != null) PlayerSettings.setCoverPlayButton(s['coverPlayButton'] as bool);
    if (s['sleepRewindSeconds'] != null) PlayerSettings.setSleepRewindSeconds(s['sleepRewindSeconds'] as int);
    if (s['sleepTimerTab'] != null) PlayerSettings.setSleepTimerTab(s['sleepTimerTab'] as int);
    if (s['sheetGridView'] != null) PlayerSettings.setSheetGridView(s['sheetGridView'] as bool);
    if (s['libraryListView'] is bool) PlayerSettings.setLibraryListView(s['libraryListView'] as bool);
    if (s['libraryRows'] is bool) PlayerSettings.setLibraryRows(s['libraryRows'] as bool);
    if (s['libraryAlphabetBar'] is bool) PlayerSettings.setLibraryAlphabetBar(s['libraryAlphabetBar'] as bool);
    if (s['libraryShelfRows'] is bool) PlayerSettings.setLibraryShelfRows(s['libraryShelfRows'] as bool);
    if (s['sheetCollapseSeries'] != null) PlayerSettings.setSheetCollapseSeries(s['sheetCollapseSeries'] as bool);
    if (s['skipChapterBarrier'] != null) PlayerSettings.setSkipChapterBarrier(s['skipChapterBarrier'] as bool);
    if (s['longSkipButtons'] != null) PlayerSettings.setLongSkipButtons(s['longSkipButtons'] as bool);
    if (s['longForwardSkip'] != null) PlayerSettings.setLongForwardSkip(s['longForwardSkip'] as int);
    if (s['longBackSkip'] != null) PlayerSettings.setLongBackSkip(s['longBackSkip'] as int);
    if (s['audibleRegion'] != null) await PlayerSettings.setAudibleRegion(s['audibleRegion'] as String);
    if (s['upcomingReleasesSortByDate'] != null) await PlayerSettings.setUpcomingReleasesSortByDate(s['upcomingReleasesSortByDate'] as bool);
    if (s['upcomingFinishedAfterYears'] != null) await PlayerSettings.setUpcomingFinishedAfterYears((s['upcomingFinishedAfterYears'] as num).toInt());
    if (s['libraryTagFilter'] != null) await PlayerSettings.setLibraryTagFilter(s['libraryTagFilter'] as String);
    if (s['librarySeriesFilter'] != null) await PlayerSettings.setLibrarySeriesFilter(s['librarySeriesFilter'] as String);
    if (s['narratorSort'] != null) await PlayerSettings.setNarratorSort(s['narratorSort'] as String);
    if (s['narratorSortAsc'] != null) await PlayerSettings.setNarratorSortAsc(s['narratorSortAsc'] as bool);
    if (s['classicWording'] != null) await PlayerSettings.setClassicWording(s['classicWording'] as bool);
    if (s['sectionGridView'] != null) await PlayerSettings.setSectionGridView(s['sectionGridView'] as bool);
    if (s['collapseBookSeries'] != null) await PlayerSettings.setCollapseBookSeries(s['collapseBookSeries'] as bool);
    if (s['showExplicitBadge'] != null) await PlayerSettings.setShowExplicitBadge(s['showExplicitBadge'] as bool);
    if (s['showEbookBadge'] != null) await PlayerSettings.setShowEbookBadge(s['showEbookBadge'] as bool);
    if (s['includePreReleases'] != null) await PlayerSettings.setIncludePreReleases(s['includePreReleases'] as bool);
    if (s['language'] != null) await PlayerSettings.setLanguage(s['language'] as String);
    if (s['showUpNextLabel'] != null) await PlayerSettings.setShowUpNextLabel(s['showUpNextLabel'] as bool);
    if (s['queuePlaylistId'] != null) await PlayerSettings.setQueuePlaylistId(s['queuePlaylistId'] as String?);
    if (s['queueCollectionId'] != null) await ScopedPrefs.setString('queueCollectionId', s['queueCollectionId'] as String);
    if (s['queueCollectionName'] != null) await ScopedPrefs.setString('queueCollectionName', s['queueCollectionName'] as String);
    if (s['coverSeedColor'] != null) await PlayerSettings.setCoverSeedColor(s['coverSeedColor'] as int);
    if (s['speedPresets'] is List) {
      await PlayerSettings.setSpeedPresets((s['speedPresets'] as List).map((e) => (e as num).toDouble()).toList());
    }
    if (s['cardBackground'] != null) await PlayerSettings.setCardBackground(s['cardBackground'] as String);
    if (s['cardMotion'] is String) await PlayerSettings.setCardMotion(s['cardMotion'] as String);
    if (s['lockSeekBar'] != null) await PlayerSettings.setLockSeekBar(s['lockSeekBar'] as bool);
    if (s['mediaControlsSpeedBookmark'] != null) await PlayerSettings.setMediaControlsSpeedBookmark(s['mediaControlsSpeedBookmark'] as bool);
    if (s['progressTextScale'] != null) await PlayerSettings.setProgressTextScale((s['progressTextScale'] as num).toDouble());
    if (s['lockPortrait'] != null) await PlayerSettings.setLockPortrait(s['lockPortrait'] as bool);
    if (s['materialExpressive'] is bool) await PlayerSettings.setMaterialExpressive(s['materialExpressive'] as bool);
    if (s['liquidGlassNav'] is bool) await PlayerSettings.setLiquidGlassNav(s['liquidGlassNav'] as bool);
    if (s['cardSwipeStyle'] is String) await PlayerSettings.setCardSwipeStyle(s['cardSwipeStyle'] as String);
    if (s['bookshelfCoverSize'] is int) await PlayerSettings.setBookshelfCoverSize(s['bookshelfCoverSize'] as int);
    if (s['showAudibleRating'] is bool) await PlayerSettings.setShowAudibleRating(s['showAudibleRating'] as bool);
    if (s['showSubtitles'] is bool) await PlayerSettings.setShowSubtitles(s['showSubtitles'] as bool);
    if (s['keepPlayingWithOtherApps'] is bool) await PlayerSettings.setKeepPlayingWithOtherApps(s['keepPlayingWithOtherApps'] as bool);
    if (s['duckBriefInterruptions'] is bool) await PlayerSettings.setDuckBriefInterruptions(s['duckBriefInterruptions'] as bool);
    if (s['autoplayOnCarConnect'] is bool) await PlayerSettings.setAutoplayOnCarConnect(s['autoplayOnCarConnect'] as bool);
    if (s['castThroughPhone'] is bool) await PlayerSettings.setCastThroughPhone(s['castThroughPhone'] as bool);
    if (s['mp3IndexSeeking'] is bool) await PlayerSettings.setMp3IndexSeeking(s['mp3IndexSeeking'] as bool);
    if (s['deleteFromFileSystem'] is bool) await PlayerSettings.setDeleteFromFileSystem(s['deleteFromFileSystem'] as bool);
    if (s['carBookSort'] is String) await PlayerSettings.setCarBookSort(s['carBookSort'] as String);
    if (s['carBookSortReverse'] is bool) await PlayerSettings.setCarBookSortReverse(s['carBookSortReverse'] as bool);
    if (s['carPodcastSort'] is String) await PlayerSettings.setCarPodcastSort(s['carPodcastSort'] as String);
    if (s['carEpisodesOldestFirst'] is bool) await PlayerSettings.setCarEpisodesOldestFirst(s['carEpisodesOldestFirst'] as bool);
    if (s['carGroupContinue'] is bool) await PlayerSettings.setCarGroupContinue(s['carGroupContinue'] as bool);
    if (s['listsSort'] is String) await PlayerSettings.setListsSort(s['listsSort'] as String);
    if (s['listsSortAsc'] is bool) await PlayerSettings.setListsSortAsc(s['listsSortAsc'] as bool);
    if (s['libraryTab'] is int) await PlayerSettings.setLibraryTab(s['libraryTab'] as int);
    if (s['podcastView'] is int) await PlayerSettings.setPodcastView(s['podcastView'] as int);
    if (s['syncReadingListening'] is bool) await PlayerSettings.setSyncReadingListening(s['syncReadingListening'] as bool);
    if (s['findInAudiobookAfter'] is String) await PlayerSettings.setFindInAudiobookAfter(s['findInAudiobookAfter'] as String);
    if (s['readAlongColor'] is int) await PlayerSettings.setReadAlongColor(s['readAlongColor'] as int);
    if (s['readAlongMode'] is String) await PlayerSettings.setReadAlongMode(s['readAlongMode'] as String);
    if (s['readAlongStyle'] is String) await PlayerSettings.setReadAlongStyle(s['readAlongStyle'] as String);
    if (s['widgetColors'] is String) await PlayerSettings.setWidgetColors(s['widgetColors'] as String);
    if (s['readAlongAsReading'] is bool) await PlayerSettings.setReadAlongAsReading(s['readAlongAsReading'] as bool);
    if (s['lyricsFontSize'] is num) await PlayerSettings.setLyricsFontSize((s['lyricsFontSize'] as num).toDouble());
    if (s['readAlongInReader'] is bool) await PlayerSettings.setReadAlongInReader(s['readAlongInReader'] as bool);
    if (s['transcriptionEnabled'] is bool) await PlayerSettings.setTranscriptionEnabled(s['transcriptionEnabled'] as bool);
    if (s['transcriptionWindowSeconds'] is int) await PlayerSettings.setTranscriptionWindowSeconds(s['transcriptionWindowSeconds'] as int);
    if (s['transcriptOffset'] is int) await PlayerSettings.setTranscriptOffsetMs(s['transcriptOffset'] as int, bluetooth: false);
    if (s['transcriptOffsetBt'] is int) await PlayerSettings.setTranscriptOffsetMs(s['transcriptOffsetBt'] as int, bluetooth: true);
    if (s['ereaderAutoScrollWpm'] is num) await PlayerSettings.setEreaderAutoScrollWpm((s['ereaderAutoScrollWpm'] as num).toDouble());
    if (s['ereaderAutoScrollSleepMinutes'] is int) await PlayerSettings.setEreaderAutoScrollSleepMinutes(s['ereaderAutoScrollSleepMinutes'] as int);
    if (s['ereaderTranslateWith'] is String) await PlayerSettings.setEreaderTranslateWith(s['ereaderTranslateWith'] as String);
    if (s['statsTimeSaved'] is num && (s['statsTimeSaved'] as num) > 0) {
      await ScopedPrefs.setDouble('stats_time_saved', (s['statsTimeSaved'] as num).toDouble());
    }
    if (s['statsTimeSavedSince'] is int) await ScopedPrefs.setInt('stats_time_saved_since', s['statsTimeSavedSince'] as int);
    if (s['autoSeriesDownloadDefault'] != null) await PlayerSettings.setAutoSeriesDownloadDefault(s['autoSeriesDownloadDefault'] as bool);
    if (s['autoShowDownloadDefault'] is bool) await PlayerSettings.setAutoShowDownloadDefault(s['autoShowDownloadDefault'] as bool);
    for (final p in PlayerSettings.statsGoalPeriods) {
      final key = 'statsGoal${p[0].toUpperCase()}${p.substring(1)}Minutes';
      if (s[key] != null) await PlayerSettings.setStatsGoalMinutesFor(p, s[key] as int);
    }
    // Backups from before goals went per-period carried one target plus the
    // period it applied to.
    if (s['statsGoalDailyMinutes'] == null &&
        s['statsGoalWeeklyMinutes'] == null &&
        s['statsGoalMonthlyMinutes'] == null &&
        s['statsGoalMinutes'] != null &&
        PlayerSettings.statsGoalPeriods.contains(s['statsGoalType'])) {
      await PlayerSettings.setStatsGoalMinutesFor(
          s['statsGoalType'] as String, s['statsGoalMinutes'] as int);
    }
    if (s['statsBookGoal'] != null) await PlayerSettings.setStatsBookGoal(s['statsBookGoal'] as int);
    if (s['statsWeekStart'] != null) await PlayerSettings.setStatsWeekStart(s['statsWeekStart'] as int);
    if (s['statsChartStyle'] != null) await PlayerSettings.setStatsChartStyle(s['statsChartStyle'] as String);
    if (s['statsChartRange'] != null) await PlayerSettings.setStatsChartRange(s['statsChartRange'] as int);
    if (s['statsSectionOrder'] is List) await PlayerSettings.setStatsSectionOrder((s['statsSectionOrder'] as List).cast<String>());
    if (s['statsHiddenSections'] is List) await PlayerSettings.setStatsHiddenSections((s['statsHiddenSections'] as List).cast<String>());

    // AutoRewind (scoped via save())
    final r = data['autoRewind'] as Map<String, dynamic>?;
    if (r != null) {
      await AutoRewindSettings(
        enabled: r['enabled'] as bool? ?? true,
        minRewind: (r['min'] as num?)?.toDouble() ?? 1.0,
        maxRewind: (r['max'] as num?)?.toDouble() ?? 30.0,
        activationDelay: (r['delay'] as num?)?.toDouble() ?? 0.0,
        chapterBarrier: r['chapterBarrier'] as bool? ?? false,
        sessionStartRewind: r['sessionStartRewind'] as bool? ?? false,
      ).save();
    }

    // AutoSleep (scoped via save())
    final sl = data['autoSleep'] as Map<String, dynamic>?;
    if (sl != null) {
      await AutoSleepSettings(
        enabled: sl['enabled'] as bool? ?? false,
        startHour: sl['startHour'] as int? ?? 22,
        startMinute: sl['startMinute'] as int? ?? 0,
        endHour: sl['endHour'] as int? ?? 6,
        endMinute: sl['endMinute'] as int? ?? 0,
        durationMinutes: sl['durationMinutes'] as int? ?? 30,
      ).save();
    }

    // Equalizer (scoped)
    final eq = data['equalizer'] as Map<String, dynamic>?;
    if (eq != null) {
      await ScopedPrefs.setBool('eq_enabled', eq['enabled'] as bool? ?? false);
      await ScopedPrefs.setString('eq_preset', eq['preset'] as String? ?? 'flat');
      await ScopedPrefs.setDouble('eq_bassBoost', (eq['bassBoost'] as num?)?.toDouble() ?? 0.0);
      await ScopedPrefs.setDouble('eq_virtualizer', (eq['virtualizer'] as num?)?.toDouble() ?? 0.0);
      await ScopedPrefs.setDouble('eq_loudnessGain', (eq['loudnessGain'] as num?)?.toDouble() ?? 0.0);
      if (eq['bands'] != null) {
        await ScopedPrefs.setString('eq_bands', eq['bands'] as String);
      }
      if (eq['mono'] != null) await ScopedPrefs.setBool('eq_mono', eq['mono'] as bool);
      if (eq['skipSilence'] != null) await ScopedPrefs.setBool('eq_skipSilence', eq['skipSilence'] as bool);
      if (eq['perItem'] != null) await ScopedPrefs.setBool('eq_perItem', eq['perItem'] as bool);
    }

    // Per-book speeds (scoped)
    final bookSpeeds = data['bookSpeeds'] as Map<String, dynamic>?;
    if (bookSpeeds != null) {
      for (final entry in bookSpeeds.entries) {
        await PlayerSettings.setBookSpeed(entry.key, (entry.value as num).toDouble());
      }
    }

    // Per-book sleep timer rewind (scoped)
    final bookSleepRewinds = data['bookSleepRewinds'] as Map<String, dynamic>?;
    if (bookSleepRewinds != null) {
      for (final entry in bookSleepRewinds.entries) {
        if (entry.value is int) await PlayerSettings.setBookSleepRewindSeconds(entry.key, entry.value as int);
      }
    }

    // Offline mode (global)
    if (data['offlineMode'] != null) {
      await prefs.setBool('manual_offline_mode', data['offlineMode'] as bool);
    }

    // Notes (scoped)
    final notes = data['notes'] as Map<String, dynamic>?;
    if (notes != null) {
      for (final entry in notes.entries) {
        await ScopedPrefs.setString('notes_${entry.key}', entry.value as String);
      }
    }

    // Saved ebooks (scoped)
    final savedEbooks = data['savedEbooks'] as List<dynamic>?;
    if (savedEbooks != null && savedEbooks.isNotEmpty) {
      await ScopedPrefs.setStringList('saved_ebooks', savedEbooks.cast<String>());
    }

    // Rolling download series (scoped)
    final rollingDownloadSeries = data['rollingDownloadSeries'] as List<dynamic>?;
    if (rollingDownloadSeries != null && rollingDownloadSeries.isNotEmpty) {
      await ScopedPrefs.setStringList(
        'rolling_download_series',
        rollingDownloadSeries.cast<String>(),
      );
    }
    final rollingDownloadSourceNames =
        data['rollingDownloadSourceNames'] as String?;
    if (rollingDownloadSourceNames != null &&
        rollingDownloadSourceNames.isNotEmpty) {
      await ScopedPrefs.setString(
        'rolling_download_source_names',
        rollingDownloadSourceNames,
      );
    }

    // Settings-sync setup. Restoring it is what makes a backup taken on one
    // phone leave the second one already syncing. A backup saved without login
    // info carries no password, so sync stays switched off until one is typed
    // rather than silently failing to authenticate on every foreground.
    final settingsSync = data['settingsSync'] as Map<String, dynamic>?;
    if (settingsSync != null) {
      final url = settingsSync['url'] as String?;
      final username = settingsSync['username'] as String?;
      final headers = settingsSync['headers'] as String?;
      final password = settingsSync['password'] as String?;
      if (url != null) await ScopedPrefs.setString('settingsSyncUrl', url);
      if (username != null) {
        await ScopedPrefs.setString('settingsSyncUser', username);
      }
      if (headers != null) {
        await ScopedPrefs.setString('settingsSyncHeaders', headers);
      }
      if (password != null) {
        await ScopedPrefs.setString('settingsSyncPass', password);
      }
      if (settingsSync['includeRmab'] is bool) {
        await ScopedPrefs.setBool(
          'settingsSyncIncludeRmab',
          settingsSync['includeRmab'] as bool,
        );
      }
      final target = settingsSync['target'];
      final onCompanion = target == 'companion';
      if (target == 'companion' || target == 'webdav') {
        await ScopedPrefs.setString('settingsSyncTarget', target as String);
      }
      // The companion goes by the server sign-in, so it has no password of
      // its own to be missing.
      final wantEnabled = settingsSync['enabled'] == true;
      await ScopedPrefs.setBool(
        'settingsSyncEnabled',
        wantEnabled && (onCompanion || (password != null && password.isNotEmpty)),
      );
      // This device has just taken on another's settings wholesale, so clear
      // the sync bookkeeping: leaving the donor's "last seen" timestamp behind
      // would make the next pull think it had already caught up.
      await ScopedPrefs.remove('settingsSyncLastSeen');
      await ScopedPrefs.remove('settingsSyncLastHash');
    }

    // Upcoming-scan per-series overrides (scoped)
    final upcomingAlwaysScan = data['upcomingAlwaysScan'] as List<dynamic>?;
    if (upcomingAlwaysScan != null && upcomingAlwaysScan.isNotEmpty) {
      await ScopedPrefs.setStringList(
        'upcoming_always_scan_series',
        upcomingAlwaysScan.cast<String>(),
      );
    }
    final upcomingNeverScan = data['upcomingNeverScan'] as List<dynamic>?;
    if (upcomingNeverScan != null && upcomingNeverScan.isNotEmpty) {
      await ScopedPrefs.setStringList(
        'upcoming_never_scan_series',
        upcomingNeverScan.cast<String>(),
      );
    }
    final upcomingIgnoredBooks = data['upcomingIgnoredBooks'] as String?;
    if (upcomingIgnoredBooks != null && upcomingIgnoredBooks.isNotEmpty) {
      await ScopedPrefs.setString('upcomingReleasesIgnoredBooks', upcomingIgnoredBooks);
    }

    // Podcast subscriptions + Absorbing manual list (scoped)
    final subscribedPodcasts = data['subscribedPodcasts'] as List<dynamic>?;
    if (subscribedPodcasts != null) {
      await ScopedPrefs.setStringList('subscribed_podcasts', subscribedPodcasts.cast<String>());
    }
    final absorbingManualAdds = data['absorbingManualAdds'] as List<dynamic>?;
    if (absorbingManualAdds != null) {
      await ScopedPrefs.setStringList('absorbing_manual_adds', absorbingManualAdds.cast<String>());
    }
    final absorbingFinishedManualAdds =
        data['absorbingFinishedManualAdds'] as List<dynamic>?;
    if (absorbingFinishedManualAdds != null) {
      await ScopedPrefs.setStringList(
        'absorbing_finished_manual_adds',
        absorbingFinishedManualAdds.cast<String>(),
      );
    }
    final absorbingManualRemoves = data['absorbingManualRemoves'] as List<dynamic>?;
    if (absorbingManualRemoves != null) {
      await ScopedPrefs.setStringList('absorbing_manual_removes', absorbingManualRemoves.cast<String>());
    }
    final absorbingOrder = data['absorbingOrder'] as List<dynamic>?;
    if (absorbingOrder != null && absorbingOrder.isNotEmpty) {
      final order = absorbingOrder.cast<String>();
      await ScopedPrefs.setStringList('absorbing_seen_ids', order);
      // The Absorbing page keeps the card last played on this device in
      // front of the saved order. An order that arrives with another card in
      // front was set somewhere else since, and shows as it is.
      final playedHere = await ScopedPrefs.getString('absorbing_last_finished');
      if (playedHere != null && playedHere != order.first) {
        await ScopedPrefs.remove('absorbing_last_finished');
      }
    }
    final yearHiddenIds = data['yearHiddenIds'] as List<dynamic>?;
    if (yearHiddenIds != null) {
      await ScopedPrefs.setStringList('year_hidden_ids', yearHiddenIds.cast<String>());
    }

    // Pending offline state (scoped) - so offline changes still push after restore
    final pendingSyncs = data['pendingSyncs'] as List<dynamic>?;
    if (pendingSyncs != null && pendingSyncs.isNotEmpty) {
      await ScopedPrefs.setStringList('pending_syncs', pendingSyncs.cast<String>());
    }
    final pendingOfflineListening = data['pendingOfflineListening'] as List<dynamic>?;
    if (pendingOfflineListening != null && pendingOfflineListening.isNotEmpty) {
      await ScopedPrefs.setStringList('pending_offline_listening', pendingOfflineListening.cast<String>());
    }
    final bmpc = data['bookmarksPendingCreates'] as String?;
    if (bmpc != null) await ScopedPrefs.setString('bookmarks_pending_creates', bmpc);
    final bmpd = data['bookmarksPendingDeletes'] as String?;
    if (bmpd != null) await ScopedPrefs.setString('bookmarks_pending_deletes', bmpd);
    final pep = data['pendingEbookProgress'] as String?;
    if (pep != null) await ScopedPrefs.setString('pending_ebook_progress', pep);

    // Offline listening accumulators (scoped, per-item) - write through SharedPreferences
    // directly because ScopedPrefs doesn't expose setInt with scope handling here.
    final offlineListening = data['offlineListening'] as Map<String, dynamic>?;
    if (offlineListening != null && offlineListening.isNotEmpty) {
      final scope = UserAccountService().activeScopeKey;
      final prefix = scope.isNotEmpty ? '$scope:offline_listening_' : 'offline_listening_';
      for (final entry in offlineListening.entries) {
        await prefs.setInt('$prefix${entry.key}', (entry.value as num).toInt());
      }
    }

    // RMAB integration config (scoped)
    final rmab = data['rmab'] as Map<String, dynamic>?;
    if (rmab != null) {
      final baseUrl = rmab['baseUrl'] as String?;
      if (baseUrl != null) await ScopedPrefs.setString('rmab_base_url', baseUrl);
      final apiToken = rmab['apiToken'] as String?;
      if (apiToken != null) await ScopedPrefs.setString('rmab_api_token', apiToken);
      final legacyUrl = rmab['legacyUrl'] as String?;
      if (legacyUrl != null) await ScopedPrefs.setString('rmab_url', legacyUrl);
      final customHeaders = rmab['customHeaders'] as String?;
      if (customHeaders != null) {
        await ScopedPrefs.setString('rmab_custom_headers', customHeaders);
      }
    }

    // Home screen layout per library (scoped)
    final homeLayouts = data['homeLayouts'] as Map<String, dynamic>?;
    if (homeLayouts != null) {
      for (final entry in homeLayouts.entries) {
        final libId = entry.key;
        final layout = entry.value as Map<String, dynamic>;
        final order = layout['order'] as List<dynamic>?;
        final hidden = layout['hidden'] as List<dynamic>?;
        final genres = layout['genres'] as List<dynamic>?;
        if (order != null) await ScopedPrefs.setStringList('home_section_order_$libId', order.cast<String>());
        if (hidden != null) await ScopedPrefs.setStringList('home_hidden_sections_$libId', hidden.cast<String>());
        if (genres != null) await ScopedPrefs.setStringList('home_genre_sections_$libId', genres.cast<String>());
      }
    }

    final librarySettings = data['librarySettings'] as Map<String, dynamic>?;
    if (librarySettings != null) {
      final scope = UserAccountService().activeScopeKey;
      final scopePrefix = scope.isNotEmpty ? '$scope:' : '';
      final prefixes = [
        '${scopePrefix}rectangleCovers_',
        '${scopePrefix}skipOverrideForward_',
        '${scopePrefix}skipOverrideBack_',
        '${scopePrefix}speedOverride_',
        '${scopePrefix}showSubtitles_',
      ];
      final oldKeys = prefs
          .getKeys()
          .where((key) => prefixes.any(key.startsWith))
          .toList();
      for (final key in oldKeys) {
        await prefs.remove(key);
      }
      for (final entry in librarySettings.entries) {
        final libraryId = entry.key;
        final settings = entry.value as Map<String, dynamic>;
        final coverShape = settings['coverShape'] as String?;
        if (coverShape == 'rect' || coverShape == 'square') {
          await PlayerSettings.setRectangleCoversOverride(
            libraryId,
            coverShape,
          );
        }
        final skipForward = (settings['skipForward'] as num?)?.toInt();
        final skipBack = (settings['skipBack'] as num?)?.toInt();
        if (skipForward != null && skipBack != null) {
          await PlayerSettings.setSkipOverride(
            libraryId,
            forward: skipForward,
            back: skipBack,
          );
        }
        final speed = (settings['speed'] as num?)?.toDouble();
        if (speed != null) await PlayerSettings.setSpeedOverride(libraryId, speed);
        final subtitles = settings['showSubtitles'];
        if (subtitles == 'show' || subtitles == 'hide') {
          await PlayerSettings.setShowSubtitlesOverride(libraryId, subtitles as String);
        }
      }
    }

    // Per-item metadata overrides (scoped)
    final metadataOverrides = data['metadataOverrides'] as Map<String, dynamic>?;
    if (metadataOverrides != null) {
      for (final entry in metadataOverrides.entries) {
        await ScopedPrefs.setString('metadata_override_${entry.key}', entry.value as String);
      }
    }

    // Ebook annotations (scoped, keyed by itemId)
    final ebookAnnotations = data['ebookAnnotations'] as Map<String, dynamic>?;
    if (ebookAnnotations != null) {
      for (final entry in ebookAnnotations.entries) {
        await ScopedPrefs.setString('ebook_annotations_${entry.key}', entry.value as String);
      }
    }

    // Podcast bookmarks (scoped, keyed 'showId-episodeId'). Merged rather than
    // overwritten: this device's own episode bookmarks live nowhere else, so a
    // straight replace would throw away anything made since the file was
    // written. Same position (within a second) counts as the same bookmark.
    final savedWords = data['savedWords'];
    if (savedWords is String) await SavedWords.importMerged(savedWords);

    final podcastBookmarks = data['podcastBookmarks'] as Map<String, dynamic>?;
    if (podcastBookmarks != null) {
      for (final entry in podcastBookmarks.entries) {
        final incoming = (entry.value as List<dynamic>?)?.whereType<String>().toList();
        if (incoming == null || incoming.isEmpty) continue;
        final key = 'bookmarks_${entry.key}';
        final existing = (await ScopedPrefs.getStringList(key)).toList();
        final positions = <double>[];
        for (final raw in existing) {
          try {
            final pos = (jsonDecode(raw) as Map<String, dynamic>)['pos'] as num?;
            if (pos != null) positions.add(pos.toDouble());
          } catch (_) {}
        }
        for (final raw in incoming) {
          double? pos;
          try {
            pos = ((jsonDecode(raw) as Map<String, dynamic>)['pos'] as num?)?.toDouble();
          } catch (_) {
            continue; // not a bookmark we can read - leave it out
          }
          if (pos == null) continue;
          if (positions.any((p) => (p - pos!).abs() < 1.0)) continue;
          positions.add(pos);
          existing.add(raw);
        }
        await ScopedPrefs.setStringList(key, existing);
      }
    }

    // E-reader appearance + behavior (scoped)
    final er = data['ereader'] as Map<String, dynamic>?;
    if (er != null) {
      if (er['fontSize'] != null) await ScopedPrefs.setInt('ereader_fontSize', er['fontSize'] as int);
      if (er['lineHeight'] != null) await ScopedPrefs.setDouble('ereader_lineHeight', (er['lineHeight'] as num).toDouble());
      if (er['alignLeft'] != null) await ScopedPrefs.setBool('ereader_alignLeft', er['alignLeft'] as bool);
      if (er['marginH'] != null) await ScopedPrefs.setInt('ereader_margin_h', er['marginH'] as int);
      if (er['marginV'] != null) await ScopedPrefs.setInt('ereader_margin_v', er['marginV'] as int);
      if (er['spread'] != null) await ScopedPrefs.setInt('ereader_spread', er['spread'] as int);
      if (er['theme'] != null) await ScopedPrefs.setString('ereader_theme', er['theme'] as String);
      if (er['barAction'] != null) await ScopedPrefs.setString('ereader_bar_action', er['barAction'] as String);
      if (er['font'] != null) {
        final fontId = er['font'] as String;
        await ScopedPrefs.setString('ereader_font', fontId);
        // The woff2 files aren't in the backup - re-fetch the selected font
        // so the restored choice actually renders.
        final font = readerFontById(fontId);
        if (font != null && font.downloadable) ReaderFontService().download(font);
      }
      if (er['volumeNav'] != null) await PlayerSettings.setEreaderVolumeNav(er['volumeNav'] as String);
      if (er['volumeNavWhilePlaying'] != null) await PlayerSettings.setEreaderVolumeNavWhilePlaying(er['volumeNavWhilePlaying'] as bool);
    }

    // Nav-tab hold shortcuts (scoped)
    final navHold = data['navHold'] as Map<String, dynamic>?;
    if (navHold != null) {
      for (final tab in navHoldTabs) {
        final v = navHold[tab];
        if (v is String && v.isNotEmpty) {
          await ScopedPrefs.setString(navHoldPrefKey(tab), v);
        }
      }
      final menuIds = navHold['menuIds'];
      if (menuIds is String && menuIds.isNotEmpty) {
        await ScopedPrefs.setString(navHoldMenuPrefKey, menuIds);
      }
    }

    // Per-podcast UI prefs (GLOBAL, not scoped)
    final podcastPrefs = data['podcastPrefs'] as Map<String, dynamic>?;
    if (podcastPrefs != null) {
      for (final entry in podcastPrefs.entries) {
        final itemId = entry.key;
        final p = entry.value as Map<String, dynamic>;
        if (p['sortNewest'] != null) await prefs.setBool('podcast_sort_newest_$itemId', p['sortNewest'] as bool);
        if (p['sortMode'] != null) await prefs.setString('podcast_sort_mode_$itemId', p['sortMode'] as String);
        if (p['hideFinished'] != null) await prefs.setBool('podcast_hide_finished_$itemId', p['hideFinished'] as bool);
        if (p['advanceDir'] != null) await prefs.setString('podcast_advance_dir_$itemId', p['advanceDir'] as String);
        if (p['newEpisodePosition'] is String) {
          await prefs.setString('podcast_new_ep_pos_$itemId', p['newEpisodePosition'] as String);
        }
      }
    }

    // Custom download path (GLOBAL)
    final customDownloadPath = data['customDownloadPath'] as String?;
    if (customDownloadPath != null) {
      await prefs.setString('custom_download_path', customDownloadPath);
    }

    PlayerSettings.notifySettingsChanged();
  }
}
