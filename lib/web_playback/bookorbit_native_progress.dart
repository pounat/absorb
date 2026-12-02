import 'dart:async';

/// BookOrbit 3.8 native web protocol (useAudioProgress.ts), adapted for Dart.
/// Absolute audiobook positions only: never retries listening-time increments.
/// Reference: BookOrbit v3.8.0, 450c18e2acf79ddd39b6dee022a523281448e5e6.
class BookOrbitProgressHttp implements Exception {
  const BookOrbitProgressHttp(this.status);
  final int status;
}

class BookOrbitNativeProgress {
  BookOrbitNativeProgress({required this.revision, required this.put,
    required this.read, required this.locate, required this.manifestRevision,
    required this.reloadManifest, required this.newOperationId,
    required this.isCurrent, this.onFailure, this.onConfirmed, this.retryDelay = const Duration(seconds: 5)});
  int revision;
  final Future<dynamic> Function(Map<String, dynamic>) put;
  final Future<dynamic> Function() read;
  final Map<String, dynamic>? Function(double) locate;
  final String Function() manifestRevision;
  final Future<void> Function() reloadManifest;
  final String Function() newOperationId;
  final bool Function() isCurrent;
  final void Function(int? status)? onFailure;
  final void Function()? onConfirmed;
  final Duration retryDelay;
  _Write? _pending;
  Future<void>? _flight;
  Timer? _timer;
  bool _retired = false;
  bool _blocked = false;
  int? lastStatus;
  bool get current => !_retired && isCurrent();
  bool get dirty => _pending != null;

  static int validatedRevision(dynamic state) {
    if (state == null) return 0;
    if (state is! Map<String, dynamic>) throw const FormatException('Invalid BookOrbit state');
    final r = state['revision'], p = state['positionMs'];
    if (r is! num || !r.isFinite || r < 1 || r > 9007199254740991 || r != r.truncateToDouble() ||
        p is! num || !p.isFinite || p < 0 || p > 31536000000 || p != p.truncateToDouble() ||
        state['assetId'] is! String || (state['assetId'] as String).isEmpty ||
        state['manifestRevision'] is! String || !RegExp(r'^[a-f0-9]{64}$').hasMatch(state['manifestRevision']) ||
        state['capturedAt'] is! String || DateTime.tryParse(state['capturedAt']) == null) {
      throw const FormatException('Invalid BookOrbit state');
    }
    return r.toInt();
  }

  void update(double seconds, {DateTime? capturedAt}) {
    if (!current || _blocked || !seconds.isFinite || seconds < 0) return;
    // Repeated pause/visibility callbacks are one uncertain mutation, not a
    // new capture. Preserve the receipt key until this millisecond changes.
    if (_pending != null && (seconds * 1000).round() == (_pending!.seconds * 1000).round()) {
      _schedule();
      return;
    }
    final when = capturedAt ?? DateTime.now();
    _pending = _Write(seconds, DateTime.fromMillisecondsSinceEpoch(when.millisecondsSinceEpoch, isUtc: true), newOperationId());
    _schedule();
  }
  void _schedule() {
    if (!current || _blocked || !dirty || _timer != null) return;
    _timer = Timer(retryDelay, () { _timer = null; unawaited(flush()); });
  }
  Future<void> flush() {
    _timer?.cancel(); _timer = null;
    if (!current || _blocked || !dirty) return Future.value();
    if (_flight != null) return _flight!;
    final done = Completer<void>();
    _flight = done.future;
    () async {
      try { await _write(_pending!); }
      finally { _flight = null; _schedule(); done.complete(); }
    }();
    return done.future;
  }
  void _settle(_Write write) { if (identical(_pending, write)) _pending = null; }
  Future<void> _write(_Write write) async {
    try {
      if (_staleManifest != null) {
        if (manifestRevision() == _staleManifest) await reloadManifest();
        if (!current || manifestRevision() == _staleManifest) return;
        _staleManifest = null;
      }
      final position = locate(write.seconds);
      if (position == null) throw const FormatException('Invalid BookOrbit asset');
      final base = revision;
      final saved = await put({...position, 'capturedAt': write.capturedAt.toIso8601String(),
        'operationId': write.operationId, 'baseRevision': base, 'manifestRevision': manifestRevision()});
      if (!current) return;
      final next = validatedRevision(saved);
      if (next != base + 1 || saved['assetId'] != position['assetId'] ||
          saved['positionMs'] != position['positionMs'] ||
          !DateTime.parse(saved['capturedAt']).isAtSameMomentAs(write.capturedAt)) {
        throw const FormatException('Invalid BookOrbit acknowledgement');
      }
      revision = next; lastStatus = 200; _settle(write); onConfirmed?.call();
    } on BookOrbitProgressHttp catch (error) {
      if (!current) return;
      lastStatus = error.status;
      if (error.status == 409) {
        try {
          final server = await read();
          if (!current) return;
          revision = validatedRevision(server);
          if (server != null && !DateTime.parse(server['capturedAt']).isBefore(write.capturedAt)) _settle(write);
        } on FormatException { if (current) { _blocked = true; lastStatus = 422; onFailure?.call(422); } }
        on BookOrbitProgressHttp catch (error) {
          if (!current) return;
          lastStatus = error.status;
          if (error.status == 401 || error.status == 403 || error.status == 404) _blocked = true;
          onFailure?.call(error.status);
        }
        catch (_) { if (current) onFailure?.call(null); }
      } else if (error.status == 412) {
        final stale = manifestRevision();
        try { await reloadManifest(); } catch (_) { /* retry reload, never stale PUT */ }
        if (!current) return;
        // A failed/unchanged manifest reload must not resend a stale mutation.
        _staleManifest = manifestRevision() == stale ? stale : null;
      } else if (error.status < 500 && error.status != 429) {
        _settle(write);
        if (error.status == 401 || error.status == 403 || error.status == 404) _blocked = true;
        onFailure?.call(error.status);
      } else { onFailure?.call(error.status); }
    } on FormatException {
      if (!current) return;
      _blocked = true; lastStatus = 422; onFailure?.call(422);
    } catch (_) { if (current) { lastStatus = null; onFailure?.call(null); } }
  }
  String? _staleManifest;
  void retire() { _retired = true; _timer?.cancel(); _timer = null; _pending = null; }
}
class _Write {
  _Write(this.seconds, this.capturedAt, this.operationId);
  final double seconds;
  final DateTime capturedAt;
  final String operationId;
}
