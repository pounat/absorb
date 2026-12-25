import 'dart:async';
import 'dart:io';
import 'dart:ui';
// Flutter 3.44 moved CupertinoPageTransitionsBuilder from material.dart to
// cupertino.dart. Older SDKs (incl. local) still re-export it from material,
// so the lint flags this as unnecessary, but Codemagic's stable channel
// needs the explicit cupertino import to compile.
// ignore: unnecessary_import
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'services/web_address.dart';
import 'package:app_links/app_links.dart';
import 'package:provider/provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:desktop_webview_window/desktop_webview_window.dart';
import 'l10n/app_localizations.dart';

import 'package:device_info_plus/device_info_plus.dart';

import 'providers/auth_provider.dart';
import 'providers/library_provider.dart';
import 'services/audio_player_service.dart';
import 'services/api_service.dart';
import 'utils/memory_files.dart';
import 'services/narration_service.dart';
import 'services/narration_stream.dart';
import 'services/download_service.dart';
import 'services/progress_sync_service.dart';
import 'services/local_session_service.dart';
import 'services/notification_cover.dart';
import 'services/metadata_override_service.dart';
import 'services/equalizer_service.dart';
import 'services/sleep_timer_service.dart';
import 'services/settings_sync_service.dart';
import 'services/scoped_prefs.dart';
import 'services/user_account_service.dart';
import 'services/android_auto_service.dart';
import 'services/carplay_service.dart';
import 'services/chromecast_service.dart';
import 'services/episode_notification_service.dart';
import 'services/home_widget_service.dart';
import 'services/siri_service.dart';
import 'services/narrated_books.dart';
import 'services/read_along_files.dart';
import 'services/read_listen_sync.dart';
import 'services/window_backdrop.dart';
import 'widgets/edge_swipe_guard.dart';
import 'widgets/reader_frame.dart';
import 'widgets/reduce_motion.dart';
import 'widgets/tap_spot.dart';
import 'widgets/mini_player_view.dart';
import 'widgets/click_cursor_host.dart';
import 'services/linux_connectivity.dart';
import 'services/windows_media_controls.dart';
import 'services/frame_watch.dart';
import 'services/full_screen.dart';
import 'services/log_service.dart';
import 'services/quick_actions_service.dart';
import 'services/setup_link_service.dart';
import 'services/tv_pairing.dart';
import 'screens/sign_in_tv_screen.dart';
import 'tv/tv_focus_ring.dart';
import 'utils/cover_accent.dart';
import 'utils/tonal_scheme.dart';
import 'utils/wallpaper_color.dart';
import 'tv/tv_pip.dart';
import 'tv/tv_shell.dart';
import 'tv/tv_pair_screen.dart';
import 'widgets/overlay_toast.dart';
import 'services/wording.dart';
import 'utils/app_platform.dart';
import 'screens/login_screen.dart';
import 'screens/app_shell.dart';
import 'widgets/auth_loading_screen.dart';

import 'widgets/expressive.dart';
import 'widgets/beta_logging_notice.dart';
import 'widgets/setup_link_login.dart';
import 'widgets/bookorbit_password_session.dart';
import 'services/app_icon_service.dart';

/// Global notifier so any widget (e.g. settings) can change the theme instantly.
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.dark);

/// Whether the flat (no-gradient) background is active. In dark mode this also
/// switches surfaces to pure black (OLED); in light mode to clean flat white.
final ValueNotifier<bool> flatNotifier = ValueNotifier(false);

/// Whether the Tonal background is chosen: pages, bars, cards and sheets all
/// in shades of the app color, with no neutral gray. Flat and e-ink win over
/// it.
final ValueNotifier<bool> tonalNotifier = ValueNotifier(false);

/// The Tonal strength setting, 0 to 1: how much of the app color gets into
/// the surfaces under the Tonal style.
final ValueNotifier<double> tonalStrengthNotifier = ValueNotifier(tonalStrengthDefault);

/// App color source: 'dynamic' tints the app to the playing book cover,
/// 'manual' pins it to [manualSeedNotifier].
final ValueNotifier<String> colorSourceNotifier = ValueNotifier('dynamic');

/// Fixed seed color used when [colorSourceNotifier] is 'manual'.
final ValueNotifier<Color> manualSeedNotifier = ValueNotifier(const Color(0xFF7C6FBF));

/// Top alpha of the primary-tinted background gradient (0 = flat). Read by
/// screens that paint the gradient so the intensity slider applies everywhere.
final ValueNotifier<double> gradientIntensityNotifier = ValueNotifier(0.06);

/// When true (and color source is manual), the fixed app color is also used on
/// per-book surfaces (detail sheets, the absorbing card background) instead of
/// each book's own cover color.
final ValueNotifier<bool> useColorEverywhereNotifier = ValueNotifier(false);

/// Builds a ColorScheme whose primary accent is exactly [seed] rather than the
/// lighter, desaturated tone Material's seed mapping would pick (which turns a
/// chosen red into pink). Used for the manual app color so swatches read true.
ColorScheme manualColorScheme(Color seed, Brightness brightness) {
  final base = ColorScheme.fromSeed(
    seedColor: seed,
    brightness: brightness,
    dynamicSchemeVariant: DynamicSchemeVariant.vibrant,
  );
  final onSeed = ThemeData.estimateBrightnessForColor(seed) == Brightness.dark
      ? Colors.white
      : Colors.black;
  return base.copyWith(primary: seed, onPrimary: onSeed);
}
/// The usual page slide in half the time, for the Faster animations setting.
class _FasterPageTransitionsBuilder extends CupertinoPageTransitionsBuilder {
  const _FasterPageTransitionsBuilder();

  @override
  Duration get transitionDuration => super.transitionDuration * 0.5;
}

/// Route transition that just shows the page - e-ink panels smear animations
/// into a mess of ghosting, so pages should simply appear.
class _InstantPageTransitionsBuilder extends PageTransitionsBuilder {
  const _InstantPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) =>
      child;
}

