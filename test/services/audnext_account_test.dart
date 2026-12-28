import 'package:absorb/providers/auth_provider.dart';
import 'package:absorb/providers/library_provider.dart';
import 'package:absorb/services/api_service.dart';
import 'package:absorb/services/server_backend.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Auth extends Fake implements AuthProvider {
  @override
  final ServerBackend backend;
  _Auth(this.backend);
  @override
  bool isAuthenticated = false;
  @override
  bool get isSignedOut => false;
  @override
  String get userId => 'reader';
  @override
  String get serverUrl => 'https://books.example';
  @override
  bool get useLocalServer => false;
  @override
  ApiService? get apiService => null;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final backend in ServerBackend.values) {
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
