import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'client.dart';
import 'mapper.dart';
import 'playback.dart';
import 'sync.dart';

const _changed = AudnextError(
  409,
  'DOWNLOAD_CHANGED',
  'The audio files have changed. Remove the old copy and download again.',
);
const _denied = AudnextError(
  403,
  'DOWNLOAD_DENIED',
  'This site or account does not allow downloads for this book.',
);
const _expired = AudnextError(
  403,
  'OFFLINE_EXPIRED',
  'Connect to the site to renew the offline copy.',
);
final _sha = RegExp(r'^[0-9a-f]{64}$');

/// A single, immutable edition. All filesystem names come from hashes or
/// numeric ordinals. Server-provided URLs are never used as filenames.
class OfflineBook {
  final Directory directory;
  final Json info;
  final Json manifest;
  final DateTime checked;
  late final Json book = AudnextMapper.item(info);
  late final List<Json> files = rows(manifest['files']);
  late final int size = files.fold<int>(
    0,
    (n, f) => n + (f['length_bytes'] as int),
  );
  String get id => info['item_id'];
  String get version => manifest['media_version_id'];
  Json get timeline => manifest['timeline'];
  late final DateTime expires = DateTime.parse(manifest['offline_valid_until']);
  bool blocked;
  String? coverPath;
  int partialBytes = 0;

  Future<void> measurePartial() async {
    var bytes = 0;
    await for (final file in directory.list(followLinks: false)) {
      if (file is File &&
          (file.path.endsWith('.part') || file.path.endsWith('.audio'))) {
        bytes += await file.length();
      }
    }
    partialBytes = bytes;
  }

  File get _cover => File('${directory.path}/cover.jpg');

  Future<void> restoreCover() async {
    if (await _cover.exists()) coverPath = _cover.path;
  }

  Future<void> saveCover(AudnextClient client) async {
    final url = info['cover']?['url'];
    if (url == null) return;
    try {
      final response = await client.media('GET', '$url/480', {});
      if (response.statusCode != 200 ||
          !(response.headers['content-type'] ?? '').startsWith('image/')) {
        await response.stream.listen(null).cancel();
        return;
      }
      final buffer = <int>[];
      await for (final chunk in response.stream.timeout(
        const Duration(seconds: 8),
      )) {
        if (buffer.length + chunk.length > 4 * 1024 * 1024 || client.closed)
          return;
        buffer.addAll(chunk);
      }
      if (buffer.isNotEmpty) {
        await _cover.writeAsBytes(buffer, flush: true);
        coverPath = _cover.path;
      }
    } catch (_) {
      // A missing cover must not prevent offline playback.
    }
  }

  OfflineBook(
    this.directory,
    this.info,
    this.manifest,
    this.checked, {
    this.blocked = false,
  }) {
    if (manifest['item_id'] != id ||
        version != info['media_version_id'] ||
        timeline['media_version_id'] != version ||
        requestDigest(timeline) != requestDigest(info['timeline'])) {
      throw _changed;
    }
    final tracks = rows(timeline['tracks']);
    if (files.isEmpty || files.length != tracks.length) throw _changed;
    final ids = <String>{};
    for (final (i, f) in files.indexed) {
      final tracksForFile = f['track_ids'];
      final tag = f['etag'] as String;
      if (!ids.add(f['resource_id']) ||
          tracksForFile is! List ||
          tracksForFile.length != 1 ||
          tracksForFile.first != tracks[i]['track_id'] ||
          f['url'] != '/api/v1/media/$version/downloads/${f['resource_id']}' ||
          !_sha.hasMatch(f['sha256']) ||
          tag.length != 66 ||
          !tag.startsWith('"') ||
          !tag.endsWith('"') ||
          !_sha.hasMatch(tag.substring(1, 65)) ||
          f['length_bytes'] is! int ||
          f['length_bytes'] <= 0) {
        throw _changed;
      }
    }
  }

  bool valid(DateTime now) =>
      !blocked &&
      now.isBefore(expires) &&
      !now.isBefore(checked.subtract(const Duration(minutes: 5))) &&
      now.isBefore(checked.add(const Duration(days: 30)));

  File data(Json file) => File('${directory.path}/${file['sha256']}.audio');

  bool compatible(OfflineBook other) =>
      version == other.version &&
      requestDigest(timeline) == requestDigest(other.timeline) &&
      files.indexed.every(
        (e) => const [
          'resource_id',
          'length_bytes',
          'sha256',
          'content_type',
        ].every((key) => e.$2[key] == other.files[e.$1][key]),
      );

