import 'package:absorb/utils/stats_calendar.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('calendar month starts on day one and includes today', () {
    final days = calendarMonthDays(DateTime(2026, 12, 10, 18, 30));

    expect(days, hasLength(10));
    expect(days.first, DateTime(2026, 12, 1));
    expect(days.last, DateTime(2026, 12, 10));
  });

  test('calendar month uses the actual number of days', () {
    expect(calendarMonthDays(DateTime(2024, 2, 29)), hasLength(29));
    expect(calendarMonthDays(DateTime(2026, 4, 30)), hasLength(30));
  });
}
