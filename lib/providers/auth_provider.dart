import 'dart:async';
import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';
import '../services/audnext/client.dart';
import '../widgets/audnext_dialogs.dart';
import '../services/bookorbit_admin.dart';
import '../services/auth_tokens.dart';
import '../services/android_auto_service.dart';
import '../services/book_search_index.dart';
import '../services/carplay_service.dart';
import '../services/audio_player_service.dart';
import '../services/equalizer_service.dart';
import '../services/session_cache.dart';
import '../services/settings_sync_service.dart';
import '../services/socket_service.dart';
import '../services/server_backend.dart';
import '../services/signed_out_playback.dart';
import '../services/user_account_service.dart';
import '../services/home_widget_service.dart';
import '../services/wear_auth_service.dart';
import '../l10n/app_localizations.dart';
import '../main.dart' show applyAppearanceFromPrefs, rootNavigatorKey;
import '../widgets/overlay_toast.dart';
import '../utils/app_platform.dart';
import '../utils/server_url.dart';

class AuthProvider extends ChangeNotifier {
  String? _accessToken;
  String? _refreshToken;
  bool _isLegacyToken = false;
  String? _serverUrl;
  String? _username;
  String? _userId;
  String? _defaultLibraryId;
  Map<String, dynamic>? _userJson;
  Map<String, dynamic>? _serverSettings;
  String? _serverVersion;
  ServerBackend __backend = ServerBackend.audiobookshelf;
  ServerBackend get _backend => __backend;
  set _backend(ServerBackend value) {
    __backend = value;
    ServerBackend.active = value;
  }
  // Ereader devices come on the login response (top-level, NOT inside user).
  // /api/me doesn't include them, so cache to prefs so the list survives
  // cold restarts until the next login.
  List<Map<String, dynamic>> _ereaderDevices = const [];
  bool __serverReachable = true;
  bool get _serverReachable => __serverReachable;
  set _serverReachable(bool value) {
    if (__serverReachable == value) return;
    __serverReachable = value;
    // Mirror the offline state into AudioPlayerService so it can short-
    // circuit pre-play server calls (e.g. session creation) without
    // waiting on a network timeout. Lets downloaded books start playing
    // instantly when we already know we're offline.
    AudioPlayerService().setKnownOffline(!value);
    // If we launched while the server was briefly unreachable (e.g. right
    // after an app update, before networking settles), _userJson never loaded
    // and isAdmin stayed false — hiding the admin settings until a force-close.
    // Now that the server is back, pull the user info we missed.
    if (value) unawaited(_ensureUserInfo());
  }

  Map<String, String> _customHeaders = {};

  // Local server auto-switch
  String _localServerUrl = '';
  bool _localServerEnabled = false;
  bool _useLocalServer = false;

  bool _isLoading = true;
  bool _startOnAbsorbingAfterAccountChange = false;
  String? _errorMessage;
  bool _authExpiryInProgress = false;
  // The session ended but the account is kept and the app stays usable on
  // what is on the phone until the user signs back in.
  bool _signedOut = false;

  // Getters
  bool get isAuthenticated => _accessToken != null && _serverUrl != null;
  bool get isSignedOut => _signedOut && _accessToken == null && _serverUrl != null;
  bool get isLoading => _isLoading;
  bool get startOnAbsorbingAfterAccountChange =>
      _startOnAbsorbingAfterAccountChange;
  bool get serverReachable => _serverReachable;

  /// An Audnext account reference is only for restoring its native client.
  /// Never hand it to a view that can embed a token in a public URL.
  String? get token => isAudnext ? null : _accessToken;

  /// The sign-in is one token that is never traded for a new one: an API
  /// key, or an older server's own. Another device can use the same one
  /// without either being signed out.
  bool get signedInWithFixedToken =>
      !isAudnext && _isLegacyToken && (_refreshToken == null || _refreshToken!.isEmpty) && (_accessToken?.isNotEmpty ?? false);
  String? get serverUrl => _serverUrl;
  String? get activeServerUrl => (_useLocalServer && _localServerUrl.isNotEmpty)
      ? _localServerUrl
      : _serverUrl;
  bool get useLocalServer => _useLocalServer;
  bool get localServerEnabled => _localServerEnabled;
  String get localServerUrl => _localServerUrl;
  String? get username => _username;
  String? get userId => _userId;
  String? get defaultLibraryId => _defaultLibraryId;
  String? get errorMessage => _errorMessage;

  /// The last sign-in was turned away because the BookOrbit account still
  /// has the password it was created with.
  bool get needsNewBookOrbitPassword => _needsNewBookOrbitPassword;
  bool _needsNewBookOrbitPassword = false;

  /// BookOrbit accounts from single sign-on and shared accounts have no
  /// password of their own to change.
  bool get canChangeBookOrbitPassword {
    if (!isBookOrbit) return false;
    final method = (_userJson?['bookOrbit'] as Map?)?['provisioningMethod'];
    return method != 'oidc' && method != 'shared';
  }
  /// This BookOrbit session runs on an API key rather than a password:
  /// the server keeps keys away from passwords, sessions and other keys.
  bool get bookOrbitSignedInWithKey =>
      isBookOrbit && (_userJson?['bookOrbit'] as Map?)?['authenticationMethod'] == 'api_key';

  /// Whether the BookOrbit account may make API keys of its own. Signed in
  /// with a key, the keys screen asks for a password sign-in first.
  bool get bookOrbitCanMakeApiKeys {
    if (!isBookOrbit) return false;
    final bo = _userJson?['bookOrbit'] as Map?;
    if (bo == null) return false;
    if (bo['isSuperuser'] == true) return true;
    return (bo['permissions'] as List? ?? const []).any((p) => p == 'api_keys' || p == '*');
  }

  Map<String, dynamic>? get userJson => _userJson;
  Map<String, dynamic>? get serverSettings => _serverSettings;
  String? get serverVersion => _serverVersion;
  Map<String, String> get customHeaders => _customHeaders;
  ServerBackend get backend => _backend;
  bool get isAudnext => _backend.isAudnext;
  String? audnextLoginError;
  bool get isBookOrbit => _backend.isBookOrbit;
  bool get isAdmin {
    final t = _userJson?['type'] as String?;
    return t == 'admin' || t == 'root';
  }

  bool get isRoot => _userJson?['type'] == 'root';

  /// What a BookOrbit user may administer on the server. Null on
  /// Audiobookshelf, whose admins use [isAdmin].
  BookOrbitAdminAccess? get bookOrbitAdmin => isBookOrbit ? BookOrbitAdminAccess.fromUser(_userJson) : null;

  /// Who may add, change and remove podcast shows. On BookOrbit the Absorb
  /// companion keeps them, and it takes changes from superusers only.
  bool get canManagePodcasts => isBookOrbit ? bookOrbitAdmin?.isSuperuser == true : isAdmin;

  bool get canAccessExplicitContent {
    final perms = _userJson?['permissions'] as Map<String, dynamic>?;
    return perms?['accessExplicitContent'] == true;
  }

  /// True when this user is allowed to edit library item metadata on the
  /// server. Admins/root always can; regular users need the `update`
  /// permission flag (set per-user in the ABS admin UI).
  bool get canUpdateMetadata {
    if (isAdmin) return true;
    final perms = _userJson?['permissions'] as Map<String, dynamic>?;
    return perms?['update'] == true;
  }

  /// True when the server will accept a destructive call from this user.
  /// Root has `permissions.delete = true` by default; admins do NOT (they
  /// need root to grant it explicitly), so most delete actions are
  /// effectively root-only on a fresh install.
  bool get canDelete {
    final perms = _userJson?['permissions'] as Map<String, dynamic>?;
    return perms?['delete'] == true;
  }

  /// True when the server allows this user to download library item files.
  bool get canDownload {
    final perms = _userJson?['permissions'] as Map<String, dynamic>?;
    return perms?['download'] == true;
  }

  /// Replace the live app shell with the startup loading view while a saved
  /// account is being activated and its library is prepared.
  void beginAccountSwitch() {
    _startOnAbsorbingAfterAccountChange = true;
    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();
  }

  void finishAccountSwitch() {
    if (!_isLoading) return;
    _isLoading = false;
    notifyListeners();
  }

