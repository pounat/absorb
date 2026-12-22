import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Audiobookshelf books whose read along EPUB this phone found among their
/// files, whichever one the server calls primary. The server's primary stays
/// what other apps, OPDS and Send to e-reader get; Absorb reads the read
/// along copy instead.
///
/// A book with its own audiobook only counts when the read along is the same
/// recording (about the same length), so its timings can be laid on the
/// audiobook. The audiobook stays what plays, so the server sees an ordinary
/// audiobook with its own length in its sessions.
class ReadAlongFiles {
  ReadAlongFiles._();

  static const _key = 'read_along_files';

  /// Item id to what was found: the EPUB's file entry and narration length,
  /// the audiobook length it was compared with, and every EPUB looked into
  /// (so a file added later gets its own look).
  static final Map<String, Map<String, dynamic>> _found = {};
  static Future<void>? _loading;

  static Future<void> load() => _loading ??= _load();

  static Future<void> _load() async {
    try {
      final raw = (await SharedPreferences.getInstance()).getString(_key);
      if (raw == null) return;
      (jsonDecode(raw) as Map<String, dynamic>).forEach((id, v) {
        if (v is Map<String, dynamic>) _found[id] = v;
      });
    } catch (e) {
      debugPrint('[ReadAlong] reading the found read along files failed: $e');
    }
  }

  static Future<void> _save() async {
    try {
      await (await SharedPreferences.getInstance()).setString(_key, jsonEncode(_found));
    } catch (e) {
      debugPrint('[ReadAlong] saving the found read along files failed: $e');
    }
  }

  /// The longest a read along may be off from the audiobook beside it and
  /// still be the same recording: 5 minutes, or 5% of a short book. The
  /// same rule BookOrbit uses for its own read along sync.
  static bool sameRecording(double narration, double audio) {
    if (narration <= 0 || audio <= 0) return false;
    final allowed = audio * 0.05 < 300 ? audio * 0.05 : 300.0;
    return (narration - audio).abs() <= allowed;
  }

  /// Whether this phone has looked through [itemId]'s EPUBs before.
  static bool looked(Object? itemId) => itemId is String && _found.containsKey(itemId);

  /// The read along EPUB to open for [itemId], or null to keep the server's
  /// primary.
  static Map<String, dynamic>? fileFor(Object? itemId) {
    if (itemId is! String) return null;
    final f = _found[itemId]?['file'];
    return f is Map<String, dynamic> ? f : null;
  }

  /// The audiobook length a read along beside it is laid on, or null when
  /// the book has no audiobook (its read along is the audio) or none was
  /// found.
  static double? audioFor(Object? itemId) {
    if (itemId is! String || fileFor(itemId) == null) return null;
    final a = (_found[itemId]?['audio'] as num?)?.toDouble() ?? 0;
    return a > 0 ? a : null;
  }

  /// [itemId]'s read along file, when its library files still list it. A
  /// short item without its files is taken at its word.
  static Map<String, dynamic>? fileIn(Map<String, dynamic> item) {
    final found = fileFor(item['id']);
    if (found == null) return null;
    final files = item['libraryFiles'];
    if (files is! List) return found;
    for (final f in files) {
      if (f is Map<String, dynamic> && f['ino'] == found['ino']) return f;
    }
    return null;
  }

  /// The EPUBs of [item] not looked into yet.
  static List<Map<String, dynamic>> unchecked(Map<String, dynamic> item, List<Map<String, dynamic>> epubs) {
    final id = item['id'];
    final seen = id is String ? ((_found[id]?['checked'] as List?) ?? const []) : const [];
    return [for (final f in epubs) if (!seen.contains(f['ino'])) f];
  }

  /// Notes what a look at [item]'s [checked] EPUBs found: [file] with
  /// [narration] seconds beside an audiobook of [audio] seconds (0 for none),
  /// or no read along to use.
  static Future<void> remember(
    String itemId, {
    required List<String> checked,
    Map<String, dynamic>? file,
    double narration = 0,
    double audio = 0,
  }) async {
    await load();
    final before = (_found[itemId]?['checked'] as List?)?.whereType<String>() ?? const <String>[];
    final keep = file ?? fileFor(itemId);
    _found[itemId] = {
      'checked': {...before, ...checked}.toList(),
      if (keep != null) 'file': keep,
      if (keep != null) 'narration': file != null ? narration : _found[itemId]?['narration'],
      if (keep != null) 'audio': file != null ? audio : _found[itemId]?['audio'],
    };
    await _save();
  }

  /// Forgets [itemId]'s read along, for a file the server no longer has.
  static Future<void> forget(String itemId) async {
    await load();
    if (_found.remove(itemId) == null) return;
    await _save();
  }

  @visibleForTesting
  static void debugSet(Map<String, Map<String, dynamic>> found) {
    _loading = Future.value();
    _found
      ..clear()
      ..addAll(found);
  }
}
