import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'update_policy.dart';

class ReleaseNotice {
  final String currentVersion;
  final String latestVersion;
  final String releaseUrl;

  const ReleaseNotice({
    required this.currentVersion,
    required this.latestVersion,
    required this.releaseUrl,
  });
}

/// Tells an admin when the companion or the web build has a newer release on
/// GitHub. Neither can update itself, so all it does is point at the release.
class ReleaseNoticeService {
  static const companionRepo = 'pounat/absorb-companion';
  static const appRepo = 'pounat/absorb';
  static const _remember = Duration(hours: 12);
  static const _rememberFailure = Duration(minutes: 30);

  static Future<ReleaseNotice?> companion(
    String currentVersion, {
    http.Client? httpClient,
    DateTime? now,
  }) {
    final current = _Plain.tryParse(currentVersion);
    if (current == null) return Future.value(null);
    return _remembered(
      kind: 'companion',
      currentVersion: currentVersion.trim(),
      now: now,
      look: () => _newest(companionRepo, httpClient, (release) {
        if (release['prerelease'] == true) return null;
        final tag = _Plain.tryParse(release['tag_name']?.toString() ?? '');
        if (tag == null || tag.compareTo(current) <= 0) return null;
        return tag.value;
      }),
    );
  }

  /// [currentVersion] is the app's own, like `1.16.5+323`. A beta build (odd
  /// patch) also counts pre-releases; a full build counts only full releases.
  static Future<ReleaseNotice?> web(
    String currentVersion, {
    http.Client? httpClient,
    DateTime? now,
  }) {
    final current = _AppVersion.tryParse(currentVersion);
    if (current == null) return Future.value(null);
    return _remembered(
      kind: 'web',
      currentVersion: currentVersion.trim(),
      now: now,
      look: () => _newest(appRepo, httpClient, (release) {
        if (release['prerelease'] == true && !current.isBeta) return null;
        final tag = _AppVersion.tryParse(release['tag_name']?.toString() ?? '');
        if (tag == null || !tag.isNewerThan(current)) return null;
        if (!_hasWebBuild(release['assets'])) return null;
        return tag.value;
      }),
    );
  }

  static bool _hasWebBuild(Object? assets) {
    if (assets is! List) return false;
    for (final asset in assets) {
      if (asset is! Map) continue;
      final name = asset['name'];
      if (name is String && name.toLowerCase().endsWith('-web.zip')) return true;
    }
    return false;
  }

  static Future<ReleaseNotice?> _remembered({
    required String kind,
    required String currentVersion,
    required DateTime? now,
    required Future<_Look> Function() look,
  }) async {
    final key = 'release_notice_$kind';
    final at = (now ?? DateTime.now()).millisecondsSinceEpoch;
    SharedPreferences? prefs;
    _Saved? saved;
    try {
      prefs = await SharedPreferences.getInstance();
      saved = _Saved.tryRead(prefs.getString(key));
      if (saved != null && saved.forVersion != currentVersion) saved = null;
      if (saved != null) {
        final keep = saved.ok ? _remember : _rememberFailure;
        final age = at - saved.at;
        if (age >= 0 && age < keep.inMilliseconds) {
          return saved.notice(currentVersion);
        }
      }
    } catch (error) {
      debugPrint('[ReleaseNotice] Could not read the last answer: $error');
    }

    var result = await look();
    // A look that failed says nothing new, so an update already found stays.
    if (!result.ok && saved != null) result = _Look(ok: false, latest: saved.latest, url: saved.url);
    try {
      await prefs?.setString(key, jsonEncode({
        'for': currentVersion,
        'at': at,
        'ok': result.ok,
        if (result.latest != null) 'latest': result.latest,
        if (result.url != null) 'url': result.url,
      }));
    } catch (error) {
      debugPrint('[ReleaseNotice] Could not keep the answer: $error');
    }
    if (result.latest == null || result.url == null) return null;
    return ReleaseNotice(
      currentVersion: currentVersion,
      latestVersion: result.latest!,
      releaseUrl: result.url!,
    );
  }

