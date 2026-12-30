part of 'api_service.dart';

/// Podcasts on BookOrbit, which has none of its own. An Absorb companion
/// beside the server keeps them and answers at Audiobookshelf's own paths
/// and in its shapes, so a podcast request is handed on as it came.
extension _BoPodcasts on BookOrbitApiService {
  static final _showId = RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$');

  /// The companion each server address found podcasts at.
  static final Map<String, Uri> _bases = {};

  static const _knownKey = 'companion_podcast_shows';
  static final Set<String> _known = {};

  static Future<void> _loadKnown() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _known.addAll(prefs.getStringList(_knownKey) ?? const []);
      _episodeArt.addAll(prefs.getStringList(_artKey) ?? const []);
      _artLoaded = true;
    } catch (e) {
      debugPrint('[Podcasts] known shows: $e');
    }
  }

  static void _noteShow(String id) {
    if (!_known.add(id)) return;
    final keep = _known.length > 500 ? _known.skip(_known.length - 500).toList() : _known.toList();
    SharedPreferences.getInstance()
        .then((prefs) => prefs.setStringList(_knownKey, keep))
        .catchError((Object e) {
      debugPrint('[Podcasts] saving known shows: $e');
      return false;
    });
  }

  static const _artKey = 'companion_episode_art';

  /// Episodes, as "<show>/<episode>", that have a picture of their own.
  static final Set<String> _episodeArt = {};

  /// Whether the saved list has been read in, so a save never drops it.
  static bool _artLoaded = false;

  /// Notes which episodes in a companion reply have a picture of their own.
  static void _noteEpisodeArt(http.Response r) {
    if (r.statusCode != 200) return;
    final text = utf8.decode(r.bodyBytes, allowMalformed: true);
    if (!text.contains('"podcastId"') || !text.contains('"audioTrack"')) return;
    Object? j;
    try {
      j = jsonDecode(text);
    } catch (_) {
      return;
    }
    var changed = false;
    final gone = <String>{};
    void walk(Object? v) {
      if (v is List) {
        for (final e in v) {
          walk(e);
        }
      } else if (v is Map) {
        final show = v['podcastId'];
        final id = v['id'];
        if (show is String && id is String && v.containsKey('audioTrack')) {
          final key = '$show/$id';
          final cover = v['coverPath'];
          if (cover is String && cover.isNotEmpty) {
            changed |= _episodeArt.add(key);
          } else {
            gone.add(key);
            changed |= _episodeArt.remove(key);
          }
          return;
        }
        for (final e in v.values) {
          if (e is Map || e is List) walk(e);
        }
      }
    }
    walk(j);
    if (!changed && (_artLoaded || gone.isEmpty)) return;
    SharedPreferences.getInstance().then((prefs) {
      if (!_artLoaded) {
        final fresh = _episodeArt.toList();
        _episodeArt
          ..clear()
          ..addAll(prefs.getStringList(_artKey) ?? const [])
          ..removeAll(gone)
          ..addAll(fresh);
        _artLoaded = true;
      }
      while (_episodeArt.length > 3000) {
        _episodeArt.remove(_episodeArt.first);
      }
      return prefs.setStringList(_artKey, _episodeArt.toList());
    }).catchError((Object e) {
      debugPrint('[Podcasts] saving episode art: $e');
      return false;
    });
  }

  String? _episodeCoverUrl(String showId, String episodeId) {
    if (episodeId.isEmpty || !_episodeArt.contains('$showId/$episodeId')) return null;
    return _podcastBaseNow().resolve('podcasts/media/cover/$showId/${Uri.encodeComponent(episodeId)}').toString();
  }

  /// A link of its own for each show's downloads, so one that waits for
  /// Wi-Fi still works after the sign-in it was queued with runs out. Kept
  /// per signed-in account, since a link carries who asked for it.
  static final _downloadLinksOf = Expando<Map<String, String>>();
  Map<String, String> get _downloadLinks => _downloadLinksOf[this] ??= {};

  /// The podcast places last read, kept for when the companion does not
  /// answer, so they do not vanish from the app until the next try.
  static final _lastProgressOf = Expando<List<Map<String, dynamic>>>();

  /// BookOrbit's own ids are numbers, so a show's is told apart by its form.
  static bool isShow(String id) => _showId.hasMatch(id);

  static bool isEpisodeKey(String key) => key.length > 37 && isShow(key.substring(0, 36));

  Future<Uri?> _podcastBase() async {
    for (final url in {_cleanBaseUrl, if (mainServerUrl != null && mainServerUrl!.isNotEmpty) mainServerUrl!}) {
      final info = await CompanionService.instance.find(url, headers: customHeaders);
      if (info != null && info.hasPodcasts) {
        _bases[_cleanBaseUrl] = info.base;
        return info.base;
      }
      // It answered without podcasts: they are turned off.
      if (info != null) _bases.remove(_cleanBaseUrl);
    }
    return null;
  }

  /// Podcasts were found here before and the companion is not answering now,
  /// as opposed to them being turned off.
  bool get _podcastsUnreachable => _bases.containsKey(_cleanBaseUrl);

  /// For addresses made on the spot, such as a cover's: the companion last
  /// found, or where one would be.
  Uri _podcastBaseNow() =>
      _bases[_cleanBaseUrl] ??
      CompanionService.baseFor(mainServerUrl ?? _cleanBaseUrl) ??
      Uri.parse('$_cleanBaseUrl/absorb/companion/');

  String _podcastCoverUrl(String showId, int? updatedAt) => _podcastBaseNow()
      .resolve('podcasts/media/cover/$showId')
      .replace(query: updatedAt == null ? null : 'ts=$updatedAt')
      .toString();

  String _podcastFileUrl(String showId, String episodeId) {
    final link = _downloadLinks[showId];
    final tail = link == null ? '' : '/$link';
    return _podcastBaseNow().resolve('podcasts/media/file/$showId/${Uri.encodeComponent(episodeId)}$tail').toString();
  }

  Future<void> _preparePodcastDownload(String showId) async {
    await _ensureFreshAccessToken();
    try {
      final j = await _podcastJson('GET', 'api/items/$showId/download-link', timeout: const Duration(seconds: 10));
      final token = j is Map ? j['token'] : null;
      if (token is String && token.isNotEmpty) {
        _downloadLinks[showId] = token;
      } else {
        _downloadLinks.remove(showId);
      }
    } catch (e) {
      _downloadLinks.remove(showId);
      debugPrint('[Podcasts] no download link for $showId: ${e.runtimeType}');
    }
  }

  /// Shows removed from a selection in the Podcasts library. 200 when all
  /// went, otherwise the first other answer.
  Future<int> _podcastDeleteShows(List<String> shows, {required bool hard}) async {
    var status = 200;
    for (final id in shows) {
      try {
        final r = await _podcastSend('DELETE', 'api/items/$id', query: {'hard': hard ? '1' : '0'});
        if (r.statusCode != 200 && status == 200) status = r.statusCode;
      } catch (e) {
        debugPrint('[Podcasts] delete $id: ${e.runtimeType}');
        if (status == 200) status = 0;
      }
    }
    return status;
  }

  /// A show marked finished marks each of its downloaded episodes.
  Future<bool> _podcastShowsFinished(List<String> shows, {required bool isFinished}) async {
    var ok = true;
    for (final id in shows) {
      try {
        final item = await _podcastJson('GET', 'api/items/$id', timeout: const Duration(seconds: 10));
        final media = item is Map ? item['media'] : null;
        final episodes = media is Map ? media['episodes'] : null;
        if (episodes is! List) {
          ok = false;
          continue;
        }
        for (final ep in episodes) {
          final epId = ep is Map ? ep['id'] : null;
          if (epId is! String) continue;
          final r = await _podcastSend('PATCH', 'api/me/progress/$id/${Uri.encodeComponent(epId)}',
              body: jsonEncode({'isFinished': isFinished}));
          if (r.statusCode != 200) ok = false;
        }
      } catch (e) {
        debugPrint('[Podcasts] finish $id: ${e.runtimeType}');
        ok = false;
      }
    }
    return ok;
  }

  Future<bool> _podcastProgressDate(String key, Map<String, dynamic> body) async {
    try {
      final r = await _podcastSend('PATCH',
          'api/me/progress/${key.substring(0, 36)}/${Uri.encodeComponent(key.substring(37))}',
          body: jsonEncode(body));
      return r.statusCode == 200;
    } catch (e) {
      debugPrint('[Podcasts] progress date error: $e');
      return false;
    }
  }

  Future<http.Response> _podcastSend(
    String method,
    String path, {
    Map<String, String>? query,
    String? body,
    Duration timeout = const Duration(seconds: 45),
  }) async {
    final base = await _podcastBase();
    if (base == null) {
      // Thrown like a network failure, so what is waiting to be sent stays.
      if (_podcastsUnreachable) throw http.ClientException('The Absorb companion did not answer');
      return BookOrbitApiService._status(404, 'Podcasts are not turned on for this server');
    }
    var uri = base.resolve('podcasts/$path');
    if (query != null && query.isNotEmpty) uri = uri.replace(queryParameters: query);
    await _ensureFreshAccessToken();
    Future<http.Response> send() async {
      final req = http.Request(method, uri)..headers.addAll(mediaHeaders);
      if (body != null) {
        req.headers['content-type'] = 'application/json';
        req.body = body;
      }
      final client = _httpClient ?? http.Client();
      try {
        final streamed = await client.send(req).timeout(timeout);
        return await http.Response.fromStream(streamed).timeout(timeout);
      } finally {
        if (_httpClient == null) client.close();
      }
    }

    var r = await send();
    if (r.statusCode == 401 && !_isLegacyToken) {
      final outcome = await _refreshAccessToken();
      if (outcome == _RefreshOutcome.refreshed) r = await send();
      if (outcome == _RefreshOutcome.rejected) onAuthExpired?.call();
    }
    CompanionService.instance.noteResponse(base, mediaHeaders, method, r);
    if (r.statusCode != 200) debugPrint('[Podcasts] $method $path -> ${r.statusCode}');
    if (method == 'GET') _noteEpisodeArt(r);
    return r;
  }

  Future<Object?> _podcastJson(String method, String path, {String? body, Duration? timeout}) async {
    final r = await _podcastSend(method, path, body: body, timeout: timeout ?? const Duration(seconds: 45));
    if (r.statusCode != 200) return null;
    return jsonDecode(utf8.decode(r.bodyBytes));
  }

  /// The podcasts library, for the people the admin shared it with.
  Future<List<Map<String, dynamic>>> _podcastLibraries() async {
    try {
      final j = await _podcastJson('GET', 'api/libraries', timeout: const Duration(seconds: 8));
      final list = j is Map ? j['libraries'] : null;
      return _lastLibrariesOf[this] = list is List ? list.whereType<Map<String, dynamic>>().toList() : const [];
    } catch (e) {
      // The companion not answering for a moment keeps the library listed.
      debugPrint('[Podcasts] libraries: ${e.runtimeType}');
      return _lastLibrariesOf[this] ?? const [];
    }
  }

  static final _lastLibrariesOf = Expando<List<Map<String, dynamic>>>();

  Future<List<Map<String, dynamic>>> _podcastProgress() async {
    final kept = _lastProgressOf[this] ?? const <Map<String, dynamic>>[];
    try {
      if (await _podcastBase() == null) return _podcastsUnreachable ? kept : const [];
      final r = await _podcastSend('GET', 'api/me/progress', timeout: const Duration(seconds: 8));
      // Not shared with this account: there is nothing of theirs to show.
      if (r.statusCode == 403) return _lastProgressOf[this] = const [];
      if (r.statusCode != 200) return kept;
      final j = jsonDecode(utf8.decode(r.bodyBytes));
      final list = j is Map ? j['mediaProgress'] : null;
      if (list is! List) return kept;
      return _lastProgressOf[this] = list.whereType<Map<String, dynamic>>().toList();
    } catch (e) {
      debugPrint('[Podcasts] progress: ${e.runtimeType}');
      return kept;
    }
  }

  /// A play session, its stream given the companion's full address: the
  /// player sends no sign-in, and the stream carries a token of its own.
  Future<http.Response> _podcastPlay(String showId, String episodeId) async {
    final r = await _podcastSend('POST', 'api/items/$showId/play/${Uri.encodeComponent(episodeId)}', body: '{}');
    if (r.statusCode != 200) return r;
    final session = jsonDecode(utf8.decode(r.bodyBytes));
    if (session is! Map<String, dynamic>) return BookOrbitApiService._status(502, 'The companion sent no session');
    final base = _bases[_cleanBaseUrl];
    for (final track in (session['audioTracks'] as List<dynamic>? ?? const []).whereType<Map<String, dynamic>>()) {
      final url = '${track['contentUrl'] ?? ''}';
      if (base != null && url.isNotEmpty && !Uri.parse(url).hasScheme) {
        track['contentUrl'] = base.resolve(url).toString();
      }
    }
    return BookOrbitApiService._json(session);
  }

  Future<Map<String, dynamic>?> _podcastSession(String showId, String episodeId) async {
    final r = await _podcastPlay(showId, episodeId);
    if (r.statusCode != 200) return null;
    final j = jsonDecode(utf8.decode(r.bodyBytes));
    return j is Map<String, dynamic> ? j : null;
  }

  /// Offline listens: the episodes of shows kept by the companion go there,
  /// the rest stay with BookOrbit. A refusal drops those sessions; a
  /// companion that cannot be reached fails the batch so it is tried again.
  Future<List<Map<String, dynamic>>> _podcastLocalSessions(List<Map<String, dynamic>> sessions) async {
    if (sessions.isEmpty) return const [];
    final r = await _podcastSend('POST', 'api/session/local-all', body: jsonEncode({'sessions': sessions}));
    // The companion restarting: the whole batch waits for the next try.
    if (r.statusCode >= 500) throw http.ClientException('The companion answered ${r.statusCode}');
    if (r.statusCode == 200) {
      final j = jsonDecode(utf8.decode(r.bodyBytes));
      final results = j is Map ? j['results'] : null;
      if (results is List) return results.whereType<Map<String, dynamic>>().toList();
    }
    return [for (final s in sessions) {'id': s['id'], 'success': false}];
  }

  /// Whether this person's podcast listening is kept and counted in stats.
  /// Null when the companion has no podcasts here or cannot be reached.
  Future<bool?> _podcastListeningRecorded() async {
    try {
      final r = await _podcastSend('GET', 'api/me/listening');
      if (r.statusCode != 200) return null;
      final j = jsonDecode(utf8.decode(r.bodyBytes));
      return j is Map && j['record'] == true;
    } catch (_) {
      return null;
    }
  }

  Future<bool> _setPodcastListeningRecorded(bool on) async {
    try {
      final r = await _podcastSend('PATCH', 'api/me/listening', body: jsonEncode({'record': on}));
      return r.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  /// Podcast listening the companion keeps, under `me/<path>`, with days as
  /// this device's clock has them. Null when there is none to be had.
  Future<Map<String, dynamic>?> _podcastListening(String path, {Map<String, String> query = const {}}) async {
    try {
      final r = await _podcastSend('GET', 'api/me/$path',
          query: {...query, 'tz': '${DateTime.now().timeZoneOffset.inMinutes}'});
      if (r.statusCode != 200) return null;
      final j = jsonDecode(utf8.decode(r.bodyBytes));
      return j is Map<String, dynamic> ? j : null;
    } catch (_) {
      return null;
    }
  }

  /// Every episode bookmark the companion keeps for this person, keyed by
  /// the episode's own "<show>-<episode>" item, the way the app keeps them.
  Future<List<Map<String, dynamic>>> _podcastBookmarks() async {
    try {
      final r = await _podcastSend('GET', 'api/me/bookmarks');
      if (r.statusCode != 200) return const [];
      final j = jsonDecode(utf8.decode(r.bodyBytes));
      return j is Map ? ((j['bookmarks'] as List?) ?? const []).whereType<Map<String, dynamic>>().toList() : const [];
    } catch (_) {
      return const [];
    }
  }

  static bool isPodcastSession(Map<String, dynamic> session) =>
      session['episodeId'] != null && isShow('${session['libraryItemId'] ?? ''}');

  /// The podcast part of a request, handed to the companion. Null when the
  /// request is not about podcasts.
  Future<http.Response?> _routePodcasts(String method, List<String> s, Map<String, String> q, Object? raw) async {
    final n = s.length;
    String at(int i) => i < n ? s[i] : '';
    final body = raw is String && raw.isNotEmpty ? raw : null;
    Future<http.Response> forward() =>
        _podcastSend(method, s.map(Uri.encodeComponent).join('/'), query: q, body: body);

    switch (at(1)) {
      case 'libraries':
        return at(2) == ApiService.companionPodcastLibraryId ? forward() : null;
      case 'items':
        if (n < 3 || !isShow(at(2))) return null;
        if (n == 5 && at(3) == 'play' && method == 'POST') {
          final r = await _podcastPlay(at(2), at(4));
          if (r.statusCode == 200) _noteShow(at(2));
          return r;
        }
        final r = await forward();
        if (r.statusCode == 200 && method == 'GET') _noteShow(at(2));
        return r;
      case 'podcasts':
        return forward();
      case 'search':
        return at(2) == 'podcast' ? forward() : null;
      case 'me':
        // One episode's listening history.
        if (at(2) == 'item' && at(3) == 'listening-sessions' && n == 6 && isShow(at(4))) {
          return _podcastSend(method, s.map(Uri.encodeComponent).join('/'),
              query: {...q, 'tz': '${DateTime.now().timeZoneOffset.inMinutes}'});
        }
        // Episode bookmarks: BookOrbit has no place for them, the companion does.
        String episodePath(String key) => '${key.substring(0, 36)}/${Uri.encodeComponent(key.substring(37))}';
        if (at(2) == 'bookmarks' && n == 4 && isEpisodeKey(at(3))) {
          return _podcastSend(method, 'api/me/bookmarks/${episodePath(at(3))}');
        }
        if (at(2) == 'item' && at(4) == 'bookmark' && isEpisodeKey(at(3)) && (n == 5 || n == 6)) {
          final time = n == 6 ? '/${Uri.encodeComponent(at(5))}' : '';
          return _podcastSend(method, 'api/me/bookmarks/${episodePath(at(3))}$time', body: body);
        }
        if (at(2) != 'progress') return null;
        if (n == 5 && isShow(at(3))) return forward();
        // A show itself has no place of its own, only its episodes do.
        if (n == 4 && isShow(at(3))) return http.Response('{}', 404);
        if (n == 4 && isEpisodeKey(at(3))) {
          return _podcastSend(method,
              'api/me/progress/${at(3).substring(0, 36)}/${Uri.encodeComponent(at(3).substring(37))}',
              query: q, body: body);
        }
        if (n >= 4 && at(3).startsWith('podcast-')) return forward();
        return null;
      case 'session':
        if (n == 4 && at(2).startsWith('podcast-session-')) return forward();
        if (n == 3 && at(2) == 'local' && body != null) {
          try {
            final j = jsonDecode(body);
            if (j is Map<String, dynamic> && isPodcastSession(j)) return await forward();
          } catch (_) {}
        }
        return null;
    }
    return null;
  }
}
