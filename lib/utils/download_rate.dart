import 'package:intl/intl.dart';

/// What one file of a download last reported.
class DownloadFileRate {
  /// 0..1, how much of this file is down.
  final double progress;

  /// Size of the file in bytes, or a negative number when the server did not
  /// say.
  final int expectedBytes;

  /// Current speed of this file in bytes per second, or a negative number
  /// when not known yet.
  final double bytesPerSecond;

  /// Whether this file is being fetched right now. Files that wait in the
  /// queue, are paused or have finished don't add to the speed.
  final bool active;

  const DownloadFileRate({
    required this.progress,
    required this.expectedBytes,
    required this.bytesPerSecond,
    required this.active,
  });
}

/// Speed and time left for a whole download, which may be several files.
class DownloadRate {
  /// Bytes per second over all files fetched right now.
  final double bytesPerSecond;

  /// Time until the download is done, or null when it can't be told yet.
  final Duration? remaining;

  const DownloadRate({required this.bytesPerSecond, this.remaining});

  /// Adds up what the files of one download reported.
  ///
  /// [fileCount] is how many files the download has in all, including those
  /// that haven't reported anything yet. Their size is guessed from the
  /// average of the files whose size is known. Returns null while no file
  /// has a speed yet.
  static DownloadRate? combine(Iterable<DownloadFileRate> files, int fileCount) {
    var speed = 0.0;
    var anySpeed = false;
    var knownBytes = 0;
    var knownCount = 0;
    var remainingBytes = 0.0;
    var seen = 0;
    var unsizedLeft = 0.0;
    for (final f in files) {
      seen++;
      final progress = f.progress.clamp(0.0, 1.0);
      if (f.active && f.bytesPerSecond >= 0) {
        speed += f.bytesPerSecond;
        anySpeed = true;
      }
      if (f.expectedBytes > 0) {
        knownBytes += f.expectedBytes;
        knownCount++;
        remainingBytes += f.expectedBytes * (1 - progress);
      } else {
        unsizedLeft += 1 - progress;
      }
    }
    if (!anySpeed) return null;

    Duration? remaining;
    if (knownCount > 0 && speed > 0) {
      final avg = knownBytes / knownCount;
      // Files that haven't reported yet are still entirely to come.
      final notSeen = (fileCount - seen).clamp(0, fileCount);
      remainingBytes += avg * (unsizedLeft + notSeen);
      remaining = Duration(seconds: (remainingBytes / speed).ceil());
    }
    return DownloadRate(bytesPerSecond: speed, remaining: remaining);
  }

  /// Blends a new reading into the last one so the numbers on screen don't
  /// jump with every update. [weight] is how much the new reading counts.
  DownloadRate smoothedWith(DownloadRate? previous, {double weight = 0.3}) {
    if (previous == null) return this;
    final speed = previous.bytesPerSecond * (1 - weight) + bytesPerSecond * weight;
    final prevLeft = previous.remaining;
    final left = remaining;
    Duration? blended;
    if (left != null && prevLeft != null) {
      blended = Duration(
          milliseconds: (prevLeft.inMilliseconds * (1 - weight) + left.inMilliseconds * weight).round());
    } else {
      blended = left;
    }
    return DownloadRate(bytesPerSecond: speed, remaining: blended);
  }
}

/// A speed such as "850 kB/s", "3.4 MB/s" or "12 MB/s", in decimal units like
/// most network tools, with the decimal mark of [locale].
String formatDownloadSpeed(double bytesPerSecond, [String? locale]) {
  final bps = bytesPerSecond < 0 ? 0.0 : bytesPerSecond;
  if (bps < 1000 * 1000) {
    final kb = NumberFormat('0', locale).format(bps / 1000);
    return '$kb kB/s';
  }
  final mb = bps / (1000 * 1000);
  final pattern = mb < 10 ? '0.0' : '0';
  return '${NumberFormat(pattern, locale).format(mb)} MB/s';
}

/// A time left such as "0:45", "4:05" or "1:02:30" (hours:minutes:seconds).
String formatDownloadEta(Duration d) {
  final total = d.isNegative ? 0 : d.inSeconds;
  final h = total ~/ 3600;
  final m = (total % 3600) ~/ 60;
  final s = total % 60;
  final ss = s.toString().padLeft(2, '0');
  if (h > 0) return '$h:${m.toString().padLeft(2, '0')}:$ss';
  return '$m:$ss';
}

/// The speed and, when known, the time left of [rate], ready to join into a
/// line such as "3.4 MB/s · 4:05". Empty while the speed isn't known.
List<String> bookRateParts(DownloadRate? rate, [String? locale]) {
  if (rate == null) return const [];
  return [
    formatDownloadSpeed(rate.bytesPerSecond, locale),
    if (rate.remaining != null) formatDownloadEta(rate.remaining!),
  ];
}
