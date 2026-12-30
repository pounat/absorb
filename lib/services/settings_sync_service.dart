import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../main.dart' show rootNavigatorKey, applyAppearanceFromPrefs;
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../widgets/overlay_toast.dart';
import 'backup_service.dart';
import 'companion_service.dart';
import 'player_settings.dart';
import 'scoped_prefs.dart';
import 'server_backend.dart';
import 'user_account_service.dart';

enum SyncStatus {
  ok,
  notConfigured,
  noRemote,
  authFailed,
  network,
  tooLarge,
}

/// This device's preferences as they stood before a sync changed them.
class SyncSnapshot {
  static const beforeSync = 'sync';
  static const beforeDownload = 'download';
  static const beforeGoingBack = 'restore';

  /// When it was taken, in epoch milliseconds.
  final int at;
  final String why;
  final Map<String, dynamic> payload;

  const SyncSnapshot({required this.at, required this.why, required this.payload});

  Map<String, dynamic> toJson() => {'at': at, 'why': why, 'payload': payload};

  static SyncSnapshot? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final at = raw['at'];
    final payload = raw['payload'];
    if (at is! num || payload is! Map) return null;
    return SyncSnapshot(
      at: at.toInt(),
      why: '${raw['why'] ?? beforeSync}',
      payload: Map<String, dynamic>.from(payload),
    );
  }
}

class SyncResult {
  final SyncStatus status;
  final String? message;

  /// The real reason, kept verbatim for the settings screen to show: the HTTP
  /// status, or the exception type and text, plus the URL that was actually
  /// requested. A generic "could not reach that address" hides whether the
  /// server said no, the name did not resolve, or a redirect landed on a
  /// certificate the app will not trust.
  final String? detail;

  /// True when this came from syncing through the Absorb companion, which
  /// has no address or password of its own to get wrong.
  final bool viaCompanion;

  const SyncResult(this.status, [this.message, this.detail]) : viaCompanion = false;
  const SyncResult.companion(this.status, [this.message, this.detail]) : viaCompanion = true;

  bool get ok => status == SyncStatus.ok;
}

/// Keeps app settings in step across a user's devices by parking one JSON file
/// on their own WebDAV server (Nextcloud and friends). It reuses the backup
/// payload rather than inventing a second serializer, but only an explicit
/// subset of it travels - see [_syncedKeys].
///
/// WebDAV rather than Drive: it works on the GMS-free F-Droid build, most
/// self-hosters already have one, and a push is a single authenticated PUT
/// with no OAuth dance.
class SettingsSyncService {
  static final SettingsSyncService _instance = SettingsSyncService._();
  factory SettingsSyncService() => _instance;
  SettingsSyncService._();

  /// Swapped out in tests so the WebDAV round trip can be exercised without a
  /// server. Null in the app, which falls through to the package-level helpers.
  @visibleForTesting
  static http.Client? testClient;

  Future<http.Response> _put(Uri url, Map<String, String> headers, String body) {
    final c = testClient;
    return c != null
        ? c.put(url, headers: headers, body: body)
        : http.put(url, headers: headers, body: body);
  }

  Future<http.Response> _getUrl(Uri url, Map<String, String> headers) {
    final c = testClient;
    return c != null ? c.get(url, headers: headers) : http.get(url, headers: headers);
  }

  /// The ONLY top-level backup keys that ever leave the device. This is an
  /// allowlist and not a denylist on purpose: a key added to the backup later
  /// must not start syncing just because someone forgot this file exists.
  ///
  /// Deliberately absent, and why:
  /// - pendingSyncs / pendingOfflineListening / offlineListening /
  ///   bookmarksPending* / pendingEbookProgress: this device's unsent listening
  ///   ledger. Copy it to a second device and both flush the same entries,
  ///   which is what produced the 28h phantom session.
  /// - accounts / customHeaders: real server tokens. Also, ABS rotates refresh
  ///   tokens, so a stale one arriving from the file could overwrite a freshly
  ///   rotated one and strand the session.
  /// - rmab: carries an API token, so it is opt-in rather than absent - see
  ///   [getSyncRmab].
  /// - customDownloadPath: a path that is only true on one phone.
  /// - offlineMode: a per-device switch.
  /// - rollingDownloadSeries: switching auto-download on for a series is a
  ///   decision about THIS device's storage. Synced, the other phone quietly
  ///   started pulling the same books down. The global download switches
  ///   stay home for the same reason - see [_deviceLocalSettings].
  /// - ereader: font, size, margins, theme. A phone and a tablet want
  ///   different ones, and the reading position already travels through the
  ///   server.
  ///
  /// `podcastBookmarks` is here for the opposite reason: ABS bookmarks carry no
  /// episode id, so those never reach the server and this is the only way they
  /// reach another device. It is content, not a pending ledger.
  ///
  /// `absorbingOrder` travels so the Absorbing shelf reads the same way on
  /// every device. Membership already did (the manual adds and removes); the
  /// order is what made a second device look scrambled.
  static const _syncedKeys = <String>{
    'settings',
    'autoRewind',
    'autoSleep',
    'equalizer',
    'bookSpeeds',
    'notes',
    'savedEbooks',
    'upcomingAlwaysScan',
    'upcomingNeverScan',
    'upcomingIgnoredBooks',
    'subscribedPodcasts',
    'absorbingManualAdds',
    'absorbingFinishedManualAdds',
    'absorbingManualRemoves',
    'yearHiddenIds',
    'homeLayouts',
    'librarySettings',
    'metadataOverrides',
    'ebookAnnotations',
    'podcastBookmarks',
    'savedWords',
    'absorbingOrder',
    'navHold',
    'podcastPrefs',
    'bookSleepRewinds',
  };

  /// Entries inside the settings bucket that never travel, even though
  /// `settings` itself does. Stripped in BOTH directions.
  ///
  /// `trustAllCerts` is the one that matters: it feeds the global
  /// badCertificateCallback, so accepting it from the remote file would let
  /// anyone who can write to that file turn off certificate checking on every
  /// device that pulls. A sync file is not allowed to weaken transport
  /// security, so this stays a decision made on the device it applies to.
  ///
  /// `loggingEnabled` is here for a duller reason - you turn debug logging on
  /// for the device you are debugging, not for all of them.
  ///
  /// The download switches are here because a download is a decision about
  /// this device's storage and connection: one phone turning on queue
  /// auto-download must not start filling the other.
  ///
  /// The local server address deliberately is NOT here: it travels with
  /// everything else, on the basis that a user's devices are usually on the
  /// same network as their server.
  ///
  /// The rest are not settings at all but where this device happens to be:
  /// the color of the cover it is playing, the queue it is playing from, how
  /// its library is filtered and sorted right now, the sleep timer it last
  /// used. Each changes on its own as the app is used, so syncing them
  /// uploaded when nothing had been set, and dragged the other device's
  /// library view and colors along with this one's.
  static const _deviceLocalSettings = <String>{
    'loggingEnabled',
    'trustAllCerts',
    'queueAutoDownload',
    'autoDownloadOnStream',
    'autoSeriesDownloadDefault',
    'autoShowDownloadDefault',
    'rollingDownloadCount',
    'rollingDownloadDeleteFinished',
    'deleteFinishedElsewhere',
    'coverSeedColor',
    'queuePlaylistId',
    'queueCollectionId',
    'queueCollectionName',
    'libraryFilter',
    'libraryGenreFilter',
    'libraryTagFilter',
    'librarySeriesFilter',
    'librarySort',
    'librarySortAsc',
    'podcastSort',
    'podcastSortAsc',
    'seriesSort',
    'seriesSortAsc',
    'authorSort',
    'authorSortAsc',
    'narratorSort',
    'narratorSortAsc',
    'bookmarkSort',
    'upcomingReleasesSortByDate',
    'sheetGridView',
    'libraryListView',
    'sectionGridView',
    'sleepTimerTab',
    'sleepTimerMinutes',
    'sleepTimerChapters',
    'statsChartRange',
    'listsSort',
    'listsSortAsc',
    'libraryTab',
    'podcastView',
    // An e-ink reader and a phone are different screens, a decoder
    // workaround and on-device transcription belong to the device they run
    // on, and a transcript's timing offset to its speakers.
    'einkMode',
    'mp3IndexSeeking',
    'transcriptionEnabled',
    'transcriptionWindowSeconds',
    'transcriptOffset',
    'transcriptOffsetBt',
    // Reader settings stay on the device, like its fonts and margins.
    'ereaderAutoScrollWpm',
    'ereaderAutoScrollSleepMinutes',
    // Counted up by this device's own listening.
    'statsTimeSaved',
    'statsTimeSavedSince',
  };

