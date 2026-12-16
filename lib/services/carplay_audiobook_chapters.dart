/// A snapshot of the chapters for a single audiobook playback session.
/// Keep the raw chapter list identity as well as the playback generation:
/// metadata can be replaced without starting a new session.
class CarPlayAudiobookChapters {
  CarPlayAudiobookChapters({
    required this.itemId,
    required this.generation,
    required List<dynamic> chapters,
  }) : _source = chapters,
       entries = List.unmodifiable(_entries(chapters));

  final String itemId;
  final int generation;
  final List<dynamic> _source;
  final List<({String title, Duration start, Duration? end})> entries;

  bool matches({
    required String? itemId,
    required String? episodeId,
    required int generation,
    required List<dynamic> chapters,
  }) =>
      episodeId == null &&
      itemId == this.itemId &&
      generation == this.generation &&
      identical(chapters, _source);

  static bool hasEntries(List<dynamic> chapters) => chapters.any((chapter) {
    final start = chapter is Map ? chapter['start'] : null;
    return start is num && start.isFinite && start >= 0;
  });

  static Iterable<({String title, Duration start, Duration? end})> _entries(
    List<dynamic> chapters,
  ) sync* {
    for (final (index, chapter) in chapters.indexed) {
      final start = chapter is Map ? chapter['start'] : null;
      if (start is! num || !start.isFinite || start < 0) continue;
      final title = (chapter as Map)['title'];
      final end = chapter['end'];
      yield (
        title: title is String && title.trim().isNotEmpty
            ? title
            : 'Chapter ${index + 1}',
        start: Duration(milliseconds: (start * 1000).round()),
        end: end is num && end.isFinite && end > start
            ? Duration(milliseconds: (end * 1000).round())
            : null,
      );
    }
  }

  /// Return the chapter covering the absolute book position, not the
  /// position within the current audio file. An explicit gap marks no row.
  int? indexAt(Duration position) {
    int? best;
    for (final (index, chapter) in entries.indexed) {
      if (chapter.start <= position &&
          (best == null || chapter.start > entries[best].start)) {
        best = index;
      }
    }
    if (best == null) return null;
    final end = entries[best].end;
    return end != null && position >= end ? null : best;
  }

  /// Keep the chapter order while making the current chapter distinct from
  /// the row that the CarPlay system gives navigation focus.
  Iterable<({String title, Duration start})> rowsAt(Duration position) {
    final current = indexAt(position);
    return entries.indexed.map((entry) {
      final (index, chapter) = entry;
      return (
        title: index == current ? '▶ ${chapter.title}' : chapter.title,
        start: chapter.start,
      );
    });
  }

  static String timestamp(Duration start) {
    final seconds = (start.inSeconds % 60).toString().padLeft(2, '0');
    if (start.inHours == 0) return '${start.inMinutes}:$seconds';
    final minutes = (start.inMinutes % 60).toString().padLeft(2, '0');
    return '${start.inHours}:$minutes:$seconds';
  }
}
