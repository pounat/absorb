import '../providers/auth_provider.dart';
import 'companion_service.dart';

/// A note from an admin of the server to everyone on it.
class Announcement {
  final String id;
  final String text;
  final DateTime at;

  /// The admin who wrote it, by the name the server knows them as.
  final String by;
  final bool seen;

  /// The names of the people it is for, on an admin's list only. Null when
  /// it is for everyone.
  final List<String>? to;

  const Announcement({
    required this.id,
    required this.text,
    required this.at,
    required this.by,
    required this.seen,
    this.to,
  });
}

/// Someone who has used Absorb with this server, as an admin picks them.
class CompanionPerson {
  final String id;
  final String name;

  const CompanionPerson({required this.id, required this.name});
}

/// Announcements kept by the Absorb companion. Which ones a person has read
/// is kept there too, so reading one on the phone settles it everywhere.
class CompanionAnnouncements {
  CompanionAnnouncements._();

  static Future<CompanionSession?> session(AuthProvider auth) async {
    final s = await CompanionService.instance.session(auth);
    return s != null && s.info.hasAnnouncements ? s : null;
  }

  static List<Announcement>? _list(Map<String, dynamic>? j) {
    if (j == null || j['items'] is! List) return null;
    return [
      for (final a in j['items'] as List)
        if (a is Map && a['id'] is String && a['text'] is String)
          Announcement(
            id: a['id'] as String,
            text: a['text'] as String,
            at: DateTime.fromMillisecondsSinceEpoch((a['at'] as num?)?.toInt() ?? 0),
            by: '${a['by'] ?? ''}',
            seen: a['seen'] == true,
            to: a['to'] is List
                ? [for (final p in a['to'] as List) if (p is Map) '${p['name'] ?? ''}']
                : null,
          ),
    ];
  }

  /// Newest first. Null when the companion did not answer.
  static Future<List<Announcement>?> list(CompanionSession s) async =>
      _list(await CompanionService.instance.request(s, 'GET', 'announcements'));

  static Future<bool> markSeen(CompanionSession s, Iterable<String> ids) async =>
      await CompanionService.instance.request(s, 'POST', 'announcements/seen', body: {'ids': ids.toList()}) != null;

  /// Admins only: every note that is up, with who each one is for.
  static Future<List<Announcement>?> adminList(CompanionSession s) async =>
      _list(await CompanionService.instance.request(s, 'GET', 'admin/announcements'));

  /// Admins only: the people a note can be sent to, without the admin asking.
  static Future<List<CompanionPerson>?> people(CompanionSession s) async {
    final j = await CompanionService.instance.request(s, 'GET', 'admin/people');
    if (j == null || j['items'] is! List) return null;
    return [
      for (final p in j['items'] as List)
        if (p is Map && p['id'] is String && p['me'] != true)
          CompanionPerson(id: p['id'] as String, name: '${p['name'] ?? ''}'),
    ];
  }

  /// Admins only. For everyone, or for the people in [to] alone. The
  /// announcements as they now stand, or null when it was not posted.
  static Future<List<Announcement>?> post(CompanionSession s, String text, {Iterable<String>? to}) async =>
      _list(await CompanionService.instance.request(s, 'POST', 'admin/announcements', body: {
        'text': text,
        if (to != null && to.isNotEmpty) 'to': to.toList(),
      }));

  static Future<List<Announcement>?> remove(CompanionSession s, String id) async =>
      _list(await CompanionService.instance.request(s, 'DELETE', 'admin/announcements', query: {'id': id}));
}
