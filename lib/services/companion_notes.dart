import '../providers/auth_provider.dart';
import 'companion_service.dart';

/// A person's own note on a book, kept by the Absorb companion for servers
/// with no place for one. Nobody else is ever shown it.
class CompanionNotes {
  CompanionNotes._();

  static Future<CompanionSession?> session(AuthProvider auth) async {
    final s = await CompanionService.instance.session(auth);
    return s != null && s.info.hasNotes ? s : null;
  }

  /// The note, empty when there is none. Null when the companion did not
  /// answer.
  static Future<String?> forBook(CompanionSession s, String itemId) async {
    final j = await CompanionService.instance.request(s, 'GET', 'notes/item', query: {'id': itemId});
    return j == null || j['text'] is! String ? null : j['text'] as String;
  }

  /// Saves [text] as the note, or takes the note away when it is empty. The
  /// note as kept, or null when it was not saved.
  static Future<String?> save(CompanionSession s, String itemId, String text) async {
    final j = await CompanionService.instance
        .request(s, 'PUT', 'notes/item', query: {'id': itemId}, body: {'text': text.trim()});
    return j == null || j['text'] is! String ? null : j['text'] as String;
  }
}
