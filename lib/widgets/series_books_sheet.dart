import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' show lerpDouble;
import 'expressive.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import '../utils/cover_accent.dart';
import 'overlay_toast.dart';
import 'absorb_placement.dart';
import 'absorbing_shared.dart' show AbsorbingWave;
import 'flip_to_player.dart';
import 'swipe_action.dart';
import 'card_buttons.dart' show showErrorToast;
import '../main.dart' show rootNavigatorKey;
import '../screens/app_shell.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import 'cover_badges.dart';
import '../services/wording.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/audio_player_service.dart';
import '../services/download_service.dart';
import '../services/narrated_books.dart';
import 'book_detail_sheet.dart';
import 'library_grid_tiles.dart';
import 'episode_list_sheet.dart';
import 'stackable_sheet.dart';
import 'book_details_card.dart';
import 'tonal_book_theme.dart';
import '../services/companion_series.dart';
import '../services/companion_service.dart';
import '../services/upcoming_releases_service.dart';
import 'audible_series_sheet.dart';
import 'action_pill.dart';
import 'main_action_button.dart';
import '../utils/phone_sideways.dart';
import 'adaptive_modal.dart';
import 'books_sheet_shared.dart';
import '../services/api_service.dart';
import '../utils/duration_format.dart';
import '../utils/app_platform.dart';
import '../utils/series_number_match.dart';
import '../utils/local_path.dart';
import '../utils/haptics.dart';
import 'reduce_motion.dart';

/// Show a bottom sheet with all books in a series, sorted by sequence.
/// Can be called from any screen.
/// A series pile's books, front first: the one to carry on with, then the
/// ones after it, then the ones before. The series card's covers fan out from
/// that same book, so they settle back into the pile where they started.
List<String> seriesPileOrder(LibraryProvider lib, List<String> ids, {int count = 4}) {
  final next = ids.indexWhere(
      (id) => id.isNotEmpty && lib.getProgressData(id)?['isFinished'] != true && lib.getProgress(id) < 1.0);
  if (next <= 0) return ids.take(count).toList();
  return [...ids.sublist(next), ...ids.sublist(0, next).reversed].take(count).toList();
}

void showSeriesBooksSheet(BuildContext context, {
  required String seriesName,
  String? seriesId,
  List<dynamic> books = const [],
  List<String> itemIds = const [],
  List<String>? coverIds,
  String? serverUrl,
  String? token,
  String? libraryId,
  String? parentSeriesId,
}) {
  showStackableSheet(
    context: context,
    card: true,
    // The sheet draws its own handle inside the cover-tinted header.
    showHandle: false,
    builder: (ctx, scrollController) => TonalBookTheme(
      child: SeriesBooksSheet(
        seriesName: seriesName,
        seriesId: seriesId,
        books: books,
        itemIds: itemIds,
        coverIds: coverIds ?? itemIds,
        serverUrl: serverUrl,
        token: token,
        libraryId: libraryId,
        scrollController: scrollController,
        parentSeriesId: parentSeriesId,
      ),
    ),
  );
}

class SeriesBooksSheet extends StatefulWidget {
  final String seriesName;
  final String? seriesId;

  /// Ids of the books in the series when the caller already has them (series
  /// lists that carry libraryItemIds). Lets the sheet fetch them in one batch
  /// instead of the filtered items query.
  final List<String> itemIds;
  final List<dynamic> books;

  /// The books whose covers can be shown before the books have loaded.
  final List<String> coverIds;
  final String? serverUrl;
  final String? token;
  final String? libraryId;
  final ScrollController scrollController;
  final String? parentSeriesId;

  const SeriesBooksSheet({
    super.key,
    required this.seriesName,
    this.seriesId,
    required this.books,
    this.itemIds = const [],
    this.coverIds = const [],
    required this.serverUrl,
    required this.token,
    this.libraryId,
    required this.scrollController,
    this.parentSeriesId,
  });

  @override
  State<SeriesBooksSheet> createState() => _SeriesBooksSheetState();
}

class _SeriesBooksSheetState extends State<SeriesBooksSheet> {
  List<Map<String, dynamic>> _books = [];
  bool _isLoading = true;
  // The server fetch failed and there is nothing to show; offer a retry
  // instead of claiming the series has no books.
  bool _loadFailed = false;
  bool _isDownloadingAll = false;
  bool _isMarkingAll = false;
  bool _autoDownloadEnabled = false;

  // The sheet takes its accent from a cover, like the book sheet does, so
  // it isn't a grey page with a name on it.
  ColorScheme? _coverScheme;
  String? _coverSchemeUrl;
  // The library's cover shape setting: portrait tiles in the strip when on.
  bool _rectCovers = false;
  // The header and the view-mode bar scroll with the list, so the jump to
  // the next book measures them instead of guessing.
  final _headerKey = GlobalKey();
  final _barKey = GlobalKey();
  // Sits on whatever shows the up next book - its card, its tile, or in the
  // grouped grid the tile of the sub-series holding it - so the jump can
  // land exactly once that part of the list is built.
  final _jumpTargetKey = GlobalKey();
  String? _jumpTargetId;
  int _jumpTargetIndex = -1;

  void _maybeDeriveScheme(String url) {
    if (url.isEmpty || _coverSchemeUrl == url || PlayerSettings.einkMode || pickedColorEverywhere()) return;
    _coverSchemeUrl = url;
    final brightness = Theme.of(context).brightness;
    final ImageProvider provider = isLocalFilePath(url)
        ? FileImage(File(url))
        : CachedNetworkImageProvider(imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet, url, headers: context.read<LibraryProvider>().mediaHeaders);
    final known = CoverAccents.known(url);
    if (known != null) {
      _coverScheme = schemeFromCover(known, brightness);
      if (mounted) {
        TonalBookTheme.setCover(context, known);
        setState(() {});
      }
      return;
    }
    CoverAccents.seed(url, provider).then((seed) async {
      if (seed == null || !mounted) return;
      // Recoloring everything while the card grows would hold it up.
      await cardSettled(context);
      if (!mounted) return;
      TonalBookTheme.setCover(context, seed);
      setState(() => _coverScheme = schemeFromCover(seed, brightness));
    }).catchError((e) {
      debugPrint('[SeriesSheet] palette failed: $e');
    });
  }
  bool _scanExcluded = false;
  // When the server scans, leaving a series out is an admin's choice.
  bool _scanCanChange = false;
  CompanionSession? _scanServer;
  bool _collapseSeries = false;
  final Set<String> _expandedSubSeries = {};

  bool _didAutoScroll = false;
  bool? _statsLate;
  bool _fetched = false;

  /// All there is so far is the one book this was opened from, which is no
  /// count and no list of the series yet.
  bool get _onlyWhereFrom =>
      !_fetched &&
      _totalBooks == 0 &&
      _books.length == 1 &&
      (widget.seriesId ?? '').isNotEmpty &&
      context.getInheritedWidgetOfExactType<BookDetailsCardScope>() != null;
  late final bool _cameFromBook = _onlyWhereFrom;
  bool get _countLate => _cameFromBook && !_onlyWhereFrom && cardOpened(context);

  Future<void> _fetchFromApi() async {
    try {
      await _fetchBooks();
    } finally {
      if (mounted) setState(() => _fetched = true);
    }
  }
  LibraryProvider? _lib;

  int _totalBooks = 0;
  double _seriesDuration = 0; // from metadata, available before all books load
  bool _gridView = false;

  @override
  void initState() {
    super.initState();
    // Use passed books as initial data
    _books = _unwrapBooks(widget.books);
    _sortBooks();
    if (_books.isNotEmpty) {
      _isLoading = false;
      _scrollToUpNext();
    }
    // Fetch full data from API for proper sequence info
    _fetchFromApi();
    _loadAutoDownloadState();
    final sid = widget.seriesId;
    if (sid != null && sid.isNotEmpty) _loadScanChoice(sid);
    PlayerSettings.getSheetGridView().then((v) {
      if (mounted && v != _gridView) setState(() => _gridView = v);
    });
    PlayerSettings.getCollapseBookSeries().then((v) {
      if (mounted && v != _collapseSeries) {
        setState(() => _collapseSeries = v);
        // Don't load sub-series yet - _books may be empty. It triggers after books load.
      }
    });
    PlayerSettings.getRectangleCoversFor(widget.libraryId).then((v) {
      if (mounted && v != _rectCovers) setState(() => _rectCovers = v);
    });
    _lib = context.read<LibraryProvider>();
    _lib!.addListener(_onLibraryChanged);
  }

  @override
  void dispose() {
    _lib?.removeListener(_onLibraryChanged);
    super.dispose();
  }

  void _onLibraryChanged() {
    // Just rebuild to pick up progress/cover changes — don't re-fetch
    if (mounted) {
      try { setState(() {}); } catch (_) {}
    }
  }

