import 'dart:convert';

/// Static diagnostics only: never retain response bodies or exception messages.
class WebProgressReadException implements Exception {
  const WebProgressReadException({this.reason = 'read-transport', int? status})
      : _status = status;
  final String reason;
  final int? _status;
  int? get status => _status != null && _status >= 100 && _status <= 599 ? _status : null;
  @override
  String toString() => 'WebProgressReadException';
}

Map<String, dynamic>? parseWebProgress(int status, String body) {
  if (status == 404) return null;
  if (status != 200) throw WebProgressReadException(reason: 'read-http', status: status);
  dynamic row;
  try { row = jsonDecode(body); }
  catch (_) { throw const WebProgressReadException(reason: 'read-invalid-json', status: 200); }
  if (row is! Map<String, dynamic>) {
    throw const WebProgressReadException(reason: 'read-invalid-progress', status: 200);
  }
  final position = row['currentTime'];
  final duration = row['duration'];
  if (position is! num || duration is! num ||
      !position.isFinite || !duration.isFinite ||
      position < 0 || duration < 0 ||
      position > 31536000 || duration > 31536000 ||
      position > duration || row['isFinished'] is! bool) {
    throw const WebProgressReadException(reason: 'read-invalid-progress', status: 200);
  }
  return row;
}
