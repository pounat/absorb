import 'dart:async';
import '../widgets/expressive.dart';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../services/api_service.dart';
import '../services/audnext/client.dart';
import '../widgets/audnext_dialogs.dart';
import '../services/bookorbit_api_keys.dart';
import '../services/backup_service.dart';
import '../services/oidc_service.dart';
import '../services/server_backend.dart';
import '../services/settings_sync_service.dart';
import '../services/user_account_service.dart';
import 'bookorbit_set_password_screen.dart';
import '../widgets/absorb_wave_icon.dart';
import '../widgets/bookorbit_forgot_password_dialog.dart';
import '../widgets/overlay_toast.dart';
import '../widgets/setup_link_login.dart';
import '../services/signed_out_playback.dart';
import '../services/audio_player_service.dart';
import '../main.dart' show applyTrustAllCerts, flatNotifier;
import '../l10n/app_localizations.dart';
import '../services/wording.dart';
import '../utils/app_platform.dart';
import '../utils/server_url.dart';

class LoginScreen extends StatefulWidget {
  final SavedAccount? prefillAccount;
  final String? prefillServerUrl;

  const LoginScreen({
    super.key,
    this.prefillAccount,
    this.prefillServerUrl,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _serverController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _telegram = TextEditingController();
  bool _bindingRequired = false;
  final _apiKeyController = TextEditingController();
  final _usernameFocus = FocusNode();

  bool _obscurePassword = true;
  bool _obscureApiKey = true;
  bool _isConnecting = false;
  String _protocol = 'https://';
  ServerBackend _backend = ServerBackend.audiobookshelf;

  /// In a browser the app is served by the server it signs in to, so the
  /// server says which kind it is and the choice only shows if it cannot.
  bool _backendFromServer = AppPlatform.isWeb;

  // Server validation state
  bool _serverValid = false;
  bool _serverChecking = false;
  String? _serverError;
  // Technical reason the last check failed (TLS, timeout, HTTP status, etc.),
  // shown beneath the field so unreachable-in-app-but-fine-in-browser servers
  // are diagnosable instead of just "could not reach server".
  String? _serverErrorDetail;
  Timer? _debounce;

  // Login error
  String? _loginError;

  // OIDC state
  OidcConfig? _oidcConfig;
  bool _isOidcLoading = false;

  // Custom headers (advanced)
  bool _showAdvanced = false;
  bool _trustAllCerts = false;
  final List<(TextEditingController, TextEditingController)> _headerControllers = [];

  // App version
  String _appVersion = '';

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<double> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    );
    _slideAnim = CurvedAnimation(
      parent: _animController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeOutCubic),
    );
    _animController.forward();
    _serverController.addListener(_onServerChanged);
    _usernameController.addListener(_clearBinding);
    _loadVersion();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final auth = context.read<AuthProvider>();
      final account = widget.prefillAccount;
      if (AppPlatform.isWeb) {
        final serverUrl = serverUrlFromWebOrigin(Uri.base);
        if (serverUrl != null) {
          _setInitialHeaders(account?.customHeaders ?? auth.customHeaders);
          setState(() => _backend = account?.backend ?? auth.backend);
          _prefillLogin(serverUrl, account?.username ?? auth.username ?? '');
          unawaited(_findBackendFromServer(serverUrl));
          return;
        }
        setState(() => _backendFromServer = false);
      }
      if (account != null) {
        _setInitialHeaders(account.customHeaders);
        setState(() => _backend = account.backend);
        _prefillLogin(account.serverUrl, account.username);
        return;
      }
      final requestedServer = widget.prefillServerUrl;
      if (requestedServer != null && requestedServer.isNotEmpty) {
        _setInitialHeaders(auth.customHeaders);
        if (auth.isAudnext && requestedServer == auth.serverUrl) {
          setState(() => _backend = auth.backend);
        }
        _prefillLogin(requestedServer, '');
        return;
      }
      final serverUrl = auth.serverUrl;
      if (!auth.isAuthenticated && serverUrl != null && serverUrl.isNotEmpty) {
        setState(() => _backend = auth.backend);
        _prefillLogin(serverUrl, auth.username ?? '');
      }
    });
  }

  Future<void> _findBackendFromServer(String serverUrl) async {
    ServerBackend? found;
    if ((await BookOrbitApiService.probe(serverUrl)).ok) {
      found = ServerBackend.bookorbit;
    } else if (await ApiService.looksLikeAudiobookshelf(serverUrl)) {
      found = ServerBackend.audiobookshelf;
    }
    if (!mounted) return;
    if (found == null) {
      setState(() => _backendFromServer = false);
      return;
    }
    if (found == _backend) return;
    setState(() {
      _backend = found!;
      _oidcConfig = null;
      _loginError = null;
      _apiKeyController.clear();
    });
    _revalidateServer();
  }

  void _prefillLogin(String serverUrl, String username) {
    final resolvedServerUrl = AppPlatform.isWeb
        ? serverUrlFromWebOrigin(Uri.base) ?? serverUrl
        : serverUrl;
    final uri = Uri.tryParse(resolvedServerUrl);
    final protocol = uri?.scheme == 'http' || uri?.scheme == 'https'
        ? '${uri!.scheme}://'
        : _protocol;
    setState(() => _protocol = protocol);
    _serverController.text = resolvedServerUrl.startsWith(protocol)
        ? resolvedServerUrl.substring(protocol.length)
        : resolvedServerUrl;
    _usernameController.text = username;
  }

  void _setInitialHeaders(Map<String, String> headers) {
    for (final (key, value) in _headerControllers) {
      key.dispose();
      value.dispose();
    }
    _headerControllers
      ..clear()
      ..addAll(headers.entries.map(
        (entry) => (
          TextEditingController(text: entry.key),
          TextEditingController(text: entry.value),
        ),
      ));
    if (headers.isNotEmpty) _showAdvanced = true;
  }

  Future<void> _loadVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (mounted) setState(() => _appVersion = 'v${info.version}');
    } catch (_) {}
    if (!AppPlatform.isWeb) {
      try {
        final trust = await PlayerSettings.getTrustAllCerts();
        if (mounted) setState(() => _trustAllCerts = trust);
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _animController.dispose();
    _serverController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _telegram.dispose();
    _apiKeyController.dispose();
    _usernameFocus.dispose();
    for (final (k, v) in _headerControllers) { k.dispose(); v.dispose(); }
    if (!AppPlatform.lacksPhonePlugins) OidcService().cancel();
    super.dispose();
  }

  String _lastValidatedServer = '';

  String get _resolvedServerUrl {
    if (AppPlatform.isWeb) {
      return serverUrlFromWebOrigin(Uri.base) ?? '';
    }

    final serverText = _serverController.text.trim();
    if (serverText.isEmpty) return '';
    final cleanUrl = serverText.replaceAll(RegExp(r'^https?://', caseSensitive: false), '');
    return '$_protocol$cleanUrl';
  }

  /// BookOrbit only says whether it can send email once someone asks, so the
  /// link shows wherever password sign-in is on and the dialog handles a no.
  bool get _canOfferPasswordReset =>
      _backend.isBookOrbit && _serverValid && _oidcConfig?.hasLocalAuth != false;

  void _forgotPassword() {
    final username = _usernameController.text.trim();
    showBookOrbitForgotPassword(
      context,
      serverUrl: _resolvedServerUrl,
      customHeaders: _collectHeaders(),
      initialEmail: username.contains('@') ? username : '',
    );
  }

  /// Re-trigger server validation when custom headers change.
  void _revalidateServer() {
    if (_resolvedServerUrl.isEmpty) return;
    _lastValidatedServer = ''; // Force re-check
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () => _checkServer());
  }

  void _clearBinding() {
    if (_bindingRequired && mounted) {
      _telegram.clear();
      setState(() => _bindingRequired = false);
    }
  }

  void _onServerChanged() {
    _clearBinding();
    final text = _serverController.text.trim();
    if (text.isEmpty) {
      setState(() {
        _serverValid = false;
        _serverChecking = false;
        _serverError = null;
        _serverErrorDetail = null;
        _lastValidatedServer = '';
      });
      _debounce?.cancel();
      return;
    }

    // Only invalidate if the server text actually changed from what we validated
    final fullUrl = _resolvedServerUrl;
    if (fullUrl != _lastValidatedServer) {
      setState(() {
        _serverValid = false;
        _serverChecking = true;
        _serverError = null;
      });
    } else {
      // Same server, just re-checking — keep fields visible
      setState(() {
        _serverChecking = true;
        _serverError = null;
      });
    }

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () => _checkServer());
  }

  Map<String, String> _collectHeaders() {
    final headers = <String, String>{};
    for (final (keyCtrl, valCtrl) in _headerControllers) {
      final k = keyCtrl.text.trim();
      final v = valCtrl.text.trim();
      if (k.isNotEmpty && v.isNotEmpty) headers[k] = v;
    }
    return headers;
  }

  Future<void> _checkServer() async {
    final fullUrl = _resolvedServerUrl;
    if (fullUrl.isEmpty) return;

    try {
      final headers = _collectHeaders();
      final backend = _backend;
      final result = await ApiService.pingServerDetailed(
        fullUrl,
        customHeaders: headers,
        backend: backend,
      );
      final ok = result.ok;
      if (!mounted) return;
      if (_resolvedServerUrl != fullUrl || _backend != backend) return;

      setState(() {
        _serverChecking = false;
        _serverValid = ok;
        _serverError = ok ? null : AppLocalizations.of(context)!.loginCouldNotReachServer;
        _serverErrorDetail = ok ? null : result.detail;
        if (ok) {
          _lastValidatedServer = fullUrl;
        } else {
          _oidcConfig = null;
          _lastValidatedServer = '';
        }
      });

      if (ok && !backend.isAudnext && !AppPlatform.lacksPhonePlugins) {
        final check = backend.isBookOrbit
            ? OidcService.checkBookOrbitOidc(fullUrl, customHeaders: headers)
            : OidcService.checkOidcEnabled(fullUrl, customHeaders: headers);
        check.then((config) {
          if (mounted && _resolvedServerUrl == fullUrl && _backend == backend) {
            setState(() => _oidcConfig = config);
          }
        });

        // Don't auto-focus — user may still be typing IP:port
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _serverChecking = false;
        _serverValid = false;
        _serverError = AppLocalizations.of(context)!.loginCouldNotReachServer;
        _serverErrorDetail = e.toString();
        _oidcConfig = null;
      });
    }
  }

  Future<bool> _loginAudnext(AuthProvider auth, String url, Map<String, String> headers) async {
    final l = AppLocalizations.of(context)!;
    final username = _usernameController.text.trim();
    final password = _passwordController.text;
    final code = _telegram.text.replaceAll(RegExp(r'[\s-]'), '');
    if (_bindingRequired && code.length != 12) {
      _loginError = l.audnextTelegramHint;
      return false;
    }
    Future<bool> attempt([Json? proof]) => auth.login(
      serverUrl: url, username: username, password: password,
      customHeaders: headers, backend: ServerBackend.audnext, l: l,
      telegramCode: _bindingRequired && code.isNotEmpty ? code : null,
      geetest: proof,
    );
    try {
      if (await attempt()) return true;
      if (!mounted) return false;
      if (auth.audnextLoginError == 'GEETEST_REQUIRED') {
        final challenge = AudnextClient(url, '', headers: headers);
        try {
          final options = await challenge.loginChallenge();
          if (!mounted) return false;
          final proof = await Navigator.of(context).push<Json>(
            MaterialPageRoute(builder: (_) => AudnextVerification(options)),
          );
          if (!mounted || url != _resolvedServerUrl || username != _usernameController.text.trim()) return false;
          if (proof == null) {
            _loginError = l.audnextVerifyError;
            return false;
          }
          if (await attempt(proof)) return true;
        } finally {
          challenge.dispose();
        }
      }
      if (auth.audnextLoginError == 'TELEGRAM_BINDING_REQUIRED') _bindingRequired = true;
      if (auth.audnextLoginError == 'TELEGRAM_ALREADY_BOUND') _clearBinding();
      _loginError = switch (auth.audnextLoginError) {
        'DEVICE_REVOKED' => l.audnextRevoked,
        'DEVICE_LIMIT' => l.audnextDeviceLimit,
        'GEETEST_FAILED' || 'GEETEST_REQUIRED' => l.audnextVerifyError,
        'TELEGRAM_BINDING_REQUIRED' => l.audnextTelegramHint,
        'MEMBERSHIP_EXPIRED' => l.audnextMembershipEnded,
        _ => null,
      };
      return false;
    } catch (_) {
      _loginError = l.audnextSiteError;
      return false;
    }
  }

  Future<void> _handleLogin() async {
    if (_isConnecting) return;
    final apiKey = _apiKeyController.text.trim();

    if (_backend.isBookOrbit && BookOrbitApiService.passwordLink(apiKey) != null) {
      final link = Uri.parse(apiKey);
      _apiKeyController.clear();
      setState(() {});
      final signedIn = await handleSetupLinkLogin(context, link, customHeaders: _collectHeaders());
      if (signedIn && mounted && Navigator.of(context).canPop()) Navigator.of(context).pop();
      return;
    }

    // A magic link carries its server, so an empty address can come from it.
    final linkServer = _backend.isBookOrbit && _serverController.text.trim().isEmpty
        ? BookOrbitApiService.serverFromMagicLink(apiKey)
        : null;
    if (linkServer != null) {
      setState(() {
        _protocol = '${linkServer.scheme}://';
        _serverController.text = linkServer.toString().replaceFirst(RegExp(r'^https?://'), '');
        _serverValid = false;
      });
    }

    // Skip form validation when an API key is supplied — the username
    // field's required-validator would otherwise block the submit.
    if (apiKey.isEmpty && !_formKey.currentState!.validate()) return;

    // Validate server first if not yet checked
    if (!_serverValid) {
      await _checkServer();
      if (!_serverValid) {
        setState(() => _loginError = _serverError ?? AppLocalizations.of(context)!.loginCouldNotReachServer);
        return;
      }
    }

    setState(() {
      _isConnecting = true;
      _loginError = null;
    });

    final auth = context.read<AuthProvider>();
    final fullUrl = _resolvedServerUrl;

    final headers = _collectHeaders();

    final success = _backend.isAudnext
        ? await _loginAudnext(auth, fullUrl, headers)
        : apiKey.isNotEmpty && _backend.isBookOrbit && !boLooksLikeApiKey(apiKey)
        ? await auth.login(
            serverUrl: fullUrl,
            username: '',
            password: '',
            customHeaders: headers,
            backend: _backend,
            magicLink: apiKey,
            l: AppLocalizations.of(context),
          )
        : apiKey.isNotEmpty
        ? await auth.loginWithApiKey(
            serverUrl: fullUrl,
            apiKey: apiKey,
            customHeaders: headers,
            backend: _backend,
            l: AppLocalizations.of(context),
          )
        : await auth.login(
            serverUrl: fullUrl,
            username: _usernameController.text.trim(),
            password: _passwordController.text,
            customHeaders: headers,
            backend: _backend,
            l: AppLocalizations.of(context),
          );

    if (mounted) {
      setState(() => _isConnecting = false);

      if (!success && auth.needsNewBookOrbitPassword) {
        final signedIn = await Navigator.of(context).push<bool>(MaterialPageRoute(
          builder: (_) => BookOrbitSetPasswordScreen.replaceStarting(
            serverUrl: fullUrl,
            username: _usernameController.text.trim(),
            currentPassword: _passwordController.text,
            customHeaders: headers,
          ),
        ));
        if (!mounted) return;
        if (signedIn == true) {
          _passwordController.clear();
          if (Navigator.of(context).canPop()) Navigator.of(context).pop();
        } else {
          setState(() => _loginError = auth.errorMessage ?? AppLocalizations.of(context)!.loginFailed);
        }
      } else if (!success) {
        setState(() {
          _loginError ??= auth.errorMessage ?? AppLocalizations.of(context)!.loginFailed;
        });
      } else {
        TextInput.finishAutofillContext();
        FocusManager.instance.primaryFocus?.unfocus();
        if (Navigator.of(context).canPop()) {
          // If pushed as a route (e.g. Add Account), pop back
          Navigator.of(context).pop();
        }
      }
    }
  }

  Future<void> _handleOidcLogin() async {
    if (AppPlatform.lacksPhonePlugins || !_serverValid) return;

    setState(() {
      _isOidcLoading = true;
      _loginError = null;
    });

    final fullUrl = _resolvedServerUrl;

    final headers = _collectHeaders();
    final oidc = OidcService();
    BookOrbitOidcProvider? provider;
    if (_backend.isBookOrbit) {
      final providers = _oidcConfig?.bookOrbitProviders ?? const <BookOrbitOidcProvider>[];
      provider = providers.length == 1 ? providers.single : await _pickOidcProvider(providers);
      if (!mounted) return;
      if (provider == null) {
        setState(() => _isOidcLoading = false);
        return;
      }
    }
    final callbackUri = provider != null
        ? await oidc.startBookOrbitLogin(fullUrl, provider, customHeaders: headers)
        : await oidc.startLogin(fullUrl, customHeaders: headers);
    if (callbackUri == null) {
      if (!mounted) return;
      // Quiet path: user just dismissed the popup. Don't surface an error.
      if (oidc.lastWasUserCancel) {
        setState(() => _isOidcLoading = false);
        return;
      }
      final base = AppLocalizations.of(context)!.loginSsoFailed;
      final detail = oidc.lastError;
      setState(() {
        _isOidcLoading = false;
        _loginError = detail != null ? '$base\n\n$detail' : base;
      });
      return;
    }

    final result = provider != null
        ? await oidc.handleBookOrbitCallback(callbackUri)
        : await oidc.handleCallback(callbackUri);
    if (result != null && mounted) {
      FocusManager.instance.primaryFocus?.unfocus();
      final auth = context.read<AuthProvider>();
      final success = await auth.loginWithOidc(
        serverUrl: fullUrl,
        result: result,
        customHeaders: headers,
        backend: provider != null ? ServerBackend.bookorbit : ServerBackend.audiobookshelf,
        l: AppLocalizations.of(context),
      );
      if (mounted) {
        setState(() => _isOidcLoading = false);
        if (!success) {
          setState(() => _loginError = auth.errorMessage ?? AppLocalizations.of(context)!.loginSsoFailed);
        } else if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      }
    } else if (mounted) {
      final base = AppLocalizations.of(context)!.loginSsoAuthFailed;
      final detail = oidc.lastError;
      setState(() {
        _isOidcLoading = false;
        _loginError = detail != null ? '$base\n\n$detail' : base;
      });
    }
  }

  Future<BookOrbitOidcProvider?> _pickOidcProvider(List<BookOrbitOidcProvider> providers) {
    if (providers.isEmpty) return Future.value(null);
    final l = AppLocalizations.of(context)!;
    return showDialog<BookOrbitOidcProvider>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l.loginChooseSsoProvider),
        children: [
          for (final p in providers)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(ctx, p),
              child: Text(p.displayName),
            ),
        ],
      ),
    );
  }

  String _oidcButtonText(AppLocalizations l) {
    final providers = _oidcConfig!.bookOrbitProviders;
    if (providers.isEmpty) return _oidcConfig!.buttonText;
    return providers.length == 1
        ? l.loginSignInWithProvider(providers.single.displayName)
        : l.loginSignInWithSso;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        decoration: flatNotifier.value ? null : BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [0.0, 0.4, 0.7, 1.0],
            colors: [
              cs.primary.withValues(alpha: 0.15),
              cs.primary.withValues(alpha: 0.05),
              cs.surface,
              cs.surface,
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 720;
              final horizontalPadding = isWide ? 40.0 : 28.0;
              final verticalPadding = isWide ? 32.0 : 24.0;
              final availableHeight =
                  constraints.maxHeight - (verticalPadding * 2);
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 520,
                      minHeight: availableHeight > 0 ? availableHeight : 0,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                  // ── Logo + Tagline ──
                  FadeTransition(
                    opacity: _fadeAnim,
                    child: Column(
                      children: [
                        // Wave icon with glow
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: cs.primary.withValues(alpha: 0.3),
                                blurRadius: 40,
                                spreadRadius: 8,
                              ),
                            ],
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: cs.primary.withValues(alpha: 0.1),
                              border: Border.all(
                                color: cs.primary.withValues(alpha: 0.15),
                                width: 1.5,
                              ),
                            ),
                            child: Center(
                              child: AbsorbWaveIcon(
                                size: 44,
                                color: cs.primary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          l.appTitle,
                          style: tt.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w200,
                            color: cs.onSurface,
                            letterSpacing: 10,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          Wording.of(context).loginTagline,
                          style: tt.bodyLarge?.copyWith(
                            color: cs.onSurfaceVariant.withValues(alpha: 0.6),
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  // ── Glass form card ──
                  SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.12),
                      end: Offset.zero,
                    ).animate(_slideAnim),
                    child: FadeTransition(
                      opacity: _slideAnim,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: cs.surfaceContainerHighest.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: cs.outlineVariant.withValues(alpha: 0.15),
                              ),
                            ),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Section label
                                  Padding(
                                    padding: const EdgeInsets.only(left: 4, bottom: 16),
                                    child: Text(
                                      AppPlatform.isWeb ? l.loginSignIn : l.loginConnectToServer,
                                      style: tt.titleSmall?.copyWith(
                                        color: cs.onSurfaceVariant.withValues(alpha: 0.7),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),

                                  if (context.watch<AuthProvider>().isSignedOut) ...[
                                    _buildSignedOutSyncNote(cs),
                                    const SizedBox(height: 12),
                                  ],
                                  if (!_backendFromServer) ...[
                                    _buildBackendPicker(cs),
                                    const SizedBox(height: 14),
                                  ],

                                  if (!AppPlatform.isWeb) _buildInputField(
                                    controller: _serverController,
                                    label: l.loginServerAddress,
                                    hint: l.loginServerHint,
                                    helperText: _backend.isAudnext ? l.audnextServerHint : l.loginServerHelper,
                                    keyboardType: TextInputType.url,
                                    textInputAction: TextInputAction.next,
                                    onFieldSubmitted: (_) {
                                      if (!_serverValid && !_serverChecking) {
                                        _checkServer().then((_) {
                                          if (mounted && _serverValid) _usernameFocus.requestFocus();
                                        });
                                      } else if (_serverValid) {
                                        _usernameFocus.requestFocus();
                                      }
                                    },
                                    cs: cs,
                                    prefixIcon: Padding(
                                      padding: const EdgeInsets.only(left: 8),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: _protocol,
                                          isDense: true,
                                          style: TextStyle(
                                            color: cs.primary,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          items: const [
                                            DropdownMenuItem(
                                              value: 'https://',
                                              child: Text('https://'),
                                            ),
                                            DropdownMenuItem(
                                              value: 'http://',
                                              child: Text('http://'),
                                            ),
                                          ],
                                          onChanged: _backend.isAudnext ? null : (v) {
                                            if (v != null) {
                                              setState(() {
                                                _protocol = v;
                                                _serverValid = false;
                                              });
                                              _onServerChanged();
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                    suffixIcon: _serverChecking
                                        ? const Padding(
                                            padding: EdgeInsets.all(14),
                                            child: SizedBox(
                                              width: 18, height: 18,
                                              child: AdaptiveSpinner(strokeWidth: 2),
                                            ),
                                          )
                                        : _serverValid
                                            ? Icon(Icons.check_circle_rounded,
                                                color: Colors.green.shade400, size: 22)
                                            : _serverError != null
                                                ? Icon(Icons.error_outline_rounded,
                                                    color: cs.error, size: 22)
                                                : null,
                                    borderColor: _serverValid
                                        ? Colors.green.shade400.withValues(alpha: 0.4)
                                        : _serverError != null
                                            ? cs.error.withValues(alpha: 0.4)
                                            : null,
                                    errorText: _serverError,
                                  ),

                                  if (_serverErrorDetail != null) ...[
                                    const SizedBox(height: 6),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      child: Text(
                                        _serverErrorDetail!,
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: cs.onSurfaceVariant.withValues(alpha: 0.6),
                                        ),
                                      ),
                                    ),
                                  ],

                                  // Advanced: Custom Headers — must be before server validation
                                  const SizedBox(height: 8),
                                  GestureDetector(
                                    onTap: () => setState(() => _showAdvanced = !_showAdvanced),
                                    child: Row(
                                      children: [
                                        Icon(_showAdvanced ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                                          size: 18, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                                        const SizedBox(width: 4),
                                        Text(l.loginAdvanced, style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant.withValues(alpha: 0.5))),
                                      ],
                                    ),
                                  ),
                                  if (_showAdvanced) ...[
                                    const SizedBox(height: 8),
                                    Text(l.loginCustomHttpHeaders, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: cs.onSurfaceVariant.withValues(alpha: 0.7))),
                                    const SizedBox(height: 4),
                                    Text(l.loginCustomHeadersDescription,
                                      style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant.withValues(alpha: 0.4))),
                                    const SizedBox(height: 8),
                                    ..._headerControllers.asMap().entries.map((entry) {
                                      final i = entry.key;
                                      final (keyCtrl, valCtrl) = entry.value;
                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 8),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              flex: 2,
                                              child: TextField(
                                                controller: keyCtrl,
                                                style: TextStyle(fontSize: 13, color: cs.onSurface),
                                                onChanged: (_) => _revalidateServer(),
                                                decoration: InputDecoration(
                                                  hintText: l.loginHeaderName,
                                                  hintStyle: TextStyle(color: cs.onSurfaceVariant.withValues(alpha: 0.3), fontSize: 13),
                                                  filled: true,
                                                  fillColor: cs.surfaceContainerHighest.withValues(alpha: 0.5),
                                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                                                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              flex: 3,
                                              child: TextField(
                                                controller: valCtrl,
                                                style: TextStyle(fontSize: 13, color: cs.onSurface),
                                                onChanged: (_) => _revalidateServer(),
                                                decoration: InputDecoration(
                                                  hintText: l.loginHeaderValue,
                                                  hintStyle: TextStyle(color: cs.onSurfaceVariant.withValues(alpha: 0.3), fontSize: 13),
                                                  filled: true,
                                                  fillColor: cs.surfaceContainerHighest.withValues(alpha: 0.5),
                                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                                                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  _headerControllers[i].$1.dispose();
                                                  _headerControllers[i].$2.dispose();
                                                  _headerControllers.removeAt(i);
                                                });
                                                _revalidateServer();
                                              },
                                              child: Icon(Icons.close_rounded, size: 18, color: cs.error.withValues(alpha: 0.6)),
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                    GestureDetector(
                                      onTap: () => setState(() {
                                        _headerControllers.add((TextEditingController(), TextEditingController()));
                                      }),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.add_rounded, size: 16, color: cs.primary),
                                            const SizedBox(width: 4),
                                            Text(l.loginAddHeader, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: cs.primary)),
                                          ],
                                        ),
                                      ),
                                    ),
                                    if (!AppPlatform.isWeb) ...[
                                      const SizedBox(height: 8),
                                      const Divider(height: 1),
                                      const SizedBox(height: 4),
                                      Text(l.loginSelfSignedCertificates, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: cs.onSurfaceVariant.withValues(alpha: 0.7))),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              l.loginTrustAllCertificates,
                                              style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
                                            ),
                                          ),
                                          Transform.scale(
                                            scale: 0.8,
                                            child: Switch(
                                              value: _trustAllCerts,
                                              onChanged: (v) async {
                                                setState(() => _trustAllCerts = v);
                                                await PlayerSettings.setTrustAllCerts(v);
                                                applyTrustAllCerts(v);
                                                _revalidateServer();
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                    if (!_backend.isAudnext) ...[
                                    const SizedBox(height: 8),
                                    const Divider(height: 1),
                                    const SizedBox(height: 8),
                                    Text(_backend.isBookOrbit ? l.loginBoKeyOrLink : l.loginApiKey, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: cs.onSurfaceVariant.withValues(alpha: 0.7))),
                                    const SizedBox(height: 4),
                                    Text(_backend.isBookOrbit ? l.loginBoKeyOrLinkDescription : l.loginApiKeyDescription,
                                      style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant.withValues(alpha: 0.4))),
                                    const SizedBox(height: 8),
                                    TextField(
                                      controller: _apiKeyController,
                                      obscureText: _obscureApiKey,
                                      autocorrect: false,
                                      enableSuggestions: false,
                                      style: TextStyle(fontSize: 13, color: cs.onSurface),
                                      onChanged: (_) => setState(() {}),
                                      decoration: InputDecoration(
                                        hintText: _backend.isBookOrbit ? l.loginBoKeyOrLink : l.loginApiKey,
                                        hintStyle: TextStyle(color: cs.onSurfaceVariant.withValues(alpha: 0.3), fontSize: 13),
                                        filled: true,
                                        fillColor: cs.surfaceContainerHighest.withValues(alpha: 0.5),
                                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                        prefixIcon: Icon(Icons.vpn_key_rounded, size: 18, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                                        suffixIcon: IconButton(
                                          icon: Icon(
                                            _obscureApiKey ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                            size: 18,
                                            color: cs.onSurfaceVariant.withValues(alpha: 0.5),
                                          ),
                                          onPressed: () => setState(() => _obscureApiKey = !_obscureApiKey),
                                        ),
                                      ),
                                    ),
                                    ],
                                  ],

                                  // Credentials — always visible
                                  _buildCredentialFields(cs, tt),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  if (SignedOutPlayback.available && !context.watch<AuthProvider>().isSignedOut) ...[
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: FilledButton.tonalIcon(
                        key: const Key('play-downloads-signed-out'),
                        icon: const Icon(Icons.download_done_rounded),
                        label: Text(l.loginPlayDownloads),
                        style: FilledButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {
                          final account = SignedOutPlayback.expiredAccount();
                          if (account != null) {
                            context.read<AuthProvider>().continueSignedOut(account);
                          }
                        },
                      ),
                    ),
                  ],

                  // ── Version + Restore pill ──
                  const SizedBox(height: 32),
                  FadeTransition(
                    opacity: _fadeAnim,
                    child: Column(
                      children: [
                        Text(
                          _appVersion,
                          style: tt.labelSmall?.copyWith(
                            color: cs.onSurfaceVariant.withValues(alpha: 0.3),
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            ActionChip(
                              avatar: Icon(Icons.restore_rounded, size: 16,
                                color: cs.onSurfaceVariant.withValues(alpha: 0.6)),
                              label: Text(l.loginRestoreFromBackup,
                                style: tt.labelSmall?.copyWith(
                                  color: cs.onSurfaceVariant.withValues(alpha: 0.6),
                                )),
                              backgroundColor: cs.surfaceContainerHighest.withValues(alpha: 0.3),
                              side: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.15)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              onPressed: _restoreFromBackup,
                            ),
                            ActionChip(
                              key: const Key('paste-login-link'),
                              avatar: Icon(Icons.content_paste_rounded, size: 16,
                                color: cs.onSurfaceVariant.withValues(alpha: 0.6)),
                              label: Text(l.loginPasteLink,
                                style: tt.labelSmall?.copyWith(
                                  color: cs.onSurfaceVariant.withValues(alpha: 0.6),
                                )),
                              backgroundColor: cs.surfaceContainerHighest.withValues(alpha: 0.3),
                              side: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.15)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              onPressed: _pasteLoginLink,
                            ),
                          ],
                        )
                      ],
                    ),
                  ),

                  // ── Saved accounts quick-switch ──
                  _buildSavedAccounts(cs, tt),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  /// Signing back in after the session ended: say which account the
  /// listening done since then belongs to, since only that one sends it up.
  Widget _buildSignedOutSyncNote(ColorScheme cs) {
    final l = AppLocalizations.of(context)!;
    final tt = Theme.of(context).textTheme;
    final auth = context.read<AuthProvider>();
    final server = (auth.serverUrl ?? '')
        .replaceAll(RegExp(r'^https?://'), '')
        .replaceAll(RegExp(r'/+$'), '');
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cs.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.primary.withValues(alpha: 0.25)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.sync_rounded, size: 18, color: cs.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            l.signedOutSyncNote(auth.username ?? '', server),
            style: tt.bodySmall?.copyWith(color: cs.onSurface, height: 1.4),
          ),
        ),
      ]),
    );
  }

  Widget _buildBackendPicker(ColorScheme cs) {
    return Semantics(
      label: AppLocalizations.of(context)!.loginServerType,
      child: SizedBox(
        width: double.infinity,
        child: SegmentedButton<ServerBackend>(
          key: const Key('login-backend-picker'),
          showSelectedIcon: false,
          style: SegmentedButton.styleFrom(
            visualDensity: VisualDensity.compact,
            textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          segments: [
            for (final b in ServerBackend.values)
              if (!b.isAudnext || (AppPlatform.isMobile && !AppPlatform.isTv))
                ButtonSegment(value: b, label: FittedBox(fit: BoxFit.scaleDown, child: Text(b.displayName))),
          ],
          selected: {_backend},
          onSelectionChanged: _isConnecting || _isOidcLoading
              ? null
              : (selection) {
                  final picked = selection.first;
                  if (picked == _backend) return;
                  _clearBinding();
                  setState(() {
                    _backend = picked;
                    _serverValid = false;
                    _serverError = null;
                    _serverErrorDetail = null;
                    if (picked.isAudnext) _protocol = 'https://';
                    _oidcConfig = null;
                    _loginError = null;
                    _apiKeyController.clear();
                  });
                  _revalidateServer();
                },
        ),
      ),
    );
  }

  Widget _buildSavedAccounts(ColorScheme cs, TextTheme tt) {
    final accounts = UserAccountService().accounts;
    if (accounts.isEmpty) return const SizedBox.shrink();
    final l = AppLocalizations.of(context)!;

    return FadeTransition(
      opacity: _fadeAnim,
      child: Padding(
        padding: const EdgeInsets.only(top: 32),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: Divider(color: cs.outlineVariant.withValues(alpha: 0.15))),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Text(l.loginSavedAccounts,
                    style: tt.bodySmall?.copyWith(
                      color: cs.onSurfaceVariant.withValues(alpha: 0.4))),
                ),
                Expanded(child: Divider(color: cs.outlineVariant.withValues(alpha: 0.15))),
              ],
            ),
            const SizedBox(height: 12),
            ...accounts.map((account) {
              final host = account.serverUrl
                  .replaceAll(RegExp(r'^https?://'), '')
                  .replaceAll(RegExp(r'/+$'), '');
              final shortUrl = account.backend.isBookOrbit
                  ? '$host - ${account.backend.displayName}'
                  : host;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: cs.surface.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => _quickSwitch(account),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: cs.primary.withValues(alpha: 0.15),
                            child: Text(
                              account.username.isNotEmpty
                                  ? account.username[0].toUpperCase()
                                  : '?',
                              style: TextStyle(
                                color: cs.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(account.username,
                                  style: tt.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: cs.onSurface)),
                                Text(shortUrl,
                                  style: tt.labelSmall?.copyWith(
                                    color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis),
                              ],
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios_rounded,
                            size: 14, color: cs.onSurfaceVariant.withValues(alpha: 0.3)),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Future<void> _restoreFromBackup() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.any,
        withData: AppPlatform.lacksPhonePlugins,
      );
      if (result == null || result.files.isEmpty) return;

      final pickedFile = result.files.single;
      final bytes = pickedFile.bytes;
      final jsonStr = bytes != null
          ? utf8.decode(bytes)
          : pickedFile.path != null
              ? await File(pickedFile.path!).readAsString()
              : null;
      if (jsonStr == null) {
        if (mounted) {
          final l = AppLocalizations.of(context)!;
          showOverlayToast(context, l.loginInvalidBackupFile,
              icon: Icons.error_outline_rounded);
        }
        return;
      }
      final data = jsonDecode(jsonStr) as Map<String, dynamic>;

      if (!data.containsKey('version')) {
        if (mounted) {
          final l = AppLocalizations.of(context)!;
          showOverlayToast(context, l.loginInvalidBackupFile,
              icon: Icons.error_outline_rounded);
        }
        return;
      }

      final accounts = data['accounts'] as List<dynamic>?;
      final accountCount = accounts?.length ?? 0;
      final hasAccounts = accountCount > 0;
      // A setup/login file carries an account but no settings payload, so it
      // should read as a sign-in rather than a backup restore.
      final isSetup = data['setup'] == true || (hasAccounts && data['settings'] == null);
      final firstUsername = hasAccounts ? ((accounts!.first as Map)['username'] as String? ?? '') : '';

      if (!mounted) return;
      final l = AppLocalizations.of(context)!;
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(isSetup ? l.loginSignIn : l.loginRestoreBackupTitle),
          content: Text(isSetup
              ? (firstUsername.isNotEmpty ? l.loginSignInAs(firstUsername) : l.loginSignInToServer)
              : (hasAccounts
                  ? l.loginRestoreBackupWithAccounts(accountCount)
                  : l.loginRestoreBackupNoAccounts)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(isSetup ? l.loginSignIn : l.loginRestore),
            ),
          ],
        ),
      );

      if (confirm != true) return;

      await BackupService.importSettings(data);

      // Auto-login with the first restored account
      if (hasAccounts && mounted) {
        final restoredAccounts = UserAccountService().accounts;
        if (restoredAccounts.isNotEmpty) {
          final auth = context.read<AuthProvider>();
          await auth.switchToAccount(restoredAccounts.first);

          if (mounted) {
            final l2 = AppLocalizations.of(context)!;
            if (auth.isAuthenticated && auth.serverReachable) {
              showOverlayToast(
                context,
                isSetup
                    ? l2.loginSignedInAs(restoredAccounts.first.username)
                    : l2.loginRestoredAndSignedIn(restoredAccounts.first.username),
                icon: Icons.check_circle_outline_rounded,
              );
            } else {
              // Token expired — accounts are saved but need re-auth
              showOverlayToast(context, l2.loginSessionExpired, icon: Icons.error_outline_rounded);
              setState(() {}); // Refresh to show saved accounts list
            }
          }
        }
      } else if (mounted) {
        final l3 = AppLocalizations.of(context)!;
        showOverlayToast(context, l3.loginSettingsRestored, icon: Icons.check_circle_outline_rounded);
      }

      await SettingsSyncService().resolveSourceAfterRestore();
    } catch (e) {
      if (mounted) {
        final l4 = AppLocalizations.of(context)!;
        showOverlayToast(context, l4.loginRestoreFailed(e.toString()), icon: Icons.error_outline_rounded);
      }
    }
  }

  Future<void> _pasteLoginLink() async {
    final l = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    String? errorText;
    final link = await showDialog<Uri>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          void submit() {
            final text = controller.text.trim();
            if (isLoginLink(text)) {
              Navigator.pop(dialogContext, Uri.parse(text));
            } else {
              setDialogState(() => errorText = l.setupLinkInvalid);
            }
          }

          return AlertDialog(
            title: Text(l.loginPasteLink),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.loginPasteLinkHelp),
                const SizedBox(height: 16),
                TextField(
                  key: const Key('login-link-field'),
                  controller: controller,
                  autofocus: true,
                  autocorrect: false,
                  enableSuggestions: false,
                  keyboardType: TextInputType.url,
                  minLines: 2,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'absorb://setup/...',
                    errorText: errorText,
                    suffixIcon: IconButton(
                      tooltip: l.loginPasteLink,
                      icon: const Icon(Icons.content_paste_rounded),
                      onPressed: () async {
                        final data = await Clipboard.getData('text/plain');
                        controller.text = data?.text ?? '';
                        setDialogState(() => errorText = null);
                      },
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(l.cancel),
              ),
              FilledButton(
                key: const Key('submit-login-link'),
                onPressed: submit,
                child: Text(l.loginSignIn),
              ),
            ],
          );
        },
      ),
    );
    controller.dispose();
    if (link == null || !mounted) return;
    await handleSetupLinkLogin(context, link, customHeaders: _collectHeaders());
  }

  Future<void> _quickSwitch(SavedAccount account) async {
    if (account.token.isEmpty) {
      _setInitialHeaders(account.customHeaders);
      setState(() => _backend = account.backend);
      _prefillLogin(account.serverUrl, account.username);
      _passwordController.clear();
      _usernameFocus.unfocus();
      return;
    }
    setState(() => _isConnecting = true);

    final auth = context.read<AuthProvider>();
    await auth.switchToAccount(account);

    if (mounted) {
      setState(() => _isConnecting = false);
      if (auth.isAuthenticated && Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
      // If this is the root login screen, AuthGate will react to the state change
    }
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required ColorScheme cs,
    String? hint,
    String? helperText,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    FocusNode? focusNode,
    Widget? prefixIcon,
    Widget? suffixIcon,
    Color? borderColor,
    String? errorText,
    bool obscureText = false,
    void Function(String)? onFieldSubmitted,
    String? Function(String?)? validator,
    Iterable<String>? autofillHints,
  }) {
    final isUrl = keyboardType == TextInputType.url;
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      autocorrect: !isUrl,
      enableSuggestions: !isUrl,
      autofillHints: autofillHints,
      onFieldSubmitted: onFieldSubmitted,
      validator: validator,
      style: TextStyle(color: cs.onSurface),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        helperText: helperText,
        helperStyle: TextStyle(color: cs.onSurfaceVariant.withValues(alpha: 0.5), fontSize: 11),
        helperMaxLines: 2,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        errorText: errorText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.2)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: borderColor ?? cs.outlineVariant.withValues(alpha: 0.15),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: cs.primary.withValues(alpha: 0.6), width: 1.5),
        ),
        filled: true,
        fillColor: cs.surface.withValues(alpha: 0.4),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }

  Widget _buildOidcButton(ColorScheme cs, TextTheme tt) {
    final l = AppLocalizations.of(context)!;
    return Column(
      children: [
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 44,
          child: OutlinedButton.icon(
            onPressed: _isConnecting || _isOidcLoading ? null : _handleOidcLogin,
            icon: _isOidcLoading
                ? SizedBox(
                    width: 18, height: 18,
                    child: AdaptiveSpinner(strokeWidth: 2, color: cs.primary),
                  )
                : Icon(Icons.login_rounded, size: 20, color: cs.primary),
            label: Text(
              _isOidcLoading ? l.loginWaitingForSso : _oidcButtonText(l),
              style: tt.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: cs.primary,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: cs.primary.withValues(alpha: 0.3)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _backend.isBookOrbit ? l.loginRedirectUriBookOrbit : l.loginRedirectUri,
          style: tt.labelSmall?.copyWith(
            color: cs.onSurfaceVariant.withValues(alpha: 0.4),
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildCredentialFields(ColorScheme cs, TextTheme tt) {
    final l = AppLocalizations.of(context)!;
    final usingApiKey = _apiKeyController.text.trim().isNotEmpty;
    return AutofillGroup(
      child: Column(
      children: [
        const SizedBox(height: 16),

        // Login error message
        if (_loginError != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: cs.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: cs.error.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning_amber_rounded, size: 18, color: cs.error),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _loginError!,
                      style: tt.bodySmall?.copyWith(color: cs.error),
                    ),
                  ),
                ],
              ),
            ),
          ),

        if (!usingApiKey) ...[
          // Username
          _buildInputField(
            controller: _usernameController,
            focusNode: _usernameFocus,
            label: l.loginUsername,
            cs: cs,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.username],
            prefixIcon: Icon(Icons.person_outline_rounded, size: 20,
              color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return l.loginUsernameRequired;
              }
              return null;
            },
          ),
          const SizedBox(height: 14),

          // Password
          _buildInputField(
            controller: _passwordController,
            label: l.loginPassword,
            cs: cs,
            obscureText: _obscurePassword,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.password],
            onFieldSubmitted: (_) => _handleLogin(),
            prefixIcon: Icon(Icons.lock_outline_rounded, size: 20,
              color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                size: 20,
                color: cs.onSurfaceVariant.withValues(alpha: 0.5),
              ),
              onPressed: () {
                setState(() => _obscurePassword = !_obscurePassword);
              },
            ),
            // No validator — ABS allows passwordless accounts
          ),
          if (_backend.isAudnext && _bindingRequired) ...[
            const SizedBox(height: 14),
            _buildInputField(
              controller: _telegram,
              label: l.audnextTelegram,
              helperText: l.audnextTelegramHint,
              cs: cs,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _handleLogin(),
              prefixIcon: const Icon(Icons.key_rounded, size: 20),
            ),
          ],
          if (_canOfferPasswordReset)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: _forgotPassword,
                child: Text(l.boForgotLink),
              ),
            ),
        ],
        const SizedBox(height: 24),

        // Sign In button
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton(
            onPressed: _isConnecting || _isOidcLoading ? null : _handleLogin,
            style: FilledButton.styleFrom(
              backgroundColor: cs.primary,
              foregroundColor: cs.onPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 0,
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: _isConnecting
                  ? SizedBox(
                      key: const ValueKey('loading'),
                      width: 22,
                      height: 22,
                      child: AdaptiveSpinner(
                        strokeWidth: 2.5,
                        color: cs.onPrimary,
                      ),
                    )
                  : Text(
                      l.loginSignIn,
                      key: const ValueKey('text'),
                      style: tt.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: cs.onPrimary,
                      ),
                    ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: !AppPlatform.lacksPhonePlugins &&
                  _serverValid && _oidcConfig != null && _oidcConfig!.enabled
              ? _buildOidcButton(cs, tt)
              : const SizedBox.shrink(),
        ),


      ],
      ),
    );
  }
}
