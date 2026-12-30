import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'audio_player_service.dart';
import 'watch_update_service.dart';
import 'bookmark_service.dart';
import 'download_service.dart';
import 'server_backend.dart';
import 'home_widget_service.dart';
import 'sleep_timer_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_platform.dart';

/// Pushes the active playback snapshot to the paired Wear OS companion
/// (AbsorbWear) via the Wearable Data Layer.
///
/// Like [WearAuthService] this is best-effort and a no-op off Android.
/// We piggyback on the existing HomeWidgetService update cadence (~2s),
/// so the bandwidth profile is identical to what the home widget
/// already costs.
class WearPlayerService {
  WearPlayerService._();
  static final WearPlayerService instance = WearPlayerService._();

  static const MethodChannel _channel =
      MethodChannel('com.barnabas.absorb/wear_player');

  bool get _supported => !kIsWeb && AppPlatform.isAndroid;

  bool _listening = false;
  String? _chaptersPublishedFor;
  String? _bookmarksPublishedFor;
  int _bookmarksPublishedVersion = -1;

  /// Start taking the watch's extra actions (chapter skips, bookmark, sleep
  /// timer, seek). Safe to call more than once.
  void listen() {
    if (!_supported || _listening) return;
    _listening = true;
    _channel.setMethodCallHandler((call) async {
      if (call.method != 'command') return null;
      final args = Map<String, dynamic>.from(call.arguments as Map);
      await WearCommands.handle(args['name'] as String? ?? '', args);
      return true;
    });
    // The watch may have started the app for a request; it waits natively
    // until this handler is up.
    _channel.invokeMethod<List<Object?>>('ready').then((held) async {
      for (final raw in held ?? const <Object?>[]) {
        if (raw is! Map) continue;
        final args = Map<String, dynamic>.from(raw);
        await WearCommands.handle(args['name'] as String? ?? '', args);
      }
    }).catchError((Object e) {
      debugPrint('[WearPlayer] ready failed: $e');
    });
    // A bookmark added, moved or removed reaches the watch right away, not
    // on the next state push.
    BookmarkService.changes.addListener(() {
      final player = AudioPlayerService();
      publishBookmarks(player.currentEpisodeId == null ? player.currentItemId : null);
    });
    DownloadService().addListener(_downloadsChanged);
    _downloadsChanged();
  }

  Timer? _downloadsSoon;
  String? _downloadsPublished;

  /// The download service speaks on every percent; the list only goes to
  /// the watch once it has settled.
  void _downloadsChanged() {
    _downloadsSoon?.cancel();
    _downloadsSoon = Timer(const Duration(seconds: 5), publishDownloads);
  }