  /// How the app looks: what [getSyncLook] keeps on this device when it is off.
  static const _lookSettings = <String>{
    'themeMode',
    'colorSource',
    'flatBackground',
    'tonalBackground',
    'tonalStrength',
    'manualSeedColor',
    'manualSeedWallpaper',
    'gradientIntensity',
    'useColorEverywhere',
    'trueCoverColors',
    'cardBackground',
    'cardMotion',
    'materialExpressive',
    'liquidGlassNav',
  };

  /// Entries that only repeat another one, kept for older versions of the
  /// app. They travel, but one change must not be announced as three.
  static const _echoSettings = <String>{
    'autoPlayNextBook',
    'autoPlayNextPodcast',
    'showBookSlider',
  };

  /// Refuse to push anything bigger than this. Ebook annotations and per-item
  /// metadata overrides are unbounded, and silently shipping a huge blob to
  /// someone's Nextcloud every time a setting changes is not a kindness.
  static const _maxPayloadBytes = 2 * 1024 * 1024;

  static const _pushDebounce = Duration(seconds: 20);

  Timer? _debounce;

  /// Most settings never fire the change notifier - theme and default speed go
  /// through the plain setter, and the absorbing lists write prefs directly -
  /// so the debounce above misses nearly everything a user actually changes.
  /// Backgrounding is too late to rely on: the push is fire-and-forget and
  /// Android can freeze the process before the request lands. So while the app
  /// is open, check periodically whether the payload has moved. The check is a
  /// local hash and costs nothing when nothing changed.
  Timer? _changeCheck;
  static const _changeCheckInterval = Duration(seconds: 45);

  bool _started = false;
  bool _busy = false;
  DateTime? _lastPullAt;

  /// With the folder unreachable (no signal, a network that blocks it) the
  /// change check used to retry every 45 seconds for as long as the app
  /// stayed alive. Automatic pushes now wait longer after each failure; the
  /// manual Sync button and coming back to the app still try right away.
  int _networkFailures = 0;
  DateTime? _retryAfter;
  static const _maxRetryDelay = Duration(minutes: 30);

  void _noteNetworkFailure() {
    _networkFailures++;
    final minutes = 1 << (_networkFailures - 1).clamp(0, 5);
    final delay = Duration(minutes: minutes) < _maxRetryDelay
        ? Duration(minutes: minutes)
        : _maxRetryDelay;
    _retryAfter = DateTime.now().add(delay);
    debugPrint(
      '[SettingsSync] folder unreachable ${_networkFailures}x - next automatic try in ${delay.inMinutes}m',
    );
  }

  void _noteReachable() {
    _networkFailures = 0;
    _retryAfter = null;
  }

  /// Applying a remote payload writes every setting locally, which fires the
  /// same change notification a user edit does. Left alone that pushes the
  /// settings straight back up with a fresh timestamp, the other device pulls
  /// them, applies, pushes again, and the two ping-pong forever. Ignore
  /// changes for a moment after an import - long enough to cover the import's
  /// un-awaited setters settling, short enough that a real edit right after
  /// still gets picked up by the next one.
  DateTime? _suppressPushUntil;
  static const _suppressAfterImport = Duration(seconds: 10);

  // Config, scoped per account.

  Future<bool> getEnabled() async =>
      await ScopedPrefs.getBool('settingsSyncEnabled') ?? false;

  Future<void> setEnabled(bool v) async {
    await ScopedPrefs.setBool('settingsSyncEnabled', v);
    if (v) {
      _firstSyncLeftOpen = false;
      start();
    } else {
      stop();
    }
  }

  /// Where the file is kept: `webdav`, or `companion` for the Absorb
  /// companion on the server's own address.
  Future<String> getTarget() async =>
      await ScopedPrefs.getString('settingsSyncTarget') == 'companion' ? 'companion' : 'webdav';

  /// False until the user, or the first switch-on, has picked a place.
  Future<bool> hasTarget() async => await ScopedPrefs.getString('settingsSyncTarget') != null;

  Future<void> setTarget(String v) =>
      ScopedPrefs.setString('settingsSyncTarget', v == 'companion' ? 'companion' : 'webdav');

  Future<CompanionSession?> _companion({bool fresh = false}) async {
    final context = rootNavigatorKey.currentContext;
    if (context == null) return null;
    try {
      return await CompanionService.instance
          .session(Provider.of<AuthProvider>(context, listen: false), fresh: fresh);
    } catch (_) {
      return null;
    }
  }

  /// The companion on the signed-in server, when it is there and syncs.
  Future<CompanionInfo?> findCompanion({bool fresh = false}) async {
    final found = await _companion(fresh: fresh);
    return found != null && found.info.hasSync ? found.info : null;
  }

  Future<String?> getUrl() => ScopedPrefs.getString('settingsSyncUrl');
  Future<void> setUrl(String v) =>
      ScopedPrefs.setString('settingsSyncUrl', v.trim());

  Future<String?> getUsername() => ScopedPrefs.getString('settingsSyncUser');
  Future<void> setUsername(String v) =>
      ScopedPrefs.setString('settingsSyncUser', v.trim());

  Future<String?> getPassword() => ScopedPrefs.getString('settingsSyncPass');
  Future<void> setPassword(String v) =>
      ScopedPrefs.setString('settingsSyncPass', v);

