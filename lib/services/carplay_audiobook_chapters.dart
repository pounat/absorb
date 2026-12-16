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
  final List<({String title, Duration start})> entries;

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

  static Iterable<({String title, Duration start})> _entries(
    List<dynamic> chapters,
  ) sync* {
    for (final (index, chapter) in chapters.indexed) {
      final start = chapter is Map ? chapter['start'] : null;
      if (start is! num || !start.isFinite || start < 0) continue;
      final title = (chapter as Map)['title'];
      yield (
        title: title is String && title.trim().isNotEmpty
            ? title
            : 'Chapter ${index + 1}',
        start: Duration(milliseconds: (start * 1000).round()),
      );
    }
  }

  static String timestamp(Duration start) {
    final seconds = (start.inSeconds % 60).toString().padLeft(2, '0');
    if (start.inHours == 0) return '${start.inMinutes}:$seconds';
    final minutes = (start.inMinutes % 60).toString().padLeft(2, '0');
    return '${start.inHours}:$minutes:$seconds';
  }
}