  /// What this phone has downloaded, so a watch set to keep the phone's
  /// books can fetch them too. Sent only when the list changes.
  Future<void> publishDownloads() async {
    if (!_supported) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final items = <Map<String, dynamic>>[];
      // Audnext downloads are licensed to the phone's registered device.
      final audnext = ServerBackend.active.isAudnext;
      for (final d in audnext ? const <DownloadInfo>[] : DownloadService().downloadedItems) {
        // An episode is kept under "<podcast id>-<episode id>".
        final id = d.itemId;
        final episode = id.length > 37 && id[36] == '-' && _uuid.hasMatch(id.substring(0, 36));
        items.add({
          'itemId': episode ? id.substring(0, 36) : id,
          if (episode) 'episodeId': id.substring(37),
          'title': d.title,
          'author': d.author,
        });
      }
      items.sort((a, b) => '${a['itemId']}${a['episodeId']}'.compareTo('${b['itemId']}${b['episodeId']}'));
      final payload = jsonEncode({'serverUrl': audnext ? '' : prefs.getString('server_url') ?? '', 'items': items});
      if (payload == _downloadsPublished) return;
      _downloadsPublished = payload;
      await _channel.invokeMethod<void>('publishDownloads', {'downloads': payload});
    } catch (e) {
      debugPrint('[WearPlayer] publishDownloads failed: $e');
    }
  }

  static final _uuid = RegExp(r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$');

  /// The playing book's bookmarks as this phone has them, server ones and
  /// ones kept here alike, so the watch lists what the phone lists. Sent
  /// when the book or the list changes.
  Future<void> publishBookmarks(String? itemId) async {
    if (!_supported) return;
    if (itemId == null) {
      _bookmarksPublishedFor = null;
      return;
    }
    final version = BookmarkService.changes.value;
    if (_bookmarksPublishedFor == itemId && _bookmarksPublishedVersion == version) return;
    _bookmarksPublishedFor = itemId;
    _bookmarksPublishedVersion = version;
    try {
      final list = await BookmarkService().getBookmarks(itemId);
      final rows = [
        for (final b in list)
          {
            'id': b.id,
            'time': b.positionSeconds,
            'title': b.title,
            if (b.note != null && b.note!.isNotEmpty) 'note': b.note,
            'createdAt': b.created.millisecondsSinceEpoch,
          },
      ];
      await _channel.invokeMethod<void>('publishBookmarks', {
        'itemId': itemId,
        'bookmarks': jsonEncode(rows),
      });
    } catch (e) {
      debugPrint('[WearPlayer] publishBookmarks failed: $e');
    }
  }

  /// The playing book's chapter list, sent once per book so the watch can
  /// show and jump between chapters while the phone plays.
  Future<void> publishChapters(String? itemId, List<dynamic> chapters) async {
    if (!_supported) return;
    if (itemId == null) {
      _chaptersPublishedFor = null;
      return;
    }
    if (_chaptersPublishedFor == itemId) return;
    _chaptersPublishedFor = itemId;
    final list = <Map<String, dynamic>>[];
    for (final c in chapters) {
      if (c is! Map) continue;
      list.add({
        'title': c['title']?.toString() ?? '',
        'start': (c['start'] as num?)?.toDouble() ?? 0.0,
        'end': (c['end'] as num?)?.toDouble() ?? 0.0,
      });
    }
    try {
      await _channel.invokeMethod<void>('publishChapters', {
        'itemId': itemId,
        'chapters': jsonEncode(list),
      });
    } catch (e) {
      debugPrint('[WearPlayer] publishChapters failed: $e');
    }
  }

  Future<void> publish({
    required bool hasBook,
    String? itemId,
    String? title,
    String? author,
    String? chapter,
    String? episodeId,
    required bool isPlaying,
    required int positionMs,
    required int durationMs,
    required double speed,
    required int skipBackSec,
    required int skipForwardSec,
    int chapterStartMs = 0,
    int chapterEndMs = 0,
    bool autoRewindEnabled = true,
    double autoRewindMinSec = 1.0,
    double autoRewindMaxSec = 30.0,
    double autoRewindDelaySec = 0.0,
    bool autoRewindChapterBarrier = false,
    bool autoRewindSessionStart = false,
    bool skipChapterBarrier = true,
    bool speedAdjustedTime = true,
    int chapterIndex = -1,
    int chapterCount = 0,
    String? sleepMode,
    int sleepEndsAtMs = 0,
    int sleepChaptersLeft = 0,
    int sleepAddMinutes = 5,
    List<double> speedPresets = const [],
    int themeColor = 0,
    bool tonal = false,
    double tonalStrength = 0.5,
    bool tonalSoft = false,
    int coverVersion = 0,
    String? appIcon,
    bool deleteFinished = false,
    bool sleepFadeOut = true,
    int sleepFadeSec = 30,
    bool sleepChime = false,
    double sleepChimeVolume = 1.0,
  }) async {
    if (!_supported) return;
    try {
      await _channel.invokeMethod<void>('publish', {
        'hasBook': hasBook,
        'itemId': itemId,
        'title': title,
        'author': author,
        'chapter': chapter,
        'episodeId': episodeId,
        'isPlaying': isPlaying,
        'positionMs': positionMs,
        'durationMs': durationMs,
        'speed': speed,
        'skipBackSec': skipBackSec,
        'skipForwardSec': skipForwardSec,
        'chapterStartMs': chapterStartMs,
        'chapterEndMs': chapterEndMs,
        'autoRewindEnabled': autoRewindEnabled,
        'autoRewindMinSec': autoRewindMinSec,
        'autoRewindMaxSec': autoRewindMaxSec,
        'autoRewindDelaySec': autoRewindDelaySec,
        'autoRewindChapterBarrier': autoRewindChapterBarrier,
        'autoRewindSessionStart': autoRewindSessionStart,
        'skipChapterBarrier': skipChapterBarrier,
        'speedAdjustedTime': speedAdjustedTime,
        'chapterIndex': chapterIndex,
        'chapterCount': chapterCount,
        'sleepMode': sleepMode,
        'sleepEndsAtMs': sleepEndsAtMs,
        'sleepChaptersLeft': sleepChaptersLeft,
        'sleepAddMinutes': sleepAddMinutes,
        'speedPresets': speedPresets,
        'themeColor': themeColor,
        // The Tonal style, so the watch app can tint its pages the same way.
        'tonal': tonal,
        'tonalStrength': tonalStrength,
        'tonalSoft': tonalSoft,
        // When the book's cover last changed, so the watch app stops showing
        // a cover it kept from before.
        'coverVersion': coverVersion,
        // The icon picked on this phone, so the watch app shows the same one.
        'appIcon': appIcon,
        'deleteFinished': deleteFinished,
        // The sleep timer's wind down, for a book playing on the watch.
        'sleepFadeOut': sleepFadeOut,
        'sleepFadeSec': sleepFadeSec,
        'sleepChime': sleepChime,
        'sleepChimeVolume': sleepChimeVolume,
      });
    } catch (e) {
      debugPrint('[WearPlayer] publish failed: $e');
    }
  }
}

