/// Keep the native listening shelf's authoritative order; never infer listening
/// from catalog dates, reading progress, or local playback percentages.
List<Map<String, dynamic>> nativeListeningCards(
  Map<String, dynamic> response, String libraryId, int limit,
) {
  final books = response['books'];
  final total = response['total'];
  if (books is! List || total is! int || total < books.length ||
      books.any((c) => c is! Map<String, dynamic>)) {
    throw const FormatException('Invalid native listening shelf');
  }
  final seen = <String>{};
  return books.cast<Map<String, dynamic>>()
      .where((c) => '${c['libraryId']}' == libraryId &&
          c['id'] is int && (c['id'] as int) > 0 && seen.add('${c['id']}'))
      .take(limit.clamp(1, 50)).toList();
}