  void _scrollToUpNext() {
    if (_didAutoScroll || _books.isEmpty) return;
    _didAutoScroll = true;
    // A card keeps its covers in view, with the next book on a button there.
    if (context.getInheritedWidgetOfExactType<BookDetailsCardScope>() != null) return;
    final lib = context.read<LibraryProvider>();
    int firstUnfinished = -1;
    for (int i = 0; i < _books.length; i++) {
      final bookId = _books[i]['id'] as String? ?? '';
      if (lib.getProgressData(bookId)?['isFinished'] != true) {
        firstUnfinished = i;
        break;
      }
    }
    // If all finished, scroll to bottom; if first is unfinished, stay at top
    final targetIndex = firstUnfinished == -1 ? _books.length - 1 : firstUnfinished;
    if (targetIndex <= 0) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !widget.scrollController.hasClients) return;
      // Each book card is ~120px (112 height + 8 bottom padding), after the
      // header that scrolls with the list.
      double above = 0;
      for (final key in [_headerKey, _barKey]) {
        final box = key.currentContext?.findRenderObject();
        if (box is RenderBox && box.hasSize) above += box.size.height;
      }
      final offset = (above + targetIndex * 120.0).clamp(
        0.0,
        widget.scrollController.position.maxScrollExtent,
      );
      widget.scrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    });
  }

  bool _subSeriesHolds(Map<String, dynamic> series, String bookId) =>
      (series['books'] as List<Map<String, dynamic>>).any((b) => b['id'] == bookId);

  /// The first sub-series (in display order) holding the up next book.
  Map<String, dynamic>? _jumpOwnerGroup(List<Map<String, dynamic>> subSeries) {
    final id = _jumpTargetId;
    if (id == null) return null;
    for (final series in subSeries) {
      if (_subSeriesHolds(series, id)) return series;
    }
    return null;
  }

  Widget _asJumpTarget(bool isTarget, Widget child) =>
      isTarget ? KeyedSubtree(key: _jumpTargetKey, child: child) : child;

  /// Roughly where [bookId] sits in the scroll view. The list and the grids
  /// are exact; the grouped list guesses its header heights, which is close
  /// enough to get the target built so the jump can finish on it.
  double? _estimateOffsetFor(String bookId) {
    double above = 0;
    for (final key in [_headerKey, _barKey]) {
      final box = key.currentContext?.findRenderObject();
      if (box is RenderBox && box.hasSize) above += box.size.height;
    }
    const cardExtent = 120.0; // 112 card + 8 gap
    const groupHeaderExtent = 68.0;
    final columns = coverGridCount(context);
    final width = context.size?.width ?? MediaQuery.sizeOf(context).width;
    final gridRowExtent = ((width - 32 - 10 * (columns - 1)) / columns) / 0.65 + 10;

    if (!_collapseSeries) {
      final index = _books.indexWhere((b) => b['id'] == bookId);
      if (index < 0) return null;
      return _gridView
          ? above + (index ~/ columns) * gridRowExtent
          : above + index * cardExtent;
    }
    final groups = _buildSubSeriesGroups();
    final standaloneAt = groups.standalone.indexWhere((b) => b['id'] == bookId);
    if (_gridView) {
      var index = groups.subSeries.indexWhere((s) => _subSeriesHolds(s, bookId));
      if (index < 0) {
        if (standaloneAt < 0) return null;
        index = groups.subSeries.length + standaloneAt;
      }
      return above + (index ~/ columns) * gridRowExtent;
    }
    var offset = above;
    for (final series in groups.subSeries) {
      final books = series['books'] as List<Map<String, dynamic>>;
      final at = books.indexWhere((b) => b['id'] == bookId);
      if (at >= 0) return offset + groupHeaderExtent + at * cardExtent;
      offset += groupHeaderExtent;
      if (_expandedSubSeries.contains(series['id'] as String? ?? '')) {
        offset += books.length * cardExtent;
      }
    }
    return standaloneAt < 0 ? null : offset + standaloneAt * cardExtent;
  }

  /// Scrolls to the up next book. Far down a long series it is not built yet,
  /// so this goes to the estimate first and then settles on the real thing.
  Future<void> _jumpToUpNext() async {
    final id = _jumpTargetId;
    if (id == null) return;
    Haptics.selection();
    final instant = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);

    // Grouped list: the book is inside a folded sub-series until it is opened.
    if (_collapseSeries && !_gridView) {
      final owner = _jumpOwnerGroup(_buildSubSeriesGroups().subSeries);
      final sid = owner?['id'] as String? ?? '';
      if (owner != null && !_expandedSubSeries.contains(sid)) {
        setState(() => _expandedSubSeries.add(sid));
      }
    }
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || !widget.scrollController.hasClients) return;

    if (_jumpTargetKey.currentContext == null) {
      final estimate = _estimateOffsetFor(id);
      if (estimate == null) return;
      final position = widget.scrollController.position;
      final to = estimate.clamp(0.0, position.maxScrollExtent).toDouble();
      if (instant) {
        widget.scrollController.jumpTo(to);
      } else {
        await widget.scrollController.animateTo(
          to,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
        );
      }
      if (!mounted) return;
      await WidgetsBinding.instance.endOfFrame;
    }
    final target = _jumpTargetKey.currentContext;
    if (target == null || !target.mounted) return;
    await Scrollable.ensureVisible(
      target,
      alignment: 0.05,
      duration: instant ? Duration.zero : paced(const Duration(milliseconds: 300)),
      curve: Curves.easeOutCubic,
    );
  }

  void _loadAutoDownloadState() {
    final seriesId = widget.seriesId;
    if (seriesId == null || seriesId.isEmpty) return;
    final lib = context.read<LibraryProvider>();
    setState(() {
      _autoDownloadEnabled = lib.isRollingDownloadEnabled(seriesId);
    });
  }

  /// Unwrap ABS format: { libraryItem: {...}, sequence: "1" }
  /// Move sequence to top level of the item for consistent access.
  /// Also registers updatedAt for cover cache busting.
  List<Map<String, dynamic>> _unwrapBooks(List<dynamic> raw) {
    final lib = _lib ?? (mounted ? context.read<LibraryProvider>() : null);
    final result = <Map<String, dynamic>>[];
    for (final b in raw) {
      if (b is! Map<String, dynamic>) continue;
      if (b.containsKey('libraryItem') && b['libraryItem'] is Map<String, dynamic>) {
        final item = Map<String, dynamic>.from(b['libraryItem'] as Map<String, dynamic>);
        if (b['sequence'] != null) item['sequence'] = b['sequence'];
        if (lib != null) registerBookCover(lib, item);
        result.add(item);
      } else {
        if (lib != null) registerBookCover(lib, b);
        result.add(Map<String, dynamic>.from(b));
      }
    }
    return result;
  }

  void _sortBooks() {
    _books.sort((a, b) {
      final seqA = _getSequence(a);
      final seqB = _getSequence(b);
      if (seqA == null && seqB == null) return 0;
      if (seqA == null) return 1;
      if (seqB == null) return -1;
      return seqA.compareTo(seqB);
    });
  }

  /// Extract the raw sequence string from the book data.
  String? _getRawSequence(Map<String, dynamic> book) {
    // Books grouped under a collapsed sub-series carry that sub-series'
    // sequence so the number and ordering reflect the sub-series, not the
    // parent (e.g. Stormlight #1, not its position within Cosmere).
    final sub = book['_subSequence'];
    if (sub != null && sub.toString().trim().isNotEmpty) return sub.toString();
    final seq = book['sequence'];
    if (seq != null) return seq.toString();
    // Full items list every series the book is in, so find this one. Taking
    // the first gave a Cosmere book its Mistborn number (GH #397).
    final own = _subSeqFor(book, widget.seriesId ?? '', widget.seriesName);
    if (own != null) return own;
    final media = book['media'] as Map<String, dynamic>? ?? {};
    final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
    final seriesRaw = metadata['series'];
    if (seriesRaw is List) {
      // In this series with no number: show none, not another series' number.
      final id = widget.seriesId ?? '';
      if (id.isNotEmpty && seriesRaw.any((s) => s is Map<String, dynamic> && s['id'] == id)) {
        return null;
      }
      for (final s in seriesRaw) {
        if (s is Map<String, dynamic> && s['sequence'] != null) {
          return s['sequence'].toString();
        }
      }
    } else if (seriesRaw is Map<String, dynamic> && seriesRaw['sequence'] != null) {
      return seriesRaw['sequence'].toString();
    }
    final fallback = metadata['seriesSequence'];
    if (fallback != null) return fallback.toString();

    // Author endpoint returns minified items that only have `seriesName` as a
    // joined string ("Foundation #1, Cosmere #6") with no structured `series`
    // array, so fall back to parsing the matching entry by name.
    final seriesNameRaw = metadata['seriesName'] as String? ?? '';
    if (seriesNameRaw.isNotEmpty) {
      final target = widget.seriesName.toLowerCase();
      for (final entry in seriesNameRaw.split(',').map((e) => e.trim())) {
        final match = RegExp(r'^(.+?)\s*#\s*([\d.]+)$').firstMatch(entry);
        if (match != null) {
          final name = (match.group(1) ?? '').trim().toLowerCase();
          if (name == target) return match.group(2);
        }
      }
    }
    return null;
  }

  /// Parse a sortable number from a sequence string.
  /// Handles plain numbers ("3", "1.5") and ranges ("1-2", "8-10")
  /// by extracting the first number.
  static final _leadingNumber = RegExp(r'^[\d.]+');

  double? _getSequence(Map<String, dynamic> book) {
    final raw = _getRawSequence(book);
    if (raw == null) return null;
    final match = _leadingNumber.firstMatch(raw.trim());
    if (match == null) return null;
    return double.tryParse(match.group(0)!);
  }

  String? _getSequenceString(Map<String, dynamic> book) {
    final raw = _getRawSequence(book);
    if (raw == null || raw.trim().isEmpty) return null;
    final v = double.tryParse(raw.trim());
    if (v != null) {
      return v == v.roundToDouble() ? v.toInt().toString() : v.toString();
    }
    // Range or non-numeric sequence (e.g. "1-2") - show as-is
    return raw.trim();
  }

  /// Sortable number from a book's stored sub-series sequence; blanks sort last.
  double _subSeqNum(Map<String, dynamic> book) {
    final raw = book['_subSequence']?.toString().trim() ?? '';
    final m = _leadingNumber.firstMatch(raw);
    if (m == null) return double.maxFinite;
    return double.tryParse(m.group(0)!) ?? double.maxFinite;
  }

  void _sortSubSeriesBooks(List<Map<String, dynamic>> books) {
    books.sort((a, b) => _subSeqNum(a).compareTo(_subSeqNum(b)));
  }

  /// The sequence of [book] within a specific sub-series, found by id, falling
  /// back to the joined `seriesName` string for minified list items.
  String? _subSeqFor(Map<String, dynamic> book, String subId, String subName) {
    final media = book['media'] as Map<String, dynamic>? ?? {};
    final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
    final seriesRaw = metadata['series'];
    final list = seriesRaw is List
        ? seriesRaw.whereType<Map<String, dynamic>>()
        : seriesRaw is Map<String, dynamic> ? [seriesRaw] : const <Map<String, dynamic>>[];
    final wantedName = subName.trim().toLowerCase();
    for (final s in list) {
      if (s['sequence'] == null) continue;
      final byId = subId.isNotEmpty && (s['id'] as String? ?? '') == subId;
      final byName = wantedName.isNotEmpty &&
          (s['name'] as String? ?? '').trim().toLowerCase() == wantedName;
      if (byId || byName) return s['sequence'].toString();
    }
    final joined = metadata['seriesName'] as String? ?? '';
    if (joined.isNotEmpty && subName.isNotEmpty) {
      final target = subName.toLowerCase();
      for (final entry in joined.split(',').map((e) => e.trim())) {
        final m = RegExp(r'^(.+?)\s*#\s*([\d.]+)$').firstMatch(entry);
        if (m != null && (m.group(1) ?? '').trim().toLowerCase() == target) {
          return m.group(2);
        }
      }
    }
    return null;
  }

  // Cached sub-series grouping
  List<Map<String, dynamic>> _subSeriesList = [];
  Set<String> _assignedBookIds = {};
  bool _subSeriesLoaded = false;

  /// Load sub-series data. Uses per-item fetch for small series,
  /// collapsed API for large ones.
  Future<void> _loadSubSeriesData() async {
    if (_subSeriesLoaded) return;
    // Check cache first
    final seriesId = widget.seriesId;
    if (seriesId != null) {
      final cached = context.read<LibraryProvider>().getSubSeriesCache(seriesId);
      if (cached != null) {
        _subSeriesList = (cached['subSeries'] as List<Map<String, dynamic>>?) ?? [];
        _assignedBookIds = (cached['assignedIds'] as Set<String>?) ?? {};
        _subSeriesLoaded = true;
        if (mounted) setState(() {});
        return;
      }
    }
    if (_books.length <= 100) {
      await _loadSubSeriesFromItems();
    } else {
      await _loadSubSeriesFromCollapsed();
    }
    _subSeriesLoaded = true;
    // Cache the results
    if (seriesId != null) {
      try { context.read<LibraryProvider>().setSubSeriesCache(seriesId, _subSeriesList, _assignedBookIds); } catch (_) {}
    }
    if (mounted) setState(() {});
  }

  /// Small series: fetch each book's full data to get complete series arrays.
  Future<void> _loadSubSeriesFromItems() async {
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return;
    final currentId = widget.seriesId;
    final currentName = widget.seriesName.toLowerCase();
    final subSeriesMap = <String, Map<String, dynamic>>{};

    for (var i = 0; i < _books.length; i += 10) {
      final batch = _books.skip(i).take(10);
      await Future.wait(batch.map((book) async {
        final bookId = book['id'] as String? ?? '';
        if (bookId.isEmpty) return;
        final fullItem = await api.getLibraryItem(bookId);
        if (fullItem == null) return;
        final media = fullItem['media'] as Map<String, dynamic>? ?? {};
        final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
        final seriesRaw = metadata['series'];
        final seriesList = seriesRaw is List
            ? seriesRaw.whereType<Map<String, dynamic>>().toList()
            : seriesRaw is Map<String, dynamic> ? [seriesRaw] : <Map<String, dynamic>>[];

        for (final s in seriesList) {
          final sId = s['id'] as String? ?? '';
          final sName = s['name'] as String? ?? '';
          if (sId == currentId || sId == widget.parentSeriesId || sName.toLowerCase() == currentName || sId.isEmpty) continue;
          subSeriesMap.putIfAbsent(sId, () => {
            'name': sName, 'id': sId, 'books': <Map<String, dynamic>>[], 'numBooks': 0,
          });
          final books = subSeriesMap[sId]!['books'] as List<Map<String, dynamic>>;
          if (!books.any((b) => b['id'] == bookId)) {
            // Store the sub-series sequence on the book for sorting
            final subSeq = s['sequence']?.toString();
            final bookCopy = Map<String, dynamic>.from(book);
            if (subSeq != null) bookCopy['_subSequence'] = subSeq;
            books.add(bookCopy);
            subSeriesMap[sId]!['numBooks'] = books.length;
          }
        }
      }));
    }

    subSeriesMap.removeWhere((_, v) => (v['numBooks'] as int) < 2);
    // Sort books within each sub-series by their sub-series sequence
    for (final s in subSeriesMap.values) {
      _sortSubSeriesBooks(s['books'] as List<Map<String, dynamic>>);
    }
    _subSeriesList = subSeriesMap.values.toList();
    _assignedBookIds = _subSeriesList
        .expand((s) => (s['books'] as List<Map<String, dynamic>>).map((b) => b['id'] as String? ?? ''))
        .toSet();
  }

  /// Large series: use collapseseries=1 API (one request, server groups them).
  Future<void> _loadSubSeriesFromCollapsed() async {
    final seriesId = widget.seriesId;
    final libraryId = widget.libraryId ?? context.read<LibraryProvider>().selectedLibraryId;
    if (seriesId == null || libraryId == null) return;
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return;
    final results = await api.getSeriesCollapsed(seriesId, libraryId: libraryId);
    final byId = {for (final b in _books) (b['id'] as String? ?? ''): b};

    for (final raw in results) {
      if (raw is! Map<String, dynamic>) continue;
      final collapsed = raw['collapsedSeries'] as Map<String, dynamic>?;
      if (collapsed == null) continue;
      final subId = collapsed['id'] as String? ?? '';
      final subName = collapsed['name'] as String? ?? '';
      final itemIds = (collapsed['libraryItemIds'] as List<dynamic>?)?.cast<String>() ?? [];
      final matchingBooks = <Map<String, dynamic>>[];
      for (final id in itemIds) {
        final original = byId[id];
        if (original == null) {
          // Not yet loaded (pagination) - minimal placeholder, sorts last
          matchingBooks.add({'id': id});
          continue;
        }
        // Copy so the sub-series sequence we tag on doesn't leak into the
        // flat list, where the same book map is shown under the parent series.
        final copy = Map<String, dynamic>.from(original);
        final subSeq = _subSeqFor(original, subId, subName);
        if (subSeq != null) copy['_subSequence'] = subSeq;
        matchingBooks.add(copy);
      }
      _sortSubSeriesBooks(matchingBooks);
      _subSeriesList.add({
        'name': subName,
        'id': subId,
        'books': matchingBooks,
        'numBooks': (collapsed['numBooks'] as int? ?? 0) > 0 ? collapsed['numBooks'] as int : itemIds.length,
      });
      _assignedBookIds.addAll(itemIds);
    }
  }

  ({List<Map<String, dynamic>> subSeries, List<Map<String, dynamic>> standalone}) _buildSubSeriesGroups() {
    final subSeries = List<Map<String, dynamic>>.from(_subSeriesList)
      ..sort((a, b) => (a['name'] as String).toLowerCase().compareTo((b['name'] as String).toLowerCase()));
    final standalone = _books.where((b) => !_assignedBookIds.contains(b['id'] as String? ?? '')).toList();
    return (subSeries: subSeries, standalone: standalone);
  }

  Widget _buildGroupedGrid(ColorScheme cs, TextTheme tt, LibraryProvider lib) {
    final parsed = _buildSubSeriesGroups();
    final owner = _jumpOwnerGroup(parsed.subSeries);

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 24 + MediaQuery.of(context).viewPadding.bottom),
      sliver: SliverGrid.builder(
        gridDelegate: sheetBookGridDelegate(context, childAspectRatio: 0.65),
        itemCount: parsed.subSeries.length + parsed.standalone.length,
        itemBuilder: (context, index) {
          if (index < parsed.subSeries.length) {
            final series = parsed.subSeries[index];
            return _asJumpTarget(
              identical(series, owner),
              GridSeriesTileDirect(series: series, parentSeriesId: widget.seriesId),
            );
          }
          final book = parsed.standalone[index - parsed.subSeries.length];
          return _asJumpTarget(
            book['id'] == _jumpTargetId,
            GridBookTile(item: book, sequenceBadge: _getSequenceString(book)),
          );
        },
      ),
    );
  }

  Widget _buildGroupedList(ColorScheme cs, TextTheme tt, LibraryProvider lib) {
    final parsed = _buildSubSeriesGroups();
    final owner = _jumpOwnerGroup(parsed.subSeries);
    final l = AppLocalizations.of(context)!;

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 24 + MediaQuery.of(context).viewPadding.bottom),
      sliver: SliverList(delegate: SliverChildListDelegate([
        // Sub-series headers
        for (final series in parsed.subSeries) ...[
          () {
            final seriesName = series['name'] as String? ?? '';
            final seriesId = series['id'] as String? ?? '';
            final subBooks = series['books'] as List<Map<String, dynamic>>;
            final numBooks = series['numBooks'] as int? ?? subBooks.length;
            final isExpanded = _expandedSubSeries.contains(seriesId);

            return AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => setState(() {
                      if (isExpanded) _expandedSubSeries.remove(seriesId);
                      else _expandedSubSeries.add(seriesId);
                    }),
                    onLongPress: seriesId.isNotEmpty ? () {
                      showSeriesBooksSheet(context,
                        seriesName: seriesName, seriesId: seriesId,
                        serverUrl: widget.serverUrl, token: widget.token, libraryId: widget.libraryId,
                        parentSeriesId: widget.seriesId);
                    } : null,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8, top: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(color: cs.surfaceContainerHigh, borderRadius: BorderRadius.circular(12)),
                      child: Row(children: [
                        AnimatedRotation(
                          turns: isExpanded ? 0.5 : 0.0,
                          duration: const Duration(milliseconds: 250),
                          child: Icon(Icons.expand_more_rounded, size: 20, color: cs.onSurfaceVariant),
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(seriesName, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: cs.onSurface)),
                          const SizedBox(height: 2),
                          Text(l.seriesBooksBookCount(numBooks),
                            style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant.withValues(alpha: 0.5), fontSize: 11)),
                        ])),
                      ]),
                    ),
                  ),
                  if (isExpanded)
                    ...subBooks.map((book) => _buildBookCard(cs, tt, lib, book,
                        jumpTarget: identical(series, owner))),
                ],
              ),
            );
          }(),
        ],
        // Standalone books
        ...parsed.standalone.map((book) => _buildBookCard(cs, tt, lib, book)),
      ])),
    );
  }

  Future<void> _fetchBooks() async {
    final seriesId = widget.seriesId;
    if (seriesId == null || seriesId.isEmpty) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    if (api == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }
    final lib = context.read<LibraryProvider>();
    final libraryId = widget.libraryId ?? lib.selectedLibraryId;

    // Series lists that carry libraryItemIds: hydrate those in one batch
    // request. That is one indexed query, where the filtered items listing
    // below makes the server sort the whole library first - 30s and more on
    // a 244k-book server.
    if (_books.isEmpty && widget.itemIds.isNotEmpty) {
      final items = await api.getLibraryItemsBatch(widget.itemIds);
      if (!mounted) return;
      await cardSettled(context);
      if (!mounted) return;
      if (items.isNotEmpty) {
        final fetched = _unwrapBooks(items);
        setState(() {
          _books = fetched;
          _sortBooks();
          _isLoading = false;
          _totalBooks = fetched.length;
        });
        if (!_didAutoScroll) _scrollToUpNext();
        try {
          lib.setSeriesBooksCache(seriesId, items, items.length);
        } catch (_) {}
        if (_collapseSeries && !_subSeriesLoaded) _loadSubSeriesData();
        return;
      }
    }

    // For large series (100+ books), serve cached data instantly
    // then refresh in background. Small series always fetch fresh.
    final cached = lib.getSeriesBooksCache(seriesId);
    if (cached != null) {
      final cachedTotal = (cached['total'] as num?)?.toInt() ?? 0;
      if (cachedTotal >= 100) {
        final fetched = _unwrapBooks(cached['books'] as List<dynamic>);
        if (fetched.isNotEmpty && mounted) {
          setState(() {
            _books = fetched;
            _sortBooks();
            _isLoading = false;
            _totalBooks = cachedTotal;
          });
          _scrollToUpNext();
        }
      }
    }

    // Fetch fresh data (updates cache as pages arrive)
    final data = await api.getSeries(seriesId, libraryId: libraryId,
      onPageLoaded: (books, total, {double? totalDuration}) async {
        if (!mounted) return;
        await cardSettled(context);
        if (!mounted) return;
        final fetched = _unwrapBooks(books);
        setState(() {
          _books = fetched;
          _sortBooks();
          _isLoading = false;
          _totalBooks = total;
          if (totalDuration != null && totalDuration > 0) _seriesDuration = totalDuration;
        });
        if (!_didAutoScroll) _scrollToUpNext();
        // Update cache - re-read lib safely, only cache non-empty results
        if (mounted && books.isNotEmpty) {
          try { context.read<LibraryProvider>().setSeriesBooksCache(seriesId, books, total); } catch (_) {}
        }
      },
    );
    if (data == null && mounted) {
      setState(() {
        _isLoading = false;
        _loadFailed = _books.isEmpty;
      });
    }
    // The pages above may be waiting for the card to land.
    if (mounted) await cardSettled(context);
    await Future<void>.delayed(Duration.zero);
    if (!mounted) return;
    // If collapse is enabled and we now have books, load sub-series data
    if (_collapseSeries && _books.isNotEmpty && !_subSeriesLoaded) {
      _loadSubSeriesData();
    }
  }


  bool get _allFinished {
    final lib = context.read<LibraryProvider>();
    if (_books.isEmpty) return false;
    for (final book in _books) {
      final bookId = book['id'] as String? ?? '';
      if (lib.getProgressData(bookId)?['isFinished'] != true) return false;
    }
    return true;
  }

  Future<void> _markAllFinished() async {
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    if (api == null) return;
    final lib = context.read<LibraryProvider>();

    setState(() => _isMarkingAll = true);

    for (final book in _books) {
      final bookId = book['id'] as String? ?? '';
      if (bookId.isEmpty) continue;
      if (lib.getProgressData(bookId)?['isFinished'] == true) continue;
      await api.markFinished(bookId, _lengthOf(book));
      lib.markFinishedLocally(bookId, skipRefresh: true, skipAutoAdvance: true);
      lib.removeFromAbsorbing(bookId);
    }

    if (mounted) {
      lib.refresh();
      setState(() => _isMarkingAll = false);
    }
  }

  Future<void> _markAllNotFinished() async {
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    if (api == null) return;
    final lib = context.read<LibraryProvider>();

    setState(() => _isMarkingAll = true);

    for (final book in _books) {
      final bookId = book['id'] as String? ?? '';
      if (bookId.isEmpty) continue;
      if (lib.getProgressData(bookId)?['isFinished'] != true) continue;
      await api.markNotFinished(bookId, currentTime: 0, duration: _lengthOf(book));
      await lib.markNotFinishedLocally(bookId);
      lib.clearAbsorbingBlock(bookId);
    }

    if (mounted) {
      lib.refresh();
      setState(() => _isMarkingAll = false);
    }
  }

  Future<void> _findOnAudible() async {
    final l = AppLocalizations.of(context)!;
    final proceed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.seriesBooksFindMissingTitle),
        content: Text(l.seriesBooksFindMissingContent),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.search)),
        ],
      ),
    );
    if (proceed != true || !mounted) return;

    // Collect owned titles, ASINs and series numbers for cross-referencing
    final ownedTitles = <String>{};
    final ownedAsins = <String>{};
    final ownedNumbers = SeriesNumberOwnership();
    for (final book in _books) {
      final media = book['media'] as Map<String, dynamic>? ?? {};
      final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
      final title = metadata['title'] as String? ?? '';
      final asin = metadata['asin'] as String? ?? '';
      if (title.isNotEmpty) ownedTitles.add(title);
      if (asin.isNotEmpty) ownedAsins.add(asin);
      ownedNumbers.add(_getRawSequence(book), title, asin);
    }

    // Try to get a series ASIN from one of the books via Audnexus
    String? seriesAsin;

    for (final book in _books) {
      final media = book['media'] as Map<String, dynamic>? ?? {};
      final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
      final bookAsin = metadata['asin'] as String? ?? '';
      if (bookAsin.isEmpty) continue;

      final audnexus = await ApiService.getAudnexusBook(bookAsin);
      if (audnexus == null) continue;

      final primary = audnexus['seriesPrimary'] as Map<String, dynamic>?;
      if (primary != null && primary['asin'] != null) {
        seriesAsin = primary['asin'] as String;
        break;
      }
      final secondary = audnexus['seriesSecondary'] as Map<String, dynamic>?;
      if (secondary != null && secondary['asin'] != null) {
        seriesAsin = secondary['asin'] as String;
        break;
      }
    }

    // Fallback: search Audible for the first book if no ASINs found
    if (seriesAsin == null && _books.isNotEmpty) {
      final firstBook = _books.first;
      final media = firstBook['media'] as Map<String, dynamic>? ?? {};
      final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
      final title = metadata['title'] as String? ?? '';
      final author = metadata['authorName'] as String? ?? '';

      if (title.isNotEmpty && mounted) {
        final auth = context.read<AuthProvider>();
        final api = auth.apiService;
        if (api != null) {
          final results = await api.searchBooks(title: title, author: author.isNotEmpty ? author : null);
          for (final r in results) {
            final asin = r['asin'] as String? ?? '';
            if (asin.isEmpty) continue;
            final audnexus = await ApiService.getAudnexusBook(asin);
            if (audnexus == null) continue;
            final primary = audnexus['seriesPrimary'] as Map<String, dynamic>?;
            if (primary != null && primary['asin'] != null) {
              seriesAsin = primary['asin'] as String;
              break;
            }
          }
        }
      }
    }

    if (!mounted) return;

    if (seriesAsin == null) {
      showOverlayToast(context, l.seriesBooksCouldNotFindOnAudible, icon: Icons.search_off_rounded);
      return;
    }

    showAudibleSeriesSheet(context,
      seriesName: widget.seriesName,
      seriesAsin: seriesAsin,
      ownedTitles: ownedTitles,
      ownedAsins: ownedAsins,
      ownedNumbers: ownedNumbers,
    );
  }

  /// The first few covers, overlapped, with the book to carry on with in
  /// front.
  int _fanned = 0;

  Widget _coverStrip(LibraryProvider lib, Color accent, List<String> ids, String? nextId, {double? room}) {
    // Five covers around the book to carry on with, so book 7 of 12 shows
    // its neighbours rather than the first five every time.
    final n = ids.length;
    final count = n < 5 ? n : 5;
    final nextAt = nextId == null ? 0 : ids.indexOf(nextId);
    final start = (nextAt - 2).clamp(0, n - count);
    final covers = ids.sublist(start, start + count);
    // As big as the width allows, but never more than a fifth of the
    // screen's height, so a small or zoomed screen still has room for the
    // books under it. Portrait tiles when the library shows rectangle covers.
    const overlap = 0.55;
    final screen = MediaQuery.sizeOf(context);
    final across = room ?? (BookDetailsCardScope.maybeOf(context)?.width ?? screen.width) - 48;
    final tall = _rectCovers ? 86 / 58 : 1.0;
    final most = math.min(ModalSurface.isDesktopOf(context) ? 150.0 : 160.0, screen.height * 0.2) / tall;
    final w = math.max(math.min(across / (1 + overlap * (count - 1)), most), 48.0);
    final h = w * tall;
    final step = w * overlap;
    final corner = (w * 0.12).clamp(10.0, 16.0);
    final width = w + step * (covers.length - 1);
    // Paint order is list order. The covers fan out from the next book:
    // the ones to its left stack towards it, the ones to its right stack
    // back towards it, and it goes last so it sits on top of both sides.
    // A finished series fans out from book 1, the front of its pile.
    final nextIdx = math.max(0, nextId == null ? 0 : covers.indexOf(nextId));
    final order = [
      ...covers.sublist(0, nextIdx),
      ...covers.sublist(nextIdx + 1).reversed,
      covers[nextIdx],
    ];
    // The ring is the tile's own background showing around the clipped
    // cover, so it stays clean at the corners. Covers in the pile on the
    // library's tile have none, so it comes and goes on the way.
    final route = BookDetailsCardScope.maybeOf(context)?.route;
    final flyIn = (route?.origin?.widget.pile ?? 0) > 0;
    Widget cover(String id) => AnimatedBuilder(
          animation: flyIn ? route!.animation! : kAlwaysCompleteAnimation,
          child: ColoredBox(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: SizedBox.expand(child: _coverImage(lib, id, w)),
          ),
          builder: (context, image) {
            final out = flyIn ? ((route!.shown - 0.06) * 4).clamp(0.0, 1.0) : 1.0;
            final ring = (id == nextId ? 2 : 1) * out;
            return Container(
              width: w,
              height: h,
              padding: EdgeInsets.all(ring),
              decoration: BoxDecoration(
                color: id == nextId ? accent : Colors.black.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(corner),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.35 * out), blurRadius: 8, offset: const Offset(0, 3))],
              ),
              child: ClipRRect(borderRadius: BorderRadius.circular(corner - ring), child: image),
            );
          },
        );
    // More covers than a moment ago fan out from behind the one there was.
    if (_fanned == 0) _fanned = count;
    final fanFrom = _fanned == count || route == null || route.still ? 1.0 : 0.0;
    return SizedBox(
      height: h + 8,
      child: Center(
        child: SizedBox(
          width: width,
          child: TweenAnimationBuilder<double>(
            key: ValueKey(count),
            tween: Tween(begin: fanFrom, end: 1),
            duration: const Duration(milliseconds: 420),
            curve: Curves.easeInOutCubic,
            builder: (context, out, _) => Stack(clipBehavior: Clip.none, children: [
              for (final (place, id) in order.indexed)
                Positioned(
                  left: lerpDouble((width - w) / 2, covers.indexOf(id) * step, out),
                  top: id == nextId ? 0 : 6,
                  child: flyIn ? CoverLanding(route: route!, place: place, child: cover(id)) : cover(id),
                ),
            ]),
          ),
        ),
      ),
    );
  }

  /// The addresses the covers at the top opened with. The books can come in
  /// with newer ones, which would load the same pictures all over again.
  final _stripUrls = <String, String>{};

  String? _stripUrl(LibraryProvider lib, String bookId) {
    final known = _stripUrls[bookId];
    if (known != null) return known;
    final url = lib.getCoverUrl(bookId);
    if (url != null && url.isNotEmpty) _stripUrls[bookId] = url;
    return url;
  }

  Widget _coverImage(LibraryProvider lib, String bookId, double shownWidth) {
    final url = _stripUrl(lib, bookId);
    if (url == null || url.isEmpty) return const ColoredBox(color: Colors.black26);
    // Decoded as the tile this opened from does, so the ones on it are there
    // from the first frame.
    final tile = BookDetailsCardScope.maybeOf(context)?.route.origin?.widget;
    final decodeWidth = (tile?.pile ?? 0) > 0 ? tile!.decodeWidth : coverGridDecodeWidth(context);
    Widget image(int? width) {
      if (isLocalFilePath(url)) return Image.file(File(url), fit: BoxFit.cover, cacheWidth: width);
      return CachedNetworkImage(imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet, 
        imageUrl: url,
        httpHeaders: lib.mediaHeaders,
        memCacheWidth: width,
        fadeInDuration: const Duration(milliseconds: 180),
        fit: BoxFit.cover,
        errorWidget: (_, __, ___) => const ColoredBox(color: Colors.black26),
      );
    }

    // A small tile's picture is too coarse for the size shown here, so the
    // sharp one comes in over it.
    final sharpWidth = coverTileDecodeWidth(context, shownWidth);
    if (decodeWidth == null || decodeWidth >= sharpWidth) return image(decodeWidth);
    return Stack(fit: StackFit.expand, children: [image(decodeWidth), image(sharpWidth)]);
  }

  Widget _stat(String value, String label, ColorScheme cs, TextTheme tt) => Expanded(
        child: Column(children: [
          Text(value, maxLines: 1, overflow: TextOverflow.ellipsis,
              style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: cs.onSurface)),
          const SizedBox(height: 2),
          Text(label, maxLines: 1, overflow: TextOverflow.ellipsis,
              style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
        ]),
      );

  /// The next unfinished book as a button filled with the series' progress,
  /// the way the book sheet's Absorb button carries the book's.
  Widget _upNextButton(Map<String, dynamic> book, double progress, int percent,
      Color accent, Color onAccent, TextTheme tt) {
    final l = AppLocalizations.of(context)!;
    final media = book['media'] as Map<String, dynamic>? ?? {};
    final meta = media['metadata'] as Map<String, dynamic>? ?? {};
    final title = meta['title'] as String? ?? '';
    final seq = _getSequenceString(book) ?? '';
    final id = book['id'] as String? ?? '';
    final player = AudioPlayerService();
    return ListenableBuilder(
      listenable: player,
      builder: (context, _) {
        final playing = id.isNotEmpty && player.currentItemId == id && player.isPlaying;
        final lead = playing ? Wording.of(context).absorbing : l.seriesUpNext;
        return MainActionButton(
          icon: _starting || playing
              ? AbsorbingWave(color: onAccent)
              : Icon(Icons.waves_rounded, size: 24, color: onAccent),
          label: '$lead${seq.isNotEmpty ? '  #$seq' : ''}  ·  $title',
          color: accent,
          onColor: onAccent,
          progress: progress > 0 ? progress : null,
          percentLabel: '$percent%',
          fromStart: true,
          onTap: _starting ? null : () => _playBook(book),
        );
      },
    );
  }

  /// Starts [book] straight from the sheet, the way the book sheet's Absorb
  /// button does: the Absorbing tab comes up behind it, the full item is
  /// fetched for its chapters, and the sheet turns over into the book's card.
  bool _starting = false;

  Future<void> _playBook(Map<String, dynamic> book) async {
    final id = book['id'] as String? ?? '';
    if (id.isEmpty) return;
    Haptics.selection();
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return;
    final lib = context.read<LibraryProvider>();
    final player = AudioPlayerService();
    final rootNav = Navigator.of(context, rootNavigator: true);
    final flip = FlipToPlayer.begin(context, id, starting: player.currentItemId != id || !player.isPlaying);
    if (flip == null) {
      rootNav.popUntil((route) => route.isFirst);
    } else {
      setState(() => _starting = true);
      unawaited(FlipToPlayer.finished.then((_) {
        if (mounted) setState(() => _starting = false);
      }));
    }
    if (player.currentItemId == id) {
      if (flip != null) AppShell.goToAbsorbingGlobal();
      if (!player.isPlaying) await player.play(fromUi: true);
      if (flip != null) return;
      Future.delayed(const Duration(milliseconds: 100), AppShell.goToAbsorbingGlobal);
      return;
    }
    AppShell.goToAbsorbingGlobal();
    // The series listing is a lean item; the full one carries the chapters.
    // Offline or on a failed fetch the lean one still starts the book.
    final full = await api.getLibraryItem(id) ?? book;
    final media = full['media'] as Map<String, dynamic>? ?? {};
    final meta = media['metadata'] as Map<String, dynamic>? ?? {};
    final error = await player.playItem(
      api: api,
      itemId: id,
      title: meta['title'] as String? ?? '',
      author: meta['authorName'] as String? ?? '',
      coverUrl: lib.getCoverUrl(id),
      totalDuration: (media['duration'] as num?)?.toDouble() ?? 0,
      chapters: (media['chapters'] as List<dynamic>?) ?? const [],
      libraryId: full['libraryId'] as String? ?? widget.libraryId,
      fromUi: true,
    );
    if (error != null) {
      flip?.giveUp();
      final ctx = rootNavigatorKey.currentContext;
      if (ctx != null) showErrorToast(ctx, error);
    } else {
      unawaited(lib.rememberStartedInAbsorbing(id, full));
    }
    lib.refreshLocalProgress();
  }

  /// The series actions under the header, all in reach without a menu. They
  /// keep their place, dimmed, while the whole series is being worked on.
  Widget _actionTiles(Color accent) {
    final busy = _isMarkingAll || _isDownloadingAll;
    return Stack(alignment: Alignment.center, children: [
      IgnorePointer(
        ignoring: busy,
        child: AnimatedOpacity(
          opacity: busy ? 0.3 : 1,
          duration: const Duration(milliseconds: 180),
          child: ActionTileRows(items: _actionPills(context, accent)),
        ),
      ),
      if (busy) SizedBox(width: 18, height: 18, child: AdaptiveSpinner(strokeWidth: 2, color: accent)),
    ]);
  }

  /// The series actions. [tint] set on a pill means it is switched on.
  List<ActionPillData> _actionPills(BuildContext ctx, Color accent) {
    final l = AppLocalizations.of(context)!;
    final allDone = _allFinished;
    final dl = DownloadService();
    var downloaded = 0;
    for (final book in _books) {
      if (dl.isDownloaded(book['id'] as String? ?? '')) downloaded++;
    }
    // Nothing downloads in a browser, so neither download pill shows there.
    final audnext = context.read<AuthProvider>().isAudnext;
    final allDownloaded = audnext || AppPlatform.lacksDownloads || downloaded == _books.length;
    final hasSeriesId = widget.seriesId != null && widget.seriesId!.isNotEmpty;
    return [
                // Only once the up next book is past the first few rows.
                if (_jumpTargetIndex >= 3)
                  ActionPillData(
                    icon: Icons.keyboard_double_arrow_down_rounded,
                    id: 'upnext',
                    label: l.seriesJumpToUpNext,
                    onTap: _jumpToUpNext),
                if (!audnext && !AppPlatform.lacksDownloads && hasSeriesId)
                  ActionPillData(
                    icon: _autoDownloadEnabled ? Icons.downloading_rounded : Icons.download_outlined,
                    id: 'autodl',
                    label: _autoDownloadEnabled ? l.turnAutoDownloadOff : l.turnAutoDownloadOn,
                    tint: _autoDownloadEnabled ? accent : null,
                    onTap: () async {
                      final lib = context.read<LibraryProvider>();
                      await lib.toggleRollingDownload(widget.seriesId!,
                          name: widget.seriesName, kind: 'series');
                      if (mounted) setState(() => _autoDownloadEnabled = lib.isRollingDownloadEnabled(widget.seriesId!));
                    }),
                if (!allDownloaded)
                  ActionPillData(
                    icon: Icons.download_rounded,
                    id: 'download',
                    label: downloaded > 0 ? l.downloadRemainingCount((_totalBooks > 0 ? _totalBooks : _books.length) - downloaded) : l.downloadAll,
                    onTap: _downloadAll),
                ActionPillData(
                  icon: allDone ? Icons.check_circle_rounded : Icons.done_all_rounded,
                  tint: allDone
                      ? (Theme.of(context).brightness == Brightness.dark ? Colors.greenAccent : Colors.green.shade700)
                      : null,
                  id: 'finish',
                  label: allDone ? Wording.of(context).fullyAbsorbed : Wording.of(context).fullyAbsorbAll,
                  onTap: () async {
                    if (allDone) {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (dlg) => AlertDialog(
                          title: Text(l.markAllNotFinishedQuestion),
                          content: Text(l.seriesBooksMarkAllNotFinishedContent(_books.length)),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(dlg, false), child: Text(l.cancel)),
                            FilledButton(onPressed: () => Navigator.pop(dlg, true), child: Text(l.seriesBooksUnmarkAll)),
                          ],
                        ),
                      );
                      if (confirmed == true) _markAllNotFinished();
                    } else {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (dlg) => AlertDialog(
                          title: Text(Wording.of(context).fullyAbsorbSeries),
                          content: Text(l.seriesBooksFullyAbsorbContent(_books.length)),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(dlg, false), child: Text(l.cancel)),
                            FilledButton(onPressed: () => Navigator.pop(dlg, true), child: Text(Wording.of(context).fullyAbsorbAction)),
                          ],
                        ),
                      );
                      if (confirmed == true) _markAllFinished();
                    }
                  }),
                if (!audnext && hasSeriesId && _scanCanChange &&
                    (_scanServer != null || !AppPlatform.lacksPhonePlugins))
                  ActionPillData(
                    icon: _scanExcluded ? Icons.visibility_rounded : Icons.visibility_off_rounded,
                    id: 'scan',
                    label: _scanExcluded ? l.seriesIncludeInScan : l.seriesExcludeFromScan,
                    onTap: () async {
                      final next = !_scanExcluded;
                      final saved = await UpcomingReleasesService.setNeverScanFor(
                          _scanServer, widget.libraryId, widget.seriesId!, next);
                      if (mounted && saved) setState(() => _scanExcluded = next);
                    }),
                ActionPillData(icon: Icons.search_rounded, id: 'missing', label: l.seriesBooksFindMissingTitle,
                  onTap: _findOnAudible),
    ];
  }

  Future<void> _loadScanChoice(String seriesId) async {
    final server = await CompanionSeries.session(context.read<AuthProvider>());
    final choice = await UpcomingReleasesService.neverScanFor(server, widget.libraryId, seriesId);
    if (!mounted) return;
    setState(() {
      _scanServer = server;
      _scanExcluded = choice.excluded;
      _scanCanChange = choice.canChange;
    });
  }

  Future<void> _downloadAll() async {
    if (AppPlatform.lacksDownloads) return;
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    if (api == null) return;

    // Offer to enable auto-download if not already on
    final seriesId = widget.seriesId;
    if (seriesId != null && seriesId.isNotEmpty && !_autoDownloadEnabled) {
      final l = AppLocalizations.of(context)!;
      final enable = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l.autoDownloadThisSeries),
          content: Text(l.autoDownloadSeriesContent),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.noThanks)),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.enable)),
          ],
        ),
      );
      if (enable == true && mounted) {
        final lib = context.read<LibraryProvider>();
        await lib.enableRollingDownload(seriesId,
            name: widget.seriesName, kind: 'series');
        setState(() => _autoDownloadEnabled = true);
      }
    }

    setState(() => _isDownloadingAll = true);

    final l2 = mounted ? AppLocalizations.of(context)! : null;
    final unknownTitle = l2?.unknown ?? 'Unknown';
    for (final book in _books) {
      if (!mounted) break;
      final bookId = book['id'] as String? ?? '';
      if (DownloadService().isDownloaded(bookId) || DownloadService().isDownloading(bookId)) continue;

      final media = book['media'] as Map<String, dynamic>? ?? {};
      final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
      final title = metadata['title'] as String? ?? unknownTitle;
      final author = metadata['authorName'] as String? ?? '';

      await DownloadService().downloadItem(
        api: api,
        itemId: bookId,
        title: title,
        author: author,
        coverUrl: api.getCoverUrl(bookId),
        libraryId: context.read<LibraryProvider>().selectedLibraryId,
      );
    }

    if (mounted) setState(() => _isDownloadingAll = false);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final lib = context.watch<LibraryProvider>();

    // Calculate time-weighted series progress across all books
    double totalDuration = 0;
    double listenedDuration = 0;
    for (final book in _books) {
      final bookId = book['id'] as String? ?? '';
      final dur = _lengthOf(book);
      final prog = lib.getProgress(bookId);
      totalDuration += dur;
      listenedDuration += dur * prog;
    }
    final seriesProgress = totalDuration > 0 ? (listenedDuration / totalDuration).clamp(0.0, 1.0) : 0.0;
    final seriesPercent = (seriesProgress * 100).round();

    // What to carry on with, and how far through the series that leaves you.
    Map<String, dynamic>? nextUp;
    var finishedCount = 0;
    for (final book in _books) {
      final bookId = book['id'] as String? ?? '';
      final done = lib.getProgressData(bookId)?['isFinished'] == true || lib.getProgress(bookId) >= 1.0;
      if (done) {
        finishedCount++;
      } else {
        nextUp ??= book;
      }
    }
    // The covers are known before the books are, so they can be there first.
    final stripIds = _books.isNotEmpty
        ? [for (final b in _books) b['id'] as String? ?? '']
        : widget.coverIds.where((id) => id.isNotEmpty).toList();
    final stripNext = stripIds.cast<String?>().firstWhere(
        (id) => lib.getProgressData(id!)?['isFinished'] != true && lib.getProgress(id) < 1.0,
        orElse: () => null);
    _jumpTargetId = nextUp?['id'] as String?;
    _jumpTargetIndex = nextUp == null ? -1 : _books.indexOf(nextUp);
    if (stripIds.isNotEmpty) _maybeDeriveScheme(_stripUrl(lib, stripNext ?? stripIds.first) ?? '');
    // Under the Tonal background the sheet's theme is already in the cover's
    // color, with an accent that reads on it.
    final coverScheme = tonalLook ? null : _coverScheme;
    final accent = PlayerSettings.einkMode ? cs.primary : (coverScheme?.primary ?? cs.primary);
    final onAccent = PlayerSettings.einkMode ? cs.onPrimary : (coverScheme?.onPrimary ?? cs.onPrimary);
    final tint = PlayerSettings.einkMode
        ? Colors.transparent
        : (coverScheme?.primaryContainer ?? cs.primaryContainer).withValues(alpha: 0.35);

    final bg = Theme.of(context).bottomSheetTheme.backgroundColor ?? cs.surface;
    final listPad = EdgeInsets.fromLTRB(16, 0, 16, 24 + MediaQuery.of(context).viewPadding.bottom);
    Widget fill(Widget child) =>
        SliverFillRemaining(hasScrollBody: false, child: Center(child: child));

    final clear = MediaQuery.paddingOf(context).copyWith(top: 0, bottom: 0);
    // On its side the covers stand beside the rest, so the books below are in
    // view too.
    final sideways = PhoneSideways.of(context) && BookDetailsCardScope.maybeOf(context) != null;
    final about = <Widget>[
        Text(widget.seriesName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 2),
        LateArrival(key: ValueKey(_onlyWhereFrom), late: _countLate, child: Text(
          _onlyWhereFrom || (_isLoading && stripIds.isEmpty) ? ' ' : () {
            final displayDuration = _seriesDuration > totalDuration ? _seriesDuration : totalDuration;
            final bookCount = _totalBooks > 0 ? _totalBooks : math.max(_books.length, stripIds.length);
            final base = l.booksInSeriesCount(bookCount);
            return displayDuration > 0 ? '$base · ${formatHm(displayDuration)}' : base;
          }(),
          style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
        )),
        if (_books.isNotEmpty && !_onlyWhereFrom) LateArrival(late: _statsLate ??= cardOpened(context), child: Column(children: [
          const SizedBox(height: 12),
          Row(children: [
            _stat(l.seriesFinishedOf(finishedCount, _totalBooks > 0 ? _totalBooks : _books.length), l.seriesStatsFinished, cs, tt),
            _stat(formatHm(listenedDuration), l.seriesStatsListened, cs, tt),
            _stat(formatHm((totalDuration - listenedDuration).clamp(0.0, double.infinity)), l.seriesStatsLeft, cs, tt),
          ]),
          if (nextUp != null) ...[
            const SizedBox(height: 10),
            _upNextButton(nextUp, seriesProgress, seriesPercent, accent, onAccent, tt),
          ],
          const SizedBox(height: 10),
          _actionTiles(accent),
        ])),
      ];

    // The sheet paints its own handle so the tint reaches the very top;
    // the whole header scrolls away with the list.
    final header = Container(
      key: _headerKey,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [tint, Colors.transparent],
        ),
      ),
      padding: EdgeInsets.fromLTRB(16 + clear.left, 0, 16 + clear.right, 6),
      child: Column(children: [
        SizedBox(height: (ModalSurface.isDesktopOf(context) ? 24 : 12) + (BookDetailsCardScope.maybeOf(context)?.topInset ?? 0)),
        // A desktop dialog has nothing to drag.
        if (!ModalSurface.isDesktopOf(context)) ...[
          Center(
            child: Container(
              width: 32,
              height: 4,
              decoration: BoxDecoration(
                color: cs.onSurfaceVariant.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
        if (sideways && stripIds.isNotEmpty)
          Row(children: [
            Expanded(
              flex: 9,
              child: _coverStrip(lib, accent, stripIds, stripNext,
                  room: (BookDetailsCardScope.maybeOf(context)!.width - clear.horizontal - 48) * 9 / 20),
            ),
            const SizedBox(width: 16),
            Expanded(flex: 11, child: Column(children: about)),
          ])
        else ...[
          if (stripIds.isNotEmpty) _coverStrip(lib, accent, stripIds, stripNext),
          const SizedBox(height: 10),
          ...about,
        ],
      ]),
    );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: ModalSurface.isFramed(context)
            ? BorderRadius.zero
            : const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: ListenableBuilder(
        listenable: DownloadService(),
        builder: (context, _) => CustomScrollView(
          controller: widget.scrollController,
          slivers: [
            SliverToBoxAdapter(child: header),
            for (final part in <Widget>[
            if (_books.isNotEmpty)
              SliverToBoxAdapter(
                child: KeyedSubtree(
                  key: _barKey,
                  child: sheetViewModeBar(
                  context,
                  gridView: _gridView,
                  onChanged: (grid) => setState(() => _gridView = grid),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  leading: IconButton(
                    icon: Icon(Icons.collections_bookmark_rounded, size: 20,
                      color: _collapseSeries ? cs.primary : cs.onSurfaceVariant),
                    visualDensity: VisualDensity.compact,
                    tooltip: _collapseSeries ? l.seriesBooksShowAllBooks : l.seriesBooksGroupBySubSeries,
                    onPressed: () {
                      setState(() {
                        _collapseSeries = !_collapseSeries;
                        if (_collapseSeries) {
                          _expandedSubSeries.clear();
                          if (!_subSeriesLoaded) _loadSubSeriesData();
                        }
                      });
                      PlayerSettings.setCollapseBookSeries(_collapseSeries);
                    },
                  ),
                ),
                ),
              ),
            if (_onlyWhereFrom || _isLoading && _books.isEmpty)
              fill(const AdaptiveSpinner())
            else if (_books.isEmpty && _loadFailed)
              fill(Column(mainAxisSize: MainAxisSize.min, children: [
                Text(l.failedToLoad,
                    style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant)),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _isLoading = true;
                      _loadFailed = false;
                    });
                    _fetchFromApi();
                  },
                  child: Text(l.retry),
                ),
              ]))
            else if (_books.isEmpty)
              fill(Text(l.noBooksFound,
                  style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant)))
            else if (_collapseSeries && !_subSeriesLoaded)
              fill(Column(mainAxisSize: MainAxisSize.min, children: [
                const AdaptiveSpinner(strokeWidth: 2),
                const SizedBox(height: 12),
                Text(l.seriesBooksLoadingSubSeries, style: tt.bodySmall?.copyWith(color: cs.onSurface.withValues(alpha: 0.4))),
              ]))
            else if (_collapseSeries && _gridView)
              SliverArrival(key: const ValueKey('grouped-grid'), sliver: _buildGroupedGrid(cs, tt, lib))
            else if (_collapseSeries)
              SliverArrival(key: const ValueKey('grouped-list'), sliver: _buildGroupedList(cs, tt, lib))
            else if (_gridView)
              SliverArrival(key: const ValueKey('grid'), sliver: SliverPadding(
                padding: listPad,
                sliver: SliverGrid.builder(
                  gridDelegate: sheetBookGridDelegate(context, childAspectRatio: 0.65),
                  itemCount: _books.length,
                  itemBuilder: (context, index) => _asJumpTarget(
                    _books[index]['id'] == _jumpTargetId,
                    GridBookTile(item: _books[index], sequenceBadge: _getSequenceString(_books[index])),
                  ),
                ),
              ))
            else
              SliverArrival(key: const ValueKey('list'), sliver: SliverPadding(
                padding: listPad,
                sliver: SliverList.builder(
                  itemCount: _books.length,
                  itemBuilder: (context, index) => _buildBookCard(cs, tt, lib, _books[index]),
                ),
              )),
            ])
              SliverPadding(key: part.key, padding: clear, sliver: part),
          ],
        ),
      ),
    );
  }

  // [jumpTarget] is false for every sub-series but the first one holding the
  // up next book: a book can sit in two of them, and a key can only be used
  // once.
  Widget _buildBookCard(ColorScheme cs, TextTheme tt, LibraryProvider lib, Map<String, dynamic> book,
          {bool jumpTarget = true}) =>
      _asJumpTarget(jumpTarget && book['id'] == _jumpTargetId, _bookCard(cs, tt, lib, book));

  Widget _bookCard(ColorScheme cs, TextTheme tt, LibraryProvider lib, Map<String, dynamic> book) {
    final l = AppLocalizations.of(context)!;
    final bookId = book['id'] as String? ?? '';
    final media = book['media'] as Map<String, dynamic>? ?? {};
    final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
    final bookTitle = metadata['title'] as String? ?? l.unknown;
    final authorName = metadata['authorName'] as String? ?? '';
    final sequence = _getSequenceString(book);
    final duration = _lengthOf(book);

    final isExplicit = PlayerSettings.showExplicitBadge && metadata['explicit'] == true;
    final progress = lib.getProgress(bookId);
    final isFinished = lib.getProgressData(bookId)?['isFinished'] == true;
    final isSkimmed = lib.getProgressData(bookId)?['skimmed'] == true;
    final isDownloaded =
        !AppPlatform.lacksDownloads && DownloadService().isDownloaded(bookId);
    final isDownloading =
        !AppPlatform.lacksDownloads && DownloadService().isDownloading(bookId);
    final downloadPct = AppPlatform.lacksDownloads
        ? 0
        : (DownloadService().downloadProgress(bookId) * 100)
            .clamp(0, 100)
            .round();
    final coverUrl = lib.getCoverUrl(bookId);
    Widget picture() => coverUrl != null
        ? (!AppPlatform.lacksDownloads && isLocalFilePath(coverUrl)
            ? Image.file(File(coverUrl), fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _placeholder(cs))
            : CachedNetworkImage(imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet, 
                imageUrl: coverUrl, fit: BoxFit.cover,
                httpHeaders: lib.mediaHeaders,
                placeholder: (_, __) => _placeholder(cs),
                errorWidget: (_, __, ___) => _placeholder(cs)))
        : _placeholder(cs);
    final isOnAbsorbing = lib.isOnAbsorbingList(bookId);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SwipeAction(
        key: ValueKey('absorb-$bookId'),
        onStartToEnd: isOnAbsorbing
            ? null
            : SwipeActionSpec(
                icon: Icons.add_circle_outline_rounded,
                color: cs.primary,
                onTrigger: () async {
                  await addToAbsorbingWithPicker(context, bookId,
                      item: book,
                      addedToast: Wording.of(context).episodeListAddedToAbsorbing(bookTitle));
                },
              ),
        child: Card(
          elevation: 0,
          color: cs.surfaceContainerHigh,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              if (bookId.isNotEmpty) {
                if (lib.isPodcastItem(book)) {
                  EpisodeListSheet.show(context, book);
                } else {
                  showBookDetailSheet(context, bookId);
                }
              }
            },
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              height: 112,
              child: Row(children: [
                AspectRatio(
                  aspectRatio: 1,
                  // So the book's details grow out of this cover.
                  child: CoverOrigin(
                  item: book,
                  radius: 14,
                  cover: picture(),
                  child: Stack(children: [
                    Positioned.fill(child: picture()),
                    if (sequence != null && sequence.isNotEmpty)
                      Positioned(top: 4, left: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                          decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(6)),
                          child: Text('#$sequence', style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w600)),
                        ),
                      ),
                    if (isExplicit)
                      Positioned(top: 4, right: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                          decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.85), borderRadius: BorderRadius.circular(4)),
                          child: Text(l.seriesBooksExplicitBadge, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800)),
                        ),
                      ),
                    if (!isDownloaded && isDownloading)
                      Positioned(top: isExplicit ? 22 : 4, right: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(6)),
                          child: Text('$downloadPct%', style: TextStyle(color: cs.primary, fontSize: 10, fontWeight: FontWeight.w700)),
                        ),
                      ),
                    if (progress > 0 && !isFinished)
                      Positioned(left: 0, right: 0, bottom: 0,
                        child: LinearProgressIndicator(
                          value: progress.clamp(0.0, 1.0), minHeight: 3,
                          backgroundColor: Colors.black38, valueColor: AlwaysStoppedAnimation(cs.primary)),
                      ),
                    if (isFinished || isDownloaded)
                      Positioned(left: 0, right: 0, bottom: 0,
                        child: CoverStateBadges(isDownloaded: isDownloaded, isFinished: isFinished, isSkimmed: isSkimmed),
                      ),
                  ]),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                      if (sequence != null && sequence.isNotEmpty)
                        Text(l.bookNumber(sequence), style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
                      Text(bookTitle, maxLines: 2, overflow: TextOverflow.ellipsis,
                        style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w600, color: cs.onSurface)),
                      if (authorName.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(authorName, maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                      ],
                      if (duration > 0) ...[
                        const SizedBox(height: 2),
                        Row(children: [
                          Text(formatHm(duration), style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                          if (progress > 0 && !isFinished) ...[
                            const SizedBox(width: 8),
                            Text('${(progress * 100).round()}%',
                              style: tt.labelSmall?.copyWith(color: cs.primary, fontWeight: FontWeight.w600)),
                          ],
                        ]),
                      ],
                    ]),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  /// How long [book] plays for. An Audiobookshelf row says nothing about an
  /// EPUB that reads itself aloud, so the length this phone found when it
  /// looked inside the file stands in.
  double _lengthOf(Map<String, dynamic> book) {
    final media = book['media'] as Map<String, dynamic>? ?? const {};
    final listed = (media['duration'] as num?)?.toDouble() ?? 0.0;
    if (listed > 0) return listed;
    final id = book['id'];
    return id is String ? NarratedBooks.duration(id) ?? 0.0 : 0.0;
  }

  Widget _placeholder(ColorScheme cs) {
    return Container(
      color: cs.surfaceContainerHighest,
      child: Center(
        child: Icon(Icons.headphones_rounded,
            size: 24, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
      ),
    );
  }

}
