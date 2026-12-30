import '../providers/auth_provider.dart';
import 'companion_announcements.dart';
import 'companion_service.dart';

/// Who besides the server's admins sees the podcasts the Absorb companion
/// keeps for a BookOrbit server, and everyone an admin can pick from.
class PodcastAccess {
  final List<CompanionPerson> shared;
  final List<CompanionPerson> people;

  const PodcastAccess({required this.shared, required this.people});
}

class CompanionPodcasts {
  CompanionPodcasts._();

  static Future<CompanionSession?> session(AuthProvider auth, {bool fresh = false}) async {
    final s = await CompanionService.instance.session(auth, fresh: fresh);
    return s != null && s.info.hasPodcasts ? s : null;
  }

  static List<CompanionPerson> _people(Object? list) => [
        if (list is List)
          for (final p in list)
            if (p is Map && p['id'] is String) CompanionPerson(id: p['id'] as String, name: '${p['name'] ?? ''}'),
      ];

  static PodcastAccess? _access(Map<String, dynamic>? j) =>
      j == null ? null : PodcastAccess(shared: _people(j['users']), people: _people(j['people']));

  static Future<PodcastAccess?> access(CompanionSession s) async =>
      _access(await CompanionService.instance.request(s, 'GET', 'podcasts/access'));

  static Future<PodcastAccess?> share(CompanionSession s, Iterable<String> ids) async =>
      _access(await CompanionService.instance.request(s, 'PUT', 'podcasts/access', body: {'users': ids.toList()}));
}
