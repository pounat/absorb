import 'package:flutter/foundation.dart';

import '../providers/auth_provider.dart';
import 'companion_service.dart';

/// A book one person on the server pointed another to.
class Recommendation {
  final String id;
  final String itemId;
  final String title;
  final String author;
  final String note;
  final DateTime at;

  /// Who sent it, on one that came to you.
  final String from;

  /// Who it went to, on one you sent.
  final List<String> to;
  final bool seen;

  const Recommendation({
    required this.id,
    required this.itemId,
    required this.title,
    required this.author,
    required this.note,
    required this.at,
    this.from = '',
    this.to = const [],
    this.seen = true,
  });
}

/// Someone else who uses Absorb with this server.
class ServerPerson {
  final String id;
  final String name;

  const ServerPerson({required this.id, required this.name});
}

typedef Recommendations = ({List<Recommendation> received, List<Recommendation> sent});

/// Books recommended between the people on one server, kept by the Absorb
/// companion.
class CompanionRecommendations {
  CompanionRecommendations._();

  /// Moves whenever the lists change here, so an open page can catch up.
  static final ValueNotifier<int> changed = ValueNotifier(0);

  static Future<CompanionSession?> session(AuthProvider auth) async {
    final s = await CompanionService.instance.session(auth);
    return s != null && s.info.hasRecommendations ? s : null;
  }

  static Recommendations? _lists(Map<String, dynamic>? j) {
    if (j == null || j['received'] is! List || j['sent'] is! List) return null;
    List<Recommendation> read(List list) => [
          for (final r in list)
            if (r is Map && r['id'] is String && r['item'] is String)
              Recommendation(
                id: r['id'] as String,
                itemId: r['item'] as String,
                title: '${r['title'] ?? ''}',
                author: '${r['author'] ?? ''}',
                note: '${r['note'] ?? ''}',
                at: DateTime.fromMillisecondsSinceEpoch((r['at'] as num?)?.toInt() ?? 0),
                from: '${r['from'] ?? ''}',
                to: [for (final n in (r['to'] as List? ?? const [])) '$n'],
                seen: r['seen'] != false,
              ),
        ];
    return (received: read(j['received'] as List), sent: read(j['sent'] as List));
  }

  static Future<Recommendations?> list(CompanionSession s) async =>
      _lists(await CompanionService.instance.request(s, 'GET', 'recommendations'));

  static Future<List<ServerPerson>?> people(CompanionSession s) async {
    final j = await CompanionService.instance.request(s, 'GET', 'people');
    if (j == null || j['items'] is! List) return null;
    return [
      for (final p in j['items'] as List)
        if (p is Map && p['id'] is String) ServerPerson(id: p['id'] as String, name: '${p['name'] ?? ''}'),
    ];
  }

  static Future<bool> send(
    CompanionSession s, {
    required String itemId,
    required String title,
    required String author,
    required Iterable<String> to,
    String note = '',
  }) async {
    final now = _lists(await CompanionService.instance.request(s, 'POST', 'recommendations', body: {
      'item': itemId,
      'title': title,
      'author': author,
      'to': to.toList(),
      if (note.trim().isNotEmpty) 'note': note.trim(),
    }));
    if (now != null) changed.value++;
    return now != null;
  }

  static Future<bool> markSeen(CompanionSession s, Iterable<String> ids) async {
    final now = _lists(await CompanionService.instance
        .request(s, 'POST', 'recommendations/seen', body: {'ids': ids.toList()}));
    if (now != null) changed.value++;
    return now != null;
  }

  /// Takes one you sent back from everyone, or one sent to you off your list.
  static Future<Recommendations?> remove(CompanionSession s, String id) async =>
      _lists(await CompanionService.instance.request(s, 'DELETE', 'recommendations', query: {'id': id}));
}
