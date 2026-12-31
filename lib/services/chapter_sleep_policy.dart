/// A chapter with less than this left isn't worth stopping at - the timer
/// would expire almost the moment it started - so count from the next one.
const minChapterRemainingSec = 60;

/// On the final chapter, pause this many seconds before the end. That stops
/// the player from ever "completing" and handing off to the next book.
const finalChapterGuardSec = 2.5;

double _seconds(List<dynamic> chapters, int index, String key) =>
    ((chapters[index] as Map<String, dynamic>)[key] as num?)?.toDouble() ?? 0;

/// Where a sleep at the end of chapter [index] pauses: the start of the next
/// chapter, so nothing is cut off and the next play begins there.
double chapterSleepStop(List<dynamic> chapters, int index) {
  final end = _seconds(chapters, index, 'end');
  if (index + 1 >= chapters.length) return end - finalChapterGuardSec;
  final next = _seconds(chapters, index + 1, 'start');
  return next > _seconds(chapters, index, 'start') ? next : end;
}

/// The first chapter from [currentIndex] on with enough left at [position] to
/// be worth stopping after, or the last chapter when there is none.
int firstChapterToCount(
  List<dynamic> chapters,
  int currentIndex,
  double position,
) {
  var index = currentIndex;
  while (index + 1 < chapters.length &&
      chapterSleepStop(chapters, index) - position < minChapterRemainingSec) {
    index++;
  }
  return index;
}
