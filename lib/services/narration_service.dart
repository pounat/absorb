import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:archive/archive_io.dart';
import 'package:flutter/foundation.dart';
import '../utils/memory_files.dart';

import 'api_service.dart';
import 'audio_file_duration.dart';
import 'audio_player_service.dart';
import 'download_service.dart';
import 'ebook_cache.dart';
import 'epub_book_text.dart';
import 'epub_text_only.dart';
import 'media_overlay.dart';
import 'narrated_books.dart';
import 'read_along_files.dart';
import 'progress_sync_service.dart';
import 'remote_zip.dart';
import 'scoped_prefs.dart';
import '../utils/percent_escapes.dart';

Future<MediaOverlay?> _parseEpub(String path) async {
  final input = InputFileStream(path);
  try {
    return await MediaOverlay.fromEpub(ZipDecoder().decodeStream(input));
  } catch (e) {
    debugPrint('[Narration] reading $path failed: $e');
    return null;
  } finally {
    input.closeSync();
  }
}

/// A zip path with every escape undone, so a name stored escaped and one
/// stored plain compare equal.
String _plainPath(String path) => undoPathEscapes(path);

ArchiveFile? _entryFor(Archive archive, String href) {
  final exact = archive.findFile(href);
  if (exact != null) return exact;
  final want = _plainPath(href);
  for (final f in archive.files) {
    final name = _plainPath(f.name);
    if (name == want || name.endsWith('/$want')) return f;
  }
  // Last, the file name alone, when only one file in the EPUB has it.
  final base = want.split('/').last;
  final named = archive.files.where((f) => _plainPath(f.name).split('/').last == base).toList();
  return named.length == 1 ? named.single : null;
}

const _audioExts = {'.mp3', '.m4a', '.m4b', '.mp4', '.aac', '.ogg', '.opus', '.wav', '.flac'};

List<String> _extract(({String epub, String dir, List<String> hrefs, List<String> names}) job) {
  final input = InputFileStream(job.epub);
  try {
    final archive = ZipDecoder().decodeStream(input);
    Directory(job.dir).createSync(recursive: true);
    final out = <String>[];
    for (var i = 0; i < job.hrefs.length; i++) {
      final entry = _entryFor(archive, job.hrefs[i]);
      if (entry == null) {
        final audio = archive.files
            .map((f) => f.name)
            .where((n) => _audioExts.any(n.toLowerCase().endsWith))
            .take(5)
            .join(' | ');
        throw StateError('${job.hrefs[i]} is not in the EPUB (its audio: $audio)');
      }
      final path = '${job.dir}/${job.names[i]}';
      final file = File(path);
      if (!(file.existsSync() && file.lengthSync() == entry.size)) {
        final output = OutputFileStream(path);
        try {
          entry.writeContent(output);
        } finally {
          output.closeSync();
        }
      }
      out.add(path);
    }
    return out;
  } finally {
    input.closeSync();
  }
}

/// A copy of the EPUB at [from] without the files in [skip], written to [to]:
/// the narrated book as the reader opens it, light enough to load.
void _copyWithout(({String from, String to, List<String> skip}) job) {
  final input = InputFileStream(job.from);
  final part = '${job.to}.part';
  try {
    File(job.to).parent.createSync(recursive: true);
    final archive = ZipDecoder().decodeStream(input);
    final skip = job.skip.map(_plainPath).toSet();
    final out = ZipFileEncoder()..create(part);
    try {
      for (final f in archive.files) {
        if (!skip.contains(_plainPath(f.name))) out.addArchiveFile(f);
      }
    } finally {
      out.closeSync();
    }
    File(part).renameSync(job.to);
  } finally {
    input.closeSync();
    final left = File(part);
    if (left.existsSync()) left.deleteSync();
  }
}

/// Narrated EPUBs (EPUB 3 media overlays): the narration as the book's
/// audio, and the sentence timings read along follows.
///
/// BookOrbit knows which books these are and streams their narration. An
/// Audiobookshelf server treats them as plain ebooks, so there it all
/// happens on the phone: the EPUB is looked into with range requests (its
/// index and timings), the reader gets a copy without the audio, and the
/// narration plays once downloaded: the whole EPUB comes down as a normal
/// background download and its audio files are taken out of it here.
class NarrationService {
  NarrationService._();
  static final NarrationService instance = NarrationService._();

  final Map<String, MediaOverlay> _overlays = {};
  final Map<String, double> _known = {};
  static String _key(String itemId) => 'narration_$itemId';
  static String _timedKey(String itemId) => 'narration_timed2_$itemId';

  /// What this phone has found out about the book's EPUB: true when it reads
  /// itself aloud, false when it was checked and doesn't, null when unknown.
  Future<bool?> knownNarrated(String itemId) async {
    final v = _known[itemId] ?? await ScopedPrefs.getDouble(_key(itemId));
    if (v == null) return null;
    _known[itemId] = v;
    return v > 0;
  }

  /// Counts [itemId] as an audiobook from now on. Only for a book with no
  /// audio of its own: one with an audiobook beside its narrated EPUB keeps
  /// that audiobook.
  Future<void> markAudiobook(String itemId, MediaOverlay o) => NarratedBooks.set(itemId, o.duration);

  Future<void> _remember(String itemId, MediaOverlay? o) async {
    // A read along beside an audiobook keeps the timings it came with: the
    // audio on the phone is the audiobook, not this narration.
    if (o != null &&
        ReadAlongFiles.audioFor(itemId) == null &&
        hasLocalAudio(itemId) &&
        await ScopedPrefs.getBool(_timedKey(itemId)) != true) {
      o = await _timedFromDownload(itemId, o);
    }
    final v = o == null ? -1.0 : o.duration;
    _known[itemId] = v;
    await ScopedPrefs.setDouble(_key(itemId), v);
    if (o == null || NarratedBooks.contains(itemId)) await NarratedBooks.set(itemId, o?.duration);
    if (o == null) return;
    _overlays[itemId] = o;
    await _save(itemId, o);
  }

