/// Counts consecutive active calendar dates, starting today or yesterday.
int calendarStreakDays(DateTime now, bool Function(DateTime) hasActivity) {
  final startOffset = hasActivity(now) ? 0 : 1;
  var streak = 0;
  for (var offset = startOffset;; offset++) {
    final day = DateTime(now.year, now.month, now.day - offset);
    if (!hasActivity(day)) return streak;
    streak++;
  }
}
