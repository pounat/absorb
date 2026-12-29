/// When the server says the book was finished. A server that keeps only the
/// day sends the moment beside it.
int? _finishTime(Map<String, dynamic>? progress) =>
    (progress?['finishedMoment'] as num?)?.toInt() ??
    (progress?['finishedAt'] as num?)?.toInt();

/// Whether a download goes because it was finished somewhere else: the
/// server has it finished, and the finish came after the download was made.
/// An earlier finish means the book was downloaded again to re-listen.
bool finishedSinceDownload(Map<String, dynamic>? progress, int? downloadedAt) {
  if (progress == null || progress['isFinished'] != true || downloadedAt == null) return false;
  final finishedAt = _finishTime(progress);
  return finishedAt != null && finishedAt > downloadedAt;
}

/// Whether a book sitting paused in the player was finished on another
/// device since: the server has it finished, and that finish is newer than
/// the last spot saved here ([savedAt]) and the last move made here
/// ([movedAt]). Anything saved or moved after the finish is a re-listen.
/// Paused in its last minute, a finish that lands right behind this device's
/// own save is the server counting that save as the end of the book.
bool pausedBookFinishedElsewhere(
  Map<String, dynamic>? progress, {
  required int savedAt,
  required int movedAt,
  required double positionSeconds,
  required double durationSeconds,
}) {
  if (progress == null || progress['isFinished'] != true) return false;
  if (durationSeconds <= 0) return false;
  final finishedAt = _finishTime(progress) ??
      (progress['lastUpdate'] as num?)?.toInt() ??
      0;
  if (finishedAt <= savedAt || finishedAt <= movedAt) return false;
  final inLastMinute = positionSeconds >= durationSeconds - 60;
  return !inLastMinute || finishedAt - savedAt > 15000;
}

/// Whether the item was played on this device after it was finished, which
/// makes it a re-listen. [playedAt] is when its place was last saved here.
bool playedAgainSince(Map<String, dynamic>? progress, int playedAt) {
  final finishedAt = _finishTime(progress) ?? 0;
  return finishedAt > 0 && playedAt > finishedAt;
}