  /// Timings read again over a narration already downloaded: laid on its
  /// files' real lengths, with the download's chapters brought up to date.
  Future<MediaOverlay> _timedFromDownload(String itemId, MediaOverlay o) async {
    final paths = DownloadService().getLocalPaths(itemId);
    if (paths == null || paths.length != o.tracks.length) return o;
    final measured = [for (final p in paths) await audioFileDuration(p)];
    final timed = o.withTrackDurations(measured);
    if (measured.every((m) => m != null)) await ScopedPrefs.setBool(_timedKey(itemId), true);
    await DownloadService().updateNarrationTimeline(
      itemId,
      duration: timed.duration,
      chapters: timed.chapters(),
      audioTracks: timed.audioTracks((t) => t.href),
    );
    return timed;
  }

  Future<File> _file(String itemId) async {
    final base = await appSupportFolder();
    final dir = Directory('${base.path}/narration');
    if (!dir.existsSync()) dir.createSync(recursive: true);
    return File('${dir.path}/$itemId.v2.json');
  }

  Future<void> _save(String itemId, MediaOverlay o) async {
    try {
      await (await _file(itemId)).writeAsString(jsonEncode(o.toJson()));
    } catch (e) {
      debugPrint('[Narration] saving the timings for $itemId failed: $e');
    }
  }

  /// The narration this phone knows for [itemId], from memory or disk.
  Future<MediaOverlay?> localOverlay(String itemId) async {
    final mem = _overlays[itemId];
    if (mem != null) return mem;
    try {
      final f = await _file(itemId);
      if (!f.existsSync()) return null;
      final o = MediaOverlay.fromJson(jsonDecode(await f.readAsString()) as Map<String, dynamic>);
      if (o != null) _overlays[itemId] = o;
      return o;
    } catch (_) {
      return null;
    }
  }

  /// The narration of [itemId], for read along. [fromServer] when it follows
  /// the book's audio as it is: BookOrbit's narration or read along, or an
  /// Audiobookshelf read along laid on the audiobook beside it. Otherwise the
  /// timings found on this phone.
  Future<({MediaOverlay overlay, bool fromServer})?> overlayFor(
    ApiService api,
    String itemId, {
    File? epub,
  }) async {
    if (api is BookOrbitApiService) {
      final o = await api.narrationFor(itemId) ?? await api.readAlongTimingsFor(itemId);
      if (o != null) {
        _overlays[itemId] = o;
        unawaited(_save(itemId, o));
        return (overlay: o, fromServer: true);
      }
      final saved = await localOverlay(itemId);
      return saved == null ? null : (overlay: saved, fromServer: true);
    }
    final known = await localOverlay(itemId);
    if (known != null) {
      final beside = _layOnAudiobook(itemId, known);
      return beside != null ? (overlay: beside, fromServer: true) : (overlay: known, fromServer: false);
    }
    if (await knownNarrated(itemId) == false) return null;
    if (epub == null || !epub.existsSync()) return null;
    final o = await compute(_parseEpub, epub.path);
    await _remember(itemId, o == null || o.isEmpty ? null : o);
    final found = _overlays[itemId];
    if (found == null) return null;
    debugPrint('[Narration] $itemId reads itself aloud: ${found.tracks.length} files, '
        '${found.clips.length} sentences, ${found.duration.toStringAsFixed(0)}s');
    final beside = _layOnAudiobook(itemId, found);
    return beside != null ? (overlay: beside, fromServer: true) : (overlay: found, fromServer: false);
  }

  final Map<String, ({MediaOverlay from, double audio, MediaOverlay laid})> _laid = {};

  /// An Audiobookshelf read along's timings stretched over the audiobook
  /// beside it, which is what plays. Null for a book without one.
  MediaOverlay? _layOnAudiobook(String itemId, MediaOverlay o) {
    final audio = ReadAlongFiles.audioFor(itemId);
    if (audio == null || !ReadAlongFiles.sameRecording(o.duration, audio)) return null;
    final cached = _laid[itemId];
    if (cached != null && identical(cached.from, o) && cached.audio == audio) return cached.laid;
    final laid = o.scaledTo(audio);
    debugPrint('[ReadAlong] $itemId: read along timings laid on the audiobook, '
        '${o.duration.toStringAsFixed(0)}s onto ${audio.toStringAsFixed(0)}s');
    _laid[itemId] = (from: o, audio: audio, laid: laid);
    return laid;
  }

  /// Whether [item] has a read along EPUB laid on its own audiobook. Its
  /// timings keep the page and the audio together, as a narrated book's do,
  /// so nothing needs transcribing to sync them.
  static bool readAlongBesideAudio(Map<String, dynamic> item) {
    final bookOrbit = (item['media'] as Map?)?['readAlongEpub'] as Map?;
    if (bookOrbit?['fileId'] != null && ((bookOrbit?['audioDuration'] as num?) ?? 0) > 0) return true;
    return ReadAlongFiles.audioFor(item['id']) != null;
  }

  /// The timings of an Audiobookshelf read along laid on its audiobook, from
  /// what this phone kept. Null for any other book.
  Future<MediaOverlay?> readAlongBeside(String itemId) async {
    if (ReadAlongFiles.audioFor(itemId) == null) return null;
    final o = await localOverlay(itemId);
    return o == null ? null : _layOnAudiobook(itemId, o);
  }

  /// The EPUBs of an Audiobookshelf [item], primary or not, worth looking
  /// into for a read along: big enough to carry audio and not looked into
  /// before. The primary of a book with no audiobook is left to [probe].
  List<Map<String, dynamic>> _readAlongCandidates(Map<String, dynamic> item) {
    final media = item['media'] as Map<String, dynamic>? ?? const {};
    final files = item['libraryFiles'];
    if (files is! List) return const [];
    final hasAudio = _audiobookSeconds(item) > 0;
    final primaryIno = (media['ebookFile'] as Map?)?['ino'];
    final epubs = [
      for (final f in files)
        if (f is Map<String, dynamic> &&
            ebookExtFromFile(f) == '.epub' &&
            (hasAudio || f['ino'] != primaryIno))
          f,
    ];
    return ReadAlongFiles.unchecked(item, epubs);
  }

  static double _audiobookSeconds(Map<String, dynamic> item) {
    final media = item['media'] as Map<String, dynamic>? ?? const {};
    // Narration already laid on the item as its audio isn't an audiobook.
    if (media['narration'] != null) return 0;
    return (media['duration'] as num?)?.toDouble() ?? 0;
  }

