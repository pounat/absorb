import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../providers/auth_provider.dart';

/// What an Absorb companion says it can do.
class CompanionInfo {
  final Uri base;
  final int api;
  final Set<String> features;

  /// Null for an older companion that does not say.
  final String? version;

  const CompanionInfo({required this.base, required this.api, required this.features, this.version});

  bool get hasSync => features.contains('sync');
  bool get hasRatings => features.contains('ratings');
  bool get hasAnnouncements => features.contains('announcements');
  bool get hasRecommendations => features.contains('recommendations');
  bool get hasNotes => features.contains('notes');
  bool get hasReading => features.contains('reading');
  bool get hasSeries => features.contains('series');
  bool get hasPodcasts => features.contains('podcasts');
}

/// One service of the companion, as an admin of the server sees it.
class CompanionFeature {
  final String id;
  final bool on;

  /// False when the container's own settings leave this service out, so no
  /// choice made in the app can turn it on.
  final bool allowed;

  const CompanionFeature({required this.id, required this.on, required this.allowed});
}

/// Why the companion turned a sign-in away when it tried to change
/// something: a BookOrbit API key that can only read, or one it could not
/// check just now.
enum CompanionKeyRefusal { readOnly, unchecked }

/// A companion together with the address it was found through and the
/// sign-in to send it.
class CompanionSession {
  final String serverUrl;
  final Map<String, String> headers;
  final CompanionInfo info;

  const CompanionSession(this.serverUrl, this.headers, this.info);
}

/// Finds the Absorb companion: the small store that can run in its own
/// container, beside an Audiobookshelf or BookOrbit server, when whoever
/// hosts it turned it on. It always sits at `/absorb/companion/` on the
/// address the server is reached at, so there is nothing for anyone to type.
class CompanionService {
  static final CompanionService instance = CompanionService._();
  CompanionService._();

  @visibleForTesting
  static http.Client? testClient;

  @visibleForTesting
  static DateTime Function()? testNow;

  static DateTime _now() => testNow?.call() ?? DateTime.now();

  /// The header every companion answer carries. A plain 404 without it came
  /// from something else at that address.
  static const answerHeader = 'x-absorb-companion';

  static const _missingFor = Duration(minutes: 2);

  // A server that has said twice in a row that it has no companion is asked
  // far less often.
  static const _noneFor = Duration(minutes: 30);

  // An admin can switch a service on or off at any time, so what a companion
  // offers is asked again now and then.
  static const _foundFor = Duration(minutes: 3);

  final _found = <String, ({CompanionInfo info, DateTime at})>{};
  final _missing = <String, DateTime>{};
  final _saidNone = <String, int>{};
  final _everFound = <String>{};

  /// Asks again at the next look, for the moments a companion is most
  /// likely to have just appeared.
  void lookAgain() {
    _missing.clear();
    _saidNone.clear();
  }

  /// Moves when a companion is found to offer something different from the
  /// last time it was asked, so a page built on what it offers can catch up
  /// without the app being restarted.
  final ValueNotifier<int> offeringChanged = ValueNotifier(0);
  final _lastOffer = <String, String>{};

  // Kept per companion and sign-in until a change goes through.
  final _keyRefused = <String, CompanionKeyRefusal>{};

  /// Moves when a sign-in's [CompanionKeyRefusal] is learned or cleared.
  final ValueNotifier<int> keyRefusalChanged = ValueNotifier(0);

  static CompanionKeyRefusal? keyRefusalIn(int status, Map<String, dynamic>? body) =>
      switch ((status, body?['code'])) {
        (403, 'read-only-key') => CompanionKeyRefusal.readOnly,
        (503, 'key-unchecked') => CompanionKeyRefusal.unchecked,
        _ => null,
      };

  static String _signInOf(Uri base, Map<String, String> headers) {
    final auth = headers.entries.where((e) => e.key.toLowerCase() == 'authorization').map((e) => e.value);
    return '$base|${auth.isEmpty ? '' : auth.first}';
  }

  /// The last time the companion at [base] turned the sign-in in [headers]
  /// away over its API key, if it has and nothing was saved since.
  CompanionKeyRefusal? keyRefusal(Uri base, Map<String, String> headers) => _keyRefused[_signInOf(base, headers)];

  /// Takes note of one answer from the companion at [base], for any caller
  /// that talks to it directly.
  void noteAnswer(Uri base, Map<String, String> headers, String method, int status, Map<String, dynamic>? body) {
    final key = _signInOf(base, headers);
    final refusal = keyRefusalIn(status, body);
    if (refusal != null) {
      if (_keyRefused[key] == refusal) return;
      _keyRefused[key] = refusal;
    } else if (status >= 200 && status < 300 && method != 'GET') {
      if (_keyRefused.remove(key) == null) return;
    } else {
      return;
    }
    keyRefusalChanged.value++;
  }