  late final String sessionData = jsonEncode({
    'libraryItem': book,
    'mediaMetadata': book['media']['metadata'],
    'duration': book['media']['duration'],
    'chapters': book['media']['chapters'],
    'audioTracks': book['media']['tracks'],
  });

  Future<void> save({bool complete = true}) async {
    final temp = File('${directory.path}/index.tmp');
    await temp.writeAsString(
      jsonEncode({
        'book': info,
        'manifest': manifest,
        'checked': checked.toUtc().toIso8601String(),
        'blocked': blocked,
        'complete': complete,
      }),
      flush: true,
    );
    await temp.rename('${directory.path}/index.json');
  }
}

Future<String> _hashFile(String path) async =>
    (await sha256.bind(File(path).openRead()).first).toString();

Future<bool> verifiedFile(File target, Json file) async {
  try {
    if (!await target.exists() || await target.length() != file['length_bytes'])
      return false;
    // Do not run a long single-file book through SHA-256 on the UI isolate.
    final hash = file['length_bytes'] >= 1024 * 1024
        ? await compute(_hashFile, target.path)
        : await _hashFile(target.path);
    return hash == file['sha256'];
  } on FileSystemException {
    return false;
  }
}

/// Resume only an exact range on the same strong validator. An If-Range
/// miss returns 200, so that body starts a fresh file and is never appended.
Future<void> saveAudio(
  AudnextClient client,
  OfflineBook book,
  Json file, {
  required void Function(int) onBytes,
  required void Function() check,
}) async {
  final target = book.data(file);
  final length = file['length_bytes'] as int;
  if (await verifiedFile(target, file)) {
    onBytes(length);
    return;
  }
  final validator = (file['etag'] as String).substring(1, 65);
  final partial = File('${target.path}.$validator.part');
  var offset = await partial.exists() ? await partial.length() : 0;
  if (offset >= length) {
    if (await verifiedFile(partial, file)) {
      await partial.rename(target.path);
      onBytes(length);
      return;
    }
    await partial.delete();
    offset = 0;
  }
  final response = await client.media('GET', file['url'], {
    'Range': 'bytes=$offset-',
    'If-Range': file['etag'],
  });
  if (response.statusCode == 200) offset = 0;
  if ((response.statusCode != 206 && response.statusCode != 200) ||
      response.headers['etag'] != file['etag'] ||
      response.contentLength != length - offset ||
      (response.statusCode == 206 &&
          response.headers['content-range'] !=
              'bytes $offset-${length - 1}/$length')) {
    await response.stream.listen(null).cancel();
    if (response.statusCode == 403 || response.statusCode == 404) throw _denied;
    if (response.statusCode == 416 && await partial.exists())
      await partial.delete();
    throw _changed;
  }
  final out = await partial.open(
    mode: offset == 0 ? FileMode.write : FileMode.append,
  );
  try {
    await for (final data in response.stream.timeout(
      const Duration(seconds: 30),
    )) {
      check();
      if (offset + data.length > length) throw _changed;
      await out.writeFrom(data);
      offset += data.length;
      onBytes(offset);
    }
    await out.flush();
  } finally {
    await out.close();
  }
  if (offset != length) throw const HttpException('Incomplete audio');
  if (!await verifiedFile(partial, file)) {
    await partial.delete();
    throw _changed;
  }
  check();
  await partial.rename(target.path);
}

class _Cancelled implements Exception {
  const _Cancelled();
}

class AudnextDownloads {
  static final changes = ValueNotifier<int>(0);
  final AudnextClient client;
  final AudnextSync sync;
  final bool android;
  final Future<Directory> Function() storage;
  final books = <String, OfflineBook>{};
  final partial = <String, OfflineBook>{};
  final active = <String, double>{};
  final waiting = <String, Completer<bool>>{};
  final titles = <String, String>{};
  final _cancelled = <String>{};
  late Directory _root;
  late SharedPreferences _prefs;
  Future<void>? _loading;
  AudnextDownloads(
    this.client,
    this.sync, {
    required this.android,
    this.storage = getApplicationSupportDirectory,
  });

  Future<void> init() =>
      _loading ??= _restore().onError((Object error, StackTrace stack) {
        _loading = null;
        Error.throwWithStackTrace(error, stack);
      });

  void _notify() {
    if (!client.closed) changes.value++;
  }