  static int _fileSize(Map<String, dynamic> f) => ((f['metadata'] as Map?)?['size'] as num?)?.toInt() ?? -1;

  /// A read along EPUB carries its whole recording, so a small one is plain.
  static const _readAlongMinBytes = 5 * 1024 * 1024;

  /// Whether [findReadAlong] has anything on the server to look at for
  /// [item].
  bool hasReadAlongToLookFor(ApiService api, Map<String, dynamic> item) =>
      !api.isBookOrbit && _readAlongCandidates(item).any((f) => _fileSize(f) < 0 || _fileSize(f) >= _readAlongMinBytes);

  final Map<String, Future<MediaOverlay?>> _findingReadAlong = {};

  /// Looks through an Audiobookshelf book's EPUBs, primary or not, for one
  /// that reads itself aloud, so a read along kept beside a plain primary
  /// (for e-readers and Send to e-reader) is found without any setting.
  /// Beside an audiobook it only counts when it is the same recording. What
  /// is found is opened for reading from then on, and its timings drive read
  /// along; the audiobook, when there is one, stays what plays.
  ///
  /// [onNarrated] hears the narration length as soon as a book with no
  /// audiobook is known to have one, while its timings are still coming.
  Future<MediaOverlay?> findReadAlong(
    ApiService api,
    Map<String, dynamic> item, {
    void Function(double? duration)? onNarrated,
  }) {
    final itemId = item['id'] as String?;
    if (itemId == null || api.isBookOrbit) return Future.value(null);
    final running = _findingReadAlong[itemId];
    if (running != null) return running;
    final look = () async {
      try {
        return await _findReadAlong(api, item, itemId, onNarrated);
      } finally {
        _findingReadAlong.remove(itemId);
      }
    }();
    _findingReadAlong[itemId] = look;
    return look;
  }

  Future<MediaOverlay?> _findReadAlong(
    ApiService api,
    Map<String, dynamic> item,
    String itemId,
    void Function(double? duration)? onNarrated,
  ) async {
    await ReadAlongFiles.load();
    final kept = ReadAlongFiles.fileFor(itemId);
    if (kept != null && ReadAlongFiles.fileIn(item) == null) {
      debugPrint('[ReadAlong] $itemId: the read along file is gone from the server - forgetting it');
      await ReadAlongFiles.forget(itemId);
    }
    final candidates = _readAlongCandidates(item);
    if (candidates.isEmpty) return null;
    final audio = _audiobookSeconds(item);
    final big = [
      for (final f in candidates)
        if (_fileSize(f) < 0 || _fileSize(f) >= _readAlongMinBytes) f,
    ]..sort((a, b) => _fileSize(b).compareTo(_fileSize(a)));
    final checked = <String>[
      for (final f in candidates)
        if (!big.contains(f) && f['ino'] is String) f['ino'] as String,
    ];
    for (final file in big) {
      final ino = file['ino'];
      if (ino is! String) continue;
      final started = DateTime.now();
      MediaOverlay? o;
      try {
        final zip = await _remote(api, itemId, file);
        o = await MediaOverlay.fromFiles((name) async {
          final e = zip.entry(name);
          return e == null ? null : utf8.decode(await zip.read(e), allowMalformed: true);
        }, onNarrated: audio > 0 ? null : onNarrated);
      } catch (e) {
        // Not marked as looked into, so the next open tries again.
        debugPrint('[ReadAlong] $itemId: could not look into ${_fileName(file)}: $e');
        continue;
      }
      checked.add(ino);
      final ms = DateTime.now().difference(started).inMilliseconds;
      if (o == null || o.isEmpty) {
        debugPrint('[ReadAlong] $itemId: ${_fileName(file)} does not read itself aloud (${ms}ms)');
        continue;
      }
      if (audio > 0 && !ReadAlongFiles.sameRecording(o.duration, audio)) {
        debugPrint('[ReadAlong] $itemId: ${_fileName(file)} reads itself aloud, but its '
            '${o.duration.toStringAsFixed(0)}s is not the audiobook\'s ${audio.toStringAsFixed(0)}s - '
            'keeping the audiobook with transcription');
        continue;
      }
      debugPrint('[ReadAlong] $itemId: found the read along ${_fileName(file)} in ${ms}ms: '
          '${o.clips.length} sentences, ${o.duration.toStringAsFixed(0)}s'
          '${audio > 0 ? ' beside a ${audio.toStringAsFixed(0)}s audiobook' : ', no audiobook'}');
      await ReadAlongFiles.remember(itemId, checked: checked, file: file, narration: o.duration, audio: audio);
      await _remember(itemId, o);
      return _overlays[itemId];
    }
    await ReadAlongFiles.remember(itemId, checked: checked);
    return null;
  }

  static String _fileName(Map<String, dynamic> f) => ((f['metadata'] as Map?)?['filename'] as String?) ?? 'an EPUB';

  /// [item] with its narration as audio, the way BookOrbit's books arrive:
  /// a duration (so it isn't ebook-only), chapters, and the narration marker.
  Map<String, dynamic> withNarration(Map<String, dynamic> item, MediaOverlay o) {
    final media = Map<String, dynamic>.from(item['media'] as Map? ?? const {});
    if (((media['duration'] as num?) ?? 0) > 0) return item;
    media['duration'] = o.duration;
    media['chapters'] = o.chapters();
    media['narration'] = {'duration': o.duration, 'local': true};
    return {...item, 'media': media};
  }

  RemoteZip? _openZip;
  String? _openZipFile;
  DateTime _openZipAt = DateTime(0);

  /// The EPUB on the server, its index read once. Opened again after a while
  /// so the token in its URL stays current.
  Future<RemoteZip> _remote(ApiService api, String itemId, Map<String, dynamic> ebookFile) async {
    final ino = ebookFile['ino'] as String?;
    if (ino == null) throw RemoteZipException('no ebook file');
    // A book may have more than one EPUB: the open one has to be this file.
    final key = '$itemId|$ino';
    final open = _openZip;
    if (_openZipFile == key &&
        open != null &&
        DateTime.now().difference(_openZipAt) < const Duration(minutes: 10)) {
      return open;
    }
    final zip = await RemoteZip.open(Uri.parse(api.buildFileUrl(itemId, ino)), headers: api.mediaHeaders);
    _openZip?.close();
    _openZip = zip;
    _openZipFile = key;
    _openZipAt = DateTime.now();
    return zip;
  }