  /// Apply the serverSettings (and, if present, version) carried on an
  /// /api/authorize response - the same shape /login and /login/oidc return,
  /// used on every session-restore path (tryRestoreSession, ensureUserInfo,
  /// switchToAccount). Those paths never call login(), so without this the
  /// version cache stayed empty for a process that only ever restored a
  /// session - stream URLs would fall back to the tokened form even on a
  /// server whose version had already been learned in an earlier process.
  void _applyAuthorizeServerInfo(Map<String, dynamic> auth, String serverUrl) {
    final sSettings = auth['serverSettings'] as Map<String, dynamic>?;
    if (sSettings != null) _serverSettings = sSettings;
    final version =
        auth['serverVersion'] as String? ?? (sSettings?['version'] as String?);
    if (version != null && version.isNotEmpty) {
      _serverVersion = version;
      ApiService.cacheServerVersion(serverUrl, version);
    }
  }

  /// Re-cache server settings after an admin saves them via PATCH /api/settings
  /// (which echoes the updated serverSettings). Keeps cached values and the
  /// shown server version fresh without forcing a re-login.
  void applyServerSettings(Map<String, dynamic> settings) {
    _serverSettings = settings;
    final v = settings['version'] as String?;
    if (v != null && v.isNotEmpty) {
      _serverVersion = v;
      final url = activeServerUrl;
      if (url != null) ApiService.cacheServerVersion(url, v);
    }
    notifyListeners();
  }

  /// E-reader devices the current user is allowed to send ebooks to.
  /// Populated from the login response (top-level `ereaderDevices`, NOT
  /// nested inside the user object) and persisted across restarts since
  /// /api/me doesn't include them.
  List<Map<String, dynamic>> get ereaderDevices => _ereaderDevices;

  /// Replace the cached ereader devices list and persist it. Call this
  /// after an admin edit so the book detail sheet sees fresh devices
  /// without waiting for a re-login.
  Future<void> setEreaderDevices(List<Map<String, dynamic>> devices) async {
    _ereaderDevices = List<Map<String, dynamic>>.from(devices);
    await _persistEreaderDevices();
    notifyListeners();
  }