  /// [noteAnswer] for a raw response, reading its body only when it matters.
  void noteResponse(Uri base, Map<String, String> headers, String method, http.Response resp) {
    final s = resp.statusCode;
    if (s == 403 || s == 503) {
      noteAnswer(base, headers, method, s, _jsonMap(resp));
    } else if (_keyRefused.isNotEmpty) {
      noteAnswer(base, headers, method, s, null);
    }
  }

  static Map<String, dynamic>? _jsonMap(http.Response resp) {
    try {
      final decoded = jsonDecode(utf8.decode(resp.bodyBytes));
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  /// Where the companion would be for a server reached at [serverUrl].
  static Uri? baseFor(String serverUrl) {
    final uri = Uri.tryParse(serverUrl.trim());
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) return null;
    return Uri(
      scheme: uri.scheme,
      host: uri.host,
      port: uri.hasPort ? uri.port : null,
      path: '/absorb/companion/',
    );
  }

  /// The companion at [serverUrl], or null when there is none. An answer is
  /// remembered for a few minutes, a miss for a couple; [fresh] asks now.
  Future<CompanionInfo?> find(
    String serverUrl, {
    Map<String, String> headers = const {},
    bool fresh = false,
  }) async {
    final base = baseFor(serverUrl);
    if (base == null) return null;
    final key = base.toString();
    if (!fresh) {
      final known = _found[key];
      if (known != null && _now().difference(known.at) < _foundFor) return known.info;
      final missed = _missing[key];
      if (missed != null) {
        final wait = (_saidNone[key] ?? 0) >= 2 ? _noneFor : _missingFor;
        if (_now().difference(missed) < wait) return null;
      }
    }
    final (:info, :saidNone) = await _ask(base, headers);
    if (info == null) {
      _found.remove(key);
      _missing[key] = _now();
      // Only a clear answer counts, and never for a companion seen earlier:
      // one that cannot be reached for a moment is asked again soon.
      if (saidNone && !_everFound.contains(key)) {
        _saidNone[key] = (_saidNone[key] ?? 0) + 1;
      }
    } else {
      _missing.remove(key);
      _saidNone.remove(key);
      _everFound.add(key);
      _found[key] = (info: info, at: _now());
    }
    final offer = info == null ? '' : (info.features.toList()..sort()).join(',');
    final before = _lastOffer[key];
    _lastOffer[key] = offer;
    if (before != null && before != offer) offeringChanged.value++;
    return info;
  }

  /// The companion for the signed-in account. The address in use is asked
  /// first, then the account's main address: a home address usually goes
  /// straight to the server and past the web container that leads to the
  /// companion, while the main one still reaches it.
  Future<CompanionSession?> session(AuthProvider auth, {bool fresh = false}) async {
    if (auth.isSignedOut || auth.isAudnext) return null;
    final api = auth.apiService;
    if (api == null) return null;
    final asked = <String>{};
    for (final url in [auth.activeServerUrl, auth.serverUrl]) {
      if (url == null || url.isEmpty || !asked.add(url)) continue;
      final info = await find(url, headers: api.customHeaders, fresh: fresh);
      // The companion asks the server who a sign-in belongs to, and is
      // turned away with one that has run out, so it is renewed first.
      if (info != null) return CompanionSession(url, await api.renewedMediaHeaders(), info);
    }
    return null;
  }

  Future<http.Response> _send(String method, Uri uri, Map<String, String> headers, [String? body, Duration? timeout]) {
    final c = testClient;
    final sent = body == null ? headers : {...headers, 'content-type': 'application/json'};
    final Future<http.Response> call = switch (method) {
      'PUT' => c != null ? c.put(uri, headers: sent, body: body) : http.put(uri, headers: sent, body: body),
      'POST' => c != null ? c.post(uri, headers: sent, body: body) : http.post(uri, headers: sent, body: body),
      'DELETE' => c != null ? c.delete(uri, headers: sent) : http.delete(uri, headers: sent),
      _ => c != null ? c.get(uri, headers: sent) : http.get(uri, headers: sent),
    };
    return call.timeout(timeout ?? const Duration(seconds: 10));
  }

  /// One request to the companion of [session], for the services built on
  /// it. The JSON object it answered with, or null when it refused, was not
  /// reached, or said something else.
  Future<Map<String, dynamic>?> request(
    CompanionSession session,
    String method,
    String path, {
    Map<String, String>? query,
    Map<String, dynamic>? body,
  }) async {
    var uri = session.info.base.resolve(path);
    if (query != null) uri = uri.replace(queryParameters: query);
    try {
      final resp = await _send(method, uri, session.headers, body == null ? null : jsonEncode(body));
      noteResponse(session.info.base, session.headers, method, resp);
      if (resp.statusCode != 200) {
        debugPrint('[Companion] $method $path answered ${resp.statusCode}');
        return null;
      }
      final decoded = jsonDecode(utf8.decode(resp.bodyBytes));
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (e) {
      debugPrint('[Companion] $method $path failed: ${e.runtimeType}');
      return null;
    }
  }

  /// Like [request], for when the reason for a refusal matters: the status
  /// and whatever JSON came with it. Null when the companion was not reached.
  /// [timeout] is for a request the companion may hold open on purpose.
  Future<({int status, Map<String, dynamic>? body})?> requestWithReason(
    CompanionSession session,
    String method,
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? query,
    Duration? timeout,
  }) async {
    var uri = session.info.base.resolve(path);
    if (query != null) uri = uri.replace(queryParameters: query);
    try {
      final resp = await _send(
          method, uri, session.headers, body == null ? null : jsonEncode(body), timeout);
      Map<String, dynamic>? said;
      try {
        final decoded = jsonDecode(utf8.decode(resp.bodyBytes));
        if (decoded is Map<String, dynamic>) said = decoded;
      } catch (_) {}
      noteAnswer(session.info.base, session.headers, method, resp.statusCode, said);
      if (resp.statusCode != 200) debugPrint('[Companion] $method $path answered ${resp.statusCode}');
      return (status: resp.statusCode, body: said);
    } catch (e) {
      debugPrint('[Companion] $method $path failed: ${e.runtimeType}');
      return null;
    }
  }

  /// Whether the sign-in in [headers] belongs to an admin of the server, as
  /// the companion at [serverUrl] sees it. False when there is no companion.
  Future<bool> isAdmin(String serverUrl, Map<String, String> headers) async {
    final info = await find(serverUrl, headers: headers);
    if (info == null) return false;
    try {
      final resp = await _send('GET', info.base.resolve('me'), headers);
      if (resp.statusCode != 200) return false;
      final body = jsonDecode(utf8.decode(resp.bodyBytes));
      return body is Map && body['admin'] == true;
    } catch (e) {
      debugPrint('[Companion] could not ask who this is: ${e.runtimeType}');
      return false;
    }
  }

  static List<CompanionFeature>? _features(http.Response resp) {
    if (resp.statusCode != 200) return null;
    final body = jsonDecode(utf8.decode(resp.bodyBytes));
    if (body is! Map || body['features'] is! List) return null;
    return [
      for (final f in body['features'] as List)
        if (f is Map && f['id'] is String)
          CompanionFeature(id: f['id'] as String, on: f['on'] == true, allowed: f['allowed'] != false),
    ];
  }

  /// Every service of the companion and whether it is on. Null when the
  /// companion did not answer or the sign-in is not an admin's.
  Future<List<CompanionFeature>?> adminFeatures(String serverUrl, Map<String, String> headers) async {
    final base = baseFor(serverUrl);
    if (base == null) return null;
    try {
      return _features(await _send('GET', base.resolve('admin/features'), headers));
    } catch (e) {
      debugPrint('[Companion] could not read the services: ${e.runtimeType}');
      return null;
    }
  }

  /// Switches one service on or off for everyone on the server. Returns the
  /// services as they now stand, or null when it was not saved.
  Future<List<CompanionFeature>?> setFeature(
    String serverUrl,
    Map<String, String> headers,
    String id,
    bool on,
  ) async {
    final base = baseFor(serverUrl);
    if (base == null) return null;
    try {
      final resp = await _send('PUT', base.resolve('admin/features'), headers, jsonEncode({id: on}));
      noteResponse(base, headers, 'PUT', resp);
      final list = _features(resp);
      // What the companion offers just changed: ask again now, so this
      // admin's own app shows it straight away.
      if (list != null) {
        _found.remove(base.toString());
        await find(serverUrl, headers: headers, fresh: true);
      }
      return list;
    } catch (e) {
      debugPrint('[Companion] could not save the service: ${e.runtimeType}');
      return null;
    }
  }

  /// [saidNone] is true when the address answered and it was not a
  /// companion, as against not answering at all.
  Future<({CompanionInfo? info, bool saidNone})> _ask(Uri base, Map<String, String> headers) async {
    final uri = base.resolve('capabilities');
    // Only the headers a reverse proxy in front may want. The sign-in stays
    // home: this question is not about anyone in particular.
    final sent = {
      for (final e in headers.entries)
        if (e.key.toLowerCase() != 'authorization') e.key: e.value,
    };
    var answered = false;
    try {
      final c = testClient;
      final resp = await (c != null ? c.get(uri, headers: sent) : http.get(uri, headers: sent))
          .timeout(const Duration(seconds: 8));
      // A server with no companion can answer any address with its own page,
      // so a 200 alone proves nothing.
      if (resp.statusCode != 200) return (info: null, saidNone: resp.statusCode < 500);
      answered = true;
      final body = jsonDecode(utf8.decode(resp.bodyBytes));
      if (body is! Map || body['name'] != 'absorb-companion') return (info: null, saidNone: true);
      final api = (body['api'] as num?)?.toInt() ?? 0;
      if (api < 1) return (info: null, saidNone: true);
      return (
        info: CompanionInfo(
          base: base,
          api: api,
          features: {for (final f in (body['features'] as List? ?? const [])) '$f'},
          version: body['version'] is String && (body['version'] as String).isNotEmpty ? body['version'] as String : null,
        ),
        saidNone: false,
      );
    } catch (e) {
      debugPrint('[Companion] none at $uri: ${e.runtimeType}');
      return (info: null, saidNone: answered);
    }
  }
}