  static String _ext(String href) {
    final name = href.split('/').last;
    final dot = name.lastIndexOf('.');
    return dot < 0 ? '' : name.substring(dot).toLowerCase();
  }

  /// Looks into an Audiobookshelf book's EPUB on the server (its index and
  /// timings only) to see whether it reads itself aloud. Remembered, so it is
  /// asked once per book.
  ///
  /// [onNarrated] hears as soon as the EPUB's package shows narration, with
  /// the length it states, while the timings are still coming. One look per
  /// book at a time: a second caller waits on the first.
  Future<MediaOverlay?> probe(
    ApiService api,
    Map<String, dynamic> item, {
    void Function(double? duration)? onNarrated,
  }) {
    final itemId = item['id'] as String?;
    if (itemId == null) return Future.value(null);
    if (onNarrated != null) {
      if (_seenNarrated.containsKey(itemId)) {
        onNarrated(_seenNarrated[itemId]);
      } else {
        (_onNarrated[itemId] ??= []).add(onNarrated);
      }
    }
    final running = _probing[itemId];
    if (running != null) {
      debugPrint('[Narration] $itemId is already being looked into - waiting on that look');
      return running;
    }
    final look = () async {
      try {
        return await _probe(api, item, itemId);
      } finally {
        _probing.remove(itemId);
        _onNarrated.remove(itemId);
        _seenNarrated.remove(itemId);
      }
    }();
    _probing[itemId] = look;
    return look;
  }

  final Map<String, Future<MediaOverlay?>> _probing = {};
  final Map<String, List<void Function(double? duration)>> _onNarrated = {};
  final Map<String, double?> _seenNarrated = {};

  Future<MediaOverlay?> _probe(ApiService api, Map<String, dynamic> item, String itemId) async {
    final ebookFile = resolveEbookFile(item);
    if (ebookFile == null || api.isBookOrbit) return null;
    if (ebookExtFromFile(ebookFile) != '.epub') return null;
    if (await knownNarrated(itemId) == false) return null;
    final local = await localOverlay(itemId);
    if (local != null) return local;
    final started = DateTime.now();
    try {
      final zip = await _remote(api, itemId, ebookFile);
      final o = await MediaOverlay.fromFiles((name) async {
        final e = zip.entry(name);
        return e == null ? null : utf8.decode(await zip.read(e), allowMalformed: true);
      }, onNarrated: (duration) {
        debugPrint('[Narration] $itemId: its package lists narration '
            '(${duration == null ? 'no length given' : '${duration.toStringAsFixed(0)}s'}) after '
            '${DateTime.now().difference(started).inMilliseconds}ms - reading the timings');
        _seenNarrated[itemId] = duration;
        for (final cb in _onNarrated.remove(itemId) ?? const <void Function(double?)>[]) {
          cb(duration);
        }
      });
      debugPrint('[Narration] looked into $itemId on the server in '
          '${DateTime.now().difference(started).inMilliseconds}ms: '
          '${o == null ? 'no narration' : '${o.clips.length} sentences, ${o.duration.toStringAsFixed(0)}s'} '
          '(${zip.length} bytes, ${zip.entries.length} files)');
      final found = o == null || o.isEmpty ? null : o;
      await _remember(itemId, found);
      return found == null ? null : _overlays[itemId];
    } catch (e) {
      debugPrint('[Narration] could not look into $itemId on the server: $e');
      return null;
    }
  }

  /// The EPUB the reader opens. A narrated book on Audiobookshelf gets a copy
  /// without its audio, pulled from the server a piece at a time, so a
  /// several hundred MB file opens in seconds. Anything else is the usual
  /// cached download.
  /// [wholeFallback] false keeps a copy without the audio from falling back
  /// to the whole file, for a download riding along with an audiobook.
  /// Two asking for the same book at once share one fetch, since both would
  /// write the same file.
  Future<File> readerFile(
    ApiService api,
    String itemId,
    Map<String, dynamic> ebookFile,
    String title, {
    bool wholeFallback = true,
  }) {
    final key = '$itemId/${ebookFile['ino']}';
    return _readerFiles[key] ??= _readerFile(api, itemId, ebookFile, title, wholeFallback: wholeFallback)
        .whenComplete(() {
      _readerFiles.remove(key);
    });
  }

  final Map<String, Future<File>> _readerFiles = {};

  Future<File> _readerFile(
    ApiService api,
    String itemId,
    Map<String, dynamic> ebookFile,
    String title, {
    bool wholeFallback = true,
  }) async {
    final cached = await ebookCacheFileFor(itemId, ebookFile);
    if (cached.existsSync() && cached.lengthSync() > 0 && !await cachedEbookIsCurrent(cached, ebookFile)) {
      // The server rewrote the book (BookOrbit writing metadata back, a file
      // replaced). Fetch the new one, keeping the old copy if that fails.
      final old = File('${cached.path}.old');
      debugPrint('[EbookCache] $itemId changed on the server - getting the new copy');
      await cached.rename(old.path);
      try {
        final fresh = await _freshReaderFile(api, itemId, ebookFile, title, cached, wholeFallback: wholeFallback);
        await rememberEbookVersion(fresh, ebookFile);
        await dropCachedLocations(fresh);
        if (old.existsSync()) await old.delete();
        return fresh;
      } catch (e) {
        debugPrint('[EbookCache] new copy of $itemId failed ($e) - keeping the old one');
        if (cached.existsSync()) await cached.delete();
        await old.rename(cached.path);
        return cached;
      }
    }
    if (cached.existsSync() && cached.lengthSync() > 0) {
      if (_slimFailed.contains(itemId) || !await _cachedWithAudio(api, itemId, ebookFile, cached)) {
        debugPrint('[EbookCache] cache hit item=$itemId bytes=${cached.lengthSync()}');
        return cached;
      }
      // An earlier copy kept the narration inside: hundreds of MB the reader
      // can't open. Swap in one without it, keeping the old one if that fails.
      final aside = File('${cached.path}.withaudio');
      debugPrint('[EbookCache] $itemId is cached with its narration audio '
          '(${cached.lengthSync()} bytes) - getting a copy without it');
      await cached.rename(aside.path);
      try {
        final slim = await _freshReaderFile(api, itemId, ebookFile, title, cached, wholeFallback: false);
        await rememberEbookVersion(slim, ebookFile);
        if (aside.existsSync()) await aside.delete();
        return slim;
      } catch (e) {
        debugPrint('[EbookCache] copy without audio failed for $itemId ($e) - keeping the full one');
        _slimFailed.add(itemId);
        if (cached.existsSync()) await cached.delete();
        await aside.rename(cached.path);
        return cached;
      }
    }
    final fresh = await _freshReaderFile(api, itemId, ebookFile, title, cached, wholeFallback: wholeFallback);
    await rememberEbookVersion(fresh, ebookFile);
    return fresh;
  }

