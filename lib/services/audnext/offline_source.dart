import 'package:http/http.dart' as http;

import 'client.dart';
import 'offline.dart';
import 'playback.dart';

/// Keep file paths private. The player still asks the session's loopback
/// handler for ranges, so a deleted, expired or revoked copy stops working.
class OfflineSource implements AudnextSource {
  final AudnextDownloads downloads;
  final OfflineBook book;
  final _checks = <String, Future<bool>>{};
  final _tracks = <String, Json>{};
  bool _released = false;

  OfflineSource(this.downloads, this.book) {
    for (final file in book.files) {
      _tracks[file['track_ids'].first] = file;
    }
  }

  @override
  final String id = newId();
  @override
  String? mime(String track) => _tracks[track]?['content_type'];
  @override
  void release() => _released = true;

  bool get valid {
    final current = downloads.books[book.id];
    return !_released &&
        !downloads.client.closed &&
        current?.version == book.version &&
        current!.valid(DateTime.now());
  }

  @override
  Future<http.StreamedResponse> open(
    String track,
    String method,
    Map<String, String> headers,
  ) async {
    final meta = _tracks[track];
    if (!valid || meta == null)
      return http.StreamedResponse(const Stream.empty(), 403);
    final file = book.data(meta);
    final intact = await (_checks[track] ??= verifiedFile(file, meta));
    if (!intact && valid) await downloads.repair(book);
    if (!intact || !valid)
      return http.StreamedResponse(const Stream.empty(), 410);
    final length = meta['length_bytes'] as int;
    final range = headers['range'];
    var start = 0, end = length - 1;
    final partial =
        range != null &&
        (headers['if-range'] == null || headers['if-range'] == meta['etag']);
    if (partial) {
      final match = RegExp(r'^bytes=(\d*)-(\d*)$').firstMatch(range);
      final left = int.tryParse(match?[1] ?? '');
      final right = int.tryParse(match?[2] ?? '');
      if (left == null) {
        start = length - (right ?? 0).clamp(0, length);
      } else {
        start = left;
        end = (right ?? end).clamp(0, end);
      }
      if (start > end || start >= length) {
        return http.StreamedResponse(
          const Stream.empty(),
          416,
          headers: {'content-range': 'bytes */$length'},
        );
      }
    }
    return http.StreamedResponse(
      method == 'HEAD'
          ? const Stream.empty()
          : file.openRead(start, end + 1).takeWhile((_) => valid),
      partial ? 206 : 200,
      contentLength: end - start + 1,
      headers: {
        'accept-ranges': 'bytes',
        'etag': meta['etag'],
        'content-length': '${end - start + 1}',
        'content-type': meta['content_type'],
        'cache-control': 'private, no-store',
        if (partial) 'content-range': 'bytes $start-$end/$length',
      },
    );
  }
}
