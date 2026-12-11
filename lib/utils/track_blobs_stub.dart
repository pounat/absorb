void setTrackResolver(Future<Uri> Function(Uri uri)? resolve) {}

Future<void> startTrackWorker(Future<Map<String, String>> Function(bool renew) signIn) async {}

bool get trackWorkerReady => false;

Future<({int status, String? address, int size})> fetchBlobUrl(
  Uri url,
  Map<String, String> headers,
  int start,
  int count,
  String mime, {
  required bool deflated,
}) =>
    throw UnsupportedError('browser only');

void dropBlobUrl(String url) {}
