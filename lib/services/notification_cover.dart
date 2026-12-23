import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import 'api_service.dart';
import '../utils/app_platform.dart';
import '../utils/local_path.dart';

/// Saves a BookOrbit book's cover where the Android media notification looks
/// for it, before the notification is told to show it.
///
/// Left to fetch the cover itself, the notification asks this app's own
/// BookOrbit relay for it while holding a lock the app then waits on, and
/// the relay can't answer until the app stops waiting. Each side waited on
/// the other until the request timed out, eight seconds later, with the app
/// frozen the whole time. With the file already there, nothing is fetched.
class NotificationCover {
  NotificationCover._();

  static String? _dir;
  static final Set<String> _saving = {};

  static Future<String> _folder() async =>
      _dir ??= '${(await getTemporaryDirectory()).path}/aa_covers';

  /// Call once at startup so [ready] can answer straight away.
  static Future<void> init() async {
    try {
      await _folder();
    } catch (_) {}
  }

  /// Whether the cover is saved and no older than [changedAt], when its
  /// server says the cover last changed.
  static bool ready(String itemId, int? changedAt) {
    final dir = _dir;
    if (dir == null) return false;
    try {
      final file = File('$dir/$itemId.jpg');
      if (!file.existsSync() || file.lengthSync() == 0) return false;
      return changedAt == null || file.lastModifiedSync().millisecondsSinceEpoch >= changedAt;
    } catch (_) {
      return false;
    }
  }

  /// Fetches and saves the cover. True once it is there.
  static Future<bool> save(ApiService api, String itemId) async {
    if (!_saving.add(itemId)) return false;
    try {
      final dir = await _folder();
      await api.ensureMediaReady();
      final got = await http
          .get(Uri.parse(api.getCoverUrl(itemId, width: 400)), headers: api.mediaHeaders)
          .timeout(const Duration(seconds: 15));
      if (got.statusCode != 200 || got.bodyBytes.isEmpty) {
        debugPrint('[NotificationCover] $itemId answered HTTP ${got.statusCode}');
        return false;
      }
      await _write(dir, itemId, got.bodyBytes);
      return true;
    } catch (e) {
      debugPrint('[NotificationCover] Could not save the cover for $itemId: $e');
      return false;
    } finally {
      _saving.remove(itemId);
    }
  }

  static Future<void> _write(String dir, String id, List<int> bytes) async {
    await Directory(dir).create(recursive: true);
    final tmp = File('$dir/$id.jpg.tmp');
    await tmp.writeAsBytes(bytes, flush: true);
    await tmp.rename('$dir/$id.jpg');
  }

  static final Map<String, Future<bool>> _savingPicked = {};

  /// The name a cover picked on this device is saved under, in place of the
  /// book's id. It goes by the picture's address, so picking another cover or
  /// clearing it changes the address the system loads, and two accounts with
  /// different covers for one book never share a file.
  static String pickedId(String cover) => 'own_${sha1.convert(utf8.encode(cover))}';

  /// The saved copy of a picked cover, or null while there isn't one.
  static String? pickedFile(String cover) {
    final id = pickedId(cover);
    return ready(id, null) ? '$_dir/$id.jpg' : null;
  }

  /// Saves a copy of a picked cover, which is a web address or a file on this
  /// device. True once it is there.
  static Future<bool> savePicked(String cover) {
    if (AppPlatform.isWeb) return Future.value(false);
    if (pickedFile(cover) != null) return Future.value(true);
    return _savingPicked[cover] ??= _fetchPicked(cover).whenComplete(() {
      _savingPicked.remove(cover);
    });
  }

  static Future<bool> _fetchPicked(String cover) async {
    try {
      final dir = await _folder();
      if (pickedFile(cover) != null) return true;
      final List<int> bytes;
      if (isLocalFilePath(cover)) {
        bytes = await File(cover).readAsBytes();
      } else {
        final got = await http.get(Uri.parse(cover)).timeout(const Duration(seconds: 15));
        // A sign-in page answers 200 too, and this copy is never fetched again.
        final isPage = got.headers['content-type']?.startsWith('text/') ?? false;
        if (got.statusCode != 200 || isPage) {
          debugPrint('[NotificationCover] picked cover answered HTTP ${got.statusCode}');
          return false;
        }
        bytes = got.bodyBytes;
      }
      if (bytes.isEmpty) return false;
      await _write(dir, pickedId(cover), bytes);
      return true;
    } catch (e) {
      debugPrint('[NotificationCover] Could not save a picked cover: $e');
      return false;
    }
  }
}
