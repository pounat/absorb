import 'package:absorb/providers/auth_provider.dart';
import 'package:absorb/providers/library_provider.dart';
import 'package:absorb/services/api_service.dart';
import 'package:absorb/services/companion_service.dart';
import 'package:absorb/services/server_backend.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Auth extends AuthProvider {
  @override
  final ServerBackend backend;
  _Auth(this.backend);
  @override
  bool isAuthenticated = false;
  @override
  bool get isSignedOut => false;
  @override
  bool get isAudnext => backend.isAudnext;
  @override
  String get userId => 'reader';
  @override
  String get serverUrl => 'https://books.example';
  @override
  String get activeServerUrl => serverUrl;
  @override
  ApiService? apiService;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final backend in ServerBackend.values) {
    test('local server routing for ${backend.key}', () async {
      SharedPreferences.setMockInitialValues({});
      final auth = _Auth(backend);
      const url = 'https://lan.example';
      await auth.setLocalServerConfig(enabled: true, url: url);
      final allowed = !kIsWeb && !backend.isAudnext;
      expect(auth.localServerEnabled, allowed);
      expect(auth.localServerUrl, allowed ? url : isEmpty);
    });

    test('companion discovery for ${backend.key}', () async {
      SharedPreferences.setMockInitialValues({});
      final auth = _Auth(backend)..isAuthenticated = true;
      auth.apiService = ApiService(baseUrl: auth.serverUrl, token: 'test');
      final requests = <Uri>[];
      CompanionService.testClient = MockClient((request) async {
        requests.add(request.url);
        return http.Response('', 404);
      });
      addTearDown(() => CompanionService.testClient = null);
      await CompanionService.instance.session(auth, fresh: true);
      expect(
        requests,
        backend.isAudnext
            ? isEmpty
            : [Uri.parse('${auth.serverUrl}/absorb/companion/capabilities')],
      );
    });

    test(
      'first sign-in loads ${backend.key} libraries once with the same provider',
      () async {
        SharedPreferences.setMockInitialValues({});
        final auth = _Auth(backend);
        final library = LibraryProvider();
        library.updateAuth(auth);
        expect(library.isLoading, false);
        // ChangeNotifierProxyProvider passes back the same instance.
        auth.isAuthenticated = true;
        library.updateAuth(auth);
        expect(library.isLoading, true);
        final loading = library.waitForActiveAccountReady();
        library.updateAuth(auth);
        expect(library.waitForActiveAccountReady(), same(loading));
        // Sign out before the asynchronous network load starts.
        auth.isAuthenticated = false;
        library.updateAuth(auth);
        await loading.timeout(const Duration(seconds: 1));
        expect(library.libraries, isEmpty);
      },
    );
  }
}