  /// A cached EPUB that still holds the narration: big, the book reads
  /// itself aloud, and the copy is about the size of the server's file.
  Future<bool> _cachedWithAudio(
    ApiService api,
    String itemId,
    Map<String, dynamic> ebookFile,
    File cached,
  ) async {
    if (ebookExtFromFile(ebookFile) != '.epub') return false;
    final length = cached.lengthSync();
    if (length < 50 * 1024 * 1024) return false;
    final narrated =
        api.isBookOrbit ? _bookOrbitNarrated(api, itemId, ebookFile) : await knownNarrated(itemId) == true;
    if (!narrated) return false;
    final size = ((ebookFile['metadata'] as Map?)?['size'] as num?)?.toInt() ?? 0;
    return size <= 0 || length >= size * 0.9;
  }

  Future<File> _freshReaderFile(
    ApiService api,
    String itemId,
    Map<String, dynamic> ebookFile,
    String title,
    File cached, {
    bool wholeFallback = true,
  }) async {
    if (ebookExtFromFile(ebookFile) == '.epub') {
      final slim = api.isBookOrbit
          ? await _slimBookOrbit(api, itemId, ebookFile, cached)
          : await _slimAbs(api, itemId, ebookFile, cached);
      if (slim != null) return slim;
    }
    // BookOrbit's own download leaves the audio out, when it can build it.
    if (!wholeFallback && !api.isBookOrbit) throw StateError('no copy without the audio');
    return fetchEbookToCache(api, itemId, ebookFile, title);
  }

  final Set<String> _slimFailed = {};

  static const _audioExts = {'.mp3', '.m4a', '.m4b', '.mp4', '.aac', '.ogg', '.oga', '.opus', '.wav', '.flac'};

  bool _bookOrbitNarrated(ApiService api, String itemId, Map<String, dynamic> ebookFile) {
    final ino = ebookFile['ino'] as String?;
    return api.isBookOrbit && ino != null && api.buildReaderEbookUrl(itemId, ino) != api.buildEbookUrl(itemId, ino);
  }

  Future<File?> _slimAbs(ApiService api, String itemId, Map<String, dynamic> ebookFile, File cached) async {
    final o = await probe(api, {
      'id': itemId,
      'media': {'ebookFile': ebookFile},
    });
    if (o == null) return null;
    final started = DateTime.now();
    try {
      final zip = await _remote(api, itemId, ebookFile);
      final audio = o.tracks.map((t) => t.href).toSet();
      await zip.writeCopy(cached, (e) => !audio.contains(e.name));
      debugPrint('[EbookCache] narrated EPUB $itemId opened without its audio: '
          '${cached.lengthSync()} of ${zip.length} bytes in '
          '${DateTime.now().difference(started).inMilliseconds}ms');
      return cached;
    } catch (e) {
      debugPrint('[EbookCache] copy without audio failed for $itemId ($e) - downloading it whole');
      return null;
    }
  }

  /// BookOrbit builds a copy without the audio itself, but turns big books
  /// away, so the copy is made here from its file with ranges, as on
  /// Audiobookshelf.
  Future<File?> _slimBookOrbit(ApiService api, String itemId, Map<String, dynamic> ebookFile, File cached) async {
    if (!_bookOrbitNarrated(api, itemId, ebookFile)) return null;
    final started = DateTime.now();
    RemoteZip? zip;
    try {
      zip = await RemoteZip.open(Uri.parse(api.buildEbookUrl(itemId, ebookFile['ino'] as String)));
      await zip.writeCopy(cached, (e) => !_audioExts.contains(_ext(e.name)));
      debugPrint('[EbookCache] narrated EPUB $itemId opened without its audio: '
          '${cached.lengthSync()} of ${zip.length} bytes in '
          '${DateTime.now().difference(started).inMilliseconds}ms');
      return cached;
    } catch (e) {
      debugPrint('[EbookCache] copy without audio failed for $itemId ($e) - asking BookOrbit for one');
      return null;
    } finally {
      zip?.close();
    }
  }

  /// Whether [ebookFile] is an EPUB with narration built in, as far as this
  /// device knows.
  bool isNarratedEpub(ApiService api, String itemId, Map<String, dynamic> ebookFile) {
    if (ebookExtFromFile(ebookFile) != '.epub') return false;
    return api.isBookOrbit ? _bookOrbitNarrated(api, itemId, ebookFile) : NarratedBooks.contains(itemId);
  }

  /// Writes [ebookFile] to [out] as a plain EPUB with the narration taken
  /// out. Only the text, images and styles come down from the server.
  Future<void> writeTextOnlyCopy(ApiService api, String itemId, Map<String, dynamic> ebookFile, File out) async {
    final ino = ebookFile['ino'] as String?;
    if (ino == null) throw RemoteZipException('no ebook file');
    final zip = api.isBookOrbit
        ? await RemoteZip.open(Uri.parse(api.buildEbookUrl(itemId, ino)))
        : await RemoteZip.open(Uri.parse(api.buildFileUrl(itemId, ino)), headers: api.mediaHeaders);
    final raw = File('${out.path}.raw');
    try {
      await zip.writeCopy(raw, (e) => !isNarrationEntry(e.name));
    } finally {
      zip.close();
    }
    try {
      await out.writeAsBytes(stripNarrationFromEpub(await raw.readAsBytes()), flush: true);
    } finally {
      if (raw.existsSync()) await raw.delete();
    }
  }

