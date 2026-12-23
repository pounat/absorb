import 'package:flutter/foundation.dart' show visibleForTesting;

import '../providers/auth_provider.dart';

/// The books opened or shown lately, as the server sends them whole. Lists
/// only carry a short copy of a book, and details built from that change
/// shape when the rest arrives.
class WholeBooks {
  static const _most = 60;
  static final _books = <String, Map<String, dynamic>>{};

  static String _key(AuthProvider auth, String itemId) =>
      '${auth.serverUrl}|${auth.userId ?? auth.username}|$itemId';

  static Map<String, dynamic>? of(AuthProvider auth, String itemId) => _books[_key(auth, itemId)];

  static void keep(AuthProvider auth, String itemId, Map<String, dynamic> item) {
    final key = _key(auth, itemId);
    _books.remove(key);
    _books[key] = item;
    if (_books.length > _most) _books.remove(_books.keys.first);
  }

  @visibleForTesting
  static void clear() => _books.clear();
}