  /// Extra headers sent with every WebDAV request, for folders that sit behind
  /// a proxy wanting its own header (Cloudflare Access and friends). Not an
  /// alternative to the username and password - it rides alongside them.
  Future<Map<String, String>> getCustomHeaders() async {
    final raw = await ScopedPrefs.getString('settingsSyncHeaders');
    if (raw == null || raw.trim().isEmpty) return const {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return decoded.map((k, v) => MapEntry('$k', '$v'));
      }
    } catch (_) {}
    return const {};
  }

  Future<void> setCustomHeaders(Map<String, String> headers) =>
      ScopedPrefs.setString(
        'settingsSyncHeaders',
        headers.isEmpty ? '' : jsonEncode(headers),
      );

  /// Parse the settings screen's one-per-line `Name: value` text. Lines
  /// without a colon are skipped rather than silently mangled.
  static Map<String, String> parseHeaderLines(String text) {
    final out = <String, String>{};
    for (final line in text.split('\n')) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) continue;
      final idx = trimmed.indexOf(':');
      if (idx <= 0) continue;
      final name = trimmed.substring(0, idx).trim();
      final value = trimmed.substring(idx + 1).trim();
      if (name.isEmpty) continue;
      out[name] = value;
    }
    return out;
  }

  static String headerLines(Map<String, String> headers) =>
      headers.entries.map((e) => '${e.key}: ${e.value}').join('\n');

  /// Opt-in because the ReadMeABook config carries an API token, and that is
  /// the user's decision to make about their own storage rather than a default
  /// worth choosing for them.
  Future<bool> getSyncRmab() async =>
      await ScopedPrefs.getBool('settingsSyncIncludeRmab') ?? false;
  Future<void> setSyncRmab(bool v) =>
      ScopedPrefs.setBool('settingsSyncIncludeRmab', v);

  /// Whether this device's look syncs. Off, it keeps its own, and its uploads
  /// carry the look the other devices share so theirs is not lost.
  Future<bool> getSyncLook() async =>
      await ScopedPrefs.getBool('settingsSyncIncludeLook') ?? true;

  Future<void> setSyncLook(bool v) async {
    if (v == await getSyncLook()) return;
    if (!v) {
      if (await _base() != null) {
        await _setSharedLook(_lookIn(await buildPayload()));
      }
      await ScopedPrefs.setBool('settingsSyncIncludeLook', false);
      return;
    }
    // Joining back in takes the shared look. Sending this device's instead
    // would change every other one.
    final shared = await _sharedLook();
    await ScopedPrefs.setBool('settingsSyncIncludeLook', true);
    if (shared.isEmpty) return;
    _suppressPushUntil = DateTime.now().add(_suppressAfterImport);
    await BackupService.importSettings({'version': 3, 'settings': shared});
    await _applyToRunningApp();
  }

  static Map<String, dynamic> _lookIn(Map<String, dynamic> payload) => {
        for (final e in (payload['settings'] as Map? ?? const {}).entries)
          if (_lookSettings.contains(e.key)) '${e.key}': e.value,
      };

  /// The look the other devices share, as last seen, while this one keeps
  /// its own.
  Future<Map<String, dynamic>> _sharedLook() async {
    final raw = await ScopedPrefs.getString('settingsSyncSharedLook');
    if (raw == null || raw.isEmpty) return {};
    try {
      return _lookIn({'settings': jsonDecode(raw)});
    } catch (_) {
      return {};
    }
  }

  Future<void> _setSharedLook(Map<String, dynamic> look) =>
      ScopedPrefs.setString('settingsSyncSharedLook', jsonEncode(look));

  /// Top-level keys allowed right now, base set plus whatever the user opted
  /// into. Resolved fresh on both push and pull, and it is deliberately THIS
  /// device's choice that decides on the way in - a remote file cannot opt a
  /// device into receiving something it has turned off.
  ///
  /// Server logins are not on offer here at any setting. Beyond the tokens
  /// themselves, ABS rotates refresh tokens, so a stale one arriving from the
  /// file could overwrite a freshly rotated one and strand the session.
  Future<Set<String>> _activeKeys() async => {
        // On BookOrbit the companion keeps podcast bookmarks itself.
        ..._syncedKeys.where((k) => k != 'podcastBookmarks' || !ServerBackend.active.isBookOrbit),
        if (await getSyncRmab()) 'rmab',
      };


  /// Epoch ms of the newest payload this device has either written or applied.
  /// Both directions compare against it, so a device never re-imports its own
  /// push and never quietly loses a newer copy it has not seen.
  Future<int> _lastSeen() async =>
      await ScopedPrefs.getInt('settingsSyncLastSeen') ?? 0;

  Future<void> _setLastSeen(int v) async {
    await ScopedPrefs.setInt('settingsSyncLastSeen', v);
    lastSyncChanged.value = v;
  }

  /// Moves whenever a sync finishes, including the automatic ones, so a page
  /// showing the last sync time can keep up without being reopened.
  static final ValueNotifier<int> lastSyncChanged = ValueNotifier(0);

  /// Fingerprint of the last payload actually written, ignoring its timestamp.
  Future<String?> _lastHash() => ScopedPrefs.getString('settingsSyncLastHash');
  Future<void> _setLastHash(String v) =>
      ScopedPrefs.setString('settingsSyncLastHash', v);

  /// A fingerprint of every entry in the bundle as it stood at the last sync,
  /// and the Absorbing order itself. Comparing against it says which entries
  /// THIS device has changed since, so a newer copy from another device can
  /// be taken for everything else instead of one whole bundle replacing the
  /// other.
  Future<({Map<String, String> prints, List<String>? order})?> _base() async {
    final raw = await ScopedPrefs.getString('settingsSyncBase');
    if (raw == null || raw.isEmpty) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return (
        prints: Map<String, String>.from(map['prints'] as Map),
        order: (map['order'] as List?)?.map((e) => '$e').toList(),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _setBase(Map<String, String> prints, List<String>? order) =>
      ScopedPrefs.setString('settingsSyncBase', jsonEncode({'prints': prints, 'order': order}));

  static const _notContent = {'syncedAt', 'version', 'appVersion'};

  static const _unreadable = 'unexpected file contents';

  /// One fingerprint per setting (`s:name`) and per other bucket (`b:name`).
  static Map<String, String> _prints(Map<String, dynamic> payload) {
    String print(Object? v) => sha256.convert(utf8.encode(_canonical(v))).toString().substring(0, 16);
    final out = <String, String>{};
    payload.forEach((key, value) {
      if (_notContent.contains(key)) return;
      if (key == 'settings' && value is Map) {
        value.forEach((sk, sv) => out['s:$sk'] = print(sv));
      } else {
        out['b:$key'] = print(value);
      }
    });
    return out;
  }

  static List<String>? _orderIn(Map<String, dynamic> payload) =>
      (payload['absorbingOrder'] as List?)?.map((e) => '$e').toList();

  /// Two devices' Absorbing orders made into one. [base] is the order both
  /// last agreed on. A book this device moved up since then (or added) keeps
  /// its place at the front, in this device's order; everything else follows
  /// the other device's order. A book either side took off the shelf stays
  /// off.
  @visibleForTesting
  static List<String> mergeOrder(List<String> base, List<String> local, List<String> remote) {
    final was = {for (var i = 0; i < base.length; i++) base[i]: i};
    final moved = <String>{};
    var earliestBehind = base.length;
    for (final id in local.reversed) {
      final at = was[id];
      if (at == null || at > earliestBehind) moved.add(id);
      if (at != null && at < earliestBehind) earliestBehind = at;
    }
    final gone = base.toSet().difference(local.toSet());
    return [
      for (final id in local)
        if (moved.contains(id)) id,
      for (final id in remote)
        if (!moved.contains(id) && !gone.contains(id)) id,
    ];
  }

  /// Encode with every map's keys sorted, at every depth.
  ///
  /// Several payload buckets - book speeds, home layouts, per-library
  /// settings, ebook annotations, podcast prefs - are built by walking
  /// `prefs.getKeys()`, which has no defined order. Plain `jsonEncode` then
  /// gives two devices different text for identical content, which made every
  /// pull report a handful of phantom changes and could push when nothing had
  /// actually moved.
  static String _canonical(Object? value) {
    if (value is Map) {
      final keys = value.keys.map((k) => '$k').toList()..sort();
      return '{${keys.map((k) => '${jsonEncode(k)}:${_canonical(value[k])}').join(',')}}';
    }
    if (value is List) {
      return '[${value.map(_canonical).join(',')}]';
    }
    return jsonEncode(value);
  }

  static String _hash(Map<String, dynamic> payload) {
    final copy = Map<String, dynamic>.from(payload)..remove('syncedAt');
    return sha256.convert(utf8.encode(_canonical(copy))).toString();
  }

  Future<DateTime?> getLastSyncTime() async {
    final ms = await _lastSeen();
    return ms > 0 ? DateTime.fromMillisecondsSinceEpoch(ms) : null;
  }

  // Earlier copies.

  /// What an earlier copy holds and puts back: preferences. Lists, notes and
  /// highlights keep growing on every device, and going back to an old copy
  /// of those would throw away what was added since.
  static const _historyKeys = <String>{
    'settings',
    'autoRewind',
    'autoSleep',
    'equalizer',
    'bookSpeeds',
    'homeLayouts',
    'librarySettings',
    'navHold',
    'podcastPrefs',
    'bookSleepRewinds',
  };

  /// Counters in the settings bucket that move as the app is used. Going
  /// back must not wind them back.
  static const _countingSettings = <String>{'statsTimeSaved', 'statsTimeSavedSince'};

  /// Moves when an earlier copy is added or dropped.
  static final ValueNotifier<int> historyChanged = ValueNotifier(0);

  static Map<String, dynamic> _preferencesIn(Map<String, dynamic> payload) {
    final out = <String, dynamic>{
      for (final key in _historyKeys)
        if (payload[key] != null) key: payload[key],
    };
    final settings = out['settings'];
    if (settings is Map) {
      out['settings'] = Map<String, dynamic>.from(settings)
        ..removeWhere((k, _) => _countingSettings.contains(k));
    }
    return out;
  }

  Future<int> getHistoryKeep() async =>
      (await ScopedPrefs.getInt('settingsSyncHistoryKeep') ?? 3).clamp(2, 5);

  Future<void> setHistoryKeep(int count) async {
    final keep = count.clamp(2, 5);
    await ScopedPrefs.setInt('settingsSyncHistoryKeep', keep);
    final all = await history();
    if (all.length <= keep) return;
    await _setHistory(all.sublist(0, keep));
  }

  /// The earlier copies kept on this device for this account, newest first.
  Future<List<SyncSnapshot>> history() async {
    final raw = await ScopedPrefs.getString('settingsSyncHistory');
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw);
      if (list is! List) return [];
      return [
        for (final entry in list)
          if (SyncSnapshot.fromJson(entry) case final snapshot?) snapshot,
      ];
    } catch (_) {
      return [];
    }
  }

  Future<void> _setHistory(List<SyncSnapshot> all) async {
    await ScopedPrefs.setString('settingsSyncHistory', jsonEncode([for (final s in all) s.toJson()]));
    historyChanged.value++;
  }

  /// Keeps the preferences in [held], this device's copy, before a sync
  /// replaces part of it. With [incoming], only when that copy would change
  /// one of them: a sync that only moves lists is not worth a place.
  Future<void> _remember(Map<String, dynamic> held, String why, {Map<String, dynamic>? incoming}) async {
    try {
      final mine = _preferencesIn(held);
      if (incoming != null && _countChanges(mine, _preferencesIn(incoming)) == 0) return;
      final all = await history();
      if (all.isNotEmpty && _canonical(all.first.payload) == _canonical(mine)) return;
      final keep = await getHistoryKeep();
      await _setHistory([
        SyncSnapshot(at: DateTime.now().millisecondsSinceEpoch, why: why, payload: mine),
        ...all,
      ].take(keep).toList());
    } catch (e) {
      debugPrint('[SettingsSync] could not keep an earlier copy: $e');
    }
  }

  /// Puts this device's preferences back to [snapshot] and sends them on, so
  /// the other devices follow. What the device holds right now is kept
  /// first, so going back can itself be undone.
  Future<SyncResult> restoreFromHistory(SyncSnapshot snapshot) async {
    if (_busy) return const SyncResult(SyncStatus.ok, 'busy');
    final safe = <String, dynamic>{'version': 3, ..._preferencesIn(snapshot.payload)};
    final settings = _stripSettings(safe['settings']);
    if (!await getSyncLook()) {
      settings.removeWhere((k, _) => _lookSettings.contains(k));
    }
    safe['settings'] = settings;
    await _remember(await buildPayload(), SyncSnapshot.beforeGoingBack);
    _suppressPushUntil = DateTime.now().add(_suppressAfterImport);
    await BackupService.importSettings(safe);
    await _applyToRunningApp();
    _debounce?.cancel();
    _debounce = null;
    debugPrint('[SettingsSync] went back to the copy from ${snapshot.at}');
    if (!await getEnabled()) return const SyncResult(SyncStatus.ok, 'restored');
    // Through the look first, so what the other devices added to the lists
    // since is kept and only what was just put back goes over theirs.
    final sent = await pushIfChanged(ignoreBackoff: true);
    return sent.ok ? const SyncResult(SyncStatus.ok, 'restored') : sent;
  }

  // The first sync on a device.

  bool _asking = false;
  bool _firstSyncLeftOpen = false;

  @visibleForTesting
  static Future<bool?> Function()? testFirstSyncChoice;

  /// True until this device has sent or taken a copy on this account.
  Future<bool> _neverSynced() async => await _base() == null && await _lastSeen() == 0;

  /// A device new to sync holds settings nobody has compared with the copy
  /// the other devices share, and sending them would replace that copy for
  /// all of them. So when one is already there the user picks which to keep,
  /// and nothing is sent until they have. With nothing there yet, this
  /// device's copy starts it off.
  ///
  /// Left unanswered, the question comes back on the next launch, or right
  /// away when [byUser] says it was just asked for.
  Future<SyncResult> resolveFirstSync({bool byUser = false}) async {
    if (!await getEnabled()) return const SyncResult(SyncStatus.notConfigured);
    if (!await _neverSynced()) return const SyncResult(SyncStatus.ok, 'not needed');
    if (_asking) return const SyncResult(SyncStatus.ok, 'busy');
    if (!byUser && _firstSyncLeftOpen) return const SyncResult(SyncStatus.ok, 'waiting');
    final there = await testConnection();
    if (there.status == SyncStatus.noRemote) return push();
    if (!there.ok) {
      if (there.status == SyncStatus.network) _noteNetworkFailure();
      return there;
    }
    _asking = true;
    bool? download;
    try {
      download = await _askFirstSync();
    } finally {
      _asking = false;
    }
    if (download == null) {
      debugPrint('[SettingsSync] first sync left undecided - nothing sent');
      _firstSyncLeftOpen = true;
      return const SyncResult(SyncStatus.ok, 'waiting');
    }
    _firstSyncLeftOpen = false;
    if (!download) {
      debugPrint('[SettingsSync] first sync - this device replaces the copy on the server');
      final sent = await push();
      if (!byUser) sent.ok ? _toastUploaded() : _toastProblem();
      return sent;
    }
    debugPrint('[SettingsSync] first sync - taking the copy on the server');
    final taken = await pull(force: true);
    if (taken.status == SyncStatus.noRemote) return push();
    if (!byUser) {
      if (taken.ok && taken.message == 'applied') {
        _toastApplied(_lastApplyCount);
      } else if (!taken.ok) {
        _toastProblem();
      }
    }
    return taken;
  }

  Future<bool?> _askFirstSync() async {
    final test = testFirstSyncChoice;
    if (test != null) return test();
    final context = rootNavigatorKey.currentState?.context;
    if (context == null || !context.mounted) return null;
    final l = AppLocalizations.of(context);
    if (l == null) return null;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.cloud_sync_rounded),
        title: Text(l.syncFirstTitle),
        content: Text(l.syncFirstBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.syncFirstUseDevice),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.syncFirstDownload),
          ),
        ],
      ),
    );
  }

  // Lifecycle.

  /// Begin watching for settings changes when the user has this turned on.
  /// Safe to call repeatedly.
  Future<void> startIfEnabled() async {
    if (await getEnabled()) start();
  }

  void start() {
    if (_started) return;
    _started = true;
    PlayerSettings.settingsChanged.addListener(_onSettingsChanged);
    _changeCheck?.cancel();
    _changeCheck = Timer.periodic(
      _changeCheckInterval,
      (_) => unawaited(pushIfChanged()),
    );
    debugPrint(
      '[SettingsSync] started - change check every '
      '${_changeCheckInterval.inSeconds}s',
    );
  }

  void stop() {
    if (!_started) return;
    _started = false;
    _debounce?.cancel();
    _debounce = null;
    _changeCheck?.cancel();
    _changeCheck = null;
    PlayerSettings.settingsChanged.removeListener(_onSettingsChanged);
    debugPrint('[SettingsSync] stopped');
  }

  /// Sync is set up per account, and what was running belonged to the last
  /// one. Starts it for the account that is active now and looks for a newer
  /// copy, the way a launch does.
  Future<void> onAccountChanged() async {
    _debounce?.cancel();
    _debounce = null;
    _lastPullAt = null;
    _networkFailures = 0;
    _retryAfter = null;
    _firstSyncLeftOpen = false;
    if (!await getEnabled()) {
      stop();
      return;
    }
    start();
    await onAppForegrounded();
  }

  void _onSettingsChanged() {
    final until = _suppressPushUntil;
    if (until != null && DateTime.now().isBefore(until)) return;
    _debounce?.cancel();
    // Through the content check, not straight to push. The notifier fires for
    // plenty of things that never reach the payload (and fires repeatedly for
    // one user action), and every redundant upload bumps syncedAt, which makes
    // the other device wake up and "apply" a file identical to what it has.
    _debounce = Timer(_pushDebounce, () => unawaited(pushIfChanged()));
  }

  /// Nothing pulls while the app sits open, so this is the only chance to
  /// notice another device's changes. The guard is only here to collapse the
  /// double call at startup (main() and the first foreground) and any lifecycle
  /// flapping - it is deliberately short, because a long one would skip the
  /// pull for a quick app switch and then leave the settings stale for as long
  /// as the app stayed open, which is the very thing this is meant to fix.
  static const _foregroundPullGuard = Duration(seconds: 10);

  Future<void> onAppForegrounded() async {
    if (!await getEnabled()) return;

    _changeCheck?.cancel();
    _changeCheck = Timer.periodic(
      _changeCheckInterval,
      (_) => unawaited(pushIfChanged()),
    );

    final now = DateTime.now();
    if (_lastPullAt != null &&
        now.difference(_lastPullAt!) < _foregroundPullGuard) {
      return;
    }
    _lastPullAt = now;
    // Coming back to the app is a natural moment to try again.
    _retryAfter = null;
    if (await _neverSynced()) {
      await resolveFirstSync();
      return;
    }
    // The pull keeps whatever this device changed and has not sent yet - a
    // change made just before the app was swiped away never got its push -
    // and takes the other device's copy for everything else. The push below
    // then sends the two together. Pushing first, as this used to, saved the
    // unsent change by overwriting everything the other device had changed.
    //
    // Until this device has synced once under that scheme there is no record
    // of what it changed, so an unsent change is still saved the old way.
    if (await _base() == null && await _hasUnsentChanges()) {
      debugPrint('[SettingsSync] unsent local changes - pushing before pulling');
      await push();
    }
    final result = await pull();
    // Settings quietly rearranging themselves is unnerving, so say so - but
    // only when something actually landed. A pull that found nothing new, or
    // could not reach the server, is not worth interrupting anyone for.
    if (result.ok && result.message == 'applied') {
      _toastApplied(_lastApplyCount);
    }
    // Catch anything that changed while the app was away without going through
    // the settings notifier - see [pushIfChanged].
    await pushIfChanged();
  }

  /// How many entries the last applied pull actually moved. A count rather
  /// than a list of names: naming them would need a translated label for every
  /// setting, and the first pull on a new device changes everything at once,
  /// which no toast can hold. The number answers the question someone actually
  /// has when settings shift under them - was that a tweak or a wholesale
  /// replace.
  int _lastApplyCount = 0;

  @visibleForTesting
  int get debugLastApplyCount => _lastApplyCount;

  /// Entries the incoming payload would actually move. Settings are counted
  /// one by one; every other bucket counts as a single thing, since "your home
  /// screen layout changed" is one fact to a reader, not fourteen.
  ///
  /// Only keys PRESENT in [after] are considered, because that is exactly what
  /// importSettings applies - a key the remote file omits leaves the local
  /// value alone, so counting it as a change would report a wholesale replace
  /// every time an older or partial payload arrived.
  static int _countChanges(
    Map<String, dynamic> before,
    Map<String, dynamic> after,
  ) {
    const ignored = {'syncedAt', 'version', 'appVersion'};
    var changed = 0;
    for (final key in after.keys) {
      if (ignored.contains(key)) continue;
      if (key == 'settings') {
        final b = before['settings'] as Map? ?? const {};
        final a = after['settings'] as Map? ?? const {};
        for (final sk in a.keys) {
          // An empty value is skipped on the way in, so it changes nothing.
          if (a[sk] == null || _echoSettings.contains(sk)) continue;
          if (_canonical(b[sk]) != _canonical(a[sk])) changed++;
        }
      } else if (_canonical(before[key]) != _canonical(after[key])) {
        changed++;
      }
    }
    return changed;
  }

  /// Importing only rewrites SharedPreferences. Anything already holding those
  /// values in memory keeps serving the old ones, and the absorbing lists go
  /// further and write their stale copy back over what just arrived. So after
  /// an import, tell the live app to re-read.
  Future<void> _applyToRunningApp() async {
    try {
      await applyAppearanceFromPrefs();
    } catch (e) {
      debugPrint('[SettingsSync] appearance refresh failed: $e');
    }
    try {
      final navigator = rootNavigatorKey.currentState;
      final context = navigator?.context;
      if (context != null && context.mounted) {
        await Provider.of<LibraryProvider>(
          context,
          listen: false,
        ).reloadPrefsBackedState();
      }
    } catch (e) {
      debugPrint('[SettingsSync] library reload failed: $e');
    }
    // Skip amounts, notification labels and the rest of the player's cached
    // settings come back through the normal settings-changed path.
    PlayerSettings.notifySettingsChanged();
  }

  void _toastApplied(int count) {
    final navigator = rootNavigatorKey.currentState;
    if (navigator == null) return;
    final l = AppLocalizations.of(navigator.context);
    showNavigatorOverlayToast(
      navigator,
      l?.syncSettingsAppliedCount(count) ??
          '$count settings updated from your other device',
      icon: Icons.cloud_done_rounded,
    );
  }

  /// A restored backup can carry the sync setup, but its content is a copy of
  /// another phone's past, not edits made here - so it must not race the
  /// server. Fingerprint the restored state as already-uploaded first (nothing
  /// pushes on its own), start syncing, then ask which copy wins: the server's
  /// last sync, or this backup - which replaces the file on the server for
  /// every synced device. Dismissing the dialog leaves the server as the
  /// source: the cleared last-seen stamp means the next pull applies it.
  Future<void> resolveSourceAfterRestore() async {
    if (!await getEnabled()) return;
    try {
      await _setLastHash(_hash(await buildPayload()));
    } catch (_) {}
    start();
    final navigator = rootNavigatorKey.currentState;
    final context = navigator?.context;
    if (context == null || !context.mounted) return;
    final l = AppLocalizations.of(context)!;
    _asking = true;
    final useBackup = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.syncSourceTitle),
        content: Text(l.syncSourceBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.syncSourceUseBackup),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.syncSourceUseServer),
          ),
        ],
      ),
    ).whenComplete(() => _asking = false);
    if (useBackup == null) return;
    if (useBackup) {
      final r = await push();
      r.ok ? _toastUploaded() : _toastProblem();
      return;
    }
    var r = await pull(force: true);
    if (r.status == SyncStatus.noRemote) {
      // Nothing on the server to prefer - seed it with what this device has.
      r = await push();
      r.ok ? _toastUploaded() : _toastProblem();
      return;
    }
    if (r.ok && r.message == 'applied') {
      _toastApplied(_lastApplyCount);
    } else if (!r.ok) {
      _toastProblem();
    }
  }

  void _toastUploaded() {
    final navigator = rootNavigatorKey.currentState;
    if (navigator == null) return;
    final l = AppLocalizations.of(navigator.context);
    showNavigatorOverlayToast(
      navigator,
      l?.syncSettingsUploaded ?? 'Settings uploaded',
      icon: Icons.cloud_upload_rounded,
    );
  }

  void _toastProblem() {
    final navigator = rootNavigatorKey.currentState;
    if (navigator == null) return;
    final l = AppLocalizations.of(navigator.context);
    showNavigatorOverlayToast(
      navigator,
      l?.syncSettingsStatusProblem ?? 'Could not reach your server',
      icon: Icons.cloud_off_rounded,
    );
  }

  /// Whether this device is holding changes it has not managed to upload.
  Future<bool> _hasUnsentChanges() async {
    try {
      return _hash(await buildPayload()) != await _lastHash();
    } catch (_) {
      return false;
    }
  }

  /// Nudge from code that writes synced data straight to prefs without going
  /// through PlayerSettings - ebook highlights and bookmarks, mainly. Without
  /// it those wait for the periodic check, which is up to 45 seconds and does
  /// not run at all once the app is backgrounded.
  void noteLocalChange() {
    if (!_started) return;
    final until = _suppressPushUntil;
    if (until != null && DateTime.now().isBefore(until)) return;
    _debounce?.cancel();
    _debounce = Timer(_pushDebounce, () => unawaited(pushIfChanged()));
  }

  /// Push when the payload's content has actually moved, regardless of whether
  /// anything fired the settings notifier.
  ///
  /// Most of what syncs is written straight through ScopedPrefs and never
  /// notifies: ebook highlights, home layouts, per-book speeds, subscribed
  /// podcasts, the absorbing lists, per-library skip overrides. Hanging uploads
  /// solely off PlayerSettings.settingsChanged would leave all of that sitting
  /// on the device until some unrelated toggle happened to move. Comparing a
  /// hash of the payload catches it without making dozens of setters notify
  /// and rebuild the UI for no reason.
  Future<SyncResult> pushIfChanged({bool ignoreBackoff = false}) async {
    if (!await getEnabled()) return const SyncResult(SyncStatus.notConfigured);
    final retryAfter = _retryAfter;
    if (!ignoreBackoff &&
        retryAfter != null &&
        DateTime.now().isBefore(retryAfter)) {
      return const SyncResult(SyncStatus.network, 'waiting to retry');
    }
    try {
      final hash = _hash(await buildPayload());
      if (hash == await _lastHash()) {
        return const SyncResult(SyncStatus.ok, 'unchanged');
      }
      debugPrint('[SettingsSync] settings moved since last upload - pushing');
    } catch (e) {
      debugPrint('[SettingsSync] change check failed: $e');
    }
    if (await _neverSynced()) return resolveFirstSync();
    // Look before sending: the other device may have uploaded since this one
    // last looked, and sending over that would undo its changes. Only once
    // this device has a record of what it changed, or the look would take
    // the remote copy over the very change being sent.
    if (await _base() != null) {
      final pulled = await pull();
      if (pulled.status == SyncStatus.authFailed) return pulled;
      // The look did not get through, so what the other devices sent is
      // unknown and this device's whole copy would go over it. A file that
      // arrived but cannot be read is replaced, or nothing would ever sync
      // again.
      if (pulled.status == SyncStatus.network && pulled.message != _unreadable) {
        debugPrint('[SettingsSync] could not look first - not pushing this time');
        _noteNetworkFailure();
        return pulled;
      }
      if (pulled.ok && pulled.message == 'applied') _toastApplied(_lastApplyCount);
    }
    return push();
  }

  /// Called when the app goes to the background, so a session's worth of
  /// highlights and layout changes ships without waiting for the next launch.
  Future<void> onAppBackgrounded() async {
    _debounce?.cancel();
    _debounce = null;
    _changeCheck?.cancel();
    _changeCheck = null;
    // The first sync may have a question to ask, which cannot be put to
    // someone who is leaving.
    if (await _neverSynced()) return;
    await pushIfChanged();
  }

  /// The backup payload, reduced to what may travel.
  Future<Map<String, dynamic>> buildPayload() async {
    final full = await BackupService.exportSettings(includeAccounts: false);
    final allowed = await _activeKeys();
    final out = <String, dynamic>{
      'version': full['version'],
      'appVersion': full['appVersion'],
    };
    for (final key in allowed) {
      if (full.containsKey(key) && full[key] != null) out[key] = full[key];
    }
    final settings = _stripSettings(out['settings']);
    if (!await getSyncLook()) {
      settings.removeWhere((k, _) => _lookSettings.contains(k));
      settings.addAll(await _sharedLook());
    }
    out['settings'] = settings;
    if (_serverKeepsHighlights && out.containsKey('ebookAnnotations')) {
      out['ebookAnnotations'] = _deviceOnlyAnnotations(out['ebookAnnotations']);
    }
    return out;
  }

  /// BookOrbit holds ebook highlights itself, and the bookmarks it files, and
  /// brings them to every device. Sending them here as well would have two
  /// things moving the same highlights, so on it only the bookmarks the
  /// server has no copy of travel.
  static bool get _serverKeepsHighlights => ServerBackend.active.isBookOrbit;

  static List<dynamic> _annotationList(Object? raw) {
    if (raw is! String || raw.isEmpty) return const [];
    try {
      final list = jsonDecode(raw);
      return list is List ? list : const [];
    } catch (_) {
      return const [];
    }
  }

  static bool _deviceOnly(Object? a) => a is Map && a['type'] == 'bookmark' && a['sid'] == null;

  /// Every book stays in, even with nothing left to send, so removing a
  /// book's last bookmark still reaches the other device.
  static Map<String, dynamic> _deviceOnlyAnnotations(Object? bucket) => {
        if (bucket is Map)
          for (final e in bucket.entries)
            '${e.key}': jsonEncode(_annotationList(e.value).where(_deviceOnly).toList()),
      };

  /// The incoming bookmarks, put back beside the highlights and server-kept
  /// bookmarks this device already has for each book.
  static Future<Map<String, dynamic>> _besideLocalHighlights(Map<String, dynamic> incoming) async {
    final out = <String, dynamic>{};
    for (final e in incoming.entries) {
      final here = _annotationList(await ScopedPrefs.getString('ebook_annotations_${e.key}'));
      out[e.key] = jsonEncode([
        ...here.where((a) => !_deviceOnly(a)),
        ..._annotationList(e.value),
      ]);
    }
    return out;
  }

  static Map<String, dynamic> _stripSettings(Object? settings) {
    if (settings is! Map) return <String, dynamic>{};
    final copy = Map<String, dynamic>.from(settings);
    copy.removeWhere((k, _) => _deviceLocalSettings.contains(k));
    return copy;
  }

  // Transport.

  Uri? _remoteUri(String base) {
    final trimmed = base.trim().replaceAll(RegExp(r'/+$'), '');
    if (trimmed.isEmpty) return null;
    final uri = Uri.tryParse('$trimmed/${_fileName()}');
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) return null;
    return uri;
  }

  /// One file per account, named from a hash of the account scope so two
  /// accounts pointed at the same folder cannot stomp each other, and so the
  /// filename does not leak a server address into the user's file listing.
  String _fileName() {
    final scope = UserAccountService().activeScopeKey;
    final digest = sha256.convert(utf8.encode(scope)).toString();
    return 'absorb-settings-${digest.substring(0, 16)}.json';
  }

  /// Diagnostics for a response the app did not like. `location` matters: a
  /// server that redirects plain HTTP to HTTPS is a common reason a URL that
  /// works in a browser fails here.
  static String _http(http.Response resp, Uri uri, String method) {
    final buf = StringBuffer('$method $uri\nHTTP ${resp.statusCode}');
    final location = resp.headers['location'];
    if (location != null) buf.write('\nredirected to: $location');
    final body = resp.body.trim();
    if (body.isNotEmpty) {
      buf.write('\n${body.substring(0, body.length.clamp(0, 300))}');
    }
    return buf.toString();
  }

  /// Diagnostics for a request that never produced a response at all. The
  /// exception type is the useful half - a name that does not resolve, a
  /// refused connection and a rejected certificate all read the same once
  /// they have been flattened to a sentence.
  static String _err(Object e, Uri uri, String method, {bool companion = false}) => '$method $uri\n${e.runtimeType}: $e'
      '${kIsWeb && !companion ? '\nIn a browser the request goes out from this page, not from the Absorb container. '
          'The browser has to reach that address, and the WebDAV server has to allow requests '
          'from this site (CORS), or the browser blocks them.' : ''}';

  Future<Map<String, String>?> _authHeaders() async {
    final user = await getUsername();
    final pass = await getPassword();
    if (user == null || user.isEmpty || pass == null || pass.isEmpty) {
      return null;
    }
    final basic = base64Encode(utf8.encode('$user:$pass'));
    // Custom headers first so a stray `Authorization` entry can't displace the
    // credentials the user actually filled in.
    return {...await getCustomHeaders(), 'authorization': 'Basic $basic'};
  }

  /// The address the file lives at and what to send with it, for whichever
  /// place is picked. Null while that place is not ready to use.
  Future<({Uri uri, Map<String, String> headers, bool companion})?> _endpoint() async {
    if (await getTarget() == 'companion') {
      final found = await _companion();
      if (found == null) return null;
      // The same sign-in the server gets; the companion asks the server who
      // it belongs to and files the settings under that account.
      return (uri: found.info.base.resolve('sync/settings'), headers: found.headers, companion: true);
    }
    final base = await getUrl();
    if (base == null || base.isEmpty) return null;
    final uri = _remoteUri(base);
    final headers = await _authHeaders();
    if (uri == null || headers == null) return null;
    return (uri: uri, headers: headers, companion: false);
  }

  /// A 404 from the companion itself means nothing is saved yet. A 404 from
  /// anything else means there is no companion at that address.
  static bool _noCompanion(http.Response resp, bool companion) =>
      companion && resp.statusCode == 404 && resp.headers[CompanionService.answerHeader] == null;

  static SyncResult _result(bool companion, SyncStatus status, [String? message, String? detail]) =>
      companion ? SyncResult.companion(status, message, detail) : SyncResult(status, message, detail);

  /// Push local settings up. No-op while another sync is mid-flight.
  Future<SyncResult> push() async {
    if (_busy) {
      debugPrint('[SettingsSync] push skipped - another sync in flight');
      return const SyncResult(SyncStatus.ok, 'busy');
    }
    if (!await getEnabled()) {
      debugPrint('[SettingsSync] push skipped - sync is off');
      return const SyncResult(SyncStatus.notConfigured);
    }
    final at = await _endpoint();
    if (at == null) {
      debugPrint('[SettingsSync] push skipped - address or sign-in incomplete');
      return _result(await getTarget() == 'companion', SyncStatus.notConfigured);
    }
    final uri = at.uri;
    final headers = at.headers;
    final companion = at.companion;

    _busy = true;
    try {
      final payload = await buildPayload();
      final stamp = DateTime.now().millisecondsSinceEpoch;
      payload['syncedAt'] = stamp;
      final body = jsonEncode(payload);
      if (body.length > _maxPayloadBytes) {
        debugPrint(
          '[SettingsSync] payload ${body.length}b over cap - not pushing',
        );
        return const SyncResult(SyncStatus.tooLarge);
      }
      final resp = await _put(
        uri,
        {...headers, 'content-type': 'application/json'},
        body,
      ).timeout(const Duration(seconds: 20));
      if (resp.statusCode == 401 || resp.statusCode == 403) {
        return _result(companion, SyncStatus.authFailed, null, _http(resp, uri, 'PUT'));
      }
      if (_noCompanion(resp, companion)) {
        return _result(companion, SyncStatus.notConfigured, null, _http(resp, uri, 'PUT'));
      }
      if (resp.statusCode >= 200 && resp.statusCode < 300) {
        _noteReachable();
        await _setLastSeen(stamp);
        await _setLastHash(_hash(payload));
        await _setBase(_prints(payload), _orderIn(payload));
        debugPrint(
          '[SettingsSync] pushed ${body.length}b (HTTP ${resp.statusCode})',
        );
        return const SyncResult(SyncStatus.ok);
      }
      debugPrint('[SettingsSync] push rejected - HTTP ${resp.statusCode}');
      return _result(companion, SyncStatus.network, null, _http(resp, uri, 'PUT'));
    } catch (e) {
      debugPrint('[SettingsSync] push failed: ${e.runtimeType} - $e');
      _noteNetworkFailure();
      return _result(companion, SyncStatus.network, null, _err(e, uri, 'PUT', companion: companion));
    } finally {
      _busy = false;
    }
  }

  /// Fetch the remote copy and apply it when it is newer than anything this
  /// device has seen. Returns [SyncStatus.noRemote] before any device has
  /// pushed for the first time.
  Future<SyncResult> pull({bool force = false}) async {
    if (_busy) {
      debugPrint('[SettingsSync] pull skipped - another sync in flight');
      return const SyncResult(SyncStatus.ok, 'busy');
    }
    if (!await getEnabled()) {
      debugPrint('[SettingsSync] pull skipped - sync is off');
      return const SyncResult(SyncStatus.notConfigured);
    }
    final at = await _endpoint();
    if (at == null) {
      return _result(await getTarget() == 'companion', SyncStatus.notConfigured);
    }
    final uri = at.uri;
    final headers = at.headers;
    final companion = at.companion;

    _busy = true;
    try {
      final resp =
          await _getUrl(uri, headers).timeout(const Duration(seconds: 20));
      if (resp.statusCode == 401 || resp.statusCode == 403) {
        return _result(companion, SyncStatus.authFailed, null, _http(resp, uri, 'GET'));
      }
      if (_noCompanion(resp, companion)) {
        return _result(companion, SyncStatus.notConfigured, null, _http(resp, uri, 'GET'));
      }
      if (resp.statusCode == 404) {
        debugPrint('[SettingsSync] nothing on the server yet (404)');
        return SyncResult(SyncStatus.noRemote, null, _http(resp, uri, 'GET'));
      }
      if (resp.statusCode < 200 || resp.statusCode >= 300) {
        debugPrint('[SettingsSync] pull rejected - HTTP ${resp.statusCode}');
        return SyncResult(SyncStatus.network, null, _http(resp, uri, 'GET'));
      }

      final Object? decoded;
      try {
        decoded = jsonDecode(utf8.decode(resp.bodyBytes));
      } on FormatException catch (e) {
        debugPrint('[SettingsSync] pull failed: the file could not be read - $e');
        return SyncResult(SyncStatus.network, _unreadable, _err(e, uri, 'GET'));
      }
      if (decoded is! Map<String, dynamic>) {
        return SyncResult(
          SyncStatus.network,
          _unreadable,
          'GET $uri returned ${resp.statusCode} but the body was not a JSON '
              'object. First 200 chars:\n'
              '${resp.body.substring(0, resp.body.length.clamp(0, 200))}',
        );
      }
      final remoteAt = (decoded['syncedAt'] as num?)?.toInt() ?? 0;
      if (!force && remoteAt <= await _lastSeen()) {
        debugPrint('[SettingsSync] remote not newer - nothing to apply');
        return const SyncResult(SyncStatus.ok, 'up to date');
      }

      // Filter on the way in as well as out. The file sits on a server the app
      // does not control, so a payload written by a future (or tampered)
      // client cannot smuggle in accounts or a pending listening ledger.
      final allowed = await _activeKeys();
      final safe = <String, dynamic>{'version': decoded['version'] ?? 3};
      for (final key in allowed) {
        if (decoded.containsKey(key) && decoded[key] != null) {
          safe[key] = decoded[key];
        }
      }
      safe['settings'] = _stripSettings(safe['settings']);
      if (_serverKeepsHighlights && safe.containsKey('ebookAnnotations')) {
        safe['ebookAnnotations'] = _deviceOnlyAnnotations(safe['ebookAnnotations']);
      }

      // What this device has changed since it last synced stays as it is;
      // the remote copy is taken for the rest. [force] takes all of it.
      final local = await buildPayload();
      final base = await _base();
      final Set<String> mine;
      if (force) {
        mine = const {};
      } else if (base != null) {
        final now = _prints(local);
        mine = {
          for (final k in {...now.keys, ...base.prints.keys})
            if (now[k] != base.prints[k]) k,
        };
      } else {
        // Nothing recorded per entry yet: a device syncing for the first
        // time takes the remote copy as it is.
        mine = const {};
      }
      if (mine.isNotEmpty) {
        (safe['settings'] as Map).removeWhere((sk, _) => mine.contains('s:$sk'));
        for (final key in safe.keys.toList()) {
          if (key == 'settings' || key == 'version' || !mine.contains('b:$key')) continue;
          final remoteOrder = _orderIn(safe);
          final localOrder = _orderIn(local);
          if (key == 'absorbingOrder' && base?.order != null && remoteOrder != null && localOrder != null) {
            safe[key] = mergeOrder(base!.order!, localOrder, remoteOrder);
          } else {
            safe.remove(key);
          }
        }
        debugPrint('[SettingsSync] keeping ${mine.length} unsent local change(s) through the pull');
      }

      if (!await getSyncLook()) {
        final look = _lookIn(safe);
        if (look.isNotEmpty) {
          await _setSharedLook({...await _sharedLook(), ...look});
        }
        (safe['settings'] as Map).removeWhere((k, _) => _lookSettings.contains(k));
      }

      // Measure against what this device holds right now, before the import
      // overwrites it.
      try {
        _lastApplyCount = _countChanges(local, safe);
      } catch (_) {
        _lastApplyCount = 0;
      }
      await _remember(
        local,
        force ? SyncSnapshot.beforeDownload : SyncSnapshot.beforeSync,
        incoming: safe,
      );
      _suppressPushUntil = DateTime.now().add(_suppressAfterImport);
      final bookmarks = safe['ebookAnnotations'];
      if (_serverKeepsHighlights && bookmarks is Map<String, dynamic>) {
        safe['ebookAnnotations'] = await _besideLocalHighlights(bookmarks);
      }
      await BackupService.importSettings(safe);
      await _applyToRunningApp();
      await _setLastSeen(remoteAt);
      try {
        final adopted = await buildPayload();
        final prints = _prints(adopted);
        if (mine.isEmpty) {
          // Fingerprint what we just adopted, so the change check does not
          // read the freshly-applied remote state as a local edit and bounce
          // it straight back up.
          await _setLastHash(_hash(adopted));
          await _setBase(prints, _orderIn(adopted));
        } else if (base != null) {
          // The entries taken from the remote copy are now in step with it.
          // The ones kept are still unsent, so the last-upload fingerprint is
          // left alone and the push that follows sends the merged bundle.
          await _setBase({
            ...base.prints,
            for (final e in prints.entries)
              if (!mine.contains(e.key)) e.key: e.value,
          }, base.order);
        }
      } catch (_) {}
      // Anything queued while the import was writing is the import's own echo,
      // not a user edit.
      _debounce?.cancel();
      _debounce = null;
      if (_lastApplyCount == 0) {
        // The remote file was newer but identical - nothing actually moved, so
        // there is nothing to tell the user about.
        debugPrint(
          '[SettingsSync] remote stamped $remoteAt was newer but identical',
        );
        return const SyncResult(SyncStatus.ok, 'up to date');
      }
      debugPrint(
        '[SettingsSync] applied $_lastApplyCount change(s) from remote '
        'stamped $remoteAt',
      );
      return const SyncResult(SyncStatus.ok, 'applied');
    } catch (e) {
      debugPrint('[SettingsSync] pull failed: ${e.runtimeType} - $e');
      return _result(companion, SyncStatus.network, null, _err(e, uri, 'GET', companion: companion));
    } finally {
      _busy = false;
    }
  }

  /// One-shot check so the settings screen can tell the user whether the
  /// address and credentials work, without touching local settings.
  Future<SyncResult> testConnection() async {
    final at = await _endpoint();
    if (at == null) {
      return _result(await getTarget() == 'companion', SyncStatus.notConfigured);
    }
    final uri = at.uri;
    final headers = at.headers;
    final companion = at.companion;
    try {
      final resp =
          await _getUrl(uri, headers).timeout(const Duration(seconds: 15));
      if (resp.statusCode == 401 || resp.statusCode == 403) {
        return _result(companion, SyncStatus.authFailed, null, _http(resp, uri, 'GET'));
      }
      if (_noCompanion(resp, companion)) {
        return _result(companion, SyncStatus.notConfigured, null, _http(resp, uri, 'GET'));
      }
      // A 404 only means nothing has been pushed yet, which is a fine outcome
      // for first-time setup - the address and credentials still checked out.
      if (resp.statusCode == 404) {
        return SyncResult(SyncStatus.noRemote, null, _http(resp, uri, 'GET'));
      }
      if (resp.statusCode >= 200 && resp.statusCode < 300) {
        return SyncResult(SyncStatus.ok, null, _http(resp, uri, 'GET'));
      }
      return SyncResult(SyncStatus.network, null, _http(resp, uri, 'GET'));
    } catch (e) {
      return _result(companion, SyncStatus.network, null, _err(e, uri, 'GET', companion: companion));
    }
  }
}