TransitionBuilder _reduceMotion(TransitionBuilder? inner) => (context, child) => ReduceMotion(
      level: motionLevelNotifier,
      child: inner == null ? child! : inner(context, child),
    );

/// User-selected language override. null means follow the system language.
final ValueNotifier<Locale?> localeNotifier = ValueNotifier(null);


/// The color picked from the playing item's cover, which the theme is built
/// from. null when nothing is playing or the cover hasn't loaded yet.
final ValueNotifier<Color?> coverSeedNotifier = ValueNotifier(null);

/// Cover colors kept close to the cover instead of softened.
final ValueNotifier<bool> trueCoverColorsNotifier = ValueNotifier(false);

/// Whether to trust all certificates (for self-signed / custom CA setups).
/// Checked dynamically by [_CertOverrides] when any HttpClient is created.
final ValueNotifier<bool> trustAllCertsNotifier = ValueNotifier(false);

/// Keeps iOS from freezing the app halfway through a token refresh, which
/// loses the new pair and signs the user out later (GH #501).
void _wireIosRefreshGuard() {
  const channel = MethodChannel('com.barnabas.absorb/background');
  ApiService.beginBackgroundWork = () async {
    try {
      return await channel.invokeMethod<int>('beginWork');
    } catch (_) {
      return null;
    }
  };
  ApiService.endBackgroundWork = (token) {
    channel.invokeMethod<void>('endWork', token).catchError((_) {});
  };
  ApiService.holdRefreshForNow = () {
    final player = AudioPlayerService();
    return player.isBackgrounded &&
        !player.isPlaying &&
        !CarPlayService().isConnected &&
        !EpisodeNotificationService.backgroundCheckRunning;
  };
}

/// Allows Dart's HTTP stack to trust user-installed / self-signed certificates.
/// Android's network_security_config.xml only covers the native layer; Dart's
/// BoringSSL ignores it, so we override badCertificateCallback globally.
/// Installed once at startup; checks [trustAllCertsNotifier] at HttpClient creation time
/// so that CachedNetworkImage / flutter_cache_manager pick up the setting.
class _CertOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final client = super.createHttpClient(context);
    // Always install the callback so it works even for HttpClient instances
    // created before the setting is loaded from SharedPreferences.
    // flutter_cache_manager (CachedNetworkImage) caches its HttpClient, so
    // checking the flag at validation time (not creation time) is essential.
    client.badCertificateCallback = (_, __, ___) => trustAllCertsNotifier.value;
    return client;
  }
}

/// Enable or disable the global trust-all-certs override.
void applyTrustAllCerts(bool enabled) {
  trustAllCertsNotifier.value = enabled;
}

/// Global navigator key so non-widget code (e.g. app-icon shortcut handlers)
/// can push routes without needing a BuildContext.
final GlobalKey<NavigatorState> rootNavigatorKey =
    GlobalKey<NavigatorState>();

ThemeMode parseThemeMode(String value) {
  switch (value) {
    case 'light': return ThemeMode.light;
    case 'system': return ThemeMode.system;
    case 'oled': return ThemeMode.dark;
    default: return ThemeMode.dark;
  }
}

void applyThemeMode(String value) {
  themeNotifier.value = parseThemeMode(value);
  // Legacy 'oled' is now expressed as dark + flat background.
  if (value == 'oled') flatNotifier.value = true;
}

void applyFlatBackground(bool value) => flatNotifier.value = value;
void applyTonalBackground(bool value) => tonalNotifier.value = value;
void applyTonalStrength(double value) => tonalStrengthNotifier.value = value.clamp(0.0, 1.0);
void applyColorSource(String value) => colorSourceNotifier.value = value;
void applyManualSeed(int argb) => manualSeedNotifier.value = Color(argb);

/// My color follows the system wallpaper when that choice is picked. On a
/// device with no wallpaper color the last color it had stays.
Future<void> applyWallpaperSeed() async {
  final color = await WallpaperColor.read();
  if (color == null || !await PlayerSettings.getManualSeedWallpaper()) return;
  manualSeedNotifier.value = color;
}

/// The wallpaper can change while the app is in the background.
class _WallpaperWatch with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) applyWallpaperSeed();
  }
}
void applyGradientIntensity(double value) => gradientIntensityNotifier.value = value;
void applyUseColorEverywhere(bool value) => useColorEverywhereNotifier.value = value;
void applyTrueCoverColors(bool value) => trueCoverColorsNotifier.value = value;

/// E-ink mode overrides the theme (light, flat, monochrome, no animations)
/// without touching the user's saved appearance settings. The notifier drives
/// the theme rebuild; PlayerSettings.einkMode is the cheap check for
/// non-widget code (socket gating, card backgrounds).
final ValueNotifier<bool> einkModeNotifier = ValueNotifier(false);
void applyEinkModeTheme(bool value) {
  PlayerSettings.einkMode = value;
  einkModeNotifier.value = value;
  syncExpressiveLook();
}

/// Push every appearance setting from storage into the notifiers that drive
/// the theme. The individual appliers above are called by the settings screen
/// as the user changes each one; this is for when the whole store is replaced
/// underneath a running app - a settings-sync pull or a restore - where
/// nothing has told the theme it moved.
Future<void> applyAppearanceFromPrefs() async {
  applyThemeMode(await PlayerSettings.getThemeMode());
  await PlayerSettings.settleLook();
  applyFlatBackground(await PlayerSettings.getFlatBackground());
  applyTonalBackground(await PlayerSettings.getTonalBackground());
  applyEinkModeTheme(await PlayerSettings.getEinkMode());
  // A TV has only the Expressive look.
  setExpressiveLook(AppPlatform.isTv || await PlayerSettings.getMaterialExpressive());
  applyColorSource(await PlayerSettings.getColorSource());
  applyManualSeed(await PlayerSettings.getManualSeedColor());
  await applyWallpaperSeed();
  applyGradientIntensity(await PlayerSettings.getGradientIntensity());
  applyTonalStrength(await PlayerSettings.getTonalStrength());
  applyUseColorEverywhere(await PlayerSettings.getUseColorEverywhere());
  applyTrueCoverColors(await PlayerSettings.getTrueCoverColors());
  motionLevelNotifier.value = await PlayerSettings.getMotionLevel();
  await applyOrientationLock();
}