  Future<void> _restore() async {
    await sync.init();
    _prefs = await SharedPreferences.getInstance();
    _root = Directory('${(await storage()).path}/audnext/${client.scope}');
    if (!await _root.exists()) return;
    await for (final dir in _root.list(followLinks: false)) {
      if (dir is! Directory || client.closed) continue;
      try {
        final index = File('${dir.path}/index.json');
        if (!await index.exists()) continue;
        final row = jsonDecode(await index.readAsString());
        final book = OfflineBook(
          dir,
          row['book'],
          row['manifest'],
          DateTime.parse(row['checked']),
          blocked: row['blocked'] == true,
        );
        if (dir.path == _path(book.id)) {
          await book.restoreCover();
          if (row['complete'] == true) {
            books[book.id] = book;
          } else {
            await book.measurePartial();
            partial[book.id] = book;
          }
        }
      } catch (_) {
        // A missing or damaged index is never treated as a playable copy.
      }
    }
    _notify();
  }

  String _path(String item) => '${_root.path}/${digest(item)}';

  Future<Json> _manifest(String id, String version) =>
      client.get('/items/$id/media-versions/$version/download');

  Future<Json> _reserve(OfflineBook book) async {
    final data = await AudnextPlayback.create(
      client,
      book.info,
      android: android,
      forceDirect: false,
      convert: false,
    );
    final session = data['session'] as Json;
    try {
      if (session['media_version_id'] != book.version ||
          session['device_id'] != client.deviceId ||
          session['item_id'] != book.id)
        throw _changed;
      await sync.open(session, offline: true);
    } catch (_) {
      await client.request(
        'POST',
        "/playback/sessions/${session['session_id']}/close",
      );
      rethrow;
    }
    await sync.close(session['branch_id']);
    return session;
  }

  Json? progress(String id) {
    final copy = books[id];
    if (copy == null || client.closed) return null;
    final session = sync.offlineBranch(id, copy.version);
    if (session == null) return null;
    return AudnextMapper.progress(
      id,
      session['start_position']['book_ms'],
      copy.timeline['duration_ms'],
      sync.completion.isFinished(_prefs, id),
    );
  }

  bool available(String id) {
    final book = books[id];
    return book != null &&
        !client.closed &&
        book.valid(DateTime.now()) &&
        sync.offlineBranch(id, book.version) != null;
  }

  bool busy(String id) => active.containsKey(id) || waiting.containsKey(id);

  Future<void> download(
    String id, {
    String? title,
    int concurrency = 1,
    void Function()? checkNetwork,
    Future<void> Function(String)? excludeFromBackup,
  }) async {
    await init();
    if (busy(id) || books.containsKey(id) || client.closed) return;
    if (title != null) titles[id] = title;
    if (active.isNotEmpty && active.length >= concurrency) {
      final start = waiting[id] = Completer<bool>();
      _notify();
      if (!await start.future) return;
    }
    active[id] = 0;
    _notify();
    final dir = Directory(_path(id));
    void check() {
      if (_cancelled.contains(id) || client.closed) throw const _Cancelled();
      checkNetwork?.call();
    }

    try {
      check();
      final info = await client.get('/items/$id');
      if (info['item_id'] != id) throw _changed;
      if (info['permissions']?['download'] != true ||
          info['permissions']?['play'] != true ||
          info['availability'] != 'available')
        throw _denied;
      final data = await _manifest(id, info['media_version_id']);
      final book = OfflineBook(dir, info, data, DateTime.now());
      if (!book.valid(DateTime.now())) throw _expired;
      if (!android && book.files.any((f) => f['content_type'] == 'audio/ogg')) {
        throw const AudnextError(
          409,
          'FORMAT',
          'This audio cannot play offline on this device.',
        );
      }
      final previous = partial[id];
      if (previous != null &&
          (!previous.compatible(book) ||
              previous.files.indexed.any(
                (e) => e.$2['etag'] != book.files[e.$1]['etag'],
              ))) {
        await dir.delete(recursive: true);
      }
      await dir.create(recursive: true);
      await excludeFromBackup?.call(_root.path);
      await book.save(complete: false);
      partial[id] = book;
      int complete = 0;
      for (final file in book.files) {
        check();
        await saveAudio(
          client,
          book,
          file,
          check: check,
          onBytes: (n) {
            final next = (complete + n) / book.size;
            if (next - active[id]! >= 0.005 || next == 1) {
              active[id] = next;
              _notify();
            }
          },
        );
        complete += file['length_bytes'] as int;
      }
      check();
      await book.saveCover(client);
      check();
      await sync.completion.refresh(id);
      await _reserve(book);
      check();
      await book.save();
      books[id] = book;
      partial.remove(id);
    } on _Cancelled {
      if (!client.closed) await delete(id);
    } finally {
      try {
        await partial[id]?.measurePartial();
      } on FileSystemException {
        // Even a failed transfer can be removed through Downloads.
      }
      _cancelled.remove(id);
      active.remove(id);
      titles.remove(id);
      if (waiting.isNotEmpty) {
        final next = waiting.keys.first;
        active[next] = 0;
        waiting.remove(next)!.complete(true);
      }
      _notify();
    }
  }

