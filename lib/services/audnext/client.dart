import 'dart:async';
import 'dart:convert';
import 'dart:io' show Cookie;

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

typedef Json = Map<String, dynamic>;

String newId() => const Uuid().v4();

String digest(String value) => sha256.convert(utf8.encode(value)).toString();

class AudnextError implements Exception {
  final int status;
  final String code;
  final String message;
  final String? reason;
  const AudnextError(this.status, this.code, this.message, {this.reason});

  factory AudnextError.response(http.Response response) {
    Json error = {};
    try {
      error = jsonDecode(utf8.decode(response.bodyBytes)) as Json;
    } catch (_) {}
    return AudnextError(
      response.statusCode,
      error['code'] as String? ?? 'HTTP_ERROR',
      error['message'] as String? ??
          'Audnext returned HTTP ${response.statusCode}.',
      reason: error['details'] is Json
          ? error['details']['reason'] as String?
          : null,
    );
  }

  @override
  String toString() => 'Audnext $status $code';
}

const _invalid = AudnextError(
  0,
  'INVALID_RESPONSE',
  'Unexpected response from Audnext.',
);
const _expired = AudnextError(
  401,
  'UNAUTHENTICATED',
  'Sign in to Audnext again.',
);
const _access = '__Secure-audiobook-access';
const _refresh = '__Secure-audiobook-refresh';
const _api = '/api/v1';

/// A login has two rotating, HttpOnly cookies. Only a local reference is
/// handed to Absorb's account manager. Neither cookie is an ABS token.
class _Credentials {
  final String access;
  final String refresh;
  final String user;
  final String device;
  final DateTime expires;
  final DateTime until;

  _Credentials(
    this.access,
    this.refresh,
    this.user,
    this.device,
    this.expires,
    this.until,
  );

  factory _Credentials.issued(http.Response response, _Credentials? previous) {
    final data = jsonDecode(utf8.decode(response.bodyBytes)) as Json;
    final cookies = (response.headersSplitValues['set-cookie'] ?? [])
        .map(Cookie.fromSetCookieValue)
        .toList();
    String read(String name, String path) {
      final c = cookies.singleWhere((c) => c.name == name);
      if (!c.secure ||
          !c.httpOnly ||
          c.path != path ||
          c.domain != null ||
          c.value.isEmpty ||
          (c.maxAge ?? 1) <= 0)
        throw _invalid;
      return c.value;
    }

    final user = data['user_id'] as String;
    final device = data['device']['device_id'] as String;
    if (data['transport'] != 'web' ||
        user.isEmpty ||
        device.isEmpty ||
        (previous != null &&
            (previous.user != user || previous.device != device))) {
      throw _invalid;
    }
    return _Credentials(
      read(_access, _api),
      read(_refresh, '$_api/auth/refresh'),
      user,
      device,
      DateTime.parse(data['access_expires_at']),
      DateTime.parse(data['refresh_expires_at']),
    );
  }

  factory _Credentials.load(Json data) => _Credentials(
    data['access'],
    data['refresh'],
    data['user'],
    data['device'],
    DateTime.parse(data['expires']),
    DateTime.parse(data['until']),
  );

  Json toJson() => {
    'access': access,
    'refresh': refresh,
    'user': user,
    'device': device,
    'expires': expires.toIso8601String(),
    'until': until.toIso8601String(),
  };
}