  /// The same text-only copy held in memory, for a browser to save.
  Future<Uint8List> textOnlyCopyBytes(ApiService api, String itemId, Map<String, dynamic> ebookFile) async {
    final ino = ebookFile['ino'] as String?;
    if (ino == null) throw RemoteZipException('no ebook file');
    final zip = api.isBookOrbit
        ? await RemoteZip.open(Uri.parse(api.buildEbookUrl(itemId, ino)))
        : await RemoteZip.open(Uri.parse(api.buildFileUrl(itemId, ino)), headers: api.mediaHeaders);
    try {
      return stripNarrationFromEpub(await zip.copyBytes((e) => !isNarrationEntry(e.name)));
    } finally {
      zip.close();
    }
  }

  /// Narration already on the phone as the book's audio.
  bool hasLocalAudio(String itemId) =>
      (DownloadService().getLocalPaths(itemId)?.isNotEmpty ?? false);

  /// The narration when it is the book's audio: an Audiobookshelf EPUB with
  /// no audiobook of its own, or a book BookOrbit plays from its EPUB. Its
  /// timings say which sentence is being read at every moment, so nothing
  /// needs transcribing. Null for any other book, or when the timings aren't
  /// on this phone yet.
  Future<MediaOverlay?> audioNarration(ApiService? api, String itemId) async {
    if (api is BookOrbitApiService) return api.narrationFor(itemId);
    if (!NarratedBooks.contains(itemId)) return null;
    return localOverlay(itemId);
  }

  /// Timings that say which sentence the book's audio is on: its narration,
  /// or a read along EPUB laid on the audiobook beside it.
  Future<MediaOverlay?> sentenceTimings(ApiService? api, String itemId) async =>
      await audioNarration(api, itemId) ??
      (api is BookOrbitApiService ? await api.readAlongTimingsFor(itemId) : await readAlongBeside(itemId));

  /// [itemId]'s details when its words can come from a narrated EPUB: one
  /// that is its audio, or one beside its audiobook. Asks the server, since
  /// the books in lists don't say. Also for an Audiobookshelf book with an
  /// EPUB still to be looked into ([findReadAlong]). Null when there is none.
  Future<Map<String, dynamic>?> itemToFollow(ApiService? api, String itemId) async {
    await ReadAlongFiles.load();
    // Playing the book already brought its details. A browser waits behind
    // the audio it is fetching, so those answer at once when they say so.
    final known = api is BookOrbitApiService ? api.lastKnownItem(itemId) : null;
    if (known != null && ((known['media'] as Map?)?['narration'] != null || readAlongBesideAudio(known))) {
      return known;
    }
    Map<String, dynamic>? item;
    try {
      item = await api?.getLibraryItem(itemId).timeout(const Duration(seconds: 8));
    } catch (e) {
      debugPrint('[ReadAlong] $itemId: could not ask the server about its EPUBs: $e');
    }
    item ??= known;
    if (api != null && item != null) {
      if ((item['media'] as Map?)?['narration'] != null ||
          NarratedBooks.contains(itemId) ||
          readAlongBesideAudio(item) ||
          hasReadAlongToLookFor(api, item)) {
        return item;
      }
      debugPrint('[ReadAlong] $itemId: no narrated EPUB that follows its audio'
          '${hasReadAlongEbook(item) ? ' (it has one, but not for this recording or with its sync off)' : ''}');
      return null;
    }
    // Out of reach: what this phone kept says so.
    final kept = NarratedBooks.contains(itemId) ||
        ReadAlongFiles.audioFor(itemId) != null ||
        (api != null && api.isBookOrbit && await localOverlay(itemId) != null);
    return kept ? {'id': itemId} : null;
  }

  List<String> _trackNames(List<Map<String, dynamic>> tracks) => [
        for (final t in tracks)
          ((t['metadata'] as Map)['filename'] as String).replaceAll(RegExp(r'[\\/:*?"<>|]'), '_'),
      ];

  /// The narration laid on the audio files' real lengths, saved, and kept as
  /// the book's download.
  ///
  /// [measure] and [markNarrated] are for Audiobookshelf. BookOrbit's places
  /// go by its own timings, kept as they are, and it already knows which
  /// books are narrated; [savedChapters] keeps the chapters saved with it.
  Future<void> _keep(
    ApiService? api,
    Map<String, dynamic> item,
    String itemId,
    MediaOverlay o,
    String dir,
    List<String> paths, {
    String? localCoverPath,
    bool measure = true,
    bool markNarrated = true,
    bool savedChapters = false,
  }) async {
    var timed = o;
    if (measure) {
      final measured = <double?>[];
      for (final p in paths) {
        measured.add(await audioFileDuration(p));
      }
      timed = o.withTrackDurations(measured);
      debugPrint('[Narration] $itemId measured ${measured.where((m) => m != null).length} of '
          '${paths.length} files: ${o.duration.toStringAsFixed(0)}s from the timings, '
          '${timed.duration.toStringAsFixed(0)}s from the audio');
      if (measured.every((m) => m != null)) await ScopedPrefs.setBool(_timedKey(itemId), true);
    }
    if (measure) {
      await _remember(itemId, timed);
    } else {
      await keepTimings(itemId, timed);
    }
    if (markNarrated) await markAudiobook(itemId, timed);
    // Chapters saved with the book win over the narration's sections when
    // they fit, the same as when it streams.
    final saved = savedChapters
        ? [for (final c in (item['media'] as Map?)?['chapters'] as List? ?? const []) Map<String, dynamic>.from(c as Map)]
        : const <Map<String, dynamic>>[];
    final useSaved = saved.isNotEmpty && ((saved.last['start'] as num?) ?? 0) < timed.duration;
    await DownloadService().registerNarration(
      api: api,
      localCoverPath: localCoverPath,
      itemId: itemId,
      item: item,
      dirPath: dir,
      paths: paths,
      duration: timed.duration,
      chapters: useSaved ? saved : timed.chapters(),
      audioTracks: timed.audioTracks((t) => t.href),
    );
  }