  void cancel(String id) {
    if (active.containsKey(id)) _cancelled.add(id);
    final start = waiting.remove(id);
    if (start != null) {
      titles.remove(id);
      start.complete(false);
      _notify();
    }
  }

  Future<void> repair(OfflineBook damaged) async {
    final current = books[damaged.id];
    if (client.closed || current == null || current.version != damaged.version)
      return;
    books.remove(current.id);
    partial[current.id] = current;
    _notify();
    await current.save(complete: false);
    await current.measurePartial();
  }

  Future<void> delete(String id) async {
    await init();
    final dir = Directory(_path(id));
    books.remove(id);
    partial.remove(id);
    await sync.releaseDownload(id);
    if (await dir.exists()) await dir.delete(recursive: true);
    _notify();
  }

  final _checking = <String, Future<OfflineBook>>{};

  // A reconnect, a refresh and the play button may race on one copy.
  Future<OfflineBook> check(OfflineBook old) =>
      _checking[old.id] ??= _check(old).whenComplete(() {
        _checking.remove(old.id);
      });

  Future<void> revalidate(String item) async {
    final current = books[item];
    if (current == null || client.closed) return;
    try {
      await check(current);
    } catch (_) {
      // Explicit denials have already invalidated the book. A temporary
      // error does not renew, revoke or replace a still valid grant.
    }
  }

  Future<OfflineBook> _check(OfflineBook old) async {
    try {
      final manifest = await _manifest(
        old.id,
        old.version,
      ).timeout(Duration(seconds: old.valid(DateTime.now()) ? 3 : 10));
      final fresh = OfflineBook(
        old.directory,
        old.info,
        manifest,
        DateTime.now(),
      );
      if (!old.compatible(fresh)) throw _changed;
      if (!fresh.valid(DateTime.now())) throw _expired;
      if (client.closed || !identical(books[old.id], old)) throw _denied;
      fresh.coverPath = old.coverPath;
      await fresh.save();
      if (client.closed || !identical(books[old.id], old)) throw _denied;
      books[old.id] = fresh;
      if (old.blocked || !old.valid(DateTime.now())) _notify();
      return fresh;
    } on AudnextError catch (e) {
      if (![401, 403, 404, 409, 410].contains(e.status) ||
          !identical(books[old.id], old))
        rethrow;
      old.blocked = true;
      _notify();
      await old.save();
      rethrow;
    }
  }

  Future<({OfflineBook book, Json session})> open(
    String item, {
    required bool offline,
  }) async {
    await init();
    var book = books[item]!;
    Json? session = sync.offlineBranch(item, book.version);
    if (!offline) {
      try {
        book = await check(book);
        await sync.retry(itemId: item).timeout(const Duration(seconds: 3));
        await sync.completion.refresh(item).timeout(const Duration(seconds: 3));
        session = sync.offlineBranch(item, book.version);
        if (session?['unconfirmed'] != true) {
          final p = await client
              .get('/items/$item/progress')
              .timeout(const Duration(seconds: 3));
          if (session == null ||
              p['revision'] != session['base_revision'] ||
              DateTime.parse(
                session['sync_deadline_at'],
              ).isBefore(book.expires.subtract(const Duration(days: 1)))) {
            session = await _reserve(book);
          }
        }
      } on AudnextError catch (e) {
        if (e.status < 500) rethrow;
      } on TimeoutException {
        // Never extend a grant during a temporary outage.
      } on IOException {
        // The already verified local copy can still be used.
      } on http.ClientException {
        // The already verified local copy can still be used.
      }
    }
    if (!book.valid(DateTime.now()) ||
        client.closed ||
        books[item]?.version != book.version)
      throw _expired;
    if (session == null)
      throw const AudnextError(
        409,
        'SYNC_EXPIRED',
        'Connect to the site to prepare playback for this copy.',
      );
    return (book: book, session: session);
  }
}
