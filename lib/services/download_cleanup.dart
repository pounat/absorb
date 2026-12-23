import 'dart:io';

import 'package:flutter/foundation.dart';

import 'download_service.dart';
import 'ebook_cache.dart';
import 'offline_source.dart';
import 'progress_sync_service.dart';

/// Ready-made choices of downloads worth removing.
enum CleanupPick { finished, unopened, large }

class DownloadCleanup {
  static const largeBytes = 500 * 1024 * 1024;
  static const unopenedFor = Duration(days: 30);

  /// Which of [items] each pick covers. Picks that cover nothing are left
  /// out. [lastUsed] is the newest of when it was downloaded and last opened;
  /// without one there is no telling, so it never counts as unopened.
  static Map<CleanupPick, Set<String>> picks({
    required Iterable<String> items,
    required bool Function(String id) isFinished,
    required DateTime? Function(String id) lastUsed,
    required int Function(String id) bytes,
    required DateTime now,
    String? playing,
  }) {
    final out = <CleanupPick, Set<String>>{};
    void add(CleanupPick pick, String id) => (out[pick] ??= {}).add(id);
    for (final id in items) {
      if (id == playing) continue;
      if (isFinished(id)) add(CleanupPick.finished, id);
      final used = lastUsed(id);
      if (used != null && now.difference(used) > unopenedFor) add(CleanupPick.unopened, id);
      if (bytes(id) > largeBytes) add(CleanupPick.large, id);
    }
    return {
      for (final pick in CleanupPick.values)
        if (out[pick] != null) pick: out[pick]!,
    };
  }

  /// When the files of [info] landed on this device, or null when that can't
  /// be read (a custom folder with no saved cover).
  static Future<DateTime?> downloadedAt(DownloadInfo info) async {
    final paths = [
      ...info.localPaths.where((p) => !isContentUri(p)),
      if (info.localCoverPath != null && info.localCoverPath!.isNotEmpty) info.localCoverPath!,
    ];
    try {
      if (info.localPaths.isEmpty) {
        final entry = await cachedEbookFileFor(info.itemId);
        if (entry != null) paths.insert(0, (await ebookCacheFileFor(info.itemId, entry)).path);
      }
      for (final path in paths) {
        final stat = await FileStat.stat(path);
        if (stat.type != FileSystemEntityType.notFound) return stat.modified;
      }
    } catch (e) {
      debugPrint('[Cleanup] no download date for ${info.itemId}: $e');
    }
    return null;
  }

  /// The newest sign of use for [info], given the server's last progress
  /// update. Null when the download date is unknown: old progress alone would
  /// call a book downloaded again yesterday unopened.
  static Future<DateTime?> lastUsed(DownloadInfo info, {int? progressUpdatedMs}) async {
    final downloaded = await downloadedAt(info);
    if (downloaded == null) return null;
    final local = await ProgressSyncService().getSavedTimestamp(info.itemId);
    final newest = [downloaded.millisecondsSinceEpoch, progressUpdatedMs ?? 0, local]
        .reduce((a, b) => a > b ? a : b);
    return DateTime.fromMillisecondsSinceEpoch(newest);
  }
}