  /// A narrated EPUB downloaded whole to [epubPath]: its audio files are taken
  /// out into [dir] and kept as the book's download, the reader gets a copy
  /// without the audio when it has none yet, and the EPUB is deleted. False
  /// when it holds no narration after all.
  Future<bool> keepFromEpub(
    Map<String, dynamic> item,
    String itemId,
    String epubPath,
    String dir, {
    String? localCoverPath,
    bool serverTimings = false,
  }) async {
    final started = DateTime.now();
    final parsed = await compute(_parseEpub, epubPath);
    if (parsed == null || parsed.isEmpty) {
      debugPrint('[Narration] the downloaded EPUB for $itemId holds no narration');
      if (!serverTimings) await _remember(itemId, null);
      return false;
    }
    // BookOrbit's timings, saved when the download started, are what its
    // streaming, read along and saved places go by; the file's own are the
    // fallback.
    final kept = serverTimings ? await localOverlay(itemId) : null;
    if (serverTimings && kept == null) {
      debugPrint('[Narration] BookOrbit timings for $itemId are gone - using the EPUB\'s own');
    }
    final o = kept ?? parsed;
    // Each track's file inside the zip, found by the path the EPUB gives it.
    final hrefs = [
      for (final t in o.tracks)
        parsed.tracks
            .firstWhere((p) => MediaOverlay.sameDoc(p.href, t.href), orElse: () => t)
            .href,
    ];
    final names = _trackNames(o.audioTracks((t) => t.href));
    final paths = await compute(_extract, (epub: epubPath, dir: dir, hrefs: hrefs, names: names));
    debugPrint('[Narration] took ${paths.length} audio files out of the downloaded EPUB for $itemId '
        'in ${DateTime.now().difference(started).inMilliseconds}ms');
    final ebookFile = resolveEbookFile(item);
    if (ebookFile != null) {
      try {
        final reader = await ebookCacheFileFor(itemId, ebookFile);
        if (reader.existsSync() && reader.lengthSync() > 0) {
          debugPrint('[EbookCache] $itemId already has a reader copy (${reader.lengthSync()} bytes)');
        } else {
          final at = DateTime.now();
          await compute(_copyWithout, (from: epubPath, to: reader.path, skip: hrefs));
          debugPrint('[EbookCache] narrated EPUB $itemId kept for the reader without its audio: '
              '${reader.lengthSync()} bytes in ${DateTime.now().difference(at).inMilliseconds}ms');
        }
      } catch (e) {
        debugPrint('[EbookCache] reader copy of $itemId not made from the download: $e');
      }
    }
    try {
      File(epubPath).deleteSync();
    } catch (e) {
      debugPrint('[Narration] the downloaded EPUB for $itemId was not deleted: $e');
    }
    await _keep(null, item, itemId, o, dir, paths,
        localCoverPath: localCoverPath,
        measure: kept == null,
        markNarrated: !serverTimings,
        savedChapters: serverTimings);
    return true;
  }

  /// The narration time of a reading spot [cfi] in a BookOrbit EPUB, found
  /// in the copy the reader keeps on this phone. Null when there is none.
  static Future<double?> readingSpotSeconds(String bookId, MediaOverlay overlay, String cfi) async {
    final file = await ebookCacheFileFor(bookId, const {'ebookFormat': 'epub'});
    if (!file.existsSync()) {
      debugPrint('[Narration] $bookId: no copy of the book here to place $cfi');
      return null;
    }
    final path = file.path;
    final placed = await Isolate.run(() {
      final book = EpubBookText.open(path);
      if (book == null) return (seconds: null, how: 'the copy here is not an EPUB it can read');
      try {
        return placeCfiOnNarration(overlay, book, cfi);
      } finally {
        book.close();
      }
    });
    debugPrint('[Narration] $bookId: $cfi ${placed.seconds == null ? 'not placed' : 'is ${placed.seconds!.toStringAsFixed(0)}s'}'
        ' - ${placed.how}');
    return placed.seconds;
  }

  /// [readingSpotSeconds] for several spots in one pass over the book.
  static Future<Map<String, double?>> readingSpotsSeconds(
      String bookId, MediaOverlay overlay, List<String> cfis) async {
    if (cfis.isEmpty) return const {};
    final file = await ebookCacheFileFor(bookId, const {'ebookFormat': 'epub'});
    if (!file.existsSync()) {
      debugPrint('[Narration] $bookId: no copy of the book here to place ${cfis.length} spots');
      return {for (final c in cfis) c: null};
    }
    final path = file.path;
    return Isolate.run(() {
      final book = EpubBookText.open(path);
      if (book == null) return {for (final c in cfis) c: null};
      try {
        return {for (final c in cfis) c: placeCfiOnNarration(overlay, book, c).seconds};
      } finally {
        book.close();
      }
    });
  }

  /// The reading spot of the narrated sentence playing at [seconds] of a
  /// BookOrbit EPUB, as a CFI the readers understand, from the copy kept on
  /// this phone. Null when there is no copy or the sentence is not in it.
  static Future<String?> readingSpotCfi(String bookId, MediaOverlay overlay, double seconds) async {
    final clip = overlay.clipAt(seconds);
    if (clip == null) return null;
    final file = await ebookCacheFileFor(bookId, const {'ebookFormat': 'epub'});
    if (!file.existsSync()) {
      debugPrint('[Narration] $bookId: no copy of the book here to place ${seconds.toStringAsFixed(0)}s');
      return null;
    }
    final path = file.path;
    final href = clip.textHref;
    final fragment = clip.fragment;
    final cfi = await Isolate.run(() {
      final book = EpubBookText.open(path);
      if (book == null) return null;
      try {
        final si = book.sectionOf(href);
        if (si < 0) return null;
        final offset = fragment == null ? 0 : book.elementOffsets(si)[fragment];
        return book.cfiAt(si, offset ?? 0);
      } finally {
        book.close();
      }
    });
    debugPrint('[Narration] $bookId: ${seconds.toStringAsFixed(0)}s is ${cfi ?? 'not placed'}'
        ' (${clip.textSrc})');
    return cfi;
  }

  static final Map<String, double?> _pagesPlaced = {};

  /// How far past the words heard a page has to be to move the audio: a page
  /// with them on it is no reason to jump.
  static const _pageAheadOfAudio = 30.0;

  /// The server stamps a save a moment after this phone stamps its own, so a
  /// record only this much newer is still this phone's.
  static const _ownSaveStamp = Duration(minutes: 1);

