import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../utils/memory_files.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// One file of a font family a server hands out to its readers.
class ReaderFontFile {
  final int id;
  /// 'server' for a font shared with everyone, 'user' for the account's own.
  final String scope;
  final String family;
  /// ttf, otf, woff or woff2.
  final String format;
  final int weight;
  final bool italic;
  /// The ends of a variable font's weight axis, null for a fixed weight.
  final int? weightMin;
  final int? weightMax;
  final int fileSize;

  const ReaderFontFile({
    required this.id,
    required this.scope,
    required this.family,
    required this.format,
    required this.weight,
    required this.italic,
    this.weightMin,
    this.weightMax,
    required this.fileSize,
  });

  static const _formats = {'ttf', 'otf', 'woff', 'woff2'};

  /// From a font as the server lists it, or as [toJson] saved it. Null when
  /// it is missing what a font file can't be used without.
  static ReaderFontFile? fromJson(Object? raw, {String? scope}) {
    if (raw is! Map) return null;
    final id = raw['id'];
    final family = raw['familyName'];
    final format = raw['format'];
    final from = scope ?? raw['scope'];
    if (id is! int || family is! String || family.trim().isEmpty) return null;
    if (format is! String || !_formats.contains(format)) return null;
    if (from != 'server' && from != 'user') return null;
    final weight = raw['weight'];
    final min = raw['weightMin'];
    final max = raw['weightMax'];
    final size = raw['fileSize'];
    return ReaderFontFile(
      id: id,
      scope: from as String,
      family: family.trim(),
      format: format,
      weight: weight is int && weight >= 1 && weight <= 1000 ? weight : 400,
      italic: raw['style'] == 'italic',
      weightMin: min is int && max is int && min >= 1 && max <= 1000 && min < max ? min : null,
      weightMax: min is int && max is int && min >= 1 && max <= 1000 && min < max ? max : null,
      fileSize: size is int && size > 0 ? size : 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'scope': scope,
        'familyName': family,
        'format': format,
        'weight': weight,
        'style': italic ? 'italic' : 'normal',
        'weightMin': weightMin,
        'weightMax': weightMax,
        'fileSize': fileSize,
      };
}

/// A reader font. Built-ins ([url] empty) use device fonts via a CSS family
/// stack; downloadable ones pull a woff2 once and render via an injected
/// @font-face, so the same font works on iOS and Android inside the WebView.
/// A family from the server ([files]) is downloaded file by file the same way.
class ReaderFont {
  final String id;
  final String label;
  /// CSS font-family value. For built-ins this is a generic stack; for
  /// downloadables it's the family name the injected @font-face declares.
  final String family;
  /// woff2 download URL (empty = built-in, nothing to download).
  final String url;
  /// The files of a family the server hands out, empty for every other font.
  final List<ReaderFontFile> files;
  /// The id of the font that took this one's place, for one no longer offered.
  final String? replacedBy;
  const ReaderFont({
    required this.id,
    required this.label,
    required this.family,
    this.url = '',
    this.files = const [],
    this.replacedBy,
  });
  bool get fromServer => files.isNotEmpty;
  bool get downloadable => url.isNotEmpty || fromServer;
  int get totalBytes => files.fold(0, (n, f) => n + f.fileSize);
}

const kBuiltinReaderFonts = [
  ReaderFont(id: 'original', label: 'Original', family: ''),
  ReaderFont(id: 'serif', label: 'Serif', family: 'Georgia, "Times New Roman", serif'),
  ReaderFont(id: 'sans', label: 'Sans', family: 'system-ui, Roboto, "Helvetica Neue", Arial, sans-serif'),
];

// Fontsource on jsDelivr: stable URLs, no API key, all OFL/Apache licensed.
const _fs = 'https://cdn.jsdelivr.net/fontsource/fonts';

const kDownloadableReaderFonts = [
  ReaderFont(id: 'literata', label: 'Literata', family: 'Literata', url: '$_fs/literata@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'charis-sil', label: 'Charis SIL', family: 'Charis SIL', url: '$_fs/charis-sil@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'lora', label: 'Lora', family: 'Lora', url: '$_fs/lora@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'merriweather', label: 'Merriweather', family: 'Merriweather', url: '$_fs/merriweather@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'source-serif-4', label: 'Source Serif', family: 'Source Serif 4', url: '$_fs/source-serif-4@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'crimson-pro', label: 'Crimson Pro', family: 'Crimson Pro', url: '$_fs/crimson-pro@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'eb-garamond', label: 'EB Garamond', family: 'EB Garamond', url: '$_fs/eb-garamond@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'newsreader', label: 'Newsreader', family: 'Newsreader', url: '$_fs/newsreader@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'alegreya', label: 'Alegreya', family: 'Alegreya', url: '$_fs/alegreya@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'vollkorn', label: 'Vollkorn', family: 'Vollkorn', url: '$_fs/vollkorn@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'gentium-book-plus', label: 'Gentium Book Plus', family: 'Gentium Book Plus', url: '$_fs/gentium-book-plus@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'bitter', label: 'Bitter', family: 'Bitter', url: '$_fs/bitter@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'pt-serif', label: 'PT Serif', family: 'PT Serif', url: '$_fs/pt-serif@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'source-sans-3', label: 'Source Sans', family: 'Source Sans 3', url: '$_fs/source-sans-3@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'inter', label: 'Inter', family: 'Inter', url: '$_fs/inter@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'atkinson-hyperlegible-next', label: 'Atkinson Hyperlegible Next', family: 'Atkinson Hyperlegible Next', url: '$_fs/atkinson-hyperlegible-next@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'lexend', label: 'Lexend', family: 'Lexend', url: '$_fs/lexend@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'andika', label: 'Andika', family: 'Andika', url: '$_fs/andika@latest/latin-400-normal.woff2'),
  ReaderFont(id: 'opendyslexic', label: 'OpenDyslexic', family: 'OpenDyslexic', url: '$_fs/opendyslexic@latest/latin-400-normal.woff2'),
];

/// Fonts no longer offered for download. One already downloaded keeps
/// working, and the picker points to the font that replaced it.
const kRetiredReaderFonts = [
  ReaderFont(
      id: 'atkinson-hyperlegible',
      label: 'Atkinson Hyperlegible',
      family: 'Atkinson Hyperlegible',
      url: '$_fs/atkinson-hyperlegible@latest/latin-400-normal.woff2',
      replacedBy: 'atkinson-hyperlegible-next'),
];

ReaderFont? readerFontById(String id) {
  for (final f in kBuiltinReaderFonts) {
    if (f.id == id) return f;
  }
  for (final f in kDownloadableReaderFonts) {
    if (f.id == id) return f;
  }
  for (final f in kRetiredReaderFonts) {
    if (f.id == id) return f;
  }
  for (final f in ReaderFontService().serverFonts) {
    if (f.id == id) return f;
  }
  return null;
}

// Stable across runs, which String.hashCode is not.
String _fnv(String text) {
  var hash = 0x811c9dc5;
  for (final unit in text.codeUnits) {
    hash = ((hash ^ unit) * 0x01000193) & 0xFFFFFFFF;
  }
  return hash.toRadixString(16).padLeft(8, '0');
}

/// Downloads and caches reader fonts. Singleton + ChangeNotifier so the picker
/// reflects download/installed state live. Install state is stored globally
/// (raw prefs, not per-account) since fonts are shared across profiles.
class ReaderFontService extends ChangeNotifier {
  static final ReaderFontService _instance = ReaderFontService._();
  factory ReaderFontService() => _instance;
  ReaderFontService._();

  static const _kInstalled = 'reader_fonts_installed';
  static const _kServerFonts = 'reader_fonts_server';

  /// A family bigger than this is listed but can't be used: a font reaches
  /// the page as text inside a script, and a face of tens of megabytes (the
  /// CJK ones run that large) stalls the reader.
  static const maxFamilyBytes = 12 * 1024 * 1024;

  final Set<String> _installed = {};
  final Set<String> _downloading = {};
  bool _loaded = false;

  // The families the signed-in server hands out, as last listed, and which
  // server that was. Kept across runs so a chosen one still renders offline.
  String _serverKey = '';
  List<ReaderFont> _serverFonts = const [];
  final Set<String> _serverInstalled = {};

  List<ReaderFont> get serverFonts => _serverFonts;
  String get serverKey => _serverKey;

  bool tooLarge(ReaderFont font) => font.totalBytes > maxFamilyBytes;

  String _serverFileName(ReaderFontFile f) =>
      'srv_${_fnv(_serverKey)}_${f.scope}_${f.id}.${f.format}';

  /// Lists [files] as families, the server's own before the account's.
  /// [serverKey] tells one server's files from another's on disk.
  Future<void> setServerFonts(String serverKey, List<ReaderFontFile> files) async {
    await load();
    await _adoptServerFonts(serverKey, files);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _kServerFonts,
      jsonEncode({'server': serverKey, 'files': [for (final f in files) f.toJson()]}),
    );
    notifyListeners();
  }

  Future<void> _adoptServerFonts(String serverKey, List<ReaderFontFile> files) async {
    _serverKey = serverKey;
    final families = <String, List<ReaderFontFile>>{};
    for (final f in files) {
      (families['${f.scope}:${f.family}'] ??= []).add(f);
    }
    final keys = families.keys.toList()
      ..sort((a, b) {
        final byScope = a.startsWith('server:') == b.startsWith('server:')
            ? 0
            : (a.startsWith('server:') ? -1 : 1);
        return byScope != 0 ? byScope : a.toLowerCase().compareTo(b.toLowerCase());
      });
    _serverFonts = [
      for (final key in keys)
        ReaderFont(
          id: 'srv:$key',
          label: families[key]!.first.family,
          // A name made here and not the family's own: it goes into CSS and
          // script as it is, and can't clash with a font inside the book.
          family: 'absorb-font-${_fnv('$serverKey\n$key')}',
          files: families[key]!,
        ),
    ];
    final d = await _dir();
    _serverInstalled
      ..clear()
      ..addAll([
        for (final font in _serverFonts)
          if (font.files.every((f) => File('${d.path}/${_serverFileName(f)}').existsSync()))
            font.id,
      ]);
  }

  Future<Directory> _dir() async {
    final base = await appSupportFolder();
    final d = Directory('${base.path}/reader_fonts');
    if (!await d.exists()) await d.create(recursive: true);
    return d;
  }

  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    _installed.addAll(prefs.getStringList(_kInstalled) ?? const []);
    final d = await _dir();
    // Drop entries whose file went missing (e.g. cache cleared).
    _installed.removeWhere((id) => !File('${d.path}/$id.woff2').existsSync());
    final saved = prefs.getString(_kServerFonts);
    if (saved != null) {
      try {
        final raw = jsonDecode(saved) as Map<String, dynamic>;
        await _adoptServerFonts(
          raw['server'] as String,
          [
            for (final f in raw['files'] as List)
              if (ReaderFontFile.fromJson(f) case final file?) file,
          ],
        );
      } catch (e) {
        debugPrint('[ReaderFont] saved server font list unreadable, dropping it: $e');
        await prefs.remove(_kServerFonts);
      }
    }
    _loaded = true;
    notifyListeners();
  }

