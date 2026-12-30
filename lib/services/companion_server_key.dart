import '../providers/auth_provider.dart';
import 'api_service.dart';
import 'bookorbit_api_keys.dart';
import 'companion_service.dart';

/// The key of the server the companion holds, as an admin sees it. The key
/// itself is never sent back by the companion.
class ServerKeyStatus {
  final bool set;
  final String owner;
  final String ownerId;
  final String by;
  final DateTime? at;

  /// The key's id on the server when the app made it, so it can be deleted
  /// there too. Empty for a key that was pasted in.
  final String keyId;

  /// Whether the server still takes it. Null when it could not be asked.
  final bool? working;

  const ServerKeyStatus({
    required this.set,
    this.owner = '',
    this.ownerId = '',
    this.by = '',
    this.at,
    this.keyId = '',
    this.working,
  });

  static ServerKeyStatus? _from(Map<String, dynamic>? j) {
    if (j == null || j['set'] is! bool) return null;
    final at = (j['at'] as num?)?.toInt() ?? 0;
    return ServerKeyStatus(
      set: j['set'] == true,
      owner: '${j['owner'] ?? ''}',
      ownerId: '${j['ownerId'] ?? ''}',
      by: '${j['by'] ?? ''}',
      at: at > 0 ? DateTime.fromMillisecondsSinceEpoch(at) : null,
      keyId: '${j['keyId'] ?? ''}',
      working: j['working'] as bool?,
    );
  }
}

/// Why the companion would not take a key.
enum ServerKeyRefusal { notAKey, refused, notAdmin, readOnly, unconfirmed, other }

/// A key made on the server: the secret, and its id there.
typedef MadeServerKey = ({String key, String keyId});

class CompanionServerKey {
  static const keyName = 'Absorb companion';

  static Future<ServerKeyStatus?> status(CompanionSession s) async =>
      ServerKeyStatus._from(await CompanionService.instance.request(s, 'GET', 'admin/server-key'));

  /// Hands [key] to the companion, which checks it with the server first.
  static Future<({ServerKeyStatus? status, ServerKeyRefusal? refusal})> add(
    CompanionSession s,
    String key, {
    String keyId = '',
  }) async {
    final answer = await CompanionService.instance.requestWithReason(s, 'PUT', 'admin/server-key',
        body: {'key': key, if (keyId.isNotEmpty) 'keyId': keyId});
    if (answer != null && answer.status == 200) {
      final status = ServerKeyStatus._from(answer.body);
      if (status != null) return (status: status, refusal: null);
    }
    return (status: null, refusal: refusalFor(answer?.body));
  }

  static ServerKeyRefusal refusalFor(Map<String, dynamic>? body) => switch (body?['code']) {
        'not-a-key' || 'no-key' => ServerKeyRefusal.notAKey,
        'refused' => ServerKeyRefusal.refused,
        'not-admin' => ServerKeyRefusal.notAdmin,
        'read-only' => ServerKeyRefusal.readOnly,
        'unconfirmed' => ServerKeyRefusal.unconfirmed,
        _ => ServerKeyRefusal.other,
      };

  static Future<ServerKeyStatus?> remove(CompanionSession s) async =>
      ServerKeyStatus._from(await CompanionService.instance.request(s, 'DELETE', 'admin/server-key'));

  /// Makes a key on the server for the signed-in admin, with their admin
  /// access and no end date where the server allows that. Null when an
  /// Audiobookshelf server would not make one; a BookOrbit server's refusal
  /// is thrown as a [BookOrbitAdminError] with its reason.
  static Future<MadeServerKey?> create(AuthProvider auth) async {
    final api = auth.apiService;
    if (api == null) return null;
    if (api is BookOrbitApiService) {
      final settings = await api.apiKeySettings();
      final made = await api.createBoApiKey(
        name: keyName,
        write: true,
        permissions: const {},
        expiry: boApiKeyExpiryChoices(settings.maxLifetimeDays).last,
        admin: true,
      );
      return made.token.isEmpty ? null : (key: made.token, keyId: '${made.key.id}');
    }
    final userId = auth.userId;
    if (userId == null || userId.isEmpty) return null;
    final made = await api.createApiKey(name: keyName, userId: userId);
    final key = made?['apiKey'];
    final id = made?['id'];
    return key is String && key.isNotEmpty ? (key: key, keyId: id is String ? id : '') : null;
  }

  /// Deletes a key the app made from the server. False when it is still there.
  static Future<bool> deleteOnServer(AuthProvider auth, ServerKeyStatus status) async {
    final api = auth.apiService;
    if (api == null || status.keyId.isEmpty) return false;
    if (api is BookOrbitApiService) {
      final id = int.tryParse(status.keyId);
      if (id == null) return false;
      final owner = status.ownerId == auth.userId ? null : int.tryParse(status.ownerId);
      try {
        await api.revokeApiKey(id, userId: owner);
        return true;
      } catch (_) {
        return false;
      }
    }
    return api.deleteApiKey(status.keyId);
  }
}
