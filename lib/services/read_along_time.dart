import 'package:flutter/foundation.dart';

/// When read along was showing, in the reader, on the card or in the
/// workspace player, so the listening time that went by meanwhile can be
/// counted as reading for people who want that. The player counts the
/// seconds; this only says which of them were read along.
class ReadAlongTime {
  ReadAlongTime._();
  static final ReadAlongTime instance = ReadAlongTime._();

  @visibleForTesting
  DateTime Function() clock = DateTime.now;

  final _spans = <({String itemId, DateTime from, DateTime to})>[];
  String? _itemId;
  DateTime? _since;

  void start(String itemId) {
    if (_itemId == itemId) return;
    stop();
    _itemId = itemId;
    _since = clock();
  }

  void stop() {
    final id = _itemId, since = _since;
    _itemId = null;
    _since = null;
    if (id == null || since == null) return;
    final now = clock();
    if (now.isAfter(since)) _spans.add((itemId: id, from: since, to: now));
    final stale = now.subtract(const Duration(minutes: 15));
    _spans.removeWhere((s) => s.to.isBefore(stale));
  }

  /// How many of the last [seconds] listened to [itemId] were read along.
  int within(String itemId, int seconds) {
    if (seconds <= 0) return 0;
    final now = clock();
    final from = now.subtract(Duration(seconds: seconds));
    var ms = 0;
    final since = _since;
    for (final s in [
      ..._spans,
      if (_itemId != null && since != null) (itemId: _itemId!, from: since, to: now),
    ]) {
      if (s.itemId != itemId) continue;
      final a = s.from.isAfter(from) ? s.from : from;
      final b = s.to.isBefore(now) ? s.to : now;
      if (b.isAfter(a)) ms += b.difference(a).inMilliseconds;
    }
    return (ms / 1000).round().clamp(0, seconds);
  }

  @visibleForTesting
  void reset() {
    _spans.clear();
    _itemId = null;
    _since = null;
    clock = DateTime.now;
  }
}
