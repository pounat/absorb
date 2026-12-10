/// Local calendar dates from the first of [now]'s month through [now].
/// Constructing each date avoids skipped or repeated dates around DST changes.
List<DateTime> calendarMonthDays(DateTime now) => [
      for (var day = 1; day <= now.day; day++) DateTime(now.year, now.month, day),
    ];
