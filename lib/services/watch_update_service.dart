import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_platform.dart';

/// What the watch app last said about itself.
class WatchAppInfo {
  final int versionCode;

  /// False for the Play Store and dev builds, which can't install anything.
  final bool canUpdate;

  /// Whether "Auto update" is on in the watch's settings.
  final bool enabled;

  /// Whether the watch lets the app install updates.
  final bool allowed;

  const WatchAppInfo({
    required this.versionCode,
    required this.canUpdate,
    required this.enabled,
    required this.allowed,
  });

  /// The phone build the watch app was made with: its version code is a
  /// million plus that build times ten, plus a watch-only revision.
  int get build => versionCode >= 1000000 ? (versionCode - 1000000) ~/ 10 : 0;
}

/// The phone and the watch on different builds, with nothing set to fix it.
class WatchMismatch {
  final int phoneBuild;
  final int watchBuild;

  const WatchMismatch({required this.phoneBuild, required this.watchBuild});

  bool get watchIsOlder => watchBuild < phoneBuild;
}

/// Keeps a sideloaded watch app on this phone's build. The switch for it is
/// on the watch; when it is on and the watch is behind, the phone tells the
/// watch which build it is and where that build's watch APK is, and the watch
/// downloads and installs it. GitHub builds only; the stores update their own.
class WatchUpdateService {
  static const available = bool.fromEnvironment('GITHUB_BUILD');

  static const _wear = MethodChannel('com.barnabas.absorb/wear_player');
  static const _update = MethodChannel('com.absorb.update');
  static const _repo = 'pounat/absorb';
  static const _lookupAtKey = 'watch_update_lookup_at';
  static const _toldKey = 'watch_update_told';
  static const _warnedKey = 'watch_update_warned';
  static const _lookupEvery = Duration(hours: 3);

  static bool get _supported => available && !kIsWeb && AppPlatform.isAndroid;

  /// Null when no watch running a recent enough Absorb has been heard from.
  static Future<WatchAppInfo?> watchApp() async {
    if (!_supported) return null;
    try {
      final raw = await _wear.invokeMethod<String>('watchApp');
      if (raw == null || raw.isEmpty) return null;
      final data = jsonDecode(raw);
      if (data is! Map) return null;
      final code = data['versionCode'];
      if (code is! num) return null;
      return WatchAppInfo(
        versionCode: code.toInt(),
        canUpdate: data['canUpdate'] == true,
        enabled: data['enabled'] == true,
        allowed: data['allowed'] == true,
      );
    } catch (e) {
      debugPrint('[WatchUpdate] Could not read the watch app: $e');
      return null;
    }
  }

  /// Tells a sideloaded watch app which build this phone is on, and where
  /// that build's watch APK is when the watch is behind. The watch updates
  /// itself from that when its switch is on, or when it [asked] by hand.
  /// With no watch nothing is sent.
  ///
  /// Returns the mismatch when the two are on different builds and the watch
  /// isn't about to fix it itself, once for each pairing of builds.
  static Future<WatchMismatch?> sync({bool asked = false}) async {
    if (!_supported) return null;
    try {
      final watch = await watchApp();
      if (watch == null || !watch.canUpdate) return null;

      final package = await PackageInfo.fromPlatform();
      final build = await _phoneBuild(package);
      if (build <= 0 || watch.build <= 0) return null;

      final prefs = await SharedPreferences.getInstance();
      final behind = watch.build < build;
      final url = behind ? await _watchApkUrl(prefs, package.version, build, force: asked) : null;

      // Sent again only when something changed, so a mismatch that lasts
      // doesn't wake the watch on every launch.
      final told = '$build:${watch.build}:${url != null}';
      if (asked || prefs.getString(_toldKey) != told) {
        await _wear.invokeMethod<void>('publishUpdate', {
          'offer': jsonEncode({'build': build, 'versionName': package.version, 'url': url ?? ''}),
        });
        await prefs.setString(_toldKey, told);
        debugPrint('[WatchUpdate] Told the watch (on ${watch.build}) about build $build');
      }

      if (watch.build == build) return null;
      if (behind && watch.enabled && watch.allowed && url != null) return null;
      final pair = '$build:${watch.build}';
      if (prefs.getString(_warnedKey) == pair) return null;
      await prefs.setString(_warnedKey, pair);
      return WatchMismatch(phoneBuild: build, watchBuild: watch.build);
    } catch (e) {
      debugPrint('[WatchUpdate] Sync failed: $e');
      return null;
    }
  }

  static Future<int> _phoneBuild(PackageInfo package) async {
    // ABI split builds carry a shifted version code; the base build is the
    // one release assets are named after.
    try {
      final base = await _update.invokeMethod<int>('getBaseBuildNumber');
      if (base != null && base > 0) return base;
    } catch (e) {
      debugPrint('[WatchUpdate] Base build lookup failed: $e');
    }
    return int.tryParse(package.buildNumber) ?? 0;
  }

  /// Where the watch APK of this phone's own release is, once GitHub has it.
  static Future<String?> _watchApkUrl(
    SharedPreferences prefs,
    String version,
    int build, {
    bool force = false,
  }) async {
    final cacheKey = 'watch_update_url_$build';
    final cached = prefs.getString(cacheKey);
    if (cached != null && cached.isNotEmpty) return cached;

    final now = DateTime.now().millisecondsSinceEpoch;
    if (!force && now - (prefs.getInt(_lookupAtKey) ?? 0) < _lookupEvery.inMilliseconds) return null;
    await prefs.setInt(_lookupAtKey, now);

    final response = await http.get(
      Uri.parse('https://api.github.com/repos/$_repo/releases?per_page=15'),
      headers: {'Accept': 'application/vnd.github.v3+json'},
    ).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) return null;
    final releases = jsonDecode(response.body);
    if (releases is! List) return null;
    final names = {'absorbwear-$version-$build.apk', 'absorbwear-$version-$build-pre.apk'};
    for (final release in releases) {
      if (release is! Map) continue;
      final assets = release['assets'];
      if (assets is! List) continue;
      for (final asset in assets) {
        if (asset is! Map || !names.contains(asset['name'])) continue;
        final url = asset['browser_download_url'];
        if (url is String && url.startsWith('https://')) {
          await prefs.setString(cacheKey, url);
          return url;
        }
      }
    }
    return null;
  }
}