/// Apply the saved rotation preference. When "lock portrait" is on the app is
/// pinned to portrait; otherwise all orientations are allowed (the default).
/// Safe to call any time the setting changes.
Future<void> applyOrientationLock() async {
  if (AppPlatform.lacksPhonePlugins) return;
  final lock = await PlayerSettings.getLockPortrait();
  await SystemChrome.setPreferredOrientations(lock
      ? const [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]
      : const [
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]);
}

void main(List<String> args) async {
  // On Windows and Linux the single sign-on window draws its title bar with
  // a second run of main, handed these args. Without this, that run started
  // all of Absorb inside the sign-in window and the sign-in never finished.
  if (runWebViewTitleBarWidget(args)) return;
  if (!AppPlatform.isWeb) HttpOverrides.global = _CertOverrides();
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  TapSpot.listen();
  if (AppPlatform.isAndroid) widgetsBinding.addObserver(_WallpaperWatch());
  // A right click opens the app's own menus, as it does on Windows.
  if (AppPlatform.isWeb) unawaited(BrowserContextMenu.disableContextMenu());
  WebAddress.instance.start();
  useMemoryFilesInBrowser();
  unawaited(NarrationStream.instance.startInBrowser());
  if (AppPlatform.isLinux) await initializeLinuxConnectivity();
  ReadListenSync.instance.start();
  WindowsMediaControls.instance.start();
  unawaited(WindowBackdrop.load());
  BookOrbitApiService.placeReadingSpot = NarrationService.readingSpotSeconds;
  wireBoPasswordSession();
  unawaited(AppIconService.load());
  BookOrbitApiService.keptNarration = NarrationService.instance.localOverlay;
  ApiService.pageReadElsewhere = NarrationService.pageReadElsewhere;
  if (AppPlatform.isIOS) _wireIosRefreshGuard();
  try {
    await Future.wait([NarratedBooks.load(), ReadAlongFiles.load()]).timeout(const Duration(seconds: 2));
  } catch (_) {}
  final setupLinkStream = AppPlatform.lacksPhonePlugins ? null : AppLinks().uriLinkStream;

  // These calls use platform channels that require an Activity. When Android
  // Auto cold-starts the app for the MediaBrowserService, no Activity exists
  // and these calls can hang forever - blocking runApp() and freezing on the
  // splash screen. Wrap in try-catch with a timeout so we always reach runApp().
  if (!AppPlatform.lacksPhonePlugins) {
    try {
      FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
    } catch (_) {}
  }

  try {
    await applyOrientationLock().timeout(const Duration(seconds: 2));
  } catch (_) {}

  // Known before the first frame: the app is laid out for a remote from the
  // start on a TV.
  if (AppPlatform.isAndroid) {
    try {
      final info = await DeviceInfoPlugin().androidInfo.timeout(const Duration(seconds: 2));
      AppPlatform.isTv = info.systemFeatures.contains('android.software.leanback');
    } catch (_) {}
    // A TV has only the remote, so focus always shows, not only after the
    // first key press as Flutter assumes.
    if (AppPlatform.isTv) FocusManager.instance.highlightStrategy = FocusHighlightStrategy.alwaysTraditional;
  }

  // Load saved theme preference so we render the correct theme immediately
  try {
    var savedTheme = await PlayerSettings.getThemeMode();
    // Migrate legacy OLED mode to dark + flat background.
    if (savedTheme == 'oled') {
      await PlayerSettings.setThemeMode('dark');
      await PlayerSettings.setFlatBackground(true);
      savedTheme = 'dark';
    }
    applyThemeMode(savedTheme);
    await PlayerSettings.settleLook();
    flatNotifier.value = await PlayerSettings.getFlatBackground();
    tonalNotifier.value = await PlayerSettings.getTonalBackground();
    applyEinkModeTheme(await PlayerSettings.getEinkMode());
    // A TV has only the Expressive look.
    setExpressiveLook(AppPlatform.isTv || await PlayerSettings.getMaterialExpressive());
    colorSourceNotifier.value = await PlayerSettings.getColorSource();
    manualSeedNotifier.value = Color(await PlayerSettings.getManualSeedColor());
    await applyWallpaperSeed();
    gradientIntensityNotifier.value = await PlayerSettings.getGradientIntensity();
    applyTonalStrength(await PlayerSettings.getTonalStrength());
    useColorEverywhereNotifier.value = await PlayerSettings.getUseColorEverywhere();
    trueCoverColorsNotifier.value = await PlayerSettings.getTrueCoverColors();
    final savedLang = await PlayerSettings.getLanguage();
    if (savedLang.isNotEmpty) localeNotifier.value = Locale(savedLang);
    motionLevelNotifier.value = await PlayerSettings.getMotionLevel();
    classicWordingNotifier.value = await PlayerSettings.getClassicWording();
    PlayerSettings.showExplicitBadge = await PlayerSettings.getShowExplicitBadge();
    PlayerSettings.showEbookBadge = await PlayerSettings.getShowEbookBadge();
    PlayerSettings.mp3IndexSeeking = await PlayerSettings.getMp3IndexSeeking();
    PlayerSettings.coverSize = await PlayerSettings.getCoverSize();
    PlayerSettings.cardButtonFill = await PlayerSettings.getCardButtonFill();
    PlayerSettings.cardControlShapes = await PlayerSettings.getCardControlShapes();
    PlayerSettings.haptics = await PlayerSettings.getHaptics();
    await PlayerSettings.getCardBackground();
    // Restore last cover seed color so the theme doesn't flash on startup
    {
      final seedInt = await PlayerSettings.getCoverSeedColor();
      if (seedInt != null) {
        final seedColor = Color(seedInt);
        coverSeedNotifier.value = seedColor;
      }
    }
  } catch (_) {}

  // Trust user-installed / self-signed certificates if the user opted in
  try {
    applyTrustAllCerts(await PlayerSettings.getTrustAllCerts());
  } catch (_) {}

  // Capture Flutter framework errors (widget build failures, etc.)
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    LogService().log('[CRASH] FlutterError: ${details.exceptionAsString()}\n${details.stack}');
  };

  // Capture unhandled Dart exceptions (async errors, null dereferences, etc.)
  PlatformDispatcher.instance.onError = (error, stack) {
    LogService().log('[CRASH] Unhandled: $error\n$stack');
    return true;
  };

  // Remove native splash — Flutter will render the AuthGate splash immediately
  if (!AppPlatform.lacksPhonePlugins) {
    try {
      FlutterNativeSplash.remove();
    } catch (_) {}
  }

  FullScreen.closesSomething = () => rootNavigatorKey.currentState?.canPop() ?? false;
  FullScreen.start();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProxyProvider<AuthProvider, LibraryProvider>(
          create: (_) => LibraryProvider(),
          update: (_, auth, lib) => lib!..updateAuth(auth),
        ),
      ],
      child: AbsorbApp(setupLinkStream: setupLinkStream),
    ),
  );
}

