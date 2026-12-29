import '../utils/app_platform.dart';
import '../utils/desktop_workspace.dart';
import '../utils/wallpaper_color.dart';
import 'package:flutter/widgets.dart';
import '../l10n/app_localizations.dart';
import '../services/update_checker_service.dart';
import '../services/wording.dart';

class SettingSearchEntry {
  final String sectionId;    // exact string passed to _keyFor(...)
  final String sectionTitle; // localized section display name
  final String title;        // tile title as rendered
  final List<String> extras; // subtitle variants / description strings
  const SettingSearchEntry(this.sectionId, this.sectionTitle, this.title, this.extras);
}

/// [expressive] is whether Expressive shapes is on, [background] is 'glow',
/// 'tonal' or 'flat', and [eink] whether E-ink is on. Each has rows the others
/// don't, and only the ones on the page now are listed. [ownColor] is whether
/// the app color is one the user picked. [titleOrder] is whether the server
/// keeps a title order for the account.
List<SettingSearchEntry> settingsSearchEntries(
  BuildContext context, {
  bool expressive = false,
  String background = 'glow',
  bool eink = false,
  bool ownColor = false,
  bool podcasts = false,
  bool titleOrder = false,
}) {
  final l = AppLocalizations.of(context)!;
  final w = Wording.of(context);
  final desktop = isDesktopWorkspace(context);
  final tonal = !eink && background == 'tonal';
  final einkOffered = !AppPlatform.lacksPhonePlugins || eink;
  return [
    // ── Appearance ──
    SettingSearchEntry('General', l.sectionGeneral, l.languageLabel, [l.languageSystemDefault]),
    SettingSearchEntry('Appearance', l.sectionAppearance, l.themeLabel, [l.themeDark, l.themeLight, l.themeAuto]),
    if (AppPlatform.isWindows)
      SettingSearchEntry('Appearance', l.sectionAppearance, l.windowBackground, [l.windowBackgroundSubtitle, l.windowBackgroundMica, l.windowBackgroundFrosted]),
    if (!eink && !AppPlatform.isTv)
      SettingSearchEntry('Appearance', l.sectionAppearance, l.expressiveShapesLabel, [l.expressiveShapesOnSubtitle, l.expressiveShapesOffSubtitle, l.materialExpressiveLabel]),
    if (einkOffered)
      SettingSearchEntry('Appearance', l.sectionAppearance, l.einkModeLabel, [l.einkModeSubtitle]),
    if (!eink)
      SettingSearchEntry('Appearance', l.sectionAppearance, l.backgroundLabel, [l.appStyleGlow, l.appStyleTonal, l.backgroundPlain, l.appStyleGlowDescription, l.appStyleTonalDescription, l.flatBackgroundSubtitle]),
    if (tonal)
      SettingSearchEntry('Appearance', l.sectionAppearance, l.tonalStrengthLabel, const []),
    if (!desktop && !eink && (!tonal || AppPlatform.isTv))
      SettingSearchEntry('Appearance', l.sectionAppearance, l.bookCardsBackground, [l.bookCardsBackgroundSubtitle, l.cardBackground, l.cardBackgroundBlurred, l.cardBackgroundGradient, l.cardBackgroundHydroDip, l.cardBackgroundSoak, l.cardBackgroundSoakIn, l.cardBackgroundTonal, l.cardBackgroundSolid, l.off]),
    if (!desktop && !eink && !AppPlatform.isTv)
      SettingSearchEntry('Appearance', l.sectionAppearance, l.cardMotionTitle, [l.cardMotionSubtitle, l.cardMotionGlow, l.cardMotionFireflies]),
    if (!eink && background == 'glow')
      SettingSearchEntry('Appearance', l.sectionAppearance, l.glowStrengthLabel, const []),
    SettingSearchEntry('Appearance', l.sectionAppearance, l.appColorLabel, [if (tonal) ...[l.appColorCover, l.appColorCoverDescription] else ...[l.appColorSoftCover, l.appColorTrueCover, l.appColorSoftCoverDescription, l.appColorTrueCoverDescription], l.appColorMine, l.appColorMineDescription, l.colorSourceCustom, if (WallpaperColor.known != null) l.colorSourceWallpaper]),
    if (ownColor)
      SettingSearchEntry('Appearance', l.sectionAppearance, l.useColorEverywhereLabel, [l.useColorEverywhereSubtitle]),
    SettingSearchEntry('General', l.sectionGeneral, l.startScreenLabel, [l.startScreenSubtitle, l.startScreenHome, l.startScreenLibrary, w.startScreenAbsorb, l.startScreenStats]),
    SettingSearchEntry('Appearance', l.sectionAppearance, l.progressTextSize, const []),
    SettingSearchEntry('General', l.sectionGeneral, l.animationsLabel, [l.animationsDefault, l.animationsFaster, l.animationsOff, l.animationsDefaultSubtitle, l.animationsFasterSubtitle, l.animationsOffSubtitle]),
    if (!AppPlatform.lacksPhonePlugins)
      SettingSearchEntry('General', l.sectionGeneral, l.hapticFeedback, [l.hapticFeedbackOnSubtitle, l.hapticFeedbackOffSubtitle]),
    SettingSearchEntry('Appearance', l.sectionAppearance, l.showSubtitles, [l.showSubtitlesOnSubtitle, l.showSubtitlesOffSubtitle]),
    SettingSearchEntry('Appearance', l.sectionAppearance, l.rectangleBookCovers, [l.rectangleBookCoversOnSubtitle, l.rectangleBookCoversOffSubtitle]),
    SettingSearchEntry('Appearance', l.sectionAppearance, l.coverSize, [l.coverSizeSubtitle, l.coverSizeSmall, l.coverSizeMedium, l.coverSizeLarge]),
    if (!eink)
      SettingSearchEntry('Appearance', l.sectionAppearance, l.cardButtonFill, [l.cardButtonFillSubtitle, l.cardButtonFillClear, l.cardButtonFillSubtle, l.cardButtonFillSolid]),
    SettingSearchEntry('Appearance', l.sectionAppearance, l.cardButtonShape, [l.cardButtonShapeSubtitle, l.cardButtonShapePills, l.cardButtonShapeRound, l.cardButtonShapeBar]),
    if (AppPlatform.isWindows)
      SettingSearchEntry('General', l.sectionGeneral, l.startWithWindowsLabel, [l.startWithWindowsSubtitle]),
    SettingSearchEntry('General', l.sectionGeneral, l.settingsClassicWording, [l.settingsClassicWordingOnSubtitle, l.settingsClassicWordingOffSubtitle]),
    if (AppPlatform.lacksPhonePlugins)
      SettingSearchEntry('General', l.sectionGeneral, l.keyboardShortcuts, const []),
    if (!AppPlatform.lacksPhonePlugins && !(AppPlatform.isIOS && MediaQuery.sizeOf(context).shortestSide >= 600))
      SettingSearchEntry('General', l.sectionGeneral, l.settingsLockRotation, [l.settingsLockRotationOnSubtitle, l.settingsLockRotationOffSubtitle]),

    // ── Customize Stats ──
    SettingSearchEntry('Customize Stats', l.settingsCustomizeStats, l.settingsStatsTab, [l.settingsStatsTabDesc, l.settingsOpenStats]),
    SettingSearchEntry('Customize Stats', l.settingsCustomizeStats, l.statsGoalTitle, [l.statsGoalDaily, l.statsGoalWeekly, l.statsGoalMonthly, l.statsGoalOff]),
    SettingSearchEntry('Customize Stats', l.settingsCustomizeStats, l.statsWeekStartsOn, [l.absorbingSharedSunday, l.absorbingSharedMonday, l.absorbingSharedSaturday]),
    SettingSearchEntry('Customize Stats', l.settingsCustomizeStats, l.statsBookChallengeTitle, [l.statsBookChallengeDesc]),
    SettingSearchEntry('Customize Stats', l.settingsCustomizeStats, l.statsChartTitle, [l.statsChartBar, l.statsChartLine, l.statsChartDays7, l.statsChartDays30]),
    SettingSearchEntry('Customize Stats', l.settingsCustomizeStats, l.statsSectionsTitle, [l.dragToReorderTapEye]),

    if (!desktop)
      SettingSearchEntry('Playback', l.sectionPlayback, l.fullScreenPlayer, [l.fullScreenPlayerOnSubtitle, l.fullScreenPlayerOffSubtitle]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.coverPlayPause, [l.coverPlayPauseOnSubtitle, l.coverPlayPauseOffSubtitle]),
    if (!desktop)
      SettingSearchEntry('Appearance', l.sectionAppearance, l.cardSwipeStyle, [l.cardSwipeStyleClassic, l.cardSwipeStyleCarousel, l.cardSwipeStyleStack]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.cardScrubbers, [l.cardScrubbersBothSubtitle, l.cardScrubbersChapterSubtitle, l.cardScrubbersLockedSubtitle]),
    SettingSearchEntry('Appearance', l.sectionAppearance, l.bookBarChapterMarks, [l.bookBarChapterMarksSubtitle]),
    SettingSearchEntry('Appearance', l.sectionAppearance, l.chapterButtonsOnBar, [l.chapterButtonsOnBarSubtitle]),
    SettingSearchEntry('Appearance', l.sectionAppearance, l.cardTitleUnderCover, [l.cardTitleUnderCoverSubtitle]),
    if (expressive || desktop)
      SettingSearchEntry('Appearance', l.sectionAppearance, l.cardControlShapes, [l.cardControlShapesSubtitle]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.speedAdjustedTime, [l.speedAdjustedTimeOnSubtitle, l.speedAdjustedTimeOffSubtitle]),
    if (!AppPlatform.lacksPhonePlugins)
      SettingSearchEntry('Playback', l.sectionPlayback, l.keepScreenOnPlayer, [l.keepScreenOnPlayerSubtitle]),
    if (desktop)
      SettingSearchEntry('Playback', l.sectionPlayback, l.chapterProgressInNowPlayingBar, [l.chapterProgressInNowPlayingBarOnSubtitle, l.chapterProgressInNowPlayingBarOffSubtitle]),
    SettingSearchEntry('Playback', l.sectionPlayback, w.mergeLibraries, [w.mergeLibrariesOnSubtitle, w.mergeLibrariesOffSubtitle, l.settingsMergeImpliedByPodcastTab]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.queueMode, [l.queueModeMergedSubtitle, l.queueModeBooks, l.queueModePodcasts, l.queueModeOff, l.queueModeManual, l.queueModeAuto, l.queueModeSeriesLabel, l.queueModeShowLabel, l.queueModePlaylist]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.autoDownloadQueue, [l.autoDownloadQueueOffSubtitle]),
    SettingSearchEntry('Appearance', l.sectionAppearance, l.resetButtonGrid, const []),

    // ── Playback ──
    SettingSearchEntry('Playback', l.sectionPlayback, l.defaultSpeed, [l.defaultSpeedSubtitle]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.resetSpeedPresets, [l.resetSpeedPresetsSubtitle]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.skipBack, const []),
    SettingSearchEntry('Playback', l.sectionPlayback, l.skipForward, const []),
    SettingSearchEntry('Playback', l.sectionPlayback, l.chapterBarrierOnRewind, [l.chapterBarrierOnRewindOnSubtitle, l.chapterBarrierOnRewindOffSubtitle]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.longSkipButtons, [l.longSkipButtonsOnSubtitle, l.longSkipButtonsOffSubtitle]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.longSkipBack, const []),
    SettingSearchEntry('Playback', l.sectionPlayback, l.longSkipForward, const []),
    SettingSearchEntry('Playback', l.sectionPlayback, l.autoRewindOnResume, [l.autoRewindOffSubtitle]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.rewindRange, const []),
    SettingSearchEntry('Playback', l.sectionPlayback, l.rewindAfterPausedFor, [l.rewindAnyPause, l.rewindAlwaysDescription]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.chapterBarrier, [l.chapterBarrierSubtitle]),
    SettingSearchEntry('Playback', l.sectionPlayback, l.rewindOnSessionStart, [l.autoRewindOffSubtitle]),

    // ── Media Controls ──
    if (!desktop) ...[
      SettingSearchEntry('Media Controls', l.sectionMediaControls, l.chapterProgressInNotification, [l.chapterProgressInNotificationIos, l.chapterProgressOnSubtitle, l.chapterProgressOnSubtitleIos, l.chapterProgressOffSubtitle]),
      SettingSearchEntry('Media Controls', l.sectionMediaControls, l.nowPlayingText, [l.nowPlayingTextSubtitle, l.nowPlayingPiecePercent, l.nowPlayingPieceTimeLeft, l.nowPlayingPieceNarrator, l.nowPlayingPieceSeries]),
      SettingSearchEntry('Media Controls', l.sectionMediaControls, l.castThroughPhoneLabel, [l.castThroughPhoneSubtitle, l.settingsGroupCasting]),
      SettingSearchEntry('Media Controls', l.sectionMediaControls, l.lockSeekBar, [l.lockSeekBarOnSubtitle, l.lockSeekBarOffSubtitle]),
      if (AppPlatform.isAndroid) ...[
        SettingSearchEntry('Media Controls', l.sectionMediaControls, l.settingsDuckInterruptions, [l.settingsDuckInterruptionsOnSubtitle, l.settingsDuckInterruptionsOffSubtitle]),
        SettingSearchEntry('Media Controls', l.sectionMediaControls, l.speedBookmarkInControls, [l.speedBookmarkOnSubtitle, l.speedBookmarkOffSubtitle]),
        if (!AppPlatform.isTv)
          SettingSearchEntry('Media Controls', l.sectionMediaControls, l.homeScreenWidgets, [l.homeScreenWidgetsSubtitle, l.widgetSettingsContinueTitle, l.widgetSettingsStatsTitle]),
      ],
    ],

    // ── Car ──
    if (!AppPlatform.lacksPhonePlugins) ...[
      SettingSearchEntry('Car', AppPlatform.isIOS ? l.sectionCarIos : l.sectionCar,
          AppPlatform.isIOS ? l.carConnectAutoplayIos : l.carConnectAutoplay,
          [l.carConnectAutoplayOnSubtitle, l.carConnectAutoplayOffSubtitle]),
      SettingSearchEntry('Car', AppPlatform.isIOS ? l.sectionCarIos : l.sectionCar, l.keepScreenOnCarMode, [l.keepScreenOnCarModeSubtitle]),
      SettingSearchEntry('Car', AppPlatform.isIOS ? l.sectionCarIos : l.sectionCar, l.carBookOrder, [l.title, l.author, l.dateAdded]),
      SettingSearchEntry('Car', AppPlatform.isIOS ? l.sectionCarIos : l.sectionCar, l.carBookOrderReverse, [l.carBookOrderReverseSubtitle]),
      SettingSearchEntry('Car', AppPlatform.isIOS ? l.sectionCarIos : l.sectionCar, l.carPodcastOrder, [l.title, l.dateAdded]),
      SettingSearchEntry('Car', AppPlatform.isIOS ? l.sectionCarIos : l.sectionCar, l.carEpisodesOldestFirst, [l.carEpisodesOldestFirstSubtitle]),
      SettingSearchEntry('Car', AppPlatform.isIOS ? l.sectionCarIos : l.sectionCar, l.carGroupContinue, [l.carGroupContinueSubtitle]),
    ],

    // ── Siri ──
    if (AppPlatform.isIOS) ...[
      SettingSearchEntry('Siri', l.sectionSiri, l.siriUseWithSiri, [l.siriStatusAsk, 'Shortcuts', 'voice']),
      SettingSearchEntry('Siri', l.sectionSiri, l.siriThingsToSay, [l.siriExamples]),
    ],

    // ── Sleep Timer ──
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.shakeDuringSleepTimer, [l.shakeOff, l.shakeAddTime, l.shakeReset]),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.shakeSensitivity, [l.shakeSensitivityVeryLow, l.shakeSensitivityLow, l.shakeSensitivityMedium, l.shakeSensitivityHigh, l.shakeSensitivityVeryHigh]),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.buttonDuringSleepTimer, [l.shakeOff, l.shakeAddTime, l.shakeReset, l.buttonDuringSleepTimerHint]),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.sleepAddAmount, const []),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.resetTimerOnPause, [l.resetTimerOnPauseOnSubtitle, l.resetTimerOnPauseOffSubtitle]),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.sleepTimerSheetRewindOnSleep, const []),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.fadeVolumeBeforeSleep, [l.fadeVolumeOffSubtitle]),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.chimeBeforeSleep, [l.chimeBeforeSleepOnSubtitle, l.chimeBeforeSleepOffSubtitle]),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.windDownDuration, const []),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.autoSleepTimer, [l.autoSleepTimerOffSubtitle]),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.windowStart, const []),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.windowEnd, const []),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.endOfChapterShort, [l.endOfChapterOnSubtitle, l.endOfChapterOffSubtitle]),
    SettingSearchEntry('Sleep Timer', l.sectionSleepTimer, l.timerDuration, const []),

    // ── Downloads & Storage ──
    if (!AppPlatform.lacksDownloads && (!desktop || AppPlatform.isWindows)) ...[
      SettingSearchEntry('Downloads & Storage', l.sectionDownloadsAndStorage, l.downloadOverWifiOnly, [l.downloadOverWifiOnSubtitle, l.downloadOverWifiOffSubtitle]),
      SettingSearchEntry('Downloads & Storage', l.sectionDownloadsAndStorage, l.autoDownloadOnWifi, [l.autoDownloadOnWifiOnSubtitle, l.autoDownloadOnWifiOffSubtitle]),
      SettingSearchEntry('Downloads & Storage', l.sectionDownloadsAndStorage, l.settingsAutoDownloadSeries, [l.settingsAutoDownloadSeriesOnSubtitle, l.settingsAutoDownloadSeriesOffSubtitle]),
      if (podcasts)
        SettingSearchEntry('Downloads & Storage', l.sectionDownloadsAndStorage, l.settingsAutoDownloadShows, [l.settingsAutoDownloadShowsOnSubtitle, l.settingsAutoDownloadShowsOffSubtitle]),
      SettingSearchEntry('Downloads & Storage', l.sectionDownloadsAndStorage, l.concurrentDownloads, const []),
      SettingSearchEntry('Downloads & Storage', l.sectionDownloadsAndStorage, l.autoDownload, [l.autoDownloadSubtitle]),
      SettingSearchEntry('Downloads & Storage', l.sectionDownloadsAndStorage, l.keepNext, const []),
      SettingSearchEntry('Downloads & Storage', l.sectionDownloadsAndStorage, w.deleteAbsorbedDownloads, [l.deleteAbsorbedOnSubtitle, l.deleteAbsorbedOffSubtitle, l.deleteFinishedElsewhere, l.deleteFinishedElsewhereSubtitle]),
      if (!AppPlatform.isIOS)
        SettingSearchEntry('Downloads & Storage', l.sectionDownloadsAndStorage, l.downloadLocation, const []),
      SettingSearchEntry('Downloads & Storage', l.sectionDownloadsAndStorage, l.manageDownloads, const []),
      SettingSearchEntry('Downloads & Storage', l.sectionDownloadsAndStorage, l.streamingCache, [l.streamingCacheOffSubtitle, l.streamingCacheOff, l.clearCache]),
    ],

    // ── Library ──
    SettingSearchEntry('Library', l.sectionLibrary, l.settingsPodcastTab, [l.settingsPodcastTabDesc]),
    SettingSearchEntry('Library', l.sectionLibrary, l.settingsPodcastTabLibrary, const []),
    if (!desktop)
      SettingSearchEntry('Library', l.sectionLibrary, l.libraryRowsSetting, [l.libraryRowsSettingOnSubtitle, l.libraryRowsSettingOffSubtitle]),
    SettingSearchEntry('Library', l.sectionLibrary, l.libraryShelfRowsSetting, [l.libraryShelfRowsSettingOnSubtitle, l.libraryShelfRowsSettingOffSubtitle]),
    SettingSearchEntry('Library', l.sectionLibrary, l.libraryAlphabetBarSetting, [l.libraryAlphabetBarSettingOnSubtitle, l.libraryAlphabetBarSettingOffSubtitle]),
    SettingSearchEntry('Library', l.sectionLibrary, l.hideEbookOnlyTitles, [l.hideEbookOnlyOnSubtitle, l.hideEbookOnlyOffSubtitle]),
    if (titleOrder)
      SettingSearchEntry('Library', l.sectionLibrary, l.titleOrderTitle, [l.titleOrderSkipArticles, l.titleOrderAsWritten]),
    SettingSearchEntry('Library', l.sectionLibrary, l.showGoodreadsButton, [l.showGoodreadsOnSubtitle, l.showGoodreadsOffSubtitle]),
    SettingSearchEntry('Library', l.sectionLibrary, l.showExplicitBadge, [l.showExplicitBadgeOnSubtitle, l.showExplicitBadgeOffSubtitle]),
    SettingSearchEntry('Library', l.sectionLibrary, l.showEbookBadge, [l.showEbookBadgeOnSubtitle, l.showEbookBadgeOffSubtitle]),
    SettingSearchEntry('Library', l.sectionLibrary, l.coverShapeLabel, [l.coverShapeDefault, l.coverShapeSquare, l.coverShapeRectangle]),
    SettingSearchEntry('Library', l.sectionLibrary, l.subtitleVisibilityLabel, [l.subtitleVisibilityDefault, l.subtitleVisibilityShow, l.subtitleVisibilityHide]),
    SettingSearchEntry('Library', l.sectionLibrary, l.currentLibrarySkipOverride, [l.currentLibrarySkipOverrideOnSubtitle, l.currentLibrarySkipOverrideOffSubtitle]),
    SettingSearchEntry('Library', l.sectionLibrary, l.currentLibrarySpeedOverride, [l.currentLibrarySpeedOverrideOnSubtitle, l.currentLibrarySpeedOverrideOffSubtitle]),
    SettingSearchEntry('Library', l.sectionLibrary, l.currentLibrarySkipBack, const []),
    SettingSearchEntry('Library', l.sectionLibrary, l.currentLibrarySkipForward, const []),

    // ── Permissions ──
    if (!desktop) ...[
      SettingSearchEntry('Permissions', l.sectionPermissions, l.notifications, [l.notificationsSubtitle]),
      if (AppPlatform.isAndroid) ...[
        SettingSearchEntry('Permissions', l.sectionPermissions, l.settingsEpisodeNotifs, [l.settingsEpisodeNotifsDesc]),
        SettingSearchEntry('Permissions', l.sectionPermissions, l.unrestrictedBattery, [l.unrestrictedBatterySubtitle]),
      ],
    ],

    // ── Issues & Support ──
    SettingSearchEntry('Issues & Support', l.sectionIssuesAndSupport, l.showTipsAgain, [l.showTipsAgainSubtitle]),
    SettingSearchEntry('Issues & Support', l.sectionIssuesAndSupport, l.bugsAndFeatureRequests, [l.bugsAndFeatureRequestsSubtitle]),
    SettingSearchEntry('Issues & Support', l.sectionIssuesAndSupport, l.joinDiscord, [l.joinDiscordSubtitle]),
    SettingSearchEntry('Issues & Support', l.sectionIssuesAndSupport, l.contact, [l.contactSubtitle]),
    SettingSearchEntry('Issues & Support', l.sectionIssuesAndSupport, l.enableLogging, [l.enableLoggingOnSubtitle, l.enableLoggingOffSubtitle]),
    SettingSearchEntry('Issues & Support', l.sectionIssuesAndSupport, l.appLogsView, [l.appLogsViewSubtitle]),
    SettingSearchEntry('Issues & Support', l.sectionIssuesAndSupport, l.sendLogs, [l.sendLogsSubtitle]),
    SettingSearchEntry('Issues & Support', l.sectionIssuesAndSupport, l.clearLogs, const []),

    // ── Advanced ──
    if (!desktop)
      SettingSearchEntry('Advanced', l.sectionAdvanced, l.navHoldSettingTitle, [l.navHoldSettingSubtitle]),
    SettingSearchEntry('Advanced', l.sectionAdvanced, l.localServer, [l.localServerOnConnectedSubtitle, l.localServerOnRemoteSubtitle, l.localServerOffSubtitle, l.localServerUrlLabel]),
    SettingSearchEntry('Advanced', l.sectionAdvanced, l.trustAllCertificates, [l.trustAllCertificatesOnSubtitle, l.trustAllCertificatesOffSubtitle]),
    if (AppPlatform.isAndroid)
      SettingSearchEntry('Advanced', l.sectionAdvanced, l.mp3IndexSeeking, [l.mp3IndexSeekingOnSubtitle, l.mp3IndexSeekingOffSubtitle]),
    if (UpdateCheckerService.updatesFromGitHub)
      SettingSearchEntry('Advanced', l.sectionAdvanced, l.includePreReleases, [l.includePreReleasesOnSubtitle, l.includePreReleasesOffSubtitle]),
    SettingSearchEntry('Advanced', l.sectionAdvanced, l.adminRmab, [l.adminRmabConnected, l.adminRmabAskAdmin]),
    SettingSearchEntry('Advanced', l.sectionAdvanced, l.readAlong, [l.readAlongSettingsSubtitle, l.readAlongOpens, l.lyricsFontSize, l.readAlongFollow, l.readAlongStyle, l.readAlongColor, l.readAlongAsReading]),
    SettingSearchEntry('Advanced', l.sectionAdvanced, l.transcriptionTitle, [l.transcriptionAdvancedSubtitle, l.syncReadingListening]),
  ];
}