class AudnextClient {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      storageNamespace: 'audnext',
      migrateWithBackup: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );
  final String origin;
  final String reference;
  final bool respectOffline;
  Future<bool> get offline async =>
      respectOffline &&
      (await SharedPreferences.getInstance()).getBool('manual_offline_mode') ==
          true;

  static Future<void> forget(String origin, String reference) =>
      _storage.delete(key: 'audnext.${digest('$origin|$reference')}');
  final Map<String, String> _headers;
  final http.Client _http;
  void Function()? onExpired;
  _Credentials? _credentials;
  Future<_Credentials>? _loading;
  Future<_Credentials>? _refreshing;
  bool _closed = false;
  Json? rules;

  AudnextClient(
    String url,
    this.reference, {
    this.respectOffline = false,
    Map<String, String> headers = const {},
    http.Client? httpClient,
    this.onExpired,
  }) : origin = siteOrigin(url),
       _headers = customHeaders(headers),
       _http = httpClient ?? http.Client();

  static String siteOrigin(String url) {
    final u = Uri.tryParse(url.trim());
    if (u == null ||
        u.scheme != 'https' ||
        u.host.isEmpty ||
        u.userInfo.isNotEmpty ||
        u.hasQuery ||
        u.hasFragment ||
        (u.path.isNotEmpty && u.path != '/')) {
      throw const AudnextError(
        0,
        'INVALID_ORIGIN',
        'Enter the HTTPS site address without /abs or /api/v1.',
      );
    }
    return u.origin;
  }

  static Map<String, String> customHeaders(Map<String, String> headers) => {
    for (final entry in headers.entries)
      if (!const {
        'authorization',
        'cookie',
        'origin',
        'host',
        'content-length',
        'content-type',
        'idempotency-key',
        'transfer-encoding',
      }.contains(entry.key.trim().toLowerCase()))
        entry.key: entry.value,
  };

  String get _storageKey => 'audnext.${digest('$origin|$reference')}';
  String get userId => _credentials!.user;
  String get deviceId => _credentials!.device;
  static String accountScope(String origin, String user) =>
      'audnext_${digest('$origin|$user')}';
  String get scope => digest('$origin|$userId|$deviceId');
  bool get closed => _closed;

  static String _deviceKey(String origin, String username) =>
      'audnext.device.${digest('$origin|${username.trim().toLowerCase()}')}';

  static Future<AudnextClient> signIn({
    required String serverUrl,
    required String username,
    required String password,
    Map<String, String> headers = const {},
    String? telegramCode,
    Json? geetest,
    http.Client? httpClient,
  }) async {
    final api = AudnextClient(
      serverUrl,
      'audnext-${newId()}',
      headers: headers,
      httpClient: httpClient,
    );
    try {
      await api.site();
      // A system backup restored to a second phone must not clone the
      // first phone's device or resume its pending listening branches.
      final key = _deviceKey(api.origin, username);
      final device = await _storage.read(key: key);
      final response = await api._send(
        'POST',
        '/auth/login',
        body: {
          'transport': 'web',
          'username': username,
          'password': password,
          'device_name': 'Absorb',
          if (device != null) 'device_id': device,
          if (telegramCode != null) 'telegram': {'code': telegramCode},
          if (geetest != null) 'geetest': geetest,
        },
      );
      if (device != null &&
          response.statusCode == 409 &&
          AudnextError.response(response).code == 'STATE_CONFLICT') {
        await _storage.delete(key: key);
        throw const AudnextError(
          409,
          'DEVICE_REVOKED',
          'This device was revoked. Sign in again to register it.',
        );
      }
      _check(response);
      final creds = _Credentials.issued(response, null);
      api._credentials = creds;
      await _storage.write(key: key, value: creds.device);
      await api._store(creds);
      return api;
    } catch (_) {
      if (api._credentials != null) {
        try {
          await api.logout();
        } catch (_) {}
      }
      api.dispose();
      rethrow;
    }
  }

  Future<void> _store(_Credentials credentials) async {
    if (_closed) throw _expired;
    await _storage.write(key: _storageKey, value: jsonEncode(credentials));
  }

  Future<_Credentials> _load() async {
    final data = await _storage.read(key: _storageKey);
    if (data == null || _closed) return _expire();
    return _credentials = _Credentials.load(jsonDecode(data));
  }

  Future<void> ready() async {
    await _ready();
  }

  Future<_Credentials> _ready() async {
    if (_closed) throw _expired;
    return _credentials ??
        await (_loading ??= _load().whenComplete(() => _loading = null));
  }

  Never _expire() {
    if (!_closed) {
      _closed = true;
      onExpired?.call();
    }
    throw _expired;
  }

  Future<_Credentials> _rotate(_Credentials old) async {
    if (old.until.isBefore(DateTime.now())) return _expire();
    final response = await _send(
      'POST',
      '/auth/refresh',
      cookie: '$_refresh=${old.refresh}',
    );
    if (response.statusCode == 401 &&
        AudnextError.response(response).code == 'UNAUTHENTICATED') {
      return _expire();
    }
    _check(response);
    final updated = _Credentials.issued(response, old);
    await _store(updated);
    if (_closed) throw _expired;
    return _credentials = updated;
  }

  Future<_Credentials> _fresh(_Credentials old) async {
    if (_closed) throw _expired;
    if (_credentials != old) return _credentials!;
    return _refreshing ??= _rotate(old).whenComplete(() => _refreshing = null);
  }

  static void _check(http.Response r) {
    if (r.statusCode < 200 || r.statusCode >= 300)
      throw AudnextError.response(r);
  }

  Uri _uri(String path, Map<String, String>? query) {
    final uri = Uri.parse('$origin$_api$path');
    if (!path.startsWith('/') ||
        uri.origin != origin ||
        !uri.path.startsWith('$_api/') ||
        uri.hasFragment ||
        uri.hasQuery)
      throw _invalid;
    return query == null ? uri : uri.replace(queryParameters: query);
  }

  Future<http.Response> _send(
    String method,
    String path, {
    String? cookie,
    Json? body,
    Map<String, String>? query,
    String? key,
  }) async {
    if (_closed) throw _expired;
    final request = http.Request(method, _uri(path, query))
      ..followRedirects = false;
    request.headers.addAll({
      ..._headers,
      if (method != 'GET') 'Origin': origin,
      if (cookie != null) 'Cookie': cookie,
      if (key != null) 'Idempotency-Key': key,
      if (body != null) 'Content-Type': 'application/json',
    });
    if (body != null) request.bodyBytes = utf8.encode(jsonEncode(body));
    final r = await _http
        .send(request)
        .then(http.Response.fromStream)
        .timeout(const Duration(seconds: 20));
    if (_closed) throw _expired;
    return r;
  }

  Future<Json> loginChallenge() async {
    final config = (await site())['geetest'] as Json?;
    final scene = config?['scenes']?['login'] as Json?;
    if (scene == null || config == null) throw _invalid;
    final mode = scene['mode'];
    String? risk;
    if (mode != 'smart') {
      final r = await _send(
        'POST',
        '/geetest/challenge',
        body: {'scene': 'login'},
      );
      _check(r);
      final challenge = jsonDecode(utf8.decode(r.bodyBytes)) as Json;
      risk = challenge['risk_type'];
      if (risk == null ||
          risk.isEmpty ||
          mode != challenge['mode'] ||
          scene['captcha_id'] != challenge['captcha_id'])
        throw _invalid;
    }
    return {
      'captchaId': scene['captcha_id'],
      'product': 'bind',
      'protocol': 'https://',
      if (risk != null) 'riskType': risk,
      if (config['language'] != 'auto') 'language': config['language'],
      'hideSuccess': mode == 'invisible' || config['hide_success'] == true,
      'timeout': config['timeout_ms'],
      'mask': {'outside': config['outside_close']},
    };
  }

  Future<Json> site() async {
    final r = await _send('GET', '/site');
    _check(r);
    final data = jsonDecode(utf8.decode(r.bodyBytes));
    if (data is! Json ||
        data['web_playback'] is! bool ||
        data['setup_required'] is! bool ||
        data['registration'] is! String)
      throw _invalid;
    if (data['setup_required'] == true)
      throw const AudnextError(
        0,
        'SETUP_REQUIRED',
        'Finish setting up Audnext on the website.',
      );
    return rules = data;
  }

  Future<T> _authorized<T>(
    Future<T> Function(String cookie) send,
    bool Function(T) rejected, {
    bool logout = false,
  }) async {
    if (!logout && await offline) throw http.ClientException('Offline mode');
    var credentials = await _ready();
    if (credentials.expires.difference(DateTime.now()).inSeconds < 45) {
      credentials = await _fresh(credentials);
    }
    final r = await send('$_access=${credentials.access}');
    if (!rejected(r)) return r;
    if (r is http.StreamedResponse) await r.stream.drain<void>();
    final next = await _fresh(credentials);
    final retry = await send('$_access=${next.access}');
    if (rejected(retry)) {
      if (retry is http.StreamedResponse) await retry.stream.drain<void>();
      return _expire();
    }
    return retry;
  }

  Future<Json> request(
    String method,
    String path, {
    Json? body,
    Map<String, String>? query,
    String? key,
  }) async {
    final r = await _authorized(
      (cookie) => _send(
        method,
        path,
        cookie: cookie,
        body: body,
        query: query,
        key: key,
      ),
      (r) =>
          r.statusCode == 401 &&
          AudnextError.response(r).code == 'UNAUTHENTICATED',
      logout: path == '/auth/logout',
    );
    _check(r);
    return r.bodyBytes.isEmpty
        ? {}
        : jsonDecode(utf8.decode(r.bodyBytes)) as Json;
  }

  Future<Json> get(String path, [Map<String, String>? query]) =>
      request('GET', path, query: query);

  Future<http.StreamedResponse> media(
    String method,
    String path,
    Map<String, String> headers,
  ) {
    if (!path.startsWith('$_api/media/') ||
        !RegExp(
          r'^/api/v1/media/[a-fA-F0-9-]+/(tracks|artifacts|downloads|covers)/[a-fA-F0-9-]+(/(120|240|360|480))?$',
        ).hasMatch(path)) {
      throw _invalid;
    }
    return _authorized((cookie) {
      final req = http.Request(method, _uri(path.substring(_api.length), null))
        ..followRedirects = false;
      req.headers.addAll({
        ..._headers,
        ...headers,
        'Cookie': cookie,
        'Accept-Encoding': 'identity',
      });
      return _http.send(req).timeout(const Duration(seconds: 25));
    }, (r) => r.statusCode == 401);
  }

  Future<void> logout() async {
    try {
      await request('POST', '/auth/logout');
    } finally {
      dispose();
      await _storage.delete(key: _storageKey);
    }
  }

  void dispose() {
    _closed = true;
    _credentials = null;
    _http.close();
  }
}
