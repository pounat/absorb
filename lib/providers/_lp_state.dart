part of 'library_provider.dart';

mixin _StateMixin on ChangeNotifier {
  AuthProvider? _auth;
  // Signed out, the library makes no server calls and shows what is on the
  // phone, like offline.
  ApiService? get _api => _signedOut ? null : _auth?.apiService;
  bool get _signedOut => _auth?.isSignedOut ?? false;

  List<dynamic> _libraries = [];
  bool _librariesFromCache = false;
  String? _selectedLibraryId;
  List<dynamic> _personalizedSections = [];
  // Books and series just taken off the Continue shelves, kept off them
  // until the server's own lists catch up.
  final Map<String, DateTime> _hiddenShelfItems = {};
  final Map<String, DateTime> _hiddenShelfSeries = {};
  List<dynamic> _series = [];
  bool _isLoading = false;
  bool _isLoadingSeries = false;
  String? _errorMessage;

  final Map<String, int> _itemUpdatedAt = {};
  final Set<String> _itemsWithoutCover = {};

  /// Local nudges to podcast unfinished-episode badges after an episode is
  /// finished/reset in-app, keyed by show id. Pending deltas get folded into
  /// _unfinishedCountAdjustments against the server count on the next badge
  /// read; an adjustment is dropped once the server reports a different base
  /// count (fresh data caught up). Needed because show tiles can render from
  /// caches the provider doesn't own (library screen pages).
  final Map<String, int> _pendingUnfinishedDeltas = {};
  final Map<String, (int, int)> _unfinishedCountAdjustments = {};

  /// Personalized sections cached per library, so tab-driven flips between
  /// the book library and the dedicated Podcasts tab restore instantly
  /// instead of blanking and refetching. Refreshed through the normal
  /// loadPersonalizedView path.
  final Map<String, List<dynamic>> _sectionsByLibrary = {};
  final Map<String, DateTime> _sectionsFetchedAt = {};

  Future<void>? _personalizedInFlight;
  Future<void>? _progressShelvesInFlight;
  DateTime? _lastProgressShelvesFetchAt;
  String? _lastProgressShelvesLibraryId;
  bool _rssHydrationInFlight = false;
  DateTime? _lastRssHydrationAt;
  String? _lastRssHydrationLibraryId;
  static const _personalizedFetchCooldown = Duration(seconds: 5);
  static const _progressShelvesFetchCooldown = Duration(seconds: 20);
  static const _rssHydrationCooldown = Duration(minutes: 10);
  Timer? _progressRefreshDebounce;
  Timer? _ebookSpotsSaveTimer;
  // Saved ebook places are only written once they have been read back, so
  // an early save can't replace them with a half-built list.
  bool _ebookSpotsLoaded = false;
  static const _progressDrivenShelfIds = <String>[
    'continue-listening',
    'continue-reading',
    'continue-series',
    'listen-again',
  ];

  List<dynamic> _playlists = [];
  bool _isLoadingPlaylists = false;
  Future<void>? _playlistsInFlight;
  String? _playlistsInFlightFor;

  List<dynamic> _collections = [];
  bool _isLoadingCollections = false;
  Future<void>? _collectionsInFlight;
  String? _collectionsInFlightFor;

  List<String> _sectionOrder = [];
  Set<String> _hiddenSectionIds = {};
  bool _applyDefaultPlaylistCollectionHiding = false;

  /// Genre sections added by the user (genre name -> cached items).
  Map<String, List<dynamic>> _genreSections = {};
  /// Persisted set of genre names the user has added as home sections.
  Set<String> _addedGenres = {};

  final Map<String, Map<String, dynamic>> _seriesBooksCache = {};
  final Map<String, Map<String, dynamic>> _seriesTabCache = {};
  final Map<String, Map<String, dynamic>> _subSeriesCache = {};

  Set<String> _rollingDownloadSeries = {};
  // id -> {name, kind} for the settings list; the set above is bare ids.
  Map<String, Map<String, String>> _rollingDownloadSourceNames = {};
  Set<String> _subscribedPodcasts = {};
  // Book ids the user hid from the local "finished this year" stats list.
  // Purely local; the server's finished date is left untouched.
  Set<String> _yearHiddenIds = {};

  bool _manualOffline = false;
  bool _networkOffline = false;
  bool _deviceHasConnectivity = true;
  bool _isReconnecting = false;
  Timer? _serverPingTimer;
  Timer? _healthCheckTimer;
  Timer? _bookOrbitPollTimer;
  String? _bookOrbitPollSeen;
  Timer? _localProbeTimer;
  int _localProbeFailures = 0;
  DateTime? _localLastReachableAt;

  bool _isBackgrounded = false;
  // The ebook reader holds the app in the foreground for long stretches with
  // nothing on screen that needs live data, so it asks for the same quiet the
  // app keeps while backgrounded.
  bool _readerQuiet = false;
  DateTime? _readerQuietAt;
  bool _socketSoftDisconnected = false;
  DateTime? _backgroundedAt;

  Map<String, Map<String, dynamic>> _progressMap = {};
  final Map<String, double> _localProgressOverrides = {};
  final Set<String> _resetItems = {};

  /// Marked finished on this device since the app started, by reaching the
  /// end or by hand.
  final Set<String> _finishedHere = {};

  Set<String> _manualAbsorbAdds = {};
  Set<String> _finishedManualAbsorbAdds = {};
  Set<String> _manualAbsorbRemoves = {};
  List<String> _absorbingBookIds = [];
  Map<String, Map<String, dynamic>> _absorbingItemCache = {};
  int _queueDownloadPlanGeneration = 0;
  String? _lastFinishedItemId;
  // A just-arrived subscribed-podcast episode the user asked to land at the top
  // of the queue. The absorbing screen's "keep last-finished/playing on top"
  // pins yield to this so a "beginning" episode actually stays first. Persisted
  // so it survives an app kill; cleared once the user plays or reorders.
  String? _freshQueuedFrontKey;
  final Set<String> _locallyFinishedItems = {};

  StreamSubscription? _connectivitySub;
  Timer? _connectivityDebounce;
  bool _listeningToDownloads = false;
  String? _lastAuthKey;
  bool? _lastUseLocalServer;

  final Map<String, Set<String>> _knownEpisodeIds = {};

  List<dynamic> get libraries => _libraries;
  String? get selectedLibraryId => _selectedLibraryId;
  List<dynamic> get personalizedSections => _personalizedSections;
  List<dynamic> get series => _series;
  bool get isLoading => _isLoading;
  bool get isLoadingSeries => _isLoadingSeries;
  String? get errorMessage => _errorMessage;
  List<dynamic> get playlists => _playlists;
  bool get isLoadingPlaylists => _isLoadingPlaylists;
  List<dynamic> get collections => _collections;
  bool get isLoadingCollections => _isLoadingCollections;
  List<String> get sectionOrder => _sectionOrder;
  Set<String> get hiddenSectionIds => _hiddenSectionIds;
  bool get isOffline => _manualOffline || _networkOffline || _signedOut;
  bool get isManualOffline => _manualOffline;
  bool get isReconnecting => _isReconnecting;
  Set<String> get manualAbsorbAdds => _manualAbsorbAdds;
  Set<String> get manualAbsorbRemoves => _manualAbsorbRemoves;
  List<String> get absorbingBookIds => _absorbingBookIds;
  Map<String, Map<String, dynamic>> get absorbingItemCache =>
      _absorbingItemCache;

  /// The library an item belongs to, as far as this phone knows: the card
  /// cache, then download metadata, then whatever is playing.
  String? libraryIdOf(String itemId, {String? episodeId}) {
    final key = episodeId != null ? '$itemId-$episodeId' : itemId;
    final cached = _absorbingItemCache[key]?['libraryId'] as String? ??
        _absorbingItemCache[itemId]?['libraryId'] as String?;
    if (cached != null && cached.isNotEmpty) return cached;
    final downloaded = DownloadService().getInfo(key).libraryId;
    if (downloaded != null && downloaded.isNotEmpty) return downloaded;
    final player = AudioPlayerService();
    if (player.currentItemId == itemId) return player.currentLibraryId;
    return null;
  }
  String? get freshQueuedFrontKey => _freshQueuedFrontKey;

  Map<String, dynamic>? get selectedLibrary {
    if (_selectedLibraryId == null) return null;
    try {
      return _libraries.firstWhere(
        (l) => l['id'] == _selectedLibraryId,
      ) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  /// Whether this account can see any podcast library at all.
  bool get hasPodcastLibrary => _libraries.any((l) =>
      l is Map && (l['mediaType'] as String? ?? 'book') == 'podcast');

  bool get isPodcastLibrary {
    final lib = selectedLibrary;
    if (lib == null) return false;
    return (lib['mediaType'] as String? ?? 'book') == 'podcast';
  }

  /// Whether one item is a podcast, from the item itself. The selected
  /// library is the wrong thing to ask when a list mixes types or was
  /// reached from elsewhere: with the unified library a podcast playing
  /// made a series list open its books as podcasts.
  bool isPodcastItem(Map<String, dynamic>? item) {
    final t = item?['mediaType'] as String?;
    if (t != null) return t == 'podcast';
    final media = item?['media'] as Map<String, dynamic>?;
    if (media != null) {
      if (media['episodes'] != null) return true;
      if (media['numTracks'] != null || media['audioFiles'] != null) {
        return false;
      }
    }
    return isPodcastLibrary;
  }

  String get selectedMediaType {
    final lib = selectedLibrary;
    if (lib == null) return 'book';
    return lib['mediaType'] as String? ?? 'book';
  }

  int get finishedCount =>
      _progressMap.values.where((p) => p['isFinished'] == true).length;

  int get finishedBooksCount => _progressMap.values.where((p) {
        if (p['isFinished'] != true) return false;
        final ep = p['episodeId'];
        return ep == null || (ep is String && ep.isEmpty);
      }).length;

  int get finishedEpisodesCount => _progressMap.values.where((p) {
        if (p['isFinished'] != true) return false;
        final ep = p['episodeId'];
        return ep is String && ep.isNotEmpty;
      }).length;

  int get finishedBooksThisYearCount {
    final year = DateTime.now().year;
    var count = 0;
    for (final p in _progressMap.values) {
      if (p['isFinished'] != true) continue;
      final ep = p['episodeId'];
      if (ep is String && ep.isNotEmpty) continue;
      final id = p['libraryItemId'];
      if (id is String && _yearHiddenIds.contains(id)) continue;
      final raw = p['finishedAt'];
      if (raw is! num) continue;
      final dt = DateTime.fromMillisecondsSinceEpoch(raw.toInt());
      if (dt.year == year) count++;
    }
    return count;
  }

  /// IDs of books finished this year, newest-first (by finishedAt).
  /// Podcasts are excluded. Used by the stats-screen detail sheet to load
  /// full item data on demand.
  List<String> get finishedBooksThisYearIds {
    final year = DateTime.now().year;
    final entries = <MapEntry<String, int>>[];
    for (final p in _progressMap.values) {
      if (p['isFinished'] != true) continue;
      final ep = p['episodeId'];
      if (ep is String && ep.isNotEmpty) continue;
      final raw = p['finishedAt'];
      if (raw is! num) continue;
      final ts = raw.toInt();
      final dt = DateTime.fromMillisecondsSinceEpoch(ts);
      if (dt.year != year) continue;
      final id = p['libraryItemId'] as String?;
      if (id == null) continue;
      if (_yearHiddenIds.contains(id)) continue;
      entries.add(MapEntry(id, ts));
    }
    entries.sort((a, b) => b.value.compareTo(a.value));
    return entries.map((e) => e.key).toList();
  }

  /// Book ids the user hid from the local "finished this year" list.
  Set<String> get yearHiddenIds => _yearHiddenIds;

  int get finishedEpisodesThisYearCount {
    final year = DateTime.now().year;
    var count = 0;
    for (final p in _progressMap.values) {
      if (p['isFinished'] != true) continue;
      final ep = p['episodeId'];
      if (ep is! String || ep.isEmpty) continue;
      final raw = p['finishedAt'];
      if (raw is! num) continue;
      final dt = DateTime.fromMillisecondsSinceEpoch(raw.toInt());
      if (dt.year == year) count++;
    }
    return count;
  }

  Map<String, String> get mediaHeaders => _api?.mediaHeaders ?? {};

  Map<String, dynamic>? getSeriesBooksCache(String seriesId) =>
      _seriesBooksCache[seriesId];

  void setSeriesBooksCache(String seriesId, List<dynamic> books, int total) {
    _seriesBooksCache[seriesId] = {'books': books, 'total': total};
  }

  Map<String, dynamic>? getSubSeriesCache(String seriesId) =>
      _subSeriesCache[seriesId];

  void setSubSeriesCache(String seriesId, List<Map<String, dynamic>> subSeries, Set<String> assignedIds) {
    _subSeriesCache[seriesId] = {'subSeries': subSeries, 'assignedIds': assignedIds};
  }

  Map<String, dynamic>? getSeriesTabCache(String key) =>
      _seriesTabCache[key];

  void setSeriesTabCache(
      String key, List<Map<String, dynamic>> items, int total) {
    _seriesTabCache[key] = {'items': items, 'total': total};
  }

  void clearSeriesTabCache() => _seriesTabCache.clear();

  // Monotonic: only ever advances. A slow/stale personalized load that carries
  // a pre-change snapshot must not write an older timestamp over a newer one, or
  // it would mask a server change (e.g. an ebook file just added) from widgets
  // watching the tick.
  void registerUpdatedAt(String id, int ts) {
    final cur = _itemUpdatedAt[id];
    if (cur == null || ts > cur) {
      _itemUpdatedAt[id] = ts;
      // The home screen widget shows the playing book's cover.
      if (cur != null && AudioPlayerService().currentItemId == id) HomeWidgetService().republishToWatch();
    }
    if (DownloadService().isDownloaded(id)) unawaited(_refreshSavedCover(id, ts));
  }

  /// A downloaded book shows its saved cover in Android Auto, on the watch
  /// and in the playback notification; this keeps that copy current when the
  /// cover changes on the server.
  Future<void> _refreshSavedCover(String id, int ts) async {
    final api = _api;
    if (api == null || AppPlatform.lacksDownloads) return;
    if (!await DownloadService().refreshCoverIfStale(api, id, ts)) return;
    AndroidAutoService.notifyItemUpdated(id, DateTime.now().millisecondsSinceEpoch);
    AudioPlayerService().refreshArtwork(id);
    HomeWidgetService().republishToWatch();
  }
  /// Per-item "last changed on the server" tick, bumped on every socket
  /// item_updated. Widgets watch this to re-fetch when an item changes (e.g. an
  /// ebook file added to a book) without an app restart.
  int? itemUpdatedAt(String id) => _itemUpdatedAt[id];

  void registerHasCover(String id, bool hasCover) {
    if (hasCover) {
      _itemsWithoutCover.remove(id);
    } else {
      _itemsWithoutCover.add(id);
    }
  }

  bool _isLikelyNetworkError(Object error) {
    return error is SocketException ||
        error is TimeoutException ||
        error is HandshakeException ||
        error is HttpException;
  }

  static final _leadingNumber = RegExp(r'^[\d.]+');

  static double? _parseSequence(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    final match = _leadingNumber.firstMatch(raw.trim());
    if (match == null) return null;
    return double.tryParse(match.group(0)!);
  }

  static (String?, double?) _extractSeries(Map<String, dynamic> item) {
    final media = item['media'] as Map<String, dynamic>? ?? {};
    final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
    final seriesRaw = metadata['series'];
    if (seriesRaw is List) {
      for (final s in seriesRaw) {
        if (s is Map<String, dynamic>) {
          final id = s['id'] as String?;
          final seq = _parseSequence((s['sequence'] ?? '').toString());
          if (id != null && seq != null) return (id, seq);
        }
      }
    } else if (seriesRaw is Map<String, dynamic>) {
      final id = seriesRaw['id'] as String?;
      final seq = _parseSequence((seriesRaw['sequence'] ?? '').toString());
      if (id != null && seq != null) return (id, seq);
    }
    return (null, null);
  }

  /// Every series [item] is in, numbered or not.
  static Set<String> _seriesIdsOf(Map<String, dynamic> item) {
    final media = item['media'];
    final metadata = media is Map ? media['metadata'] : null;
    final raw = metadata is Map ? metadata['series'] : null;
    return {
      for (final s in raw is List ? raw : [raw])
        if (s is Map && s['id'] is String) s['id'] as String,
    };
  }

  Map<String, dynamic>? _itemDataWithSeries(String itemId) {
    final cached = _absorbingItemCache[itemId];
    if (cached != null) {
      final (sid, _) = _extractSeries(cached);
      if (sid != null) return cached;
    }
    final dl = DownloadService().getInfo(itemId);
    if (dl.sessionData == null) return cached;
    try {
      final session = jsonDecode(dl.sessionData!) as Map<String, dynamic>;
      final libItem = session['libraryItem'] as Map<String, dynamic>?;
      if (libItem != null) {
        final (sid, _) = _extractSeries(libItem);
        if (sid != null) return libItem;
      }
    } catch (_) {}
    return cached;
  }

  void _showRollingToast(String message, {IconData? icon}) {
    showNavigatorOverlayToast(
      rootNavigatorKey.currentState,
      message,
      icon: icon,
    );
  }

  /// Look up [AppLocalizations] via the root navigator. Returns null if no
  /// context is mounted (e.g. very early startup); callers should provide
  /// English fallbacks.
  AppLocalizations? _l() {
    final ctx = rootNavigatorKey.currentContext;
    return ctx != null ? AppLocalizations.of(ctx) : null;
  }

  String? getCoverUrl(String? itemId, {int width = 400}) {
    if (itemId == null) return null;

    final isCompositeKey = itemId.length > 36;
    final apiItemId = isCompositeKey ? itemId.substring(0, 36) : itemId;

    final online = _api != null && !isOffline;

    // A local metadata override cover wins over the server cover so the
    // chosen art shows everywhere (grid, absorbing card), not just the
    // book sheet. Asked first: a book with no cover of its own is the one
    // most likely to have been given one here.
    final overrides = MetadataOverrideService();
    final overrideCover =
        online ? overrides.coverUrlFor(itemId) : overrides.coverFileFor(itemId);
    if (overrideCover != null) return overrideCover;

    if (online && itemId.length > 37) {
      final own = _api!.episodeCoverUrl(apiItemId, itemId.substring(37));
      if (own != null) return own;
    }

    if (_itemsWithoutCover.contains(apiItemId)) return null;

    if (online) {
      final ts = _itemUpdatedAt[apiItemId];
      return _api!.getCoverUrl(apiItemId, width: width, updatedAt: ts);
    }

    final dl = DownloadService().getInfo(itemId);
    if (dl.localCoverPath != null) {
      return dl.localCoverPath;
    }
    final kept = DownloadService().keptEbook(itemId);
    if (kept?.localCoverPath != null) return kept!.localCoverPath;

    if (dl.status == DownloadStatus.none || isCompositeKey) {
      final saved = DownloadService()
          .downloadedItems
          .where((d) =>
              d.itemId.startsWith('$apiItemId-') && d.localCoverPath != null);
      // An episode saved with a picture of its own does not stand in for the show.
      final match = saved
              .where((d) => _api?.episodeCoverUrl(apiItemId, d.itemId.substring(apiItemId.length + 1)) == null)
              .firstOrNull ??
          saved.firstOrNull;
      if (match?.localCoverPath != null) {
        return match!.localCoverPath;
      }
    }

    if (_api != null) return _api!.getCoverUrl(apiItemId, width: width);
    return dl.coverUrl;
  }
}