  bool isInstalled(String id) => _installed.contains(id) || _serverInstalled.contains(id);
  bool isDownloading(String id) => _downloading.contains(id);

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kInstalled, _installed.toList());
  }

  /// Fetches every file of a server family through [fetch], which answers
  /// null for a file it could not get. Files already on disk are kept, so a
  /// family that failed partway picks up where it stopped.
  Future<bool> _downloadServerFamily(
    ReaderFont font,
    Future<Uint8List?> Function(ReaderFontFile file)? fetch,
  ) async {
    if (isInstalled(font.id) || _downloading.contains(font.id)) return true;
    if (fetch == null) {
      debugPrint('[ReaderFont] ${font.label} is a server font and needs the server to download');
      return false;
    }
    if (tooLarge(font)) {
      debugPrint('[ReaderFont] ${font.label} is ${font.totalBytes} bytes, over the reader limit');
      return false;
    }
    _downloading.add(font.id);
    notifyListeners();
    try {
      final d = await _dir();
      for (final f in font.files) {
        final file = File('${d.path}/${_serverFileName(f)}');
        if (await file.exists()) continue;
        final bytes = await fetch(f);
        if (bytes == null || bytes.isEmpty) {
          debugPrint('[ReaderFont] ${font.label}: file ${f.id} did not download');
          return false;
        }
        await file.writeAsBytes(bytes);
      }
      _serverInstalled.add(font.id);
      return true;
    } catch (e) {
      debugPrint('[ReaderFont] download failed ${font.id}: $e');
      return false;
    } finally {
      _downloading.remove(font.id);
      notifyListeners();
    }
  }

  Future<bool> download(
    ReaderFont font, {
    Future<Uint8List?> Function(ReaderFontFile file)? fetch,
  }) async {
    if (!font.downloadable) return true;
    await load();
    if (font.fromServer) return _downloadServerFamily(font, fetch);
    if (_installed.contains(font.id) || _downloading.contains(font.id)) return true;
    _downloading.add(font.id);
    notifyListeners();
    try {
      final resp = await http
          .get(Uri.parse(font.url))
          .timeout(const Duration(seconds: 30));
      if (resp.statusCode != 200 || resp.bodyBytes.isEmpty) {
        throw Exception('HTTP ${resp.statusCode}');
      }
      final d = await _dir();
      await File('${d.path}/${font.id}.woff2').writeAsBytes(resp.bodyBytes);
      _installed.add(font.id);
      await _persist();
      return true;
    } catch (e) {
      debugPrint('[ReaderFont] download failed ${font.id}: $e');
      return false;
    } finally {
      _downloading.remove(font.id);
      notifyListeners();
    }
  }

  Future<void> remove(String id) async {
    await load();
    final d = await _dir();
    final server = _serverFonts.where((f) => f.id == id).firstOrNull;
    if (server != null) {
      for (final f in server.files) {
        final file = File('${d.path}/${_serverFileName(f)}');
        if (await file.exists()) await file.delete();
      }
      _serverInstalled.remove(id);
      notifyListeners();
      return;
    }
    final f = File('${d.path}/$id.woff2');
    if (await f.exists()) await f.delete();
    _installed.remove(id);
    await _persist();
    notifyListeners();
  }

  // Flutter can't draw woff2, so the picker shows each font from a small
  // TrueType copy of it, fetched once and kept.
  final Map<String, String> _previewFamilies = {};
  final Set<String> _previewLoading = {};

  /// The family that draws [font]'s name in its own face in the picker,
  /// null until its copy is loaded.
  String? previewFamily(ReaderFont font) => _previewFamilies[font.id];

  /// Loads the face of each of [fonts] that can be shown: every catalog font,
  /// and a server font once it is downloaded with a TrueType or OpenType file.
  Future<void> loadPreviews(Iterable<ReaderFont> fonts) async {
    final todo = [
      for (final f in fonts)
        if (f.downloadable &&
            !_previewFamilies.containsKey(f.id) &&
            !_previewLoading.contains(f.id) &&
            (!f.fromServer || _serverInstalled.contains(f.id)))
          f,
    ];
    if (todo.isEmpty) return;
    _previewLoading.addAll(todo.map((f) => f.id));
    var next = 0;
    Future<void> worker() async {
      while (next < todo.length) {
        final f = todo[next++];
        try {
          final bytes = await _previewBytes(f);
          if (bytes == null) continue;
          final name = 'absorb-preview-${f.id}';
          await (FontLoader(name)..addFont(Future.value(ByteData.sublistView(bytes)))).load();
          _previewFamilies[f.id] = name;
          notifyListeners();
        } catch (e) {
          debugPrint('[ReaderFont] no preview for ${f.id}: $e');
        } finally {
          _previewLoading.remove(f.id);
        }
      }
    }

    await Future.wait([for (var i = 0; i < 4; i++) worker()]);
  }

  static bool _isTrueTypeOrOpenType(Uint8List b) =>
      b.length > 4 &&
      ((b[0] == 0 && b[1] == 1 && b[2] == 0 && b[3] == 0) ||
          String.fromCharCodes(b.sublist(0, 4)) == 'OTTO' ||
          String.fromCharCodes(b.sublist(0, 4)) == 'true');

  Future<Uint8List?> _previewBytes(ReaderFont font) async {
    final d = await _dir();
    if (font.fromServer) {
      final usable = font.files.where((f) => (f.format == 'ttf' || f.format == 'otf') && !f.italic).toList()
        ..sort((a, b) => (a.weight - 400).abs().compareTo((b.weight - 400).abs()));
      if (usable.isEmpty) return null;
      final file = File('${d.path}/${_serverFileName(usable.first)}');
      return await file.exists() ? await file.readAsBytes() : null;
    }
    final folder = Directory('${d.path}/previews');
    if (!await folder.exists()) await folder.create(recursive: true);
    final file = File('${folder.path}/${font.id}.ttf');
    if (await file.exists()) return await file.readAsBytes();
    if (!font.url.endsWith('.woff2')) return null;
    final resp = await http
        .get(Uri.parse('${font.url.substring(0, font.url.length - 6)}.ttf'))
        .timeout(const Duration(seconds: 20));
    if (resp.statusCode != 200 || !_isTrueTypeOrOpenType(resp.bodyBytes)) return null;
    await file.writeAsBytes(resp.bodyBytes);
    return resp.bodyBytes;
  }

  /// base64 of the cached woff2 for @font-face data-URI injection, or null.
  Future<String?> base64Woff2(String id) async {
    await load();
    if (!_installed.contains(id)) return null;
    final d = await _dir();
    final f = File('${d.path}/$id.woff2');
    if (!await f.exists()) return null;
    return base64Encode(await f.readAsBytes());
  }

  static const _cssFormats = {
    'ttf': 'truetype',
    'otf': 'opentype',
    'woff': 'woff',
    'woff2': 'woff2',
  };

  /// The @font-face rules for [font] with its files inline, or '' when it
  /// has nothing downloaded to show.
  Future<String> fontFaceCss(ReaderFont font) async {
    if (!font.downloadable) return '';
    await load();
    if (!font.fromServer) {
      final b64 = await base64Woff2(font.id);
      if (b64 == null) return '';
      return '@font-face{font-family:"${font.family}";'
          'src:url(data:font/woff2;base64,$b64) format("woff2");font-display:swap;}';
    }
    if (!_serverInstalled.contains(font.id)) return '';
    final d = await _dir();
    final css = StringBuffer();
    for (final f in font.files) {
      final file = File('${d.path}/${_serverFileName(f)}');
      if (!await file.exists()) {
        debugPrint('[ReaderFont] ${font.label}: file ${f.id} is gone from disk');
        _serverInstalled.remove(font.id);
        notifyListeners();
        return '';
      }
      final weight = f.weightMin != null && f.weightMax != null
          ? '${f.weightMin} ${f.weightMax}'
          : '${f.weight}';
      css.write('@font-face{font-family:"${font.family}";'
          'font-weight:$weight;font-style:${f.italic ? 'italic' : 'normal'};'
          'src:url(data:font/${f.format};base64,${base64Encode(await file.readAsBytes())}) '
          'format("${_cssFormats[f.format]}");font-display:swap;}');
    }
    return css.toString();
  }
}
