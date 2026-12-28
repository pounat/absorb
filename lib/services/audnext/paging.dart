import 'dart:convert';
import 'dart:math';

import 'client.dart';
import 'mapper.dart';

/// Absorb changes its page size while scrolling (20, 20, 40, 80, ...).
/// Audnext cursors belong to a query, not to a specific page size. Retain
/// only offset-to-cursor mappings, without an in-memory copy of every book.
class AudnextPages {
  final AudnextClient client;
  final _queries = <String, Map<int, String?>>{};

  AudnextPages(this.client);

  Future<Json> load(
    String path,
    Map<String, String> query,
    int start,
    int count, {
    bool countResults = false,
  }) async {
    final key = jsonEncode([path, query]);
    if (start == 0) _queries.remove(key);
    if (_queries.length >= 32 && !_queries.containsKey(key)) {
      _queries.remove(_queries.keys.first);
    }
    final offsets = _queries.putIfAbsent(key, () => {0: null});
    try {
      return await _page(path, query, start, count, offsets, countResults);
    } on AudnextError catch (error) {
      // The cursor's sort anchor may have been removed or renamed. Re-read
      // from the start at most once, keeping the identical filters.
      if (error.status != 400 || start == 0 || offsets.length == 1) rethrow;
      return _page(
        path,
        query,
        start,
        count,
        _queries[key] = {0: null},
        countResults,
      );
    }
  }

  Future<Json> _page(
    String path,
    Map<String, String> query,
    int start,
    int count,
    Map<int, String?> offsets,
    bool countResults,
  ) async {
    var at = offsets.keys.where((i) => i <= start).reduce(max);
    final results = <Json>[];
    var more = at == 0 || offsets[at] != null;
    while (more && (count == 0 || at < start + count)) {
      final limit = at < start
          ? start - at
          : count == 0
          ? 100
          : start + count - at;
      final data = await client.get(path, {
        ...query,
        'limit': '${min(100, limit)}',
        if (at > 0) 'cursor': offsets[at]!,
      });
      final entries = rows(data['items']);
      if (at >= start) results.addAll(entries);
      at += entries.length;
      more = entries.isNotEmpty && data['next_cursor'] != null;
      if (at > 0) offsets[at] = more ? data['next_cursor'] : null;
    }
    // The API returns page counts, not row counts. Ask for one row per
    // page only where the library UI needs an exact count.
    int? total;
    if (!more) {
      total = at;
    } else if (countResults && start == 0) {
      final counts = await client.get(path, {
        ...query,
        'limit': '1',
        'include_total': 'true',
      });
      total = counts['total_pages'];
    }
    return {
      'results': results,
      if (total != null) 'total': total,
      'hasMore': more,
      'limit': count,
    };
  }
}