  /// The narration time of the page [itemId] was read to on another device
  /// (the Audiobookshelf web reader, another app), found in the copy the
  /// reader keeps here. Audiobookshelf stamps the page and the audio with one
  /// time, so the page counts only when the record was saved after this phone
  /// last saved its own place, and only ahead of the audio. A page this phone
  /// saved, or one behind the words heard, never moves it.
  static Future<double?> pageReadElsewhere(String itemId, Map<String, dynamic> progress) async {
    final cfi = progress['ebookLocation'];
    if (progress['isFinished'] == true || cfi is! String || !cfi.startsWith('epubcfi(')) return null;
    final sync = ProgressSyncService();
    final saved = (progress['lastUpdate'] as num?)?.toInt() ?? 0;
    final mine = await sync.getSavedTimestamp(itemId);
    if (mine > 0 && saved <= mine + _ownSaveStamp.inMilliseconds) return null;
    // A page read here that hasn't reached the server yet is newer than the
    // one it holds.
    if ((await sync.getPendingEbookProgress()).containsKey(itemId)) return null;
    final heard = (progress['currentTime'] as num?)?.toDouble() ?? 0;
    final key = '$itemId|$cfi';
    final double? at;
    if (_pagesPlaced.containsKey(key)) {
      at = _pagesPlaced[key];
    } else {
      final overlay = await instance.localOverlay(itemId);
      if (overlay == null) return null;
      at = _pagesPlaced[key] = await readingSpotSeconds(itemId, overlay, cfi);
    }
    if (at == null || at < heard + _pageAheadOfAudio) return null;
    debugPrint('[Narration] $itemId: read to a page ${at.toStringAsFixed(0)}s in on another device, '
        'past the ${heard.toStringAsFixed(0)}s heard - listening picks up there');
    return at;
  }

  @visibleForTesting
  static void debugPlacePage(String itemId, String cfi, double? at) => _pagesPlaced['$itemId|$cfi'] = at;

  /// [o] laid on its audio files' real lengths, read over the network once
  /// per book through [measure] (null for a file it can't read that way), so
  /// a streamed book keeps the same timeline as a downloaded one. Kept, and
  /// the book's length brought up to date.
  Future<MediaOverlay> timedForStream(
    String itemId,
    MediaOverlay o,
    Future<double?> Function(int track) measure,
  ) async {
    if (await ScopedPrefs.getBool(_timedKey(itemId)) == true) return o;
    final started = DateTime.now();
    final measured = List<double?>.filled(o.tracks.length, null);
    for (var i = 0; i < o.tracks.length; i += 8) {
      await Future.wait([
        for (var j = i; j < min(i + 8, o.tracks.length); j++)
          measure(j).then((d) => measured[j] = d).catchError((Object e) {
            debugPrint('[Narration] $itemId file $j not measured: $e');
            return null;
          }),
      ]);
    }
    final timed = o.withTrackDurations(measured);
    debugPrint('[Narration] $itemId measured ${measured.where((m) => m != null).length} of '
        '${measured.length} files over the network in ${DateTime.now().difference(started).inMilliseconds}ms: '
        '${o.duration.toStringAsFixed(0)}s from the timings, ${timed.duration.toStringAsFixed(0)}s from the audio');
    await keepTimings(itemId, timed);
    if (measured.every((m) => m != null)) await ScopedPrefs.setBool(_timedKey(itemId), true);
    if (NarratedBooks.contains(itemId)) await markAudiobook(itemId, timed);
    return timed;
  }

  /// Keeps [o] as [itemId]'s narration on this phone (memory and disk).
  Future<void> keepTimings(String itemId, MediaOverlay o) async {
    _overlays[itemId] = o;
    await _save(itemId, o);
  }

  /// Plays the narration, from the sentence [from] when given (read along
  /// starting at the page in view, "play from here"). An Audiobookshelf book
  /// that isn't downloaded streams it out of the EPUB on the server.
  Future<bool> play(
    ApiService api,
    Map<String, dynamic> item, {
    OverlayClip? from,
    String? coverUrl,
  }) async {
    final itemId = item['id'] as String?;
    if (itemId == null) return false;
    final o = await localOverlay(itemId);
    double? startTime;
    if (from != null && o != null) {
      final c = o.sameClip(from);
      if (c != null) startTime = o.startOf(c);
    }
    final shaped = o == null || api.isBookOrbit ? item : withNarration(item, o);
    final media = shaped['media'] as Map<String, dynamic>? ?? const {};
    final metadata = media['metadata'] as Map<String, dynamic>? ?? const {};
    final error = await AudioPlayerService().playItem(
      api: api,
      itemId: itemId,
      title: metadata['title'] as String? ?? '',
      author: metadata['authorName'] as String? ?? '',
      coverUrl: coverUrl ?? api.getCoverUrl(itemId),
      totalDuration: (media['duration'] as num?)?.toDouble() ?? 0,
      chapters: media['chapters'] as List<dynamic>? ?? const [],
      startTime: startTime ?? 0,
      forceStartTime: startTime != null,
      libraryId: item['libraryId'] as String?,
      fromUi: true,
    );
    if (error != null) debugPrint('[Narration] play $itemId failed: $error');
    return error == null;
  }
}

/// The book's own words narrated between [from] and [to] seconds: each
/// sentence read in that stretch, in order, from the EPUB at [epubPath].
/// Runs through [compute], so the EPUB is read off the main isolate.
String narratedTextIn(({String epubPath, MediaOverlay overlay, double from, double to}) a) {
  final book = EpubBookText.open(a.epubPath);
  if (book == null) return '';
  try {
    final out = <String>[];
    final seen = <String>{};
    for (final c in a.overlay.clips) {
      final id = c.fragment;
      if (id == null) continue;
      final start = a.overlay.startOf(c);
      final end = start + (c.end - c.begin);
      if (end <= a.from || start >= a.to) continue;
      if (!seen.add('${c.textHref}#$id')) continue;
      final si = book.sectionOf(c.textHref);
      if (si < 0) continue;
      final text = book.elementText(si, id);
      if (text != null && text.isNotEmpty) out.add(text);
    }
    return out.join(' ');
  } finally {
    book.close();
  }
}
