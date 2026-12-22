/// Whether a finger that traveled [dx] by [dy] before lifting moved the book.
/// In scroll mode an up or down drag does. With pages, a sideways swipe does,
/// unless the reader has page turns set to taps only.
bool dragMovesPage({
  required double dx,
  required double dy,
  required double slop,
  required bool scroll,
  required bool swipeTurns,
}) {
  if (scroll) return dy > slop;
  return swipeTurns && dx > slop && dx > dy;
}
