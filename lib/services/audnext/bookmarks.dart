import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'client.dart';
import 'mapper.dart';

/// Audnext allows several bookmarks at the same millisecond. Keep Absorb's
/// local id across retries and moves, and address the remote row by UUID
/// and revision. A pending operation and its payload live with the bookmark
/// so a lost response can be replayed with the original idempotency key.
class AudnextBookmarks {
  final AudnextClient client;
  final Future<Json> Function(String itemId) timeline;
  final _writes = <String, Future<void>>{};

  AudnextBookmarks(this.client, this.timeline);

  // Scan persisted operations, not the visible bookmark list. The last
  // bookmark on a book may itself be a pending delete after a restart.
  Future<void> retry(String prefix, {void Function()? onChange}) async {
    final prefs = await SharedPreferences.getInstance();
    for (final key in prefs.getKeys().where((k) => k.startsWith(prefix))) {
      if (client.closed) return;
      if (_writes.containsKey(key)) continue;
      final id = key.substring(prefix.length);
      if (!RegExp(r'^[a-f0-9-]{36}$').hasMatch(id)) continue;
      try {
        final stored = prefs.getStringList(key) ?? [];
        if (stored.any(
          (s) =>
              s.contains('"pending"') &&
              (jsonDecode(s)['pending'] as List?)?.isNotEmpty == true,
        )) {
          await sync(id, key, onChange: onChange);
        }
      } catch (_) {
        // One corrupt list should not block retries for other books.
      }
    }
  }

  Future<void> sync(
    String itemId,
    String storageKey, {
    Json? create,
    String? id,
    String? title,
    String? note,
    double? moveTo,
    bool delete = false,
    void Function()? onChange,
  }) {
    final previous = _writes[storageKey] ?? Future<void>.value();
    final call = previous.catchError((_) {}).then((_) async {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getStringList(storageKey) ?? [];
      final books = saved.map((s) => jsonDecode(s) as Json).toList();
      Future<void> save() async {
        if (!await prefs.setStringList(
          storageKey,
          books.map(jsonEncode).toList(),
        )) {
          throw StateError('Could not save bookmarks');
        }
        onChange?.call();
      }

      if (create != null) books.add(create);
      final edited = create ?? books.where((b) => b['id'] == id).firstOrNull;
      if (edited != null) {
        if (title != null) edited['title'] = title;
        if (note != null) edited['note'] = note;
        if (moveTo != null) edited['pos'] = moveTo;
        if (delete) edited['removed'] = true;
        final pending = (edited['pending'] ??= <Json>[]) as List;
        final extra = edited['note'] as String?;
        pending.add(<String, dynamic>{
          'key': newId(),
          'method': delete
              ? 'DELETE'
              : create != null
              ? 'POST'
              : 'PATCH',
          if (!delete && (create != null || title != null || note != null))
            'note': [
              edited['title'],
              if (extra != null && extra.isNotEmpty) extra,
            ].join(' - '),
          if (create != null || moveTo != null)
            'ms': (edited['pos'] * 1000).round(),
        });
        await save();
      }

      try {
        final edition = await timeline(itemId);
        final path = '/items/$itemId/bookmarks';
        for (final book in books.toList()) {
          final ops = book['pending'] as List?;
          while (ops != null && ops.isNotEmpty) {
            final op = ops.first as Json;
            if (op['ms'] != null && op['position'] == null) {
              op['position'] = positionAt(edition, op['ms']);
              await save();
            }
            final method = op['method'];
            final remove = method == 'DELETE';
            final isNew = method == 'POST';
            if (!isNew && book['remote'] == null) break;
            try {
              final result = await client.request(
                method,
                isNew ? path : '$path/${book['remote']}',
                key: op['key'],
                query: remove
                    ? {'expected_revision': '${book['revision']}'}
                    : null,
                body: remove
                    ? null
                    : {
                        if (!isNew) 'expected_revision': book['revision'],
                        if (op['note'] != null) 'note': op['note'],
                        if (op['position'] != null) 'position': op['position'],
                      },
              );
              if (remove) {
                books.remove(book);
              } else {
                book['remote'] = result['bookmark_id'];
                book['revision'] = result['revision'];
              }
              ops.removeAt(0);
            } on AudnextError catch (e) {
              // A stale edit or delete must never overwrite a newer note.
              // Refresh from the authoritative row on a revision conflict.
              if (isNew || (e.status != 409 && e.status != 404)) rethrow;
              ops.clear();
              book.remove('removed');
            }
            await save();
          }
        }
        final localIds = {for (final b in books) b['remote']: b['id']};
        final result = <Json>[];
        String? cursor;
        do {
          final page = await client.get(path, {
            'limit': '100',
            if (cursor != null) 'cursor': cursor,
          });
          for (final row in rows(page['items'])) {
            final pos = row['position'];
            if (pos['media_version_id'] != edition['media_version_id'])
              continue;
            final remote = row['bookmark_id'];
            final text = row['note'] as String;
            final split = text.indexOf(' - ');
            result.add({
              'id': localIds[remote] ?? remote,
              'remote': remote,
              'revision': row['revision'],
              'pos': seconds(pos['book_ms']),
              'ts': DateTime.parse(row['updated_at']).millisecondsSinceEpoch,
              'title': split > 0 ? text.substring(0, split) : text,
              if (split > 0) 'note': text.substring(split + 3),
            });
          }
          cursor = page['next_cursor'];
        } while (cursor != null);
        books
          ..clear()
          ..addAll(result);
        await save();
      } catch (_) {
        // The next open retries the persisted requests before pulling changes.
      }
    });
    _writes[storageKey] = call;
    return call.whenComplete(() {
      if (identical(_writes[storageKey], call)) _writes.remove(storageKey);
    });
  }
}
