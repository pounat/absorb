import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../main.dart' show rootNavigatorKey;
import '../utils/app_platform.dart';
import '../widgets/overlay_toast.dart';
import 'download_service.dart';

/// The save was stopped by the user, or by its screen closing.
class FileExportCancelled implements Exception {}

class FileExportFailed implements Exception {
  final String reason;
  FileExportFailed(this.reason);
  @override
  String toString() => reason;
}

/// Saves one file from the server to a place the user picks each time. It
/// has nothing to do with a book's download: nothing is kept in the app.
class FileExport {
  /// A phone's save window takes the file as bytes held in memory, which a
  /// whole audiobook file is too big for.
  static const _inMemoryLimit = 64 * 1024 * 1024;

  /// [fetch] writes the file to the path it is given. True when the file was
  /// saved, false when the user backed out of picking a place.
  static Future<bool> save({
    required String fileName,
    required int? size,
    required String dialogTitle,
    required Future<void> Function(File out) fetch,
    bool Function()? stopped,
    Rect? shareOrigin,
  }) async {
    void checkStopped() {
      if (stopped?.call() ?? false) throw FileExportCancelled();
    }

    if (AppPlatform.isDesktop) {
      final path = await FilePicker.platform.saveFile(dialogTitle: dialogTitle, fileName: fileName);
      if (path == null) return false;
      final part = File('$path.part');
      try {
        await fetch(part);
        checkStopped();
        final target = File(path);
        if (target.existsSync()) await target.delete();
        await part.rename(path);
      } finally {
        if (part.existsSync()) await part.delete();
      }
      return true;
    }

    Uri? folder;
    if (AppPlatform.isAndroid && (size ?? 0) > _inMemoryLimit) {
      folder = await FileDownloader().uri.pickDirectory(startLocation: SharedStorage.downloads);
      if (folder == null) return false;
    }
    final dir = Directory('${(await getTemporaryDirectory()).path}/file_export');
    if (!dir.existsSync()) dir.createSync(recursive: true);
    final temp = File('${dir.path}/$fileName');
    try {
      await fetch(temp);
      checkStopped();
      final big = temp.lengthSync() > _inMemoryLimit;
      if (AppPlatform.isAndroid && big && folder == null) {
        folder = await FileDownloader().uri.pickDirectory(startLocation: SharedStorage.downloads);
        if (folder == null) return false;
      }
      if (folder != null) {
        if (!await DownloadService().moveIntoPickedFolder(folder, fileName, temp.path)) {
          throw FileExportFailed('could not write into the picked folder');
        }
        return true;
      }
      if (big) {
        final shared = await Share.shareXFiles([XFile(temp.path)], sharePositionOrigin: shareOrigin);
        return shared.status == ShareResultStatus.success;
      }
      final path = await FilePicker.platform.saveFile(
        dialogTitle: dialogTitle,
        fileName: fileName,
        bytes: await temp.readAsBytes(),
      );
      return path != null;
    } finally {
      if (temp.existsSync()) await temp.delete();
    }
  }

  /// Fetches [url] into [out], keeping [headers] across redirects. [onProgress]
  /// hears 0 to 1 when the server says how big the file is.
  static Future<void> download(
    String url,
    Map<String, String> headers,
    File out, {
    void Function(double progress)? onProgress,
    bool Function()? cancelled,
  }) async {
    final client = http.Client();
    try {
      var at = Uri.parse(url);
      http.StreamedResponse response;
      var redirects = 0;
      while (true) {
        final request = http.Request('GET', at)..followRedirects = false;
        request.headers.addAll(headers);
        response = await client.send(request);
        final location = response.headers['location'];
        if (![301, 302, 303, 307, 308].contains(response.statusCode) || location == null || redirects >= 5) break;
        await response.stream.drain<void>();
        at = at.resolve(location);
        redirects++;
      }
      if (response.statusCode != 200) throw FileExportFailed('the server answered ${response.statusCode}');
      // A sign-in or error page in place of the file.
      if ((response.headers['content-type'] ?? '').contains('text/html') && !out.path.toLowerCase().endsWith('.html')) {
        throw FileExportFailed('the server sent a page, not the file');
      }
      final total = response.contentLength ?? 0;
      var received = 0;
      var lastTold = 0.0;
      final sink = out.openWrite();
      try {
        await for (final chunk in response.stream) {
          if (cancelled?.call() ?? false) throw FileExportCancelled();
          sink.add(chunk);
          received += chunk.length;
          if (total > 0 && onProgress != null) {
            final progress = received / total;
            if (progress - lastTold >= 0.01 || progress >= 1) {
              lastTold = progress;
              onProgress(progress);
            }
          }
        }
        await sink.flush();
      } finally {
        await sink.close();
      }
    } finally {
      client.close();
    }
  }
}

/// The save in flight. It lives outside any screen, so a save carries on and
/// says how it ended after the sheet that started it has closed.
class FileExportJob extends ChangeNotifier {
  FileExportJob._();
  static final FileExportJob instance = FileExportJob._();

  String? _key;
  double? _progress;
  bool _stop = false;

  /// "<item id>/<file id>" of the file being saved, null when idle.
  String? get key => _key;
  double? get progress => _progress;
  bool get busy => _key != null;

  void stop() {
    if (_key == null) return;
    _stop = true;
    notifyListeners();
  }

  Future<void> run({
    required String key,
    required String fileName,
    required int? size,
    required String dialogTitle,
    required String savedMessage,
    required String failedMessage,
    required Future<void> Function(File out, void Function(double progress) onProgress, bool Function() stopped)
        fetch,
    Rect? shareOrigin,
  }) async {
    if (_key != null) return;
    _key = key;
    _progress = null;
    _stop = false;
    notifyListeners();
    try {
      final saved = await FileExport.save(
        fileName: fileName,
        size: size,
        dialogTitle: dialogTitle,
        shareOrigin: shareOrigin,
        stopped: () => _stop,
        fetch: (out) => fetch(out, (p) {
          _progress = p;
          notifyListeners();
        }, () => _stop),
      );
      if (saved) _toast(savedMessage, Icons.download_done_rounded);
    } on FileExportCancelled {
      debugPrint('[Files] save of $fileName stopped');
    } catch (e) {
      debugPrint('[Files] save of $fileName failed: $e');
      _toast(failedMessage, Icons.error_outline_rounded);
    } finally {
      _key = null;
      _progress = null;
      _stop = false;
      notifyListeners();
    }
  }

  void _toast(String message, IconData icon) =>
      showNavigatorOverlayToast(rootNavigatorKey.currentState, message, icon: icon);
}