class AbsorbApp extends StatelessWidget {
  final Stream<Uri>? setupLinkStream;

  const AbsorbApp({super.key, this.setupLinkStream});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        themeNotifier,
        flatNotifier,
        tonalNotifier,
        tonalStrengthNotifier,
        localeNotifier,
        coverSeedNotifier,
        trueCoverColorsNotifier,
        classicWordingNotifier,
        colorSourceNotifier,
        manualSeedNotifier,
        gradientIntensityNotifier,
        useColorEverywhereNotifier,
        einkModeNotifier,
        motionLevelNotifier,
      ]),
      builder: (context, _) {
        final isEink = einkModeNotifier.value;
        final currentMode = isEink ? ThemeMode.light : themeNotifier.value;
        final isFlat = flatNotifier.value || isEink;
        final isTonal = tonalNotifier.value && !isFlat;
        final overrideLocale = localeNotifier.value;
        // Japanese shares many codepoints with Chinese (Han unification) but
        // draws some kanji differently. Flutter on Android doesn't hint the
        // text engine per locale, so it falls back to Chinese glyph shapes.
        // When the app is running in Japanese, prepend a bundled Japanese font
        // so kanji render with the right shapes. Other languages are untouched.
        final isJapanese =
            (overrideLocale ?? WidgetsBinding.instance.platformDispatcher.locale)
                .languageCode == 'ja';
        final cjkFallback = isJapanese ? const ['NotoSansJP'] : null;
        final isManual = colorSourceNotifier.value == 'manual';

        final isDark = currentMode == ThemeMode.dark ||
            (currentMode == ThemeMode.system &&
                WidgetsBinding.instance.platformDispatcher.platformBrightness ==
                    Brightness.dark);

        const defaultSeed = Color(0xFF7C6FBF); // deep muted purple
        final seedColor = isManual
            ? manualSeedNotifier.value
            : (coverSeedNotifier.value ?? defaultSeed);

        // Manual presets use the vibrant variant so the app color closely
        // matches the chosen swatch. Flat mode also goes vibrant: with the
        // gradient glow gone, the accent color is the only place color shows,
        // so it needs to pop. Dynamic + non-flat keeps the softer default.
        // True cover colors keeps the main color close to the cover.
        final variant = (isManual || isFlat)
            ? DynamicSchemeVariant.vibrant
            : DynamicSchemeVariant.tonalSpot;
        final trueCover = !isManual && trueCoverColorsNotifier.value && coverSeedNotifier.value != null;

        ColorScheme darkScheme = isManual
            ? manualColorScheme(seedColor, Brightness.dark)
            : ColorScheme.fromSeed(
                seedColor: seedColor,
                brightness: Brightness.dark,
                dynamicSchemeVariant: variant,
              );

        if (trueCover) darkScheme = trueCoverScheme(seedColor, darkScheme);

        // Keep dark surfaces neutral so cards/sheets match the scaffold and
        // app bars; the seed color shows through the gradient glow and accents,
        // not tinted surfaces (tinted dark surfaces read as muddy/mismatched).
        // Flat goes pure black so OLED pixels turn fully off.
        darkScheme = darkScheme.copyWith(
          surface: isFlat ? Colors.black : const Color(0xFF0E0E0E),
          surfaceContainerLowest: isFlat ? Colors.black : const Color(0xFF0A0A0A),
          surfaceContainerLow: isFlat ? Colors.black : const Color(0xFF141414),
          surfaceContainer: isFlat ? const Color(0xFF050505) : const Color(0xFF181818),
          surfaceContainerHigh: isFlat ? const Color(0xFF0A0A0A) : const Color(0xFF1E1E1E),
          surfaceContainerHighest: isFlat ? const Color(0xFF0F0F0F) : const Color(0xFF242424),
        );

        ColorScheme lightScheme = isManual
            ? manualColorScheme(seedColor, Brightness.light)
            : ColorScheme.fromSeed(
                seedColor: seedColor,
                brightness: Brightness.light,
                dynamicSchemeVariant: variant,
              );

        if (trueCover) lightScheme = trueCoverScheme(seedColor, lightScheme);

        // Same idea in light: neutral surfaces, color from the glow + accents.
        // Flat goes clean white.
        lightScheme = lightScheme.copyWith(
          surface: isFlat ? Colors.white : const Color(0xFFF6F6F6),
          surfaceContainerLowest: Colors.white,
          surfaceContainerLow: isFlat ? Colors.white : const Color(0xFFF1F1F1),
          surfaceContainer: isFlat ? const Color(0xFFF7F7F7) : const Color(0xFFECECEC),
          surfaceContainerHigh: isFlat ? const Color(0xFFF2F2F2) : const Color(0xFFE6E6E6),
          surfaceContainerHighest: isFlat ? const Color(0xFFEDEDED) : const Color(0xFFE0E0E0),
        );

        // Tonal: the surfaces are shades of the app color instead. Soft cover
        // calms them; True cover and a color picked by hand keep them rich.
        if (isTonal) {
          final soft = !isManual && !trueCoverColorsNotifier.value;
          final amount = tonalStrengthNotifier.value;
          darkScheme = tonalScheme(darkScheme, seedColor, soft: soft, amount: amount);
          lightScheme = tonalScheme(lightScheme, seedColor, soft: soft, amount: amount);
        }

        // Set system chrome to match active theme
        SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
          systemNavigationBarColor: isTonal
              ? (isDark ? darkScheme.surface : lightScheme.surface)
              : isDark
                  ? Colors.black
                  : (isFlat ? Colors.white : const Color(0xFFF5F5F5)),
          systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        ));

        // E-ink panels dither mid greys into visible noise, so the light
        // scheme goes monochrome high-contrast: black ink on white paper, and
        // the color accents (which would render as grey anyway) become black.
        if (isEink) {
          lightScheme = lightScheme.copyWith(
            primary: Colors.black,
            onPrimary: Colors.white,
            primaryContainer: Colors.white,
            onPrimaryContainer: Colors.black,
            secondary: Colors.black,
            onSecondary: Colors.white,
            // Selected chips/segments paint secondaryContainer - near-white
            // reads as "nothing selected" on e-ink, so selection goes solid
            // black with white text.
            secondaryContainer: Colors.black,
            onSecondaryContainer: Colors.white,
            tertiary: Colors.black,
            onTertiary: Colors.white,
            tertiaryContainer: const Color(0xFFEFEFEF),
            onTertiaryContainer: Colors.black,
            onSurface: Colors.black,
            onSurfaceVariant: Colors.black,
            outline: Colors.black,
            outlineVariant: Colors.black54,
            surfaceTint: Colors.transparent,
            inverseSurface: Colors.black,
            onInverseSurface: Colors.white,
            inversePrimary: Colors.white,
          );
        }

            final pageTransition = isEink || motionLevelNotifier.value == MotionLevel.off
                ? const PageTransitionsTheme(
                    builders: {
                      TargetPlatform.android: _InstantPageTransitionsBuilder(),
                      TargetPlatform.iOS: _InstantPageTransitionsBuilder(),
                    },
                  )
                : motionLevelNotifier.value == MotionLevel.faster
                    ? const PageTransitionsTheme(
                        builders: {
                          TargetPlatform.android: _FasterPageTransitionsBuilder(),
                          TargetPlatform.iOS: _FasterPageTransitionsBuilder(),
                        },
                      )
                : const PageTransitionsTheme(
                    builders: {
                      TargetPlatform.android: CupertinoPageTransitionsBuilder(),
                      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
                    },
                  );

            return MaterialApp(
              navigatorKey: rootNavigatorKey,
              navigatorObservers: [if (AppPlatform.isWeb) WebAddress.pages],
              title: 'Absorb',
              debugShowCheckedModeBanner: false,
              scrollBehavior:
                  AppPlatform.lacksPhonePlugins ? const _AppScrollBehavior() : null,
              // On a TV the arrows move between controls; a slider only takes
              // them after OK, instead of keeping every arrow once reached.
              // Material's focus highlight is a faint wash, invisible from
              // the couch; a TV gets a strong one.
              builder: _reduceMotion(AppPlatform.isTv
                  ? (context, child) {
                      final theme = Theme.of(context);
                      return MediaQuery(
                        data: MediaQuery.of(context).copyWith(navigationMode: NavigationMode.directional),
                        child: Theme(
                          data: theme.copyWith(focusColor: theme.colorScheme.onSurface.withValues(alpha: 0.32)),
                          // The ring over everything shows where the remote is
                          // on every standard control, sheets and dialogs too.
                          // In the corner window it shows only the cover;
                          // the app stays as it was underneath.
                          child: ValueListenableBuilder<bool>(
                            valueListenable: TvPip.inPip,
                            builder: (context, pip, _) => Stack(children: [
                              Offstage(offstage: pip, child: TickerMode(enabled: !pip, child: child!)),
                              if (!pip) const TvFocusRing(),
                              if (pip) const Positioned.fill(child: TvPipView()),
                            ]),
                          ),
                        ),
                      );
                    }
                  : AppPlatform.isWindows
                      ? (context, child) => WindowBackdropHost(
                            child: MiniWindowHost(child: ClickCursorHost(child: child!)),
                          )
                      : AppPlatform.isWeb
                          ? (context, child) => WebMiniHost(child: ClickCursorHost(child: child!))
                          : AppPlatform.isAndroid
                              ? (context, child) => EdgeSwipeGuard(child: child!)
                              : null),
              locale: overrideLocale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              localeResolutionCallback: (locale, supportedLocales) {
                if (locale != null) {
                  for (final supported in supportedLocales) {
                    if (supported.languageCode == locale.languageCode) {
                      return supported;
                    }
                  }
                }
                return const Locale('en');
              },
              themeMode: currentMode,
              // A new book recolors every surface under Tonal, not only the
              // accent, so the change is given longer to fade.
              themeAnimationDuration: isTonal ? const Duration(milliseconds: 450) : kThemeAnimationDuration,
              theme: ThemeData(
                useMaterial3: true,
                colorScheme: lightScheme,
                fontFamilyFallback: cjkFallback,
                scaffoldBackgroundColor: lightScheme.surface,
                // Ink ripples ghost on e-ink, so touch feedback goes silent.
                splashFactory: isEink ? NoSplash.splashFactory : null,
                highlightColor: isEink ? Colors.transparent : null,
                cardTheme: CardThemeData(
                  color: lightScheme.surfaceContainerHigh,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    // Near-white surfaces blend together on e-ink; a hairline
                    // keeps cards readable as cards.
                    side: isEink
                        ? const BorderSide(color: Colors.black38)
                        : BorderSide.none,
                  ),
                ),
                navigationBarTheme: NavigationBarThemeData(
                  backgroundColor: lightScheme.surface,
                  // E-ink: a solid black pill with a white icon beats a 15%
                  // tint that dithers away.
                  indicatorColor: isEink
                      ? Colors.black
                      : lightScheme.primary.withValues(alpha: 0.15),
                  iconTheme: isEink
                      ? WidgetStateProperty.resolveWith(
                          (states) => IconThemeData(
                            color: states.contains(WidgetState.selected)
                                ? Colors.white
                                : Colors.black,
                          ),
                        )
                      // The selected tab wears the app's color.
                      : WidgetStateProperty.resolveWith(
                          (states) => IconThemeData(
                            size: 24,
                            color: states.contains(WidgetState.selected)
                                ? lightScheme.primary
                                : lightScheme.onSurfaceVariant,
                          ),
                        ),
                  labelTextStyle: WidgetStatePropertyAll(
                    TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: lightScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                appBarTheme: AppBarTheme(
                  backgroundColor: lightScheme.surface,
                  surfaceTintColor: Colors.transparent,
                  scrolledUnderElevation: 0,
                ),
                searchBarTheme: SearchBarThemeData(
                  backgroundColor: WidgetStatePropertyAll(
                    lightScheme.surfaceContainerHigh,
                  ),
                  elevation: const WidgetStatePropertyAll(0),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                bottomSheetTheme: BottomSheetThemeData(
                  backgroundColor: lightScheme.surfaceContainerLow,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  constraints: AppPlatform.lacksPhonePlugins
                      ? const BoxConstraints(maxWidth: 640)
                      : null,
                ),
                snackBarTheme: SnackBarThemeData(
                  backgroundColor: lightScheme.inverseSurface,
                  contentTextStyle: TextStyle(color: lightScheme.onInverseSurface),
                  actionTextColor: lightScheme.inversePrimary,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                pageTransitionsTheme: pageTransition,
              ),
              darkTheme: ThemeData(
                useMaterial3: true,
                colorScheme: darkScheme,
                fontFamilyFallback: cjkFallback,
                scaffoldBackgroundColor: darkScheme.surface,
                cardTheme: CardThemeData(
                  color: darkScheme.surfaceContainerHigh,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                navigationBarTheme: NavigationBarThemeData(
                  backgroundColor: darkScheme.surface,
                  indicatorColor: darkScheme.primary.withValues(alpha: 0.15),
                  iconTheme: WidgetStateProperty.resolveWith(
                    (states) => IconThemeData(
                      size: 24,
                      color: states.contains(WidgetState.selected)
                          ? darkScheme.primary
                          : darkScheme.onSurfaceVariant,
                    ),
                  ),
                  labelTextStyle: WidgetStatePropertyAll(
                    TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: darkScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                appBarTheme: AppBarTheme(
                  backgroundColor: darkScheme.surface,
                  surfaceTintColor: Colors.transparent,
                  scrolledUnderElevation: 0,
                ),
                searchBarTheme: SearchBarThemeData(
                  backgroundColor: WidgetStatePropertyAll(
                    darkScheme.surfaceContainerHigh,
                  ),
                  elevation: const WidgetStatePropertyAll(0),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                bottomSheetTheme: BottomSheetThemeData(
                  backgroundColor: isTonal
                      ? darkScheme.surfaceContainer
                      : (isFlat ? Colors.black : const Color(0xFF1A1A1A)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  constraints: AppPlatform.lacksPhonePlugins
                      ? const BoxConstraints(maxWidth: 640)
                      : null,
                ),
                snackBarTheme: SnackBarThemeData(
                  backgroundColor: darkScheme.surfaceContainerHighest,
                  contentTextStyle: TextStyle(color: darkScheme.onSurface),
                  actionTextColor: darkScheme.primary,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                pageTransitionsTheme: pageTransition,
              ),
              home: KeepInsets(child: AuthGate(setupLinkStream: setupLinkStream)),
            );
      },
    );
  }
}

class AuthGate extends StatefulWidget {
  final Stream<Uri>? setupLinkStream;

  const AuthGate({super.key, this.setupLinkStream});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  StreamSubscription<Uri>? _setupLinkSubscription;
  Uri? _pendingSetupLink;
  Uri? _activeSetupLink;
  bool _servicesReady = false;
  bool _handlingSetupLink = false;

  @override
  void initState() {
    super.initState();
    _setupLinkSubscription = widget.setupLinkStream?.listen(
      _queueSetupLink,
      onError: (_) {},
    );
    _initServices();
  }

  @override
  void dispose() {
    _setupLinkSubscription?.cancel();
    super.dispose();
  }

  void _queueSetupLink(Uri uri) {
    // A TV's code waits its turn like a setup link: opened by the link, the
    // app has not loaded its saved sign-in yet.
    if (!TvPairLink.isTvLink(uri) && !SetupLinkService.isSetupLink(uri)) return;
    if (_pendingSetupLink == uri || _activeSetupLink == uri) return;
    _pendingSetupLink = uri;
    _tryHandleSetupLink();
  }

  void _tryHandleSetupLink() {
    final link = _pendingSetupLink;
    if (!_servicesReady ||
        _handlingSetupLink ||
        link == null ||
        !mounted ||
        context.read<AuthProvider>().isLoading) {
      return;
    }

    _pendingSetupLink = null;
    _activeSetupLink = link;
    _handlingSetupLink = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await _handleSetupLink(link);
      _activeSetupLink = null;
      _handlingSetupLink = false;
      _tryHandleSetupLink();
    });
  }

  Future<void> _handleSetupLink(Uri link) async {
    if (TvPairLink.isTvLink(link)) {
      _openTvLink(link);
      return;
    }
    await handleSetupLinkLogin(context, link);
  }

  /// A TV's QR code, passed on by its page: sign that TV in to this account.
  void _openTvLink(Uri uri) {
    if (!mounted) return;
    final link = TvPairLink.parse(uri);
    final l = AppLocalizations.of(context)!;
    if (link == null) {
      showOverlayToast(context, l.setupLinkInvalid, icon: Icons.error_outline_rounded);
      return;
    }
    if (!context.read<AuthProvider>().isAuthenticated) {
      showOverlayToast(context, l.signInTvNotSignedIn, icon: Icons.tv_off_rounded);
      return;
    }
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(builder: (_) => SignInTvScreen(link: link)),
    );
  }

  Future<void> _initServices() async {
    // Load device info before log service so the log header has the real
    // app version and device model instead of fallback values.
    await ApiService.initVersion();
    try {
      if (AppPlatform.isAndroid) {
        final info = await DeviceInfoPlugin().androidInfo;
        ApiService.deviceManufacturer = info.manufacturer;
        ApiService.deviceModel = info.model;
        ApiService.deviceSdkInt = info.version.sdkInt;
        AppPlatform.isTv = info.systemFeatures.contains('android.software.leanback');
      } else if (AppPlatform.isIOS) {
        final info = await DeviceInfoPlugin().iosInfo;
        ApiService.deviceManufacturer = 'Apple';
        ApiService.deviceModel = info.utsname.machine;
      } else if (AppPlatform.isWindows) {
        // Audiobookshelf names a device by maker and model, and writes
        // "Unknown" for a missing maker.
        ApiService.deviceManufacturer = 'Microsoft';
        ApiService.deviceModel = (await DeviceInfoPlugin().windowsInfo).productName;
      } else if (AppPlatform.isWeb) {
        final info = await DeviceInfoPlugin().webBrowserInfo;
        final (maker, browser) = switch (info.browserName) {
          BrowserName.chrome => ('Google', 'Chrome'),
          BrowserName.edge => ('Microsoft', 'Edge'),
          BrowserName.firefox => ('Mozilla', 'Firefox'),
          BrowserName.safari => ('Apple', 'Safari'),
          BrowserName.opera => ('Opera', 'Browser'),
          BrowserName.samsungInternet => ('Samsung', 'Internet'),
          _ => ('Web', 'Browser'),
        };
        ApiService.deviceManufacturer = maker;
        final system = switch (defaultTargetPlatform) {
          TargetPlatform.windows => 'Windows',
          TargetPlatform.macOS => 'Mac',
          TargetPlatform.linux => 'Linux',
          TargetPlatform.android => 'Android',
          TargetPlatform.iOS => 'iPhone or iPad',
          _ => null,
        };
        ApiService.deviceModel = system == null ? browser : '$browser on $system';
      }
    } catch (_) {}

    // Initialize log service early so all debugPrint calls are captured in the
    // log file. This is critical for diagnosing startup freezes in production.
    try {
      await BetaLoggingNotice.applyDefault(ApiService.appVersionFull);
    } catch (_) {}
    try {
      final loggingEnabled = await PlayerSettings.getLoggingEnabled();
      await LogService().init(loggingEnabled);
    } catch (_) {}
    FrameWatch.start();

    final sw = Stopwatch()..start();
    debugPrint('[Init] _initServices started');

    // Initialize user account scope FIRST so all ScopedPrefs reads use the
    // correct scoped keys. Without this, settings read before init() would
    // fall back to un-scoped keys and appear as defaults.
    await UserAccountService().init();

    // One-time migration: copy any settings that were written under unscoped
    // keys (before scope was active) to the current user's scoped keys.
    await ScopedPrefs.migrateToScope();

    // Reload settings that were read in main() before scope was active
    var scopedTheme = await PlayerSettings.getThemeMode();
    if (scopedTheme == 'oled') {
      await PlayerSettings.setThemeMode('dark');
      await PlayerSettings.setFlatBackground(true);
      scopedTheme = 'dark';
    }
    applyThemeMode(scopedTheme);
    await PlayerSettings.settleLook();
    flatNotifier.value = await PlayerSettings.getFlatBackground();
    tonalNotifier.value = await PlayerSettings.getTonalBackground();
    applyEinkModeTheme(await PlayerSettings.getEinkMode());
    // A TV has only the Expressive look.
    setExpressiveLook(AppPlatform.isTv || await PlayerSettings.getMaterialExpressive());
    colorSourceNotifier.value = await PlayerSettings.getColorSource();
    manualSeedNotifier.value = Color(await PlayerSettings.getManualSeedColor());
    await applyWallpaperSeed();
    gradientIntensityNotifier.value = await PlayerSettings.getGradientIntensity();
    applyTonalStrength(await PlayerSettings.getTonalStrength());
    useColorEverywhereNotifier.value = await PlayerSettings.getUseColorEverywhere();
    trueCoverColorsNotifier.value = await PlayerSettings.getTrueCoverColors();
    motionLevelNotifier.value = await PlayerSettings.getMotionLevel();
    classicWordingNotifier.value = await PlayerSettings.getClassicWording();
    PlayerSettings.showExplicitBadge = await PlayerSettings.getShowExplicitBadge();
    PlayerSettings.showEbookBadge = await PlayerSettings.getShowEbookBadge();
    PlayerSettings.mp3IndexSeeking = await PlayerSettings.getMp3IndexSeeking();
    PlayerSettings.coverSize = await PlayerSettings.getCoverSize();
    PlayerSettings.cardButtonFill = await PlayerSettings.getCardButtonFill();
    PlayerSettings.cardControlShapes = await PlayerSettings.getCardControlShapes();
    PlayerSettings.haptics = await PlayerSettings.getHaptics();
    await PlayerSettings.getCardBackground();
    // Rotation lock: main() applied it before scope was active, so that pass
    // read the never-written unscoped key and always came up unlocked. The
    // timeout matters: on a headless boot (Android Auto bind) there is no
    // activity, the orientation channel never answers, and a bare await here
    // wedges the entire init - the browse tree never builds.
    try {
      await applyOrientationLock().timeout(const Duration(seconds: 2));
    } catch (_) {}
    // Background new-episode notifications: re-register the periodic job
    // (self-healing after OEM kills) and wire up notification taps.
    // A TV skips the phone-only extras below: episode alerts, the
    // notification prompt, casting, Android Auto, home screen widgets and
    // app icon shortcuts. Nothing on it would use them.
    if (!AppPlatform.lacksPhonePlugins && !AppPlatform.isTv) {
      EpisodeNotificationService.syncRegistration();
      EpisodeNotificationService.initTapHandling();
    }
    // Restore cover seed color
    {
      final seedInt = await PlayerSettings.getCoverSeedColor();
      if (seedInt != null) {
        coverSeedNotifier.value = Color(seedInt);
      }
    }

    // Start auth restoration immediately — it doesn't depend on audio/cast/
    // download services and must not be blocked by a hanging service init.
    if (mounted) {
      context.read<AuthProvider>().tryRestoreSession();
    }

    // Migrate old auto-play booleans → unified queueMode (one-time, no-op after first run)
    debugPrint('[Init] migrateQueueMode... (${sw.elapsedMilliseconds}ms)');
    await PlayerSettings.migrateQueueMode();
    // Migrate unified queueMode → per-type book/podcast modes (one-time)
    await PlayerSettings.migrateBookPodcastQueueMode();

    // Generate persistent device ID for server identification
    debugPrint('[Init] device ID... (${sw.elapsedMilliseconds}ms)');
    await ApiService.initDeviceId();

    // Downloads must be loaded before the audio handler so getChildren()
    // can serve the Android Auto browse tree immediately.
    if (!AppPlatform.lacksDownloads) {
      debugPrint('[Init] DownloadService... (${sw.elapsedMilliseconds}ms)');
      try {
        await DownloadService().init().timeout(const Duration(seconds: 8));
      } catch (e) {
        debugPrint('[Init] DownloadService.init timed out or failed: $e');
      }
      debugPrint('[Init] DownloadService done (${sw.elapsedMilliseconds}ms)');
    }

    // Timeout guards against AudioService.init() hanging when Android killed
    // the app process but kept the MediaBrowserService alive.
    debugPrint('[Init] AudioPlayerService... (${sw.elapsedMilliseconds}ms)');
    try {
      await AudioPlayerService.init().timeout(const Duration(seconds: 8));
    } catch (e) {
      debugPrint('[Init] AudioPlayerService.init timed out or failed: $e');
    }
    // Route cold-start play() calls (headphones / lock screen tap before
    // the UI has bootstrapped the current item) through the existing
    // home-widget restore path. Registered as a static callback to avoid a
    // circular import between AudioPlayerService and HomeWidgetService.
    if (!AppPlatform.lacksPhonePlugins) {
      AudioPlayerService.onColdStartPlayRequested =
          HomeWidgetService().resumeLastPlayedIfAvailable;
      if (AppPlatform.isAndroid) {
        unawaited(AudioPlayerService.handler?.offerPausedIfCarBrowsed());
      }
      // A headset press may have cold-launched this process into the background
      // with the native core already playing - adopt that audio now rather than
      // leaving the lock screen blank until the next press.
      unawaited(AudioPlayerService().adoptBackgroundEngineIfRunning());
    }
    debugPrint('[Init] AudioPlayerService done (${sw.elapsedMilliseconds}ms)');

    if (!AppPlatform.lacksPhonePlugins && !AppPlatform.isTv) {
      try {
        await Permission.notification.request();
      } catch (e) {
        debugPrint('[Init] Permission request failed: $e');
      }
    }

    // Initialize Chromecast (Android only)
    if (AppPlatform.isAndroid && !AppPlatform.isTv) {
      try {
        await ChromecastService().init();
      } catch (e) {
        debugPrint('[Init] Chromecast init failed: $e');
      }
    }

    // Initialize download tracker and progress sync
    debugPrint('[Init] remaining services... (${sw.elapsedMilliseconds}ms)');
    try {
      await ProgressSyncService().init();
      // A killed stream can leave unsynced listening in the streaming buffer;
      // fold it into the offline ledger so the normal flush ships it.
      await ProgressSyncService().migrateOrphanStreamingTime();
      await LocalSessionService().init();
      unawaited(NotificationCover.init());
      await MetadataOverrideService().loadAll();
      if (!AppPlatform.lacksPhonePlugins) await EqualizerService().init();
      await SleepTimerService().loadAutoSleepSettings();
      // Watch for settings changes and pull the synced copy on the way in.
      await SettingsSyncService().startIfEnabled();
      unawaited(SettingsSyncService().onAppForegrounded());
      if (AppPlatform.isAndroid && !AppPlatform.isTv) {
        // Pre-populate Android Auto browse tree in background.
        Future.microtask(() => AndroidAutoService().refresh());
      }
      if (AppPlatform.isIOS) {
        // Initialize CarPlay browse tree.
        CarPlayService().init();
      }
      if (AppPlatform.isMobile && !AppPlatform.isTv) {
        // Initialize homescreen widget
        await HomeWidgetService().init();
      }
      if (AppPlatform.isIOS) {
        // Siri requests wait on this; a Siri launch reaches it headless.
        await SiriService().init();
      }
      // App-icon long-press shortcuts. On Android the service registers
      // dynamic shortcuts + handler; on iOS it only wires the handler since
      // shortcut items themselves are declared statically in Info.plist
      // (so we get real UIKit system icon types like `.play`, `.search`).
      // Depends on AudioPlayerService + HomeWidgetService so they're ready
      // when the shortcut handler fires.
      if (!AppPlatform.lacksPhonePlugins && !AppPlatform.isTv) await QuickActionsService().init();
    } catch (e) {
      debugPrint('[Init] Service init failed: $e');
    }
    debugPrint('[Init] _initServices complete (${sw.elapsedMilliseconds}ms)');
    _servicesReady = true;
    _tryHandleSetupLink();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (!auth.isLoading && _pendingSetupLink != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _tryHandleSetupLink());
    }

    if (auth.isLoading) {
      return const AuthLoadingScreen();
    }

    if (AppPlatform.isTv) {
      return auth.isAuthenticated
          ? TvShell(key: ValueKey(UserAccountService().activeScopeKey))
          : const TvPairScreen();
    }

    if (auth.isAuthenticated || auth.isSignedOut) {
      return AppShell(
        key: ValueKey(UserAccountService().activeScopeKey),
        startOnAbsorbing: auth.startOnAbsorbingAfterAccountChange,
      );
    }

    return const LoginScreen();
  }
}

/// Web ships without mouse in the default drag devices, which leaves every
/// horizontal list unscrollable with a mouse.
class _AppScrollBehavior extends MaterialScrollBehavior {
  const _AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };
}
