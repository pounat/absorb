/// Whether a download goes because it was finished somewhere else: the
/// server has it finished, and the finish came after the download was made.
/// An earlier finish means the book was downloaded again to re-listen.
bool finishedSinceDownload(Map<String, dynamic>? progress, int? downloadedAt) {
  if (progress == null || progress['isFinished'] != true || downloadedAt == null) return false;
  final finishedAt = (progress['finishedAt'] as num?)?.toInt();
  return finishedAt != null && finishedAt > downloadedAt;
}
