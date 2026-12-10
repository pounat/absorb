import 'package:absorb/utils/stats_streak.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('counts a current streak longer than 365 days', () {
    final today = DateTime(2026, 12, 10);
    final activeDays = {
      for (var offset = 0; offset < 400; offset++)
        _dateKey(DateTime(today.year, today.month, today.day - offset)),
    };

    expect(
      calendarStreakDays(today, (day) => activeDays.contains(_dateKey(day))),
      400,
    );
  });

  test('continues from yesterday when today has no activity', () {
    final today = DateTime(2026, 12, 10);
    final activeDays = {
      for (var offset = 1; offset <= 3; offset++)
        _dateKey(DateTime(today.year, today.month, today.day - offset)),
    };

    expect(
      calendarStreakDays(today, (day) => activeDays.contains(_dateKey(day))),
      3,
    );
  });
}

String _dateKey(DateTime date) =>
    '${date.year}-${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';