  /// The newest release [pick] accepts. [pick] gives the release's version,
  /// or null to skip it.
  static Future<_Look> _newest(
    String repo,
    http.Client? httpClient,
    String? Function(Map release) pick,
  ) async {
    final client = httpClient ?? http.Client();
    try {
      final response = await client
          .get(
            Uri.parse('https://api.github.com/repos/$repo/releases?per_page=30'),
            headers: const {'Accept': 'application/vnd.github.v3+json'},
          )
          .timeout(const Duration(seconds: 10));
      if (response.statusCode != 200) return const _Look.failed();
      final decoded = jsonDecode(response.body);
      if (decoded is! List) return const _Look.failed();

      String? best;
      String? bestUrl;
      for (final release in decoded) {
        if (release is! Map || release['draft'] == true) continue;
        final version = pick(release);
        if (version == null) continue;
        if (best != null && compareUpdateVersions(version, best) <= 0) continue;
        final url = release['html_url'];
        best = version;
        bestUrl = url is String && url.startsWith('https://')
            ? url
            : 'https://github.com/$repo/releases/tag/${release['tag_name']}';
      }
      return _Look(ok: true, latest: best, url: bestUrl);
    } catch (error) {
      debugPrint('[ReleaseNotice] Look at $repo failed: $error');
      return const _Look.failed();
    } finally {
      if (httpClient == null) client.close();
    }
  }
}

class _Look {
  final bool ok;
  final String? latest;
  final String? url;

  const _Look({required this.ok, this.latest, this.url});
  const _Look.failed() : ok = false, latest = null, url = null;
}

class _Saved {
  final String forVersion;
  final int at;
  final bool ok;
  final String? latest;
  final String? url;

  const _Saved(this.forVersion, this.at, this.ok, this.latest, this.url);

  static _Saved? tryRead(String? raw) {
    if (raw == null) return null;
    try {
      final map = jsonDecode(raw);
      if (map is! Map) return null;
      final forVersion = map['for'];
      final at = map['at'];
      final ok = map['ok'];
      if (forVersion is! String || at is! int || ok is! bool) return null;
      final latest = map['latest'];
      final url = map['url'];
      return _Saved(forVersion, at, ok, latest is String ? latest : null, url is String ? url : null);
    } catch (_) {
      return null;
    }
  }

  ReleaseNotice? notice(String currentVersion) => latest == null || url == null
      ? null
      : ReleaseNotice(currentVersion: currentVersion, latestVersion: latest!, releaseUrl: url!);
}

class _Plain {
  final int major;
  final int minor;
  final int patch;

  const _Plain(this.major, this.minor, this.patch);

  String get value => '$major.$minor.$patch';

  static _Plain? tryParse(String value) {
    final match = RegExp(r'^v?(\d+)\.(\d+)\.(\d+)(?:[-+][0-9A-Za-z.-]+)?$')
        .firstMatch(value.trim());
    if (match == null) return null;
    final major = int.tryParse(match.group(1)!);
    final minor = int.tryParse(match.group(2)!);
    final patch = int.tryParse(match.group(3)!);
    if (major == null || minor == null || patch == null) return null;
    return _Plain(major, minor, patch);
  }

  int compareTo(_Plain other) {
    if (major != other.major) return major.compareTo(other.major);
    if (minor != other.minor) return minor.compareTo(other.minor);
    return patch.compareTo(other.patch);
  }
}

/// The app's version as the app gives it (`1.16.5+323`) or as a release tag
/// names it (`v1.16.5-323`, or `v1.16.0` for a full release).
class _AppVersion {
  final _Plain plain;
  final int? build;

  const _AppVersion(this.plain, this.build);

  bool get isBeta => plain.patch.isOdd;

  String get value => build == null ? plain.value : '${plain.value}+$build';

  static _AppVersion? tryParse(String value) {
    final match = RegExp(r'^v?(\d+)\.(\d+)\.(\d+)(?:[-+](\d+))?$').firstMatch(value.trim());
    if (match == null) return null;
    final plain = _Plain.tryParse('${match.group(1)}.${match.group(2)}.${match.group(3)}');
    if (plain == null) return null;
    final build = match.group(4) == null ? null : int.tryParse(match.group(4)!);
    if (match.group(4) != null && build == null) return null;
    return _AppVersion(plain, build);
  }

  bool isNewerThan(_AppVersion other) {
    final byPlain = plain.compareTo(other.plain);
    if (byPlain != 0) return byPlain > 0;
    return build != null && other.build != null && build! > other.build!;
  }
}
