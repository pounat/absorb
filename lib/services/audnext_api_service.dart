part of 'api_service.dart';

/// Inherited ABS-only features have no route on an Audnext site. In
/// particular, never send an account reference as a bearer to those paths.
class _UnsupportedRoutes extends http.BaseClient {
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async =>
      http.StreamedResponse(const Stream.empty(), 501);
}

class AudnextApiService extends ApiService {
  static AudnextApiService? _active;
  final AudnextClient client;
  late final downloads = AudnextDownloads(
    client,
    queue,
    android: AppPlatform.isAndroid,
  );
  static AudnextDownloads? get currentDownloads =>
      _active?.client.closed == false ? _active?.downloads : null;
  final _offlineSources = <String, OfflineSource>{};
  Future<void> retryPending() async {
    if (client.closed || await client.offline) return;
    await Future.wait([
      queue.retry(),
      for (final id in _offlineSources.values.map((s) => s.book.id).toSet())
        downloads.revalidate(id),
    ]);
  }

  bool canRead(String? id) => _offlineSources[id]?.valid ?? true;
  late final catalog = AudnextCatalog(client, completion: queue.completion);
  late final media = AudnextMedia(
    client,
    catalog.cover,
    localCover: (id) => downloads.books[id]?.coverPath,
  );
  late final bookmarks = AudnextBookmarks(client, (id) async {
    for (final recorder in _sessions.values) {
      if (recorder.session['item_id'] == id) return recorder.timeline;
    }
    final local = downloads.books[id];
    if (local != null && await client.offline) return local.timeline;
    return catalog.timeline(id);
  });

  // Audnext exposes bookmarks per item. Never infer deletions from an
  // empty, account-wide ABS bookmark list.
  @override
  Future<List<Json>?> getAllBookmarks() async => null;
  late final AudnextSync queue = AudnextSync(
    client,
    choosePosition: (info) async =>
        onConflict?.call({...info, 'title': catalog.title(info['item_id'])}),
  );
  Future<String?> Function(Json)? onConflict;
  final _sessions = <String, AudnextRecorder>{};
  final _renewals = <String, Timer>{};
  Future<void>? _starting;
  String? playbackError;

  AudnextApiService._(this.client)
    : super(
        baseUrl: client.origin,
        token: client.reference,
        httpClient: _UnsupportedRoutes(),
      );

  static AudnextApiService forLogin(
    String url,
    String reference,
    Map<String, String> headers,
    VoidCallback? expired,
  ) {
    final active = _active;
    if (active != null &&
        active.baseUrl == AudnextClient.siteOrigin(url) &&
        active.token == reference &&
        !active.client.closed) {
      if (expired != null) active.client.onExpired = expired;
      return active;
    }
    detach();
    return _active = AudnextApiService._(
      AudnextClient(
        url,
        reference,
        headers: headers,
        onExpired: expired,
        respectOffline: true,
      ),
    );
  }

  static void detach() {
    final old = _active;
    _active = null;
    if (old == null) return;
    for (final timer in old._renewals.values) {
      timer.cancel();
    }
    old.client.dispose();
    unawaited(old.media.close());
  }

  static Future<({bool ok, String? detail})> probe(
    String url,
    Map<String, String> headers,
  ) async {
    AudnextClient? api;
    try {
      api = AudnextClient(url, '', headers: headers);
      await api.site();
      return (ok: true, detail: null);
    } on AudnextError catch (e) {
      return (ok: false, detail: e.message);
    } catch (_) {
      return (
        ok: false,
        detail: 'Check the HTTPS site address and certificate.',
      );
    } finally {
      api?.dispose();
    }
  }

  static Future<(Json?, int)> signIn(
    String url,
    String username,
    String password,
    Map<String, String> headers, {
    String? telegramCode,
    Json? geetest,
  }) async {
    AudnextClient? api;
    try {
      api = await AudnextClient.signIn(
        serverUrl: url,
        username: username,
        password: password,
        headers: headers,
        telegramCode: telegramCode,
        geetest: geetest,
      );
      final me = await api.get('/me');
      final user = AudnextMapper.user(api.userId, me);
      user['accessToken'] = api.reference;
      return (<String, dynamic>{'user': user}, 200);
    } on AudnextError catch (e) {
      if (api != null) {
        try {
          await api.logout();
        } catch (_) {}
      }
      return (
        <String, dynamic>{
          'audnextError': e.reason == 'devices' ? 'DEVICE_LIMIT' : e.code,
          'message': e.message,
        },
        e.status,
      );
    } catch (_) {
      if (api != null) {
        try {
          await api.logout();
        } catch (_) {}
      }
      return (null, 0);
    } finally {
      api?.dispose();
    }
  }

