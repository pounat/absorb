
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quick_actions/quick_actions.dart';

import '../main.dart' show rootNavigatorKey;
import '../screens/app_shell.dart';
import '../screens/bookmarks_screen.dart';
import '../screens/downloads_screen.dart';
import 'audio_player_service.dart';
import 'home_widget_service.dart';
import '../utils/app_platform.dart';

/// Wires up Android / iOS app-icon long-press shortcuts:
/// - "Play" resumes the last-played item (same cold-start path used by the
///   home widget and lock-screen play button) or resumes a paused session
///   directly when one is already loaded.
/// - "Search" switches to the Library tab and focuses the search bar.
/// - "Downloads" pushes [DownloadsScreen] onto the navigator.
/// - "Bookmarks" pushes [BookmarksScreen] onto the navigator.
class QuickActionsService {
  QuickActionsService._();
  static final QuickActionsService _instance = QuickActionsService._();
  factory QuickActionsService() => _instance;

  static const _typeContinue = 'continue_listening';
  static const _typeDownloads = 'open_downloads';
  static const _typeSearch = 'open_search';
  static const _typeBookmarks = 'open_bookmarks';

  final QuickActions _quickActions = const QuickActions();
  bool _initialised = false;

  Future<void> init() async {
    if (_initialised) return;
    _initialised = true;

    // Await inside try/catch: on a headless relaunch (Android restoring the
    // media session after a swipe-away) there is no Activity, so the plugin's
    // getLaunchAction throws - and as an unhandled async error it restarted
    // the whole engine, splitting listening into duplicate sessions (GH #352).
    try {
      await _quickActions.initialize((type) {
        debugPrint('[QuickActions] triggered: $type');
        switch (type) {
          case _typeContinue:
            _handleContinue();
            break;
          case _typeDownloads:
            _handleDownloads();
            break;
          case _typeSearch:
            _handleSearch();
            break;
          case _typeBookmarks:
            _handleBookmarks();
            break;
        }
      });
    } catch (e) {
      debugPrint('[QuickActions] initialize failed (headless launch?): $e');
    }

    // iOS relies on static UIApplicationShortcutItems entries in Info.plist
    // so it can use UIKit system icon types (.play, .search, .cloud, .bookmark)
    // without bundling any image assets. The quick_actions_ios plugin's
    // setShortcutItems only supports templateImageName (bundled PNGs), so
    // calling it here would replace our nice system icons with nothing.
    if (!AppPlatform.isAndroid) return;
    await publish();
  }

  static const _appIconChannel = MethodChannel('com.barnabas.absorb/app_icon');

  /// Puts the long-press shortcuts on the home screen entry showing now.
  /// Changing the app icon swaps that entry, and Android drops the
  /// shortcuts made under the old one, so this runs again after a switch.
  Future<void> publish() async {
    if (!AppPlatform.isAndroid) return;
    // A pinned shortcut left disabled (made by an older build, or under an
    // icon since switched away from) can't be updated, and that failed the
    // whole set, so they go back on first.
    try {
      await _appIconChannel.invokeMethod('enableShortcuts', {
        'ids': const [_typeContinue, _typeDownloads, _typeSearch, _typeBookmarks],
      });
    } catch (e) {
      debugPrint('[QuickActions] turning shortcuts back on failed: $e');
    }
    try {
      await _quickActions.setShortcutItems(const <ShortcutItem>[
        ShortcutItem(
          type: _typeContinue,
          localizedTitle: 'Play',
          icon: 'ic_shortcut_continue',
        ),
        ShortcutItem(
          type: _typeDownloads,
          localizedTitle: 'Downloads',
          icon: 'ic_shortcut_downloads',
        ),
        ShortcutItem(
          type: _typeSearch,
          localizedTitle: 'Search',
          icon: 'ic_shortcut_search',
        ),
        ShortcutItem(
          type: _typeBookmarks,
          localizedTitle: 'Bookmarks',
          icon: 'ic_shortcut_bookmarks',
        ),
      ]);
    } catch (e) {
      debugPrint('[QuickActions] setShortcutItems failed: $e');
    }
  }

  Future<void> _handleContinue() async {
    try {
      // Pop any pushed route (Downloads/Bookmarks/Settings etc.) and switch
      // to the Absorbing tab so the user actually sees the player after
      // triggering Play. Best-effort: ignore if shell/nav aren't mounted yet
      // during cold start - the default tab is Absorbing anyway.
      final nav = rootNavigatorKey.currentState;
      if (nav != null && nav.canPop()) {
        nav.popUntil((r) => r.isFirst);
      }
      AppShell.goToAbsorbingGlobal();

      final player = AudioPlayerService();
      // If a session is already loaded (e.g. just paused), resume it directly.
      // HomeWidgetService.resumeLastPlayedIfAvailable() is the cold-start path
      // and early-returns when player.hasBook is true, so we can't reuse it.
      if (player.hasBook) {
        if (!player.isPlaying) {
          await player.play(fromUi: true);
        }
        return;
      }
      await HomeWidgetService().resumeLastPlayedIfAvailable();
    } catch (e) {
      debugPrint('[QuickActions] play failed: $e');
    }
  }

  Future<void> _handleDownloads() async {
    for (int i = 0; i < 20; i++) {
      final nav = rootNavigatorKey.currentState;
      if (nav != null && nav.mounted) {
        nav.push(
          MaterialPageRoute(builder: (_) => const DownloadsScreen()),
        );
        return;
      }
      await Future.delayed(const Duration(milliseconds: 250));
    }
    debugPrint('[QuickActions] downloads: navigator never became ready');
  }

  Future<void> _handleSearch() async {
    for (int i = 0; i < 20; i++) {
      if (AppShell.openSearchGlobal()) return;
      await Future.delayed(const Duration(milliseconds: 250));
    }
    debugPrint('[QuickActions] search: app shell never became ready');
  }

  Future<void> _handleBookmarks() async {
    for (int i = 0; i < 20; i++) {
      final nav = rootNavigatorKey.currentState;
      if (nav != null && nav.mounted) {
        nav.push(
          MaterialPageRoute(builder: (_) => const BookmarksScreen()),
        );
        return;
      }
      await Future.delayed(const Duration(milliseconds: 250));
    }
    debugPrint('[QuickActions] bookmarks: navigator never became ready');
  }
}
