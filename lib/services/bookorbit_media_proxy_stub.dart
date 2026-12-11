import 'dart:async';

import 'package:web/web.dart' as web;

/// Web stand-in for the BookOrbit media proxy, which needs dart:io.
///
/// A browser's audio player and images cannot be given a sign-in header, so
/// media URLs go straight to the server and are let in by the `access_token`
/// cookie BookOrbit reads beside that header. The server only sets the cookie
/// for its own web app, so this writes it from the token the app holds and
/// keeps it current.
abstract class BookOrbitTokenSource {
  String get upstreamBaseUrl;
  Map<String, String> get upstreamCustomHeaders;
  Future<String?> currentAccessToken();
  Future<String?> tokenAfterRejection();
}

class BookOrbitMediaProxy {
  BookOrbitMediaProxy._();
  static final BookOrbitMediaProxy instance = BookOrbitMediaProxy._();

  /// BookOrbit's access tokens last 15 minutes; the cookie goes with them.
  static const _cookieSeconds = 15 * 60;

  BookOrbitTokenSource? _source;
  Timer? _keepCurrent;
  String? _written;

  bool get isReady => _source != null;

  void attach(BookOrbitTokenSource source) {
    _source = source;
    // Asking for the token renews it when it is about to run out, so a book
    // that plays for hours never reaches a moment with a stale cookie.
    _keepCurrent ??= Timer.periodic(const Duration(seconds: 30), (_) => unawaited(_writeCookie()));
    unawaited(_writeCookie());
  }

  String urlFor(String serverPathAndQuery) =>
      '${_source?.upstreamBaseUrl ?? ''}$serverPathAndQuery';

  bool owns(String url) => false;

  String? upstreamUrlFor(String proxyUrl) => proxyUrl;

  Future<void> ensureRunning() => _writeCookie();

  Future<void> stop() async {
    _keepCurrent?.cancel();
    _keepCurrent = null;
    _source = null;
    _setCookie('', 0);
    _written = null;
  }

  Future<void> _writeCookie() async {
    final source = _source;
    if (source == null) return;
    String? token;
    try {
      token = await source.currentAccessToken();
    } catch (_) {
      return;
    }
    if (!identical(_source, source)) return;
    if (token == null || token.isEmpty) {
      if (_written != null) _setCookie('', 0);
      _written = null;
      return;
    }
    // Written again each time even when unchanged, to push its end back.
    _setCookie(token, _cookieSeconds);
    _written = token;
  }

  void _setCookie(String token, int seconds) {
    final secure = web.window.location.protocol == 'https:' ? '; Secure' : '';
    web.document.cookie = 'access_token=$token; Path=/api; Max-Age=$seconds; SameSite=Lax$secure';
  }
}