  @override
  ServerBackend get backend => ServerBackend.audnext;
  @override
  String buildEbookUrl(String itemId, String ino) => '';
  @override
  String buildFileUrl(String itemId, String ino) => '';
  @override
  String getAuthorImageUrl(
    String authorId, {
    int width = 200,
    int? updatedAt,
  }) => '';
  @override
  Map<String, String> get mediaHeaders => const {};
  @override
  Map<String, String> get playbackSessionHeaders => const {};

  @override
  Future<void> ensureMediaReady() =>
      _starting ??= _prepare().whenComplete(() => _starting = null);

  bool get supportsTrackFavorites => client.rules?['track_favorites'] == true;

  Future<void> prepareLocal() async {
    await client.ready();
    await media.start();
    await queue.init();
    if (AppPlatform.isMobile) await downloads.init();
  }

  bool _initialized = false;
  Future<void> _prepare() async {
    await prepareLocal();
    if (_initialized || await client.offline) return;
    if (client.rules == null) await client.site();
    if (!_haveLimits) await getMe();
    _initialized = true;
    // A restored branch may advance the position in several batches.
    // Let a normal reconnect settle before home takes its first snapshot.
    // An offline site or a pending user choice must not block other books.
    await queue.retry().timeout(const Duration(seconds: 3), onTimeout: () {});
  }

  @override
  Future<bool> revokeServerSession({bool allDevices = false}) async {
    try {
      await client.logout();
      return true;
    } catch (_) {
      return false;
    } finally {
      if (identical(this, _active)) detach();
    }
  }

  bool _haveLimits = false;

  @override
  Future<Json?> getMe() async {
    final me = await client.get('/me');
    queue.limit = me['limits']?['sync_batch'] ?? 100;
    _haveLimits = true;
    return AudnextMapper.user(client.userId, me);
  }

  @override
  Future<Json?> authorize() async => {'user': await getMe()};

  @override
  Future<List<dynamic>> getLibraries() async {
    await ensureMediaReady();
    return catalog.libraries();
  }

  @override
  Future<List<dynamic>?> getPersonalizedView(
    String libraryId, {
    bool minified = true,
    List<String> include = const [],
    List<String>? shelves,
    int? limit,
  }) async {
    return catalog.home(libraryId, limit);
  }