/// The watch's extra player actions, the same whether they arrive over the
/// wear_player channel (app up) or as a widget-style launch URI (app woken
/// for them).
class WearCommands {
  WearCommands._();

  static Future<void> handle(String name, Map<String, dynamic> args) async {
    debugPrint('[WearPlayer] command $name $args');
    final player = AudioPlayerService();
    switch (name) {
      case 'play_pause':
        await HomeWidgetService().resumeLastPlayedIfAvailable();
        break;
      case 'play_item':
        final itemId = args['itemId'] as String?;
        final rawEpisode = args['episodeId']?.toString();
        final position = _double(args['position']);
        if (itemId != null && itemId.isNotEmpty) {
          await HomeWidgetService().playItemFromWatch(
            itemId,
            rawEpisode == null || rawEpisode.isEmpty ? null : rawEpisode,
            position: position != null && position.isFinite && position > 0 ? position : null,
          );
        }
        break;
      case 'next_chapter':
        if (player.hasBook) await player.skipToNextChapter();
        break;
      case 'prev_chapter':
        if (player.hasBook) await player.skipToPreviousChapter();
        break;
      case 'bookmark':
        if (player.hasBook) await AudioPlayerService.handler?.customAction('bookmark');
        break;
      case 'stop':
        if (player.hasBook) await player.stop();
        break;
      case 'speed':
        final speed = _double(args['speed']);
        if (player.hasBook && speed != null && speed > 0) await player.setSpeed(speed);
        break;
      case 'check_update':
        await WatchUpdateService.sync(asked: true);
        break;
      case 'seek':
        final ms = _int(args['positionMs']);
        if (player.hasBook && ms != null) {
          await player.seekTo(Duration(milliseconds: ms), logDetail: 'watch');
        }
        break;
      case 'sleep':
        final sleep = SleepTimerService();
        if (args['awake'] == true || args['awake'] == 'true') {
          sleep.watchSaysAwake();
          break;
        }
        if (args['asleep'] == true || args['asleep'] == 'true') {
          final since = _int(args['sinceMs']);
          await sleep.watchSaysAsleep(
            since: since == null ? null : DateTime.fromMillisecondsSinceEpoch(since),
            handledOnWatch: args['watchHandled'] == true || args['watchHandled'] == 'true',
          );
          break;
        }
        final minutes = _int(args['minutes']);
        final chapters = _int(args['chapters']);
        final add = _int(args['add']);
        if (args['cancel'] == true || args['cancel'] == 'true') {
          sleep.cancel();
        } else if (minutes != null && minutes > 0) {
          sleep.setTimeSleep(Duration(minutes: minutes));
        } else if (chapters != null && chapters > 0) {
          sleep.setChapterSleep(chapters);
        } else if (add != null && add > 0) {
          sleep.addTime(Duration(minutes: add));
        }
        break;
    }
  }

  static int? _int(Object? v) {
    if (v == null) return null;
    if (v is num) return v.toInt();
    return int.tryParse(v.toString());
  }

  static double? _double(Object? v) {
    if (v == null) return null;
    if (v is num) return v.toDouble();
    return double.tryParse(v.toString());
  }
}