  Future<void> _persistEreaderDevices() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_ereaderDevices.isEmpty) {
        await prefs.remove('ereader_devices');
      } else {
        await prefs.setString('ereader_devices', jsonEncode(_ereaderDevices));
      }
    } catch (e) {
      debugPrint('[Auth] _persistEreaderDevices error: $e');
    }
  }

  Future<void> _restoreEreaderDevices() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString('ereader_devices');
      if (raw == null || raw.isEmpty) return;
      final list = jsonDecode(raw) as List<dynamic>;
      _ereaderDevices = list.cast<Map<String, dynamic>>();
    } catch (e) {
      debugPrint('[Auth] _restoreEreaderDevices error: $e');
    }
  }

  /// Apply the same access filter ABS uses server-side. Used after an
  /// admin updates the full device list to figure out what THIS user can
  /// still see.
  List<Map<String, dynamic>> filterDevicesForCurrentUser(
    List<Map<String, dynamic>> all,
  ) {
    final id = _userId;
    final type = _userJson?['type'] as String? ?? 'user';
    final isAdminLike = type == 'admin' || type == 'root';
    return all.where((d) {
      final opt = d['availabilityOption'] as String? ?? 'adminOrUp';
      switch (opt) {
        case 'adminOrUp':
          return isAdminLike;
        case 'userOrUp':
          return isAdminLike || type == 'user';
        case 'guestOrUp':
          return true;
        case 'specificUsers':
          final users = (d['users'] as List<dynamic>?) ?? const [];
          return id != null && users.contains(id);
        default:
          return false;
      }
    }).toList();
  }

  // The client for the current session, kept until any of its inputs
  // change. This getter runs from build methods, and a new client each time
  // was a new BookOrbit cover proxy check each time, hundreds a second.
  ApiService? _sessionApi;
  String? _sessionApiKey;

  ApiService? get apiService {
    // Signed out, every server call fails straight away as unreachable,
    // which playback and sync already treat as offline.
    if (isSignedOut) return SignedOutPlayback.api();
    final url = activeServerUrl;
    if (url != null && _accessToken != null) {
      final headers = (_customHeaders.entries.toList()
            ..sort((a, b) => a.key.compareTo(b.key)))
          .map((e) => '${e.key}=${e.value}')
          .join('&');
      final key = '${_backend.name}|$url|$_accessToken|$_refreshToken|'
          '$_isLegacyToken|$_serverUrl|$_username|$headers';
      if (key != _sessionApiKey || _sessionApi == null) {
        _sessionApi = _createSessionApi(
          baseUrl: url,
          token: _accessToken!,
          refreshToken: _refreshToken,
          isLegacyToken: _isLegacyToken,
        );
        _sessionApiKey = key;
      }
      return _sessionApi;
    }
    return null;
  }

  ApiService _createSessionApi({
    required String baseUrl,
    required String token,
    required String? refreshToken,
    required bool isLegacyToken,
  }) {
    final sessionServer = _serverUrl ?? baseUrl;
    final sessionUsername = _username;
    final serviceBackend = _backend;
    final service = ApiService.forSession(
      backend: _backend,
      baseUrl: baseUrl,
      mainServerUrl: sessionServer,
      token: token,
      refreshToken: refreshToken,
      isLegacyToken: isLegacyToken,
      customHeaders: _customHeaders,
      loadPersistedTokens: () => UserAccountService().loadPersistedTokens(
        sessionServer,
        sessionUsername,
      ),
      onTokensRefreshed: (access, refresh) =>
          _onTokensRefreshed(sessionServer, sessionUsername, access, refresh),
      onAuthExpired: () {
        if (token == _accessToken || (!isAudnext && serviceBackend == _backend)) {
          _onAuthExpired(sessionServer, sessionUsername);
        }
      },
    );
    if (service is AudnextApiService) {
      service.onConflict = (conflict) async {
        final context = rootNavigatorKey.currentContext;
        if (context == null || _accessToken != token ||
            WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) return null;
        return showAudnextConflict(context, conflict);
      };
    }
    return service;
  }

  bool _isCurrentSession(String serverUrl, String? username) {
    final currentServer = _serverUrl;
    return currentServer != null &&
        normalizeServerUrl(currentServer) == normalizeServerUrl(serverUrl) &&
        _username == username;
  }

  Future<bool> _onTokensRefreshed(
    String sessionServer,
    String? sessionUsername,
    String newAccessToken,
    String? newRefreshToken,
  ) async {
    // These used to return silently, so a rotation that was never stored looked
    // identical in the log to one that was. Say which guard stopped it.
    if (!_isCurrentSession(sessionServer, sessionUsername)) {
      debugPrint(
        '[Auth] Dropping rotated tokens: they belong to '
        '$sessionUsername@$sessionServer, current session is $_username@$_serverUrl',
      );
      return false;
    }
    if (_accessToken == null) {
      debugPrint('[Auth] Dropping rotated tokens: no access token in memory');
      return false;
    }
    final refreshUnchanged =
        newRefreshToken == null || newRefreshToken == _refreshToken;
    if (_accessToken == newAccessToken && refreshUnchanged) return true;
    _accessToken = newAccessToken;
    if (newRefreshToken != null) _refreshToken = newRefreshToken;
    var persisted = false;
    try {
      persisted = await UserAccountService().persistRefreshedTokens(
        _accessToken!,
        _refreshToken,
        serverUrl: sessionServer,
        username: sessionUsername,
      );
      if (persisted) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt(
            'token_saved_at', DateTime.now().millisecondsSinceEpoch);
        debugPrint(
          '[Auth] Rotated tokens persisted: '
          'access=${ApiService.tokenFp(_accessToken)} '
          'refresh=${ApiService.tokenFp(_refreshToken)}',
        );
      } else {
        debugPrint(
          '[Auth] ROTATION NOT PERSISTED: this session now holds a refresh '
          'token that only exists in memory - a restart will come back with a '
          'spent one (access=${ApiService.tokenFp(_accessToken)} '
          'refresh=${ApiService.tokenFp(_refreshToken)})',
        );
      }
    } catch (e) {
      debugPrint('[Auth] Failed to persist refreshed tokens: $e');
    }
    // Push new token to socket
    SocketService().updateToken(_accessToken!);
    // Keep the paired Wear OS app's cached token in sync.
    _pushSessionToWear();
    notifyListeners();
    return persisted;
  }

  /// Push the current session to the paired Wear OS app (if any). Safe
  /// to call unconditionally — the service is a no-op on non-Android
  /// platforms and when no watch is connected.
  void _pushSessionToWear() {
    if (AppPlatform.lacksPhonePlugins) return;
    if (isAudnext) {
      unawaited(WearAuthService.instance.clear());
      return;
    }
    final url = _serverUrl;
    final token = _accessToken;
    if (url == null || token == null) return;
    WearAuthService.instance.publish(
      serverUrl: url,
      backend: _backend.key,
      accessToken: token,
      refreshToken: _refreshToken,
      username: _username ?? '',
      userId: _userId,
      isLegacyToken: _isLegacyToken,
      customHeaders: _customHeaders,
      supportsTokenReturn: true,
    );
  }

  /// Adopt a token pair rotated by Android Auto or the paired Wear app.
  Future<void> adoptCompanionTokens() async {
    if (isAudnext) return;
    final server = _serverUrl;
    final username = _username;
    if (server == null || _accessToken == null) return;
    final tokens = await UserAccountService().loadPersistedTokens(
      server,
      username,
    );
    if (tokens?.accessToken == null) return;
    if (tokens!.accessToken == _accessToken) {
      // A launch that read a pair the watch path stored never passed it
      // through a rotation, so the saved account can still hold the spent
      // one, and switching back to that account later would send it.
      if (username != null) {
        await UserAccountService().updateTokens(
          server,
          username,
          tokens.accessToken!,
          refreshToken: tokens.refreshToken,
        );
      }
      return;
    }
    debugPrint(
      '[Auth] Taking the token pair stored outside the app (watch or '
      'background): access=${ApiService.tokenFp(tokens.accessToken)} '
      'refresh=${ApiService.tokenFp(tokens.refreshToken)}',
    );
    await _onTokensRefreshed(
      server,
      username,
      tokens.accessToken!,
      tokens.refreshToken,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('wear_token_pair_pending');
  }

  void _onAuthExpired(String sessionServer, String? sessionUsername) {
    // Swallowing this is how a dead session turns into fifteen minutes of
    // silent 401s instead of one "please sign in again", so name the guard.
    if (!_isCurrentSession(sessionServer, sessionUsername)) {
      debugPrint(
        '[Auth] Ignoring auth-expired for $sessionUsername@$sessionServer: '
        'current session is $_username@$_serverUrl',
      );
      return;
    }
    if (_accessToken == null || _authExpiryInProgress) return;
    _authExpiryInProgress = true;
    if (isAudnext) {
      unawaited(logout(keepServer: true).whenComplete(() => _authExpiryInProgress = false));
      return;
    }
    debugPrint(
      '[Auth] Token refresh failed, forcing re-login '
      '(access=${ApiService.tokenFp(_accessToken)} '
      'refresh=${ApiService.tokenFp(_refreshToken)})',
    );
    unawaited(SharedPreferences.getInstance().then((prefs) {
      final savedAt = prefs.getInt('token_saved_at');
      if (savedAt != null) {
        final age = Duration(
            milliseconds: DateTime.now().millisecondsSinceEpoch - savedAt);
        debugPrint(
            '[Auth] Expired session tokens were last persisted ${age.inHours}h ago');
      }
    }));
    // Show a message to the user
    final ctx = rootNavigatorKey.currentContext;
    final l = ctx != null ? AppLocalizations.of(ctx) : null;
    final msg = l?.authSignedOutKeepListening ??
        'You have been signed out. Downloads still play. Tap the red cloud to sign in again.';
    if (ctx != null)
      showOverlayToast(ctx, msg, icon: Icons.cloud_off_rounded);
    unawaited(
      _signOutKeepingAccount().whenComplete(() {
        _authExpiryInProgress = false;
      }),
    );
  }

  /// The session ran out: keep the account and the app running, drop the
  /// tokens, and carry on with what is on the phone. Playback keeps going;
  /// listening queues like offline and goes up after the next sign-in.
  Future<void> _signOutKeepingAccount() async {
    final server = _serverUrl;
    final user = _username;
    _accessToken = null;
    _refreshToken = null;
    _isLegacyToken = false;
    _userJson = null;
    _signedOut = true;
    AudioPlayerService().useApi(SignedOutPlayback.api());
    AudioPlayerService().clearShownPaused();
    SignedOutPlayback.started();
    if (!AppPlatform.lacksPhonePlugins) {
      AndroidAutoService().clearCache();
      CarPlayService().clearAndRefresh();
      WearAuthService.instance.clear();
    }
    BookOrbitApiService.clearCaches();
    try {
      if (server != null && user != null) {
        await UserAccountService().clearTokens(server, user);
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('token');
      await prefs.remove('refresh_token');
    } catch (e) {
      debugPrint('[Auth] Clearing the expired session failed: $e');
    }
    notifyListeners();
  }

  /// Open the app signed out on [account], whose session already ended, to
  /// listen to what is on the phone (the sign-in screen's play downloads).
  void continueSignedOut(SavedAccount account) {
    _serverUrl = account.serverUrl;
    _username = account.username;
    _userId = account.userId;
    _customHeaders = account.customHeaders;
    _backend = account.backend;
    _useLocalServer = false;
    _accessToken = null;
    _refreshToken = null;
    _userJson = null;
    _signedOut = true;
    SignedOutPlayback.started();
    debugPrint('[Auth] Continuing signed out as ${account.username}@${account.serverUrl}');
    notifyListeners();
  }

  /// Try to restore a saved session from SharedPreferences.
  /// If the server is unreachable, still restore credentials so offline mode works.
  Future<void> tryRestoreSession() async {
    final sw = Stopwatch()..start();
    debugPrint('[Auth] tryRestoreSession started');
    _isLoading = true;
    _startOnAbsorbingAfterAccountChange = false;
    _serverReachable = true;
    notifyListeners();

    try {
      debugPrint('[Auth] getting SharedPreferences...');
      final prefs = await SharedPreferences.getInstance();
      debugPrint(
        '[Auth] SharedPreferences loaded (${sw.elapsedMilliseconds}ms)',
      );
      final savedUrl = prefs.getString('server_url');
      final savedToken = prefs.getString('token');
      final savedRefreshToken = prefs.getString('refresh_token');
      final savedUsername = prefs.getString('username');
      final savedLibraryId = prefs.getString('default_library_id');
      _backend = ServerBackend.loadActive(prefs);
      // Restore ereader devices alongside other session data. /api/me doesn't
      // return them, so without this they'd stay empty until next login.
      await _restoreEreaderDevices();

      final tokenSavedAt = prefs.getInt('token_saved_at');
      final tokenAge = tokenSavedAt == null
          ? 'unknown'
          : '${Duration(milliseconds: DateTime.now().millisecondsSinceEpoch - tokenSavedAt).inHours}h';
      debugPrint(
        '[Auth] saved credentials: url=${savedUrl != null}, token=${savedToken != null}, refreshToken=${savedRefreshToken != null} '
        '(access=${ApiService.tokenFp(savedToken)}, refresh=${ApiService.tokenFp(savedRefreshToken)}, saved $tokenAge ago)',
      );

      if (savedUrl != null && savedToken != null) {
        // Always restore credentials so we can at least go offline
        final restoredUrl = normalizeServerUrl(savedUrl);
        if (restoredUrl != savedUrl) {
          await prefs.setString('server_url', restoredUrl);
          if (savedUsername != null) {
            await UserAccountService().updateAccountUrl(
              savedUrl,
              savedUsername,
              restoredUrl,
            );
          }
        }
        _serverUrl = restoredUrl;
        _accessToken = savedToken;
        _refreshToken = savedRefreshToken;
        _isLegacyToken = savedRefreshToken == null;
        debugPrint(
          '[Auth] Restored token: ${savedToken.substring(0, savedToken.length.clamp(0, 20))}... (${savedToken.length} chars, isLegacy=$_isLegacyToken)',
        );
        _username = savedUsername;
        _userId = prefs.getString('user_id');
        _defaultLibraryId = savedLibraryId;

        // Older releases stored one global header map. Saved accounts now own
        // their headers, but keep the global value as a migration fallback.
        final headersJson = prefs.getString('custom_headers');
        var legacyCustomHeaders = <String, String>{};
        if (headersJson != null) {
          try {
            legacyCustomHeaders = Map<String, String>.from(
              jsonDecode(headersJson) as Map,
            );
          } catch (_) {}
        }
        SavedAccount? restoredAccount;
        for (final account in UserAccountService().accounts) {
          if (normalizeServerUrl(account.serverUrl) == restoredUrl &&
              account.username == savedUsername) {
            restoredAccount = account;
            break;
          }
        }
        _customHeaders = restoredAccount?.customHeaders ?? legacyCustomHeaders;

        // Load local server config
        await _loadLocalServerSettings();

        final reachable = !(isAudnext && prefs.getBool('manual_offline_mode') == true) &&
            await _pingServers(restoredUrl, sw);
        _serverReachable = reachable;
        if (AppPlatform.isWeb && !reachable) {
          _accessToken = null;
          _refreshToken = null;
          _isLegacyToken = false;
        }

        // Fetch full user info (needed for isAdmin, permissions, etc.)
        if (reachable) {
          try {
            debugPrint('[Auth] fetching /me... (${sw.elapsedMilliseconds}ms)');
            final api = _createSessionApi(
              baseUrl: activeServerUrl!,
              token: savedToken,
              refreshToken: savedRefreshToken,
              isLegacyToken: _isLegacyToken,
            );
            // Prefer /api/authorize over /api/me because it returns the
            // full login payload (including ereaderDevices) — /api/me drops
            // those extras. Fall back to /api/me if authorize fails (older
            // server versions).
            final auth = await api.authorize();
            if (auth != null) {
              final user = auth['user'] as Map<String, dynamic>?;
              if (user != null) {
                _userJson = user;
                _userId = user['id'] as String?;
              }
              final devicesRaw = auth['ereaderDevices'] as List<dynamic>?;
              if (devicesRaw != null) {
                _ereaderDevices = devicesRaw.cast<Map<String, dynamic>>();
                await _persistEreaderDevices();
              }
              _applyAuthorizeServerInfo(auth, activeServerUrl!);
              final defaultLib = auth['userDefaultLibraryId'] as String?;
              if (defaultLib != null) _defaultLibraryId = defaultLib;
            } else {
              final me = await api.getMe();
              if (me != null) {
                _userJson = me;
                _userId = me['id'] as String?;
              } else {
                debugPrint('[Auth] /me returned null (token may be invalid)');
              }
            }
            debugPrint(
              '[Auth] authorize/me done (${sw.elapsedMilliseconds}ms)',
            );
          } catch (_) {}
          _fetchServerVersion(activeServerUrl!);
        }
      } else if (savedUrl != null) {
        // A rejected refresh clears credentials but keeps enough identity to
        // prefill the login form instead of making the user re-enter the server.
        _serverUrl = normalizeServerUrl(savedUrl);
        _username = savedUsername;
      }
    } catch (e) {
      // Restore failed — but if we already set credentials, keep them
      debugPrint(
        '[Auth] tryRestoreSession error: $e (${sw.elapsedMilliseconds}ms)',
      );
      _serverReachable = false;
    }

    debugPrint(
      '[Auth] tryRestoreSession done, isAuthenticated=$isAuthenticated (${sw.elapsedMilliseconds}ms)',
    );
    ApiService.appReady = true;
    if (isAuthenticated) {
      try {
        final api = apiService;
        if (api is AudnextApiService && !_serverReachable) {
          await api.prepareLocal();
        } else {
          await api?.ensureMediaReady();
        }
      } catch (e) {
        debugPrint('[Auth] Media proxy did not start: $e');
      }
      _pushSessionToWear();
    }
    _isLoading = false;
    notifyListeners();
  }

  bool _ensuringUserInfo = false;

  // Bumped whenever the signed-in account changes, so an answer that was
  // still on its way for the account before can't land on the next one.
  int _accountGen = 0;

  /// Public entry point for the reconnect paths (e.g. LibraryProvider going
  /// back online for a remote server, which doesn't flow through the
  /// `_serverReachable` setter). No-op once the user info is already loaded.
  Future<void> ensureUserInfoLoaded() => _ensureUserInfo();

  /// Fetch the current user's full info (type, permissions, ereader devices)
  /// when we never managed to load it — e.g. the app launched while the server
  /// was momentarily unreachable, so `tryRestoreSession` skipped the /me fetch
  /// and `isAdmin` is stuck false. Called when the server becomes reachable
  /// again so the admin settings appear without a force-close. No-op once we
  /// already have the user.
  Future<void> _ensureUserInfo() async {
    if (_userJson != null || _ensuringUserInfo) return;
    if (!isAuthenticated || _accessToken == null || activeServerUrl == null)
      return;
    _ensuringUserInfo = true;
    final gen = _accountGen;
    try {
      final api = _createSessionApi(
        baseUrl: activeServerUrl!,
        token: _accessToken!,
        refreshToken: _refreshToken,
        isLegacyToken: _isLegacyToken,
      );
      final auth = await api.authorize();
      if (gen != _accountGen) return;
      if (auth != null) {
        final user = auth['user'] as Map<String, dynamic>?;
        if (user != null) {
          _userJson = user;
          _userId = user['id'] as String?;
        }
        final devicesRaw = auth['ereaderDevices'] as List<dynamic>?;
        if (devicesRaw != null) {
          _ereaderDevices = devicesRaw.cast<Map<String, dynamic>>();
          await _persistEreaderDevices();
        }
        _applyAuthorizeServerInfo(auth, activeServerUrl!);
        final defaultLib = auth['userDefaultLibraryId'] as String?;
        if (defaultLib != null) _defaultLibraryId = defaultLib;
      } else {
        final me = await api.getMe();
        if (gen != _accountGen) return;
        if (me != null) {
          _userJson = me;
          _userId = me['id'] as String?;
        }
      }
      if (_userJson != null) {
        if (isAudnext) _serverReachable = true;
        debugPrint(
          '[Auth] Loaded user info on reconnect (type=${_userJson?['type']})',
        );
        notifyListeners();
      }
    } catch (e) {
      debugPrint('[Auth] _ensureUserInfo failed: $e');
    } finally {
      _ensuringUserInfo = false;
    }
  }

  /// Login with username/password.
  ///
  /// [l] is used to localize error messages stored in [errorMessage]. If null,
  /// English fallbacks are used (e.g. when called from a non-UI context).
  Future<bool> login({
    required String serverUrl,
    required String username,
    required String password,
    Map<String, String> customHeaders = const {},
    ServerBackend backend = ServerBackend.audiobookshelf,
    String? magicLink,
    String? telegramCode,
    Map<String, dynamic>? geetest,
    AppLocalizations? l,
  }) async {
    _accountGen++;
    _errorMessage = null;
    _needsNewBookOrbitPassword = false;
    audnextLoginError = null;
    if (backend.isAudnext) customHeaders = AudnextClient.customHeaders(customHeaders);
    final url = backend.isAudnext
        ? AudnextClient.siteOrigin(serverUrl)
        : normalizeServerUrl(serverUrl);

    // The Audnext sign-in already checks /site before sending credentials.
    final reachable = backend.isAudnext || await ApiService.pingServer(
      url,
      customHeaders: customHeaders,
      backend: backend,
    );
    if (!reachable) {
      _errorMessage =
          l?.authCannotReachServer(url) ?? 'Cannot reach server at $url';
      return false;
    }

    // Attempt login
    final (result, statusCode) = backend.isBookOrbit && magicLink != null
        ? await BookOrbitApiService.signInWithMagicLink(
            serverUrl: url,
            link: magicLink,
            customHeaders: customHeaders,
          )
        : await ApiService.login(
            serverUrl: url,
            username: username,
            password: password,
            customHeaders: customHeaders,
            backend: backend,
            telegramCode: telegramCode,
            geetest: geetest,
          );

    if (backend.isAudnext && (result == null || result['audnextError'] != null)) {
      audnextLoginError = result?['audnextError'] as String?;
      _errorMessage = statusCode == 401
          ? (l?.authInvalidUsernameOrPassword ?? 'Invalid username or password')
          : result?['message'] as String? ?? l?.loginFailed;
      return false;
    }
    if (result?['bookOrbitPasswordOff'] == true) {
      _errorMessage = l?.authBookOrbitPasswordOff ??
          'Password sign-in is turned off on this server. Sign in with a magic link or single sign-on.';
      return false;
    }
    if (result?['bookOrbitMagicLinkBrowserOnly'] == true) {
      _errorMessage = l?.authBookOrbitMagicLinkBrowserOnly ??
          'This server only accepts magic links in a browser. Sign in with your password or an API key instead.';
      return false;
    }
    if (result?['bookOrbitDefaultPassword'] == true) {
      _needsNewBookOrbitPassword = true;
      _errorMessage = l?.authBookOrbitDefaultPassword ??
          'This account still has its default password. Change it in BookOrbit, then sign in again.';
      return false;
    }
    if (result == null && statusCode == 429) {
      _errorMessage = l?.authTooManyTries ??
          'Too many sign-in tries. Wait a few minutes and try again.';
      return false;
    }
    if (result == null) {
      _errorMessage = statusCode == 401
          ? (l?.authInvalidUsernameOrPassword ?? 'Invalid username or password')
          : await _wrongServerTypeMessage(url, backend, customHeaders, l) ??
              (l?.authLoginFailedDetail ??
                  'Login failed - check your server address and credentials');
      return false;
    }

    // Extract user info
    final user = result['user'] as Map<String, dynamic>?;
    if (user == null) {
      _errorMessage =
          l?.authUnexpectedServerResponse ?? 'Unexpected server response';
      return false;
    }

    if (isAudnext) await _leaveAudnext();
    BookOrbitApiService.clearCaches();
    _serverUrl = url;
    // The old account's local address must not pair with the new
    // tokens while the rest of the switch is still awaiting.
    _useLocalServer = false;
    _backend = backend;
    // Prefer the JWTs returned inside user by current servers, while accepting
    // the top-level shape and legacy token used by older servers.
    final tokens = AuthTokens.fromResponse(result);
    if (tokens.token == null) {
      _errorMessage =
          l?.authUnexpectedServerResponse ?? 'Unexpected server response';
      return false;
    }
    _signedOut = false;
    _isLegacyToken = tokens.isLegacy;
    _accessToken = tokens.token;
    _refreshToken = tokens.refreshToken;
    _serverReachable = true;
    debugPrint('[Auth] Login response keys: ${result.keys.toList()}');
    final serverSettings = result['serverSettings'];
    debugPrint('[Auth] Server version='
        '${serverSettings is Map ? serverSettings['version'] : null} '
        'source=${result['Source']}');
    debugPrint('[Auth] Login user keys: ${user.keys.toList()}');
    debugPrint(
      '[Auth] accessToken=${tokens.accessToken != null}, refreshToken=${tokens.refreshToken != null}, legacyToken=${tokens.legacyToken != null}, isLegacy=$_isLegacyToken',
    );
    if (!isAudnext) debugPrint(
      '[Auth] Token being used: ${_accessToken != null ? '${_accessToken!.substring(0, _accessToken!.length.clamp(0, 20))}... (${_accessToken!.length} chars)' : 'null'}',
    );
    _username = user['username'] as String?;
    _userId = user['id'] as String?;
    _defaultLibraryId = result['userDefaultLibraryId'] as String?;
    _userJson = user;
    _serverSettings = result['serverSettings'] as Map<String, dynamic>?;
    _customHeaders = customHeaders;
    // Ereader devices come at the top level of the login response.
    final devicesRaw = result['ereaderDevices'] as List<dynamic>?;
    _ereaderDevices = devicesRaw?.cast<Map<String, dynamic>>() ?? const [];
    await _persistEreaderDevices();

    // Try to get version from login response first, fall back to /status
    final loginVersion =
        result['serverVersion'] as String? ??
        (_serverSettings?['version'] as String?);
    if (loginVersion != null && loginVersion.isNotEmpty) {
      _serverVersion = loginVersion;
      ApiService.cacheServerVersion(url, loginVersion);
    } else {
      _fetchServerVersion(url);
    }

    // Persist session
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('server_url', _serverUrl!);
      await prefs.setString(ServerBackend.prefsKey, _backend.key);
      // Refresh token first: a crash between the two writes then leaves the old
      // access token beside the NEW refresh token, which recovers itself. The
      // other order is the one that strands a spent refresh token.
      if (_refreshToken != null) {
        await prefs.setString('refresh_token', _refreshToken!);
      } else {
        await prefs.remove('refresh_token');
      }
      if (_accessToken != null) await prefs.setString('token', _accessToken!);
      if (_username != null) await prefs.setString('username', _username!);
      if (_userId != null) await prefs.setString('user_id', _userId!);
      if (_defaultLibraryId != null) {
        await prefs.setString('default_library_id', _defaultLibraryId!);
      } else {
        await prefs.remove('default_library_id');
      }
      if (customHeaders.isNotEmpty) {
        await prefs.setString('custom_headers', jsonEncode(customHeaders));
      } else {
        await prefs.remove('custom_headers');
      }
    } catch (_) {}

    // Save to multi-account service
    try {
      await UserAccountService().saveAccount(
        SavedAccount(
          serverUrl: _serverUrl!,
          username: _username ?? '',
          token: _accessToken ?? '',
          refreshToken: _refreshToken,
          userId: _userId,
          isLegacyToken: _isLegacyToken,
          customHeaders: customHeaders,
          backend: _backend,
        ),
      );
    } catch (e) {
      debugPrint('[Auth] Saving the account failed: $e');
    }

    await _onAccountActivated();
    await apiService?.ensureMediaReady();

    if (!AppPlatform.lacksPhonePlugins) {
      await HomeWidgetService().clearStats();
      HomeWidgetService().refreshStats(force: true);
      _pushSessionToWear();
    }
    _startOnAbsorbingAfterAccountChange = true;
    unawaited(SettingsSyncService().onAccountChanged());
    _isLoading = false;
    notifyListeners();
    return true;
  }

  /// When a sign-in fails for a reason other than bad credentials, check
  /// whether the server is the other kind and say so.
  Future<String?> _wrongServerTypeMessage(
    String url,
    ServerBackend tried,
    Map<String, String> customHeaders,
    AppLocalizations? l,
  ) async {
    try {
      if (!tried.isBookOrbit) {
        final probe = await BookOrbitApiService.probe(
          url,
          customHeaders: customHeaders,
          timeout: const Duration(seconds: 5),
        );
        if (probe.ok) {
          return l?.authServerIsBookOrbit ??
              'This is a BookOrbit server. Choose BookOrbit above the server address.';
        }
      } else {
        final version = await ApiService.getServerVersion(
          url,
          customHeaders: customHeaders,
          backend: ServerBackend.audiobookshelf,
        );
        if (version != null) {
          return l?.authServerIsAudiobookshelf ??
              'This is an Audiobookshelf server. Choose Audiobookshelf above the server address.';
        }
      }
    } catch (_) {}
    return null;
  }

  /// Login with an admin-generated API key. Skips `/login` entirely - the key
  /// is just a bearer token. Treated as a legacy token (no refresh) since API
  /// keys don't expire and don't have a refresh-token counterpart.
  Future<bool> loginWithApiKey({
    required String serverUrl,
    required String apiKey,
    Map<String, String> customHeaders = const {},
    ServerBackend backend = ServerBackend.audiobookshelf,
    AppLocalizations? l,
  }) async {
    _accountGen++;
    _errorMessage = null;

    final url = normalizeServerUrl(serverUrl);

    final reachable = await ApiService.pingServer(
      url,
      customHeaders: customHeaders,
      backend: backend,
    );
    if (!reachable) {
      _errorMessage =
          l?.authCannotReachServer(url) ?? 'Cannot reach server at $url';
      return false;
    }

    final (user, statusCode) = await ApiService.loginWithApiKey(
      serverUrl: url,
      apiKey: apiKey,
      customHeaders: customHeaders,
      backend: backend,
    );

    if (user == null) {
      _errorMessage = statusCode == 401
          ? (l?.authInvalidApiKey ?? 'Invalid API key')
          : (l?.authLoginFailedDetail ??
                'Login failed - check your server address and API key');
      return false;
    }

    if (isAudnext) await _leaveAudnext();
    _signedOut = false;
    _serverUrl = url;
    _useLocalServer = false;
    _backend = backend;
    _accessToken = apiKey;
    _refreshToken = null;
    _isLegacyToken = true;
    _username = user['username'] as String?;
    _userId = user['id'] as String?;
    _defaultLibraryId = null;
    _userJson = user;
    _serverSettings = null;
    _serverReachable = true;
    _customHeaders = customHeaders;

    _fetchServerVersion(url);

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('server_url', _serverUrl!);
      await prefs.setString(ServerBackend.prefsKey, _backend.key);
      await prefs.setString('token', _accessToken!);
      await prefs.remove('refresh_token');
      if (_username != null) await prefs.setString('username', _username!);
      if (_userId != null) await prefs.setString('user_id', _userId!);
      if (customHeaders.isNotEmpty) {
        await prefs.setString('custom_headers', jsonEncode(customHeaders));
      } else {
        await prefs.remove('custom_headers');
      }
    } catch (_) {}

    try {
      await UserAccountService().saveAccount(
        SavedAccount(
          serverUrl: _serverUrl!,
          username: _username ?? '',
          token: _accessToken!,
          refreshToken: null,
          userId: _userId,
          isLegacyToken: true,
          customHeaders: customHeaders,
          backend: _backend,
        ),
      );
    } catch (e) {
      debugPrint('[Auth] Saving the account failed: $e');
    }

    await _onAccountActivated();

    if (!AppPlatform.lacksPhonePlugins) {
      await HomeWidgetService().clearStats();
      HomeWidgetService().refreshStats(force: true);
      _pushSessionToWear();
    }
    _startOnAbsorbingAfterAccountChange = true;
    unawaited(SettingsSyncService().onAccountChanged());
    _isLoading = false;
    notifyListeners();
    return true;
  }

  /// Login using OIDC callback response data.
  /// [result] is the JSON from /auth/openid/callback — same shape as /login response.
  ///
  /// [l] is used to localize error messages stored in [errorMessage]. If null,
  /// English fallbacks are used.
  Future<bool> loginWithOidc({
    required String serverUrl,
    required Map<String, dynamic> result,
    Map<String, String> customHeaders = const {},
    ServerBackend backend = ServerBackend.audiobookshelf,
    AppLocalizations? l,
  }) async {
    _errorMessage = null;

    final url = normalizeServerUrl(serverUrl);

    final user = result['user'] as Map<String, dynamic>?;
    if (user == null) {
      _errorMessage =
          l?.authSsoUnexpectedResponse ?? 'SSO returned an unexpected response';
      notifyListeners();
      return false;
    }

    if (isAudnext) await _leaveAudnext();
    _signedOut = false;
    BookOrbitApiService.clearCaches();
    _serverUrl = url;
    _useLocalServer = false;
    _backend = backend;
    final tokens = AuthTokens.fromResponse(result);
    if (tokens.token == null) {
      _errorMessage =
          l?.authSsoUnexpectedResponse ?? 'SSO returned an unexpected response';
      notifyListeners();
      return false;
    }
    _isLegacyToken = tokens.isLegacy;
    _accessToken = tokens.token;
    _refreshToken = tokens.refreshToken;
    debugPrint('[Auth] OIDC response keys: ${result.keys.toList()}');
    debugPrint('[Auth] OIDC user keys: ${user.keys.toList()}');
    debugPrint(
      '[Auth] accessToken=${tokens.accessToken != null}, refreshToken=${tokens.refreshToken != null}, legacyToken=${tokens.legacyToken != null}, isLegacy=$_isLegacyToken',
    );
    debugPrint(
      '[Auth] Token being used: ${_accessToken != null ? '${_accessToken!.substring(0, _accessToken!.length.clamp(0, 20))}... (${_accessToken!.length} chars)' : 'null'}',
    );
    _username = user['username'] as String?;
    _userId = user['id'] as String?;
    _defaultLibraryId = result['userDefaultLibraryId'] as String?;
    _userJson = user;
    _serverSettings = result['serverSettings'] as Map<String, dynamic>?;
    _serverReachable = true;
    _customHeaders = customHeaders;
    final devicesRaw = result['ereaderDevices'] as List<dynamic>?;
    _ereaderDevices = devicesRaw?.cast<Map<String, dynamic>>() ?? const [];
    await _persistEreaderDevices();

    // Try to get version from response first, fall back to /status
    final oidcVersion =
        result['serverVersion'] as String? ??
        (_serverSettings?['version'] as String?);
    if (oidcVersion != null && oidcVersion.isNotEmpty) {
      _serverVersion = oidcVersion;
      ApiService.cacheServerVersion(url, oidcVersion);
    } else {
      _fetchServerVersion(url);
    }

    // Persist session
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('server_url', _serverUrl!);
      await prefs.setString(ServerBackend.prefsKey, _backend.key);
      // Refresh token first: a crash between the two writes then leaves the old
      // access token beside the NEW refresh token, which recovers itself. The
      // other order is the one that strands a spent refresh token.
      if (_refreshToken != null)
        await prefs.setString('refresh_token', _refreshToken!);
      if (_accessToken != null) await prefs.setString('token', _accessToken!);
      if (_username != null) await prefs.setString('username', _username!);
      if (_userId != null) await prefs.setString('user_id', _userId!);
      if (_defaultLibraryId != null) {
        await prefs.setString('default_library_id', _defaultLibraryId!);
      }
      if (customHeaders.isNotEmpty) {
        await prefs.setString('custom_headers', jsonEncode(customHeaders));
      } else {
        await prefs.remove('custom_headers');
      }
    } catch (_) {}

    // Save to multi-account service
    try {
      await UserAccountService().saveAccount(
        SavedAccount(
          serverUrl: _serverUrl!,
          username: _username ?? '',
          token: _accessToken ?? '',
          refreshToken: _refreshToken,
          userId: _userId,
          isLegacyToken: _isLegacyToken,
          customHeaders: customHeaders,
          backend: _backend,
        ),
      );
    } catch (e) {
      debugPrint('[Auth] Saving the account failed: $e');
    }

    await _onAccountActivated();
    await apiService?.ensureMediaReady();

    if (!AppPlatform.lacksPhonePlugins) {
      await HomeWidgetService().clearStats();
      HomeWidgetService().refreshStats(force: true);
      _pushSessionToWear();
    }
    _startOnAbsorbingAfterAccountChange = true;
    unawaited(SettingsSyncService().onAccountChanged());
    _isLoading = false;
    notifyListeners();
    return true;
  }

  // Browsers use the page's own address. Audnext sessions are bound to
  // the HTTPS origin where the site issued their cookies.
  bool get _canUseLocalServer => !AppPlatform.isWeb && !isAudnext;

  /// Load local server settings from PlayerSettings.
  Future<void> _loadLocalServerSettings() async {
    if (!_canUseLocalServer) {
      _localServerEnabled = false;
      _localServerUrl = '';
      _useLocalServer = false;
      return;
    }
    _localServerEnabled = await PlayerSettings.getLocalServerEnabled();
    final savedUrl = await PlayerSettings.getLocalServerUrl();
    _localServerUrl = normalizeServerUrl(savedUrl);
    if (_localServerUrl != savedUrl) {
      await PlayerSettings.setLocalServerUrl(_localServerUrl);
    }
    if (_localServerEnabled) {
      debugPrint(
        '[Auth] Local server config loaded: enabled=$_localServerEnabled, url=${_localServerUrl.isNotEmpty ? "(set)" : "(empty)"}',
      );
    }
  }

  /// Refresh in-memory state to match the now-active account's scope. Call
  /// after `UserAccountService.saveAccount()` so settings cached from the
  /// previous account don't leak across. The big one is the local-server
  /// override: if left stale, API calls route to the previous account's
  /// local URL with the new account's token, producing 401s.
  Future<void> _onAccountActivated() async {
    PlayerSettings.notifySettingsChanged();
    if (!AppPlatform.lacksPhonePlugins) {
      await EqualizerService().reloadForActiveAccount();
    }

    await _loadLocalServerSettings();
    _useLocalServer = false;
    if (_localServerEnabled && _localServerUrl.isNotEmpty) {
      final connectivity = await Connectivity().checkConnectivity();
      // A computer is as likely wired or on a VPN as on WiFi.
      if (AppPlatform.isDesktop ||
          connectivity.contains(ConnectivityResult.wifi) ||
          connectivity.contains(ConnectivityResult.ethernet) ||
          connectivity.contains(ConnectivityResult.vpn)) {
        final localReachable = await ApiService.pingServer(
          _localServerUrl,
          customHeaders: _customHeaders,
        ).timeout(const Duration(seconds: 2), onTimeout: () => false);
        if (localReachable) {
          debugPrint('[Auth] Local server reachable - using local');
          _useLocalServer = true;
        }
      }
    }
  }

  /// The launch-time local ping answering after the two-second decision
  /// already went to remote. Switch quietly; the library reloads on the
  /// local address through the usual auth notification.
  /// Whether the account's server answers, asking its local address too
  /// when one is set. Local answering inside two seconds wins outright,
  /// otherwise this goes with the remote answer and a local reply inside six
  /// seconds still switches over quietly. No WiFi gate - a local address can
  /// sit behind a VPN or Tailscale and answer on cellular, and a LAN address
  /// off its network just fails in the background. The remote ping is capped
  /// at five seconds so a silently dropping proxy or dead network path can't
  /// hold up a launch or an account switch; the health check re-probes every
  /// minute, so a false offline corrects itself.
  Future<bool> _pingServers(String remoteUrl, Stopwatch sw) async {
    if (_localServerEnabled && _localServerUrl.isNotEmpty) {
      final connectivity = await Connectivity().checkConnectivity();
      debugPrint(
        '[Auth] Local server enabled, pinging local and remote together '
        '(net=${connectivity.map((c) => c.name).join(',')}) (${sw.elapsedMilliseconds}ms)',
      );
      final localPing = ApiService.pingServer(
        _localServerUrl,
        customHeaders: _customHeaders,
      ).timeout(const Duration(seconds: 6), onTimeout: () => false);
      final remotePing = ApiService.pingServer(
        remoteUrl,
        customHeaders: _customHeaders,
      ).timeout(const Duration(seconds: 5), onTimeout: () => false);
      final localReachable = await localPing.timeout(
        const Duration(seconds: 2),
        onTimeout: () => false,
      );
      if (localReachable) {
        debugPrint(
          '[Auth] Local server reachable - using local (${sw.elapsedMilliseconds}ms)',
        );
        _useLocalServer = true;
        return true;
      }
      unawaited(localPing.then(_adoptLateLocalAnswer));
      final reachable = await remotePing;
      debugPrint(
        '[Auth] remote ping result: reachable=$reachable (${sw.elapsedMilliseconds}ms)',
      );
      return reachable;
    }
    debugPrint('[Auth] pinging remote server... (${sw.elapsedMilliseconds}ms)');
    final reachable = await ApiService.pingServer(
      remoteUrl,
      customHeaders: _customHeaders,
    ).timeout(const Duration(seconds: 5), onTimeout: () => false);
    debugPrint(
      '[Auth] remote ping result: reachable=$reachable (${sw.elapsedMilliseconds}ms)',
    );
    return reachable;
  }

  void _adoptLateLocalAnswer(bool reachable) {
    if (!reachable || _useLocalServer) return;
    if (!_localServerEnabled || _localServerUrl.isEmpty || _serverUrl == null) {
      return;
    }
    _useLocalServer = true;
    _serverReachable = true;
    debugPrint('[Auth] Local server answered late - switching to local');
    SocketService().switchServer(activeServerUrl!);
    _movePlayerToActiveAddress();
    notifyListeners();
  }

  /// The library passes an address change on to the player when the screen
  /// next redraws, which never happens while the app is in the background.
  /// A book started from the car then kept saving to the home address for
  /// the whole drive, so the player is told here as well.
  void _movePlayerToActiveAddress() {
    final api = apiService;
    if (api == null) return;
    final player = AudioPlayerService();
    player.useApi(api);
    player.resetServerSyncBackoff();
  }

  /// Check if the configured local server is reachable.
  /// Called on WiFi connectivity changes by LibraryProvider.
  Future<void> checkLocalServer() async {
    if (!_canUseLocalServer) return;
    if (!_localServerEnabled || _localServerUrl.isEmpty || _serverUrl == null)
      return;
    final wasLocal = _useLocalServer;
    try {
      final reachable = await ApiService.pingServer(
        _localServerUrl,
        customHeaders: _customHeaders,
      ).timeout(const Duration(seconds: 6), onTimeout: () => false);
      _useLocalServer = reachable;
      if (reachable) _serverReachable = true;
    } catch (_) {
      _useLocalServer = false;
    }
    if (_useLocalServer != wasLocal) {
      debugPrint('[Auth] Local server switch: useLocal=$_useLocalServer');
      SocketService().switchServer(activeServerUrl!);
      _movePlayerToActiveAddress();
      final ctx = rootNavigatorKey.currentContext;
      final l = ctx != null ? AppLocalizations.of(ctx) : null;
      _showServerToast(
        _useLocalServer
            ? (l?.authSwitchedToLocalServer ?? 'Switched to local server')
            : (l?.authSwitchedToRemoteServer ?? 'Switched to remote server'),
      );
      notifyListeners();
    }
  }

  /// Revert to the remote server URL (e.g. when WiFi disconnects).
  void clearLocalOverride() {
    if (!_useLocalServer) return;
    _useLocalServer = false;
    debugPrint('[Auth] Cleared local server override, back to remote');
    if (_serverUrl != null) {
      SocketService().switchServer(_serverUrl!);
    }
    _movePlayerToActiveAddress();
    final ctx = rootNavigatorKey.currentContext;
    final l = ctx != null ? AppLocalizations.of(ctx) : null;
    _showServerToast(
      l?.authSwitchedToRemoteServer ?? 'Switched to remote server',
    );
    notifyListeners();
  }

  void _showServerToast(String message) {
    try {
      final ctx = rootNavigatorKey.currentContext;
      if (ctx == null) return;
      showOverlayToast(ctx, message, icon: Icons.dns_rounded);
    } catch (_) {}
  }

  /// Update local server settings from the UI.
  Future<void> setLocalServerConfig({
    required bool enabled,
    required String url,
  }) async {
    if (!_canUseLocalServer) return;
    final normalizedUrl = normalizeServerUrl(url);
    _localServerEnabled = enabled;
    _localServerUrl = normalizedUrl;
    await PlayerSettings.setLocalServerEnabled(enabled);
    await PlayerSettings.setLocalServerUrl(normalizedUrl);
    if (!enabled) clearLocalOverride();
  }

  /// Logout and clear stored session.
  /// Fetch server version asynchronously (non-blocking).
  void _fetchServerVersion(String url) async {
    final gen = _accountGen;
    try {
      final version = await ApiService.getServerVersion(
        url,
        customHeaders: _customHeaders,
        backend: _backend,
      );
      if (version != null && gen == _accountGen) {
        _serverVersion = version;
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<void> _leaveAudnext() async {
    if (!isAudnext) return;
    if (AudioPlayerService().hasBook) await AudioPlayerService().stop();
    AudnextApiService.detach();
    _sessionApi = null;
    _sessionApiKey = null;
  }

  Future<void> logout({
    bool forgetAccount = true,
    bool keepServer = false,
    bool revokeServerSession = false,
    bool allDevices = false,
  }) async {
    if (revokeServerSession) await adoptCompanionTokens();
    _accountGen++;
    _signedOut = false;

    // Stop any active playback
    try {
      final player = AudioPlayerService();
      player.clearShownPaused();
      if (player.hasBook) {
        await player.pause();
        await player.stop();
      }
    } catch (_) {}

    if (!AppPlatform.lacksPhonePlugins) {
      AndroidAutoService().clearCache();
      CarPlayService().clearAndRefresh();
    }

    // Drop the per-library search index so the next account can't reuse it.
    BookSearchIndex().clear();

    if (!AppPlatform.lacksPhonePlugins) await HomeWidgetService().clearStats();

    // Clear cached session metadata for this user (track URLs would be invalid
    // on next login anyway)
    await SessionCache.clearAll();
    BookOrbitApiService.clearCaches();

    // Remove account from saved accounts list
    final logoutServer = _serverUrl;
    final logoutUser = _username;

    // Only an explicit sign-out revokes the server session. Account switches
    // and auth-expiry cleanup intentionally keep their existing local behavior.
    if (revokeServerSession &&
        logoutServer != null &&
        _accessToken != null &&
        (_refreshToken != null || isAudnext)) {
      final api = _createSessionApi(
        baseUrl: logoutServer,
        token: _accessToken!,
        refreshToken: _refreshToken,
        isLegacyToken: _isLegacyToken,
      );
      await api.revokeServerSession(allDevices: allDevices);
    }
    if (isAudnext) {
      if (_accessToken != null && logoutServer != null && !revokeServerSession) {
        await AudnextClient.forget(logoutServer, _accessToken!);
      }
      await _leaveAudnext();
    }

    _accessToken = null;
    _refreshToken = null;
    _isLegacyToken = false;
    if (forgetAccount) {
      _serverUrl = keepServer ? logoutServer : null;
      _username = null;
    }
    _userId = null;
    _defaultLibraryId = null;
    _userJson = null;
    _serverSettings = null;
    _serverVersion = null;
    _startOnAbsorbingAfterAccountChange = false;
    _errorMessage = null;
    _ereaderDevices = const [];
    await _persistEreaderDevices();

    try {
      if (logoutServer != null && logoutUser != null) {
        if (forgetAccount) {
          await UserAccountService().removeAccount(logoutServer, logoutUser);
        } else {
          await UserAccountService().clearTokens(logoutServer, logoutUser);
        }
      }
      final prefs = await SharedPreferences.getInstance();
      if (forgetAccount) {
        if (keepServer && logoutServer != null) {
          await prefs.setString('server_url', logoutServer);
        } else {
          await prefs.remove('server_url');
        }
      }
      await prefs.remove('token');
      await prefs.remove('refresh_token');
      if (forgetAccount) await prefs.remove('username');
      await prefs.remove('user_id');
      await prefs.remove('default_library_id');
    } catch (_) {}

    if (!AppPlatform.lacksPhonePlugins) WearAuthService.instance.clear();

    notifyListeners();
  }

  /// Switch to a saved account without going through the login screen.
  /// Stops playback, swaps credentials, and notifies listeners so the
  /// app reloads with the new user's data.
  Future<bool> switchToAccount(SavedAccount account) async {
    if (account.token.isEmpty) return false;
    final gen = ++_accountGen;
    await adoptCompanionTokens();

    // Stop current playback
    try {
      final player = AudioPlayerService();
      player.clearShownPaused();
      if (player.hasBook) {
        await player.pause();
        await player.stop();
      }
    } catch (_) {}

    if (!AppPlatform.lacksPhonePlugins) {
      AndroidAutoService().clearCache();
      CarPlayService().clearAndRefresh();
    }
    BookOrbitApiService.clearCaches();

    // Set the new account as active in the account service. It may have been
    // removed since the caller loaded its saved-account row.
    if (isAudnext) await _leaveAudnext();
    final selected = UserAccountService().switchTo(
      account.serverUrl,
      account.username,
    );
    if (selected == null) return false;
    _startOnAbsorbingAfterAccountChange = true;

    // Notify widgets that read scoped settings (e.g. card button layout) so
    // they reload from the new account's ScopedPrefs instead of keeping the
    // previous account's values cached in widget state.
    PlayerSettings.notifySettingsChanged();

    // Synchronous PlayerSettings caches are loaded at startup, so refresh
    // them from the new account's scope or playback keeps the old account's
    // values until restart.
    PlayerSettings.showExplicitBadge =
        await PlayerSettings.getShowExplicitBadge();
    PlayerSettings.showEbookBadge = await PlayerSettings.getShowEbookBadge();
    PlayerSettings.mp3IndexSeeking = await PlayerSettings.getMp3IndexSeeking();
    PlayerSettings.coverSize = await PlayerSettings.getCoverSize();
    PlayerSettings.cardButtonFill = await PlayerSettings.getCardButtonFill();
    PlayerSettings.cardControlShapes = await PlayerSettings.getCardControlShapes();
    PlayerSettings.haptics = await PlayerSettings.getHaptics();

    // The look of the app is kept per account too, and was only read at
    // startup: the theme, colors and Material 3 Expressive shapes stayed the
    // previous account's until the app was restarted.
    try {
      await applyAppearanceFromPrefs();
    } catch (e) {
      debugPrint('[Auth] Appearance not reapplied after the account switch: $e');
    }

    // Reload EQ settings from the new account's scope. Without this the
    // EqualizerService singleton keeps the previous account's in-memory
    // state and would write it back into the new scope on any change.
    if (!AppPlatform.lacksPhonePlugins) {
      await EqualizerService().reloadForActiveAccount();
    }

    // Set credentials
    _signedOut = false;
    _serverUrl = selected.serverUrl;
    _useLocalServer = false;
    _backend = selected.backend;
    _accessToken = selected.token;
    _refreshToken = selected.refreshToken;
    _isLegacyToken = selected.isLegacyToken;
    _username = selected.username;
    _userId = selected.userId;
    _customHeaders = selected.customHeaders;
    _defaultLibraryId = null;
    _userJson = null;
    _serverSettings = null;
    _serverVersion = null;
    _errorMessage = null;
    _serverReachable = true;

    // Persist as the active session
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('server_url', _serverUrl!);
      await prefs.setString(ServerBackend.prefsKey, _backend.key);
      // Refresh token first, for the same reason as the other persist sites.
      if (_refreshToken != null) {
        await prefs.setString('refresh_token', _refreshToken!);
      } else {
        await prefs.remove('refresh_token');
      }
      if (_accessToken != null) await prefs.setString('token', _accessToken!);
      if (_username != null) await prefs.setString('username', _username!);
      if (_userId != null) {
        await prefs.setString('user_id', _userId!);
      } else {
        await prefs.remove('user_id');
      }
      await prefs.remove('default_library_id');
      if (_customHeaders.isNotEmpty) {
        await prefs.setString('custom_headers', jsonEncode(_customHeaders));
      } else {
        await prefs.remove('custom_headers');
      }
    } catch (_) {}

    if (!AppPlatform.lacksPhonePlugins) {
      await HomeWidgetService().clearStats();
      HomeWidgetService().refreshStats(force: true);
    }

    // Ping first, the way a launch does. Without it a server this phone
    // can't reach (a home address while away) sat through every sign-in
    // call's own timeout, over a minute, and then still counted as reachable
    // instead of opening offline.
    await _loadLocalServerSettings();
    _useLocalServer = false;
    final sw = Stopwatch()..start();
    _serverReachable = !(isAudnext &&
        (await SharedPreferences.getInstance()).getBool('manual_offline_mode') == true) &&
        await _pingServers(_serverUrl!, sw);
    debugPrint('[Auth] switchToAccount: reachable=$_serverReachable (${sw.elapsedMilliseconds}ms)');

    if (_serverReachable) {
      try {
        final api = _createSessionApi(
          baseUrl: activeServerUrl!,
          token: _accessToken!,
          refreshToken: _refreshToken,
          isLegacyToken: _isLegacyToken,
        );
        final auth = await api.authorize();
        if (gen != _accountGen) return false;
        if (auth != null) {
          final user = auth['user'] as Map<String, dynamic>?;
          if (user != null) {
            _userJson = user;
            _userId = user['id'] as String?;
          }
          final devicesRaw = auth['ereaderDevices'] as List<dynamic>?;
          if (devicesRaw != null) {
            _ereaderDevices = devicesRaw.cast<Map<String, dynamic>>();
            await _persistEreaderDevices();
          }
          _applyAuthorizeServerInfo(auth, activeServerUrl!);
          final defaultLib = auth['userDefaultLibraryId'] as String?;
          if (defaultLib != null) _defaultLibraryId = defaultLib;
        } else {
          final me = await api.getMe();
          if (gen != _accountGen) return false;
          if (me != null) {
            _userJson = me;
            _userId = me['id'] as String?;
          }
        }
      } catch (_) {
        _serverReachable = false;
      }
      _fetchServerVersion(activeServerUrl!);
      // The server answered the ping but not with the user (a refresh that
      // ran out, a slow reply): try again shortly rather than leaving the
      // admin pages hidden until the next minute's check.
      if (_serverReachable && _userJson == null) {
        debugPrint('[Auth] switchToAccount: no user info yet - trying again shortly');
        Future.delayed(const Duration(seconds: 5), () {
          if (gen == _accountGen) unawaited(_ensureUserInfo());
        });
      }
    }
    try {
      final api = apiService;
      if (api is AudnextApiService && !_serverReachable) {
        await api.prepareLocal();
      } else {
        await api?.ensureMediaReady();
      }
    } catch (e) {
      debugPrint('[Auth] Media proxy did not start: $e');
    }
    _pushSessionToWear();
    unawaited(SettingsSyncService().onAccountChanged());
    notifyListeners();
    return true;
  }

  /// Change the server URL of a saved account in place (e.g. a dynamic-DNS
  /// hostname changed) without re-adding it. The account's per-user data is
  /// migrated to the new scope by [UserAccountService.updateAccountUrl]. If the
  /// edited account is the live session, its URL is updated immediately so the
  /// next API call (and the [apiService] getter) uses the new address.
  /// Returns true if the account was found and updated.
  Future<bool> editServerUrl(SavedAccount account, String newServerUrl) async {
    return editServerConnection(account, newServerUrl, account.customHeaders);
  }

  /// Update the connection details for one saved account. Custom headers are
  /// account-specific so users on different reverse proxies do not inherit
  /// each other's credentials.
  Future<bool> editServerConnection(
    SavedAccount account,
    String newServerUrl,
    Map<String, String> customHeaders,
  ) async {
    final url = normalizeServerUrl(newServerUrl);
    if (url.isEmpty) return false;
    // The two Audnext cookies and registered device belong to one origin.
    if (account.backend.isAudnext && url != account.serverUrl) return false;
    final headersUnchanged =
        customHeaders.length == account.customHeaders.length &&
        customHeaders.entries.every(
          (entry) => account.customHeaders[entry.key] == entry.value,
        );
    if (url == account.serverUrl && headersUnchanged) return true;

    final ok = await UserAccountService().updateAccountConnection(
      account.serverUrl,
      account.username,
      url,
      customHeaders,
    );
    if (!ok) return false;

    // If we just edited the currently active session, update it live.
    final isActiveSession =
        account.serverUrl == _serverUrl && account.username == _username;
    if (isActiveSession) {
      _serverUrl = url;
      _customHeaders = Map.unmodifiable(customHeaders);
      _serverReachable = true;
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('server_url', url);
        if (_customHeaders.isNotEmpty) {
          await prefs.setString('custom_headers', jsonEncode(_customHeaders));
        } else {
          await prefs.remove('custom_headers');
        }
      } catch (_) {}
      final token = _accessToken;
      if (token != null) {
        SocketService().onTokenExpired = () async => await apiService?.refreshAccessTokenNow() ?? false;
        SocketService().connect(
          activeServerUrl!,
          token,
          customHeaders: _customHeaders,
        );
      }
      _pushSessionToWear();
      notifyListeners();
    }
    return true;
  }

  /// Get all saved accounts (for the account switcher UI).
  List<SavedAccount> get savedAccounts => UserAccountService().accounts;
}