  @override
  Future<Json?> getLibraryItems(
    String libraryId, {
    int page = 0,
    int limit = 20,
    String sort = 'addedAt',
    int desc = 1,
    String? filter,
    bool expanded = false,
    bool collapseSeries = false,
  }) async {
    try {
      return await catalog.browse(libraryId, page, limit, sort, filter);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<dynamic>> getLibraryCollections(String libraryId) async =>
      const [];

  @override
  Future<List<dynamic>> getLibraryPlaylists(String libraryId) async => const [];

  @override
  Future<Json?> getLibrarySeries(
    String libraryId, {
    int page = 0,
    int limit = 50,
    String sort = 'addedAt',
    int desc = 1,
  }) => _entities(libraryId, 'series', page, limit);

  @override
  Future<Json?> getLibraryAuthorsPage(
    String libraryId, {
    int page = 0,
    int limit = 100,
    String sort = 'name',
    int desc = 0,
  }) => _entities(libraryId, 'authors', page, limit);

  Future<Json?> _entities(
    String library,
    String kind,
    int page,
    int size,
  ) async {
    try {
      return await catalog.entities(library, kind, page, size);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<Json>> getLibraryAuthors(String libraryId) async =>
      rows((await _entities(libraryId, 'authors', 0, 0))?['results']);

  @override
  Future<List<String>> getLibraryNarrators(String libraryId) async {
    final page = await _entities(libraryId, 'narrators', 0, 0);
    return rows(page?['results']).map((e) => e['name'] as String).toList();
  }

  @override
  Future<Map<String, int>> getLibraryNarratorCounts(String libraryId) async {
    try {
      return {
        for (final n in await catalog.narrators(libraryId))
          n['name']: n['numBooks'],
      };
    } catch (_) {
      return {};
    }
  }

  @override
  Future<List<dynamic>> getBooksByNarrator(
    String libraryId,
    String narratorName, {
    int limit = 50,
  }) async {
    try {
      final matches = await catalog.entities(
        libraryId,
        'narrators',
        0,
        0,
        search: narratorName,
      );
      final match = rows(
        matches['results'],
      ).where((e) => e['name'] == narratorName).firstOrNull;
      if (match != null) {
        return await catalog.byEntity(
          libraryId,
          'narrator',
          match['id'],
          limit,
        );
      }
    } catch (_) {}
    return [];
  }

  @override
  Future<Json?> getAuthorById(String authorId, {String? libraryId}) async {
    try {
      return await catalog.entity(libraryId, 'author', authorId);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<dynamic>> getBooksByAuthor(
    String libraryId,
    String authorId, {
    int limit = 50,
  }) => _byEntity(libraryId, 'author', authorId, limit);

  @override
  Future<List<dynamic>> getBooksBySeries(
    String libraryId,
    String seriesId, {
    int limit = 50,
  }) => _byEntity(libraryId, 'series', seriesId, limit);

  @override
  Future<List<dynamic>> getAllBooksBySeries(
    String libraryId,
    String seriesId,
  ) => getBooksBySeries(libraryId, seriesId, limit: 0);

  Future<List<Json>> _byEntity(
    String libraryId,
    String kind,
    String id,
    int limit,
  ) async {
    try {
      return await catalog.byEntity(libraryId, kind, id, limit);
    } catch (_) {
      return [];
    }
  }

  @override
  Future<Json?> getSeries(
    String seriesId, {
    String? libraryId,
    void Function(List<dynamic>, int, {double? totalDuration})? onPageLoaded,
  }) async {
    try {
      final data = await catalog.entity(libraryId, 'series', seriesId);
      onPageLoaded?.call(data['books'], data['total']);
      return data;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<Json?> searchLibrary(
    String libraryId,
    String query, {
    int limit = 25,
  }) async {
    try {
      return await catalog.search(libraryId, query, limit);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<Json?> getLibraryItem(String itemId) async {
    try {
      return await catalog.detail(itemId);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<Json>> getLibraryItemsBatch(List<String> ids) =>
      catalog.batch(ids);

  @override
  String getCoverUrl(
    String itemId, {
    int? width = 400,
    int? updatedAt,
    String? coverSlot,
  }) => media.coverUrl(itemId, width, catalog.covers[itemId]);

  @override
  Future<Json?> getListeningStats() async {
    try {
      final zone = (await DeviceTimeZone.compare('UTC'))?.id ?? 'UTC';
      return await catalog.listening(zone);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<Json>?> getItemListeningSessions(
    String libraryItemId, {
    String? episodeId,
  }) async {
    try {
      return await catalog.history(libraryItemId);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<dynamic>> getMyItemListeningSessions(
    String itemId, {
    String? episodeId,
  }) async => await getItemListeningSessions(itemId) ?? [];

  @override
  Future<List<Json>?> getAllProgress() async {
    try {
      return await catalog.allProgress();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<Json?> getItemProgress(String itemId) async {
    try {
      return await catalog.getProgress(itemId);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<bool> updateProgress(
    String itemId, {
    required double currentTime,
    required double duration,
    bool? isFinished,
  }) async {
    // Position changes are ordered branch events. Completion has its own
    // revision and is the only supported standalone update.
    if (isFinished == null) return false;
    try {
      await catalog.complete(itemId, isFinished);
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> markFinished(String itemId, double duration) =>
      catalog.complete(itemId, true);

  @override
  Future<void> markNotFinished(
    String itemId, {
    required double currentTime,
    required double duration,
  }) => catalog.complete(itemId, false);

  @override
  Future<bool> resetProgress(
    String itemId,
    double duration, {
    String? progressId,
  }) async => false;

  @override
  Future<bool> removeItemFromContinueListening(String mediaProgressId) async {
    final revision = catalog.continuing[mediaProgressId];
    if (revision == null) return false;
    try {
      await client.request(
        'DELETE',
        '/me/recent/$mediaProgressId',
        query: {'shelf': 'in_progress', 'revision': '$revision'},
      );
      catalog.continuing.remove(mediaProgressId);
      return true;
    } catch (_) {
      return false;
    }
  }

  final shelfChanges = ValueNotifier<int>(0);

  Future<bool> favorite(String id, bool value) async {
    await client.request(value ? 'PUT' : 'DELETE', '/me/shelf/$id');
    shelfChanges.value++;
    return value;
  }

  AudnextRecorder? recorder(String? id) => _sessions[id];

  @override
  String buildTrackUrl(
    String contentUrl, {
    String? sessionId,
    int? trackIndex,
    int? playMethod,
  }) => contentUrl;

  @override
  Future<Json?> startPlaybackSession(
    String itemId, {
    String? episodeId,
    bool forceDirectPlay = false,
    bool forceTranscode = false,
    double? startOffset,
    bool offline = false,
  }) async {
    playbackError = null;
    String? id;
    try {
      await prepareLocal();
      offline = offline || await client.offline;
      if (!forceTranscode && downloads.books.containsKey(itemId)) {
        try {
          final copy = await downloads.open(itemId, offline: offline);
          final source = OfflineSource(downloads, copy.book);
          _offlineSources[source.id] = source;
          return _playback(source, copy.session, copy.book.info);
        } on AudnextError catch (error) {
          // Loss of download access alone need not forbid a live stream.
          if (offline || client.closed || error.status == 401) rethrow;
        }
      }
      if (offline) {
        playbackError = 'This book needs a network connection.';
        return null;
      }
      await ensureMediaReady();
      await queue.retry(itemId: itemId);
      final info = await client.get('/items/$itemId');
      if (info['availability'] != 'available' ||
          info['permissions']?['play'] != true) {
        playbackError = 'Playback is unavailable for this book or account.';
        return null;
      }
      // Read the independent completion revision while the site is reachable.
      unawaited(
        queue.completion.refresh(itemId).then<void>((_) {}, onError: (_) {}),
      );
      final data = await AudnextPlayback.create(
        client,
        info,
        android: AppPlatform.isAndroid,
        forceDirect: forceDirectPlay,
        convert: forceTranscode,
        startSeconds: startOffset,
      );
      final s = data['session'] as Json;
      id = s['session_id'];
      final source = AudnextPlayback(client, data);
      if (s['item_id'] != itemId ||
          s['media_version_id'] != info['media_version_id']) {
        throw const FormatException('Mismatched Audnext media version');
      }
      await source.prepare(data);
      await queue.open(s);
      _renew(s);
      return _playback(source, s, {...info, 'timeline': source.timeline});
    } on AudnextError catch (e) {
      playbackError = e.message;
    } catch (_) {
      playbackError = 'Could not start playback on Audnext.';
    }
    if (id != null) {
      media.release(id);
      try {
        await client.request('POST', '/playback/sessions/$id/close');
      } catch (_) {}
    }
    return null;
  }

  Json _playback(AudnextSource source, Json s, Json info) {
    final timeline = info['timeline'] as Json;
    final book = catalog.item(info);
    final id = source.id;
    final itemId = s['item_id'];
    final tracks = <Json>[
      for (final t in rows(timeline['tracks']))
        {
          'index': t['ordinal'],
          'duration': seconds(t['duration_ms']),
          'startOffset': seconds(t['offset_ms']),
          'title': t['label'],
          'mimeType': source.mime(t['track_id']),
          'contentUrl': media.trackUrl(source, t['track_id']),
        },
    ];
    _sessions[id] = AudnextRecorder(s, timeline, queue);
    return {
      'id': id,
      'libraryItemId': itemId,
      'libraryId': book['libraryId'],
      'libraryItem': book,
      'mediaType': 'book',
      'mediaMetadata': book['media']['metadata'],
      'audioTracks': tracks,
      'chapters': book['media']['chapters'],
      'duration': seconds(timeline['duration_ms']),
      'playMethod': 0,
      'currentTime': seconds(s['start_position']['book_ms']),
    };
  }

  void _renew(Json session, {bool retry = false}) {
    final id = session['session_id'] as String;
    final remaining = DateTime.parse(
      session['active_until'],
    ).difference(DateTime.now()).inSeconds;
    _renewals[id]?.cancel();
    _renewals[id] = Timer(
      Duration(seconds: retry ? 20 : math.max(5, remaining - 60)),
      () async {
        if (!_sessions.containsKey(id) || client.closed) return;
        try {
          final renewed = await client.request(
            'POST',
            '/playback/sessions/$id/renew',
            key: newId(),
          );
          if (_sessions.containsKey(id)) _renew(renewed);
        } catch (_) {
          if (_sessions.containsKey(id) && !client.closed)
            _renew(session, retry: true);
        }
      },
    );
  }

  @override
  Future<void> closePlaybackSession(String sessionId) async {
    _renewals.remove(sessionId)?.cancel();
    _offlineSources.remove(sessionId);
    media.release(sessionId);
    final recorder = _sessions.remove(sessionId);
    if (recorder != null) await queue.close(recorder.branch);
  }
}
