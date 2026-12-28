import 'dart:async';
import 'dart:convert';

import 'package:absorb/services/audnext/client.dart';
import 'package:absorb/services/server_backend.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

const site = 'https://audio.example:8443';
const profile = {
  'setup_required': false,
  'web_playback': true,
  'registration': 'closed',
};

http.Response reply(Json data, {int status = 200, String? cookies}) =>
    http.Response.bytes(
      utf8.encode(jsonEncode(data)),
      status,
      headers: {
        'content-type': 'application/json',
        if (cookies != null) 'set-cookie': cookies,
      },
    );

http.Response issue(String value, {String user = 'reader', String? cookies}) {
  final now = DateTime.now().toUtc();
  return reply(
    {
      'user_id': user,
      'transport': 'web',
      'device': {'device_id': 'phone'},
      'access_expires_at': now.add(const Duration(hours: 1)).toIso8601String(),
      'refresh_expires_at': now.add(const Duration(days: 7)).toIso8601String(),
    },
    cookies:
        cookies ??
        '__Secure-audiobook-access=access-$value; HttpOnly; Secure; Path=/api/v1, '
            '__Secure-audiobook-refresh=refresh-$value; HttpOnly; Secure; Path=/api/v1/auth/refresh',
  );
}

Future<AudnextClient> login(MockClientHandler handle) => AudnextClient.signIn(
  serverUrl: '$site/',
  username: 'Reader',
  password: 'test-password',
  headers: const {
    'Cookie': 'ignored',
    'authorization': 'ignored',
    'X-Test': 'ok',
  },
  httpClient: MockClient((r) async {
    expect(r.url.origin, site);
    expect(r.followRedirects, isFalse);
    expect(r.headers['authorization'], isNull);
    expect(r.headers['x-test'], 'ok');
    if (r.method != 'GET') expect(r.headers['origin'], site);
    if (r.url.path == '/api/v1/site') {
      expect(r.headers['cookie'], isNull);
      return reply(profile);
    }
    return handle(r);
  }),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  test('Audnext is opt-in, and only an HTTPS origin is accepted', () {
    expect(ServerBackend.fromKey('audnext'), ServerBackend.audnext);
    expect(ServerBackend.fromKey(null), ServerBackend.audiobookshelf);
    expect(ServerBackend.fromKey('bookorbit'), ServerBackend.bookorbit);
    expect(
      AudnextClient.siteOrigin('https://Audio.Example:443/'),
      'https://audio.example',
    );
    for (final address in [
      'http://audio.example',
      '$site/abs',
      '$site/api/v1',
      '$site/#fragment',
      'https://user@audio.example',
      '$site?redirect=true',
      'https://',
    ]) {
      expect(
        () => AudnextClient.siteOrigin(address),
        throwsA(isA<AudnextError>()),
      );
    }
  });

  test(
    'rotate once on concurrent 401s and restore both cookies by reference',
    () async {
      final barrier = Completer<void>();
      final attempts = <String>[];
      var rotations = 0;
      final api = await login((r) async {
        switch (r.url.path) {
          case '/api/v1/auth/login':
            expect(jsonDecode(r.body), {
              'transport': 'web',
              'username': 'Reader',
              'password': 'test-password',
              'device_name': 'Absorb',
            });
            expect(r.headers['cookie'], isNull);
            return issue('one');
          case '/api/v1/auth/refresh':
            rotations++;
            expect(r.bodyBytes, isEmpty);
            expect(
              r.headers['cookie'],
              '__Secure-audiobook-refresh=refresh-one',
            );
            return issue('two');
          default:
            final cookie = r.headers['cookie']!;
            if (cookie.endsWith('access-one')) {
              attempts.add(r.url.path);
              if (attempts.length == 2) barrier.complete();
              await barrier.future;
              return reply({'code': 'UNAUTHENTICATED'}, status: 401);
            }
            expect(cookie, '__Secure-audiobook-access=access-two');
            return reply({'ok': true});
        }
      });
      expect(await Future.wait([api.get('/me'), api.get('/libraries')]), [
        {'ok': true},
        {'ok': true},
      ]);
      expect(rotations, 1);
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getKeys().map(prefs.get).join(' ');
      expect(
        prefs.getKeys().where((k) => k.startsWith('audnext.device.')),
        isEmpty,
      );
      for (final secret in ['access-one', 'refresh-two', 'test-password']) {
        expect(saved, isNot(contains(secret)));
      }
      final ref = api.reference;
      api.dispose();
      final restored = AudnextClient(
        site,
        ref,
        httpClient: MockClient((r) async {
          expect(r.headers['cookie'], '__Secure-audiobook-access=access-two');
          expect(r.url.path, '/api/v1/auth/logout');
          return reply({});
        }),
      );
      await restored.logout();
      final removed = AudnextClient(site, ref);
      await expectLater(removed.ready(), throwsA(isA<AudnextError>()));
      removed.dispose();
    },
  );

  test(
    'manual offline mode blocks JSON and media requests but keeps local identity',
    () async {
      final loginClient = await login((r) async => issue('one'));
      final attempts = <String>[];
      final restored = AudnextClient(
        site,
        loginClient.reference,
        respectOffline: true,
        httpClient: MockClient((req) async {
          attempts.add(req.url.path);
          return reply({});
        }),
      );
      loginClient.dispose();
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('manual_offline_mode', true);
      await restored.ready();
      expect(restored.deviceId, 'phone');
      await expectLater(
        restored.get('/me'),
        throwsA(isA<http.ClientException>()),
      );
      await expectLater(
        restored.media('GET', '/api/v1/media/abc/downloads/def', {}),
        throwsA(isA<http.ClientException>()),
      );
      expect(attempts, isEmpty);
      await prefs.setBool('manual_offline_mode', false);
      await restored.get('/me');
      await restored.logout();
      expect(attempts, ['/api/v1/me', '/api/v1/auth/logout']);
    },
  );

  test(
    'reuse the registered device for the same account after sign-out',
    () async {
      final a = await login((r) async => issue('one'));
      await a.logout();
      final b = await login((r) async {
        expect(jsonDecode(r.body)['device_id'], 'phone');
        return issue('two');
      });
      b.dispose();
    },
  );

  test(
    'never retry permission failures or send access cookies outside media',
    () async {
      var requests = 0;
      final api = await login((r) async {
        if (r.url.path.endsWith('/login')) return issue('test');
        requests++;
        return reply({'code': 'FORBIDDEN'}, status: 403);
      });
      await expectLater(api.get('/items/locked'), throwsA(isA<AudnextError>()));
      await expectLater(api.get('/../outside'), throwsA(isA<AudnextError>()));
      for (final path in [
        'https://elsewhere.invalid/stream',
        '/api/v1/auth/refresh',
        '/api/v1/media/a/tracks/b?q=bad',
        '/api/v1/media/a/covers/b/9999',
      ]) {
        expect(() => api.media('GET', path, {}), throwsA(isA<AudnextError>()));
      }
      expect(requests, 1);
      api.dispose();
    },
  );

  test(
    'a denied refresh expires once, a network failure keeps the login',
    () async {
      int expired = 0;
      bool disconnected = true;
      final api = await login((r) async {
        if (r.url.path.endsWith('/login')) return issue('one');
        if (r.url.path.endsWith('/refresh') && disconnected) {
          throw http.ClientException('unavailable');
        }
        return reply({'code': 'UNAUTHENTICATED'}, status: 401);
      });
      api.onExpired = () => expired++;
      await expectLater(api.get('/me'), throwsA(isA<http.ClientException>()));
      expect(expired, 0);
      disconnected = false;
      await expectLater(api.get('/me'), throwsA(isA<AudnextError>()));
      await expectLater(api.get('/me'), throwsA(isA<AudnextError>()));
      expect(expired, 1);
      api.dispose();
    },
  );

  test(
    'invalid cookie paths, domains or flags never become credentials',
    () async {
      for (final flags in [
        'HttpOnly; Path=/api/v1',
        'Secure; Path=/api/v1',
        'Secure; HttpOnly; Path=/',
        'Secure; HttpOnly; Path=/api/v1; Domain=example',
      ]) {
        await expectLater(
          login(
            (r) async => issue(
              'bad',
              cookies:
                  '__Secure-audiobook-access=fake; $flags, '
                  '__Secure-audiobook-refresh=fake; Secure; HttpOnly; Path=/api/v1/auth/refresh',
            ),
          ),
          throwsA(isA<AudnextError>()),
        );
      }
    },
  );

  test(
    'device revocation requires another explicit login, with no stale id',
    () async {
      final a = await login((r) async => issue('test'));
      await a.logout();
      await expectLater(
        login((r) async {
          expect(jsonDecode(r.body)['device_id'], 'phone');
          return reply({'code': 'STATE_CONFLICT'}, status: 409);
        }),
        throwsA(
          isA<AudnextError>().having((e) => e.code, 'code', 'DEVICE_REVOKED'),
        ),
      );
      final b = await login((r) async {
        expect(jsonDecode(r.body).containsKey('device_id'), isFalse);
        return issue('again');
      });
      b.dispose();
    },
  );

  test('only non-smart verification requests a matching challenge', () async {
    for (final mode in ['smart', 'slide', 'invisible']) {
      int challenges = 0;
      final api = AudnextClient(
        site,
        '',
        httpClient: MockClient((r) async {
          expect(r.headers['cookie'], isNull);
          final config = {'mode': mode, 'captcha_id': 'public-id'};
          if (r.url.path.endsWith('/site')) {
            return reply({
              ...profile,
              'geetest': {
                'scenes': {'login': config},
                'language': 'auto',
                'outside_close': false,
                'timeout_ms': 10000,
                'hide_success': false,
              },
            });
          }
          challenges++;
          expect(r.url.path, '/api/v1/geetest/challenge');
          expect(r.headers['origin'], site);
          expect(jsonDecode(r.body), {'scene': 'login'});
          return reply({...config, 'risk_type': 'challenge-type'});
        }),
      );
      final options = await api.loginChallenge();
      expect(challenges, mode == 'smart' ? 0 : 1);
      expect(options['captchaId'], 'public-id');
      expect(options['hideSuccess'], mode == 'invisible');
      expect(options.containsKey('riskType'), mode != 'smart');
      api.dispose();
    }
  });
}
