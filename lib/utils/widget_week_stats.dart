import 'dart:convert';

import 'stats_calendar.dart';

/// A day's key in the listening map, `yyyy-MM-dd`.
String statsDateKey(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Seconds listened on the day [key] names, whichever way the server sends it.
double statsDaySeconds(Map<String, dynamic> map, String key) {
  final val = map[key];
  if (val is num) return val.isFinite && val > 0 ? val.toDouble() : 0;
  if (val is Map) {
    final t = val['timeListening'];
    if (t is num && t.isFinite && t > 0) return t.toDouble();
    final total = val['totalTime'];
    if (total is num && total.isFinite && total > 0) return total.toDouble();
  }
  return 0;
}

/// How many days [day] is past the start of its week. [weekStart] is 0 for
/// Sunday through 6 for Saturday.
int statsDaysIntoWeek(DateTime day, int weekStart) => (day.weekday % 7 - weekStart % 7 + 7) % 7;

/// This week's and last week's listening for the stats widget, week start
/// first, plus the month so far.
class WidgetWeekStats {
  /// The day these numbers were worked out for, `yyyy-MM-dd`.
  final String dayKey;
  final int today;
  final int week;
  final int month;

  /// Each day of this week; days still to come are zero.
  final List<int> days;

  /// Each day of last week.
  final List<int> prevDays;
  final int todayIndex;

  const WidgetWeekStats({
    required this.dayKey,
    required this.today,
    required this.week,
    required this.month,
    required this.days,
    required this.prevDays,
    required this.todayIndex,
  });

  int get prevWeek => prevDays.fold(0, (a, b) => a + b);

  /// Last week up to the same day of the week as today.
  int get prevWeekToDate => prevDays.take(todayIndex + 1).fold(0, (a, b) => a + b);

  /// This week's daily average over the days so far, today included.
  int get average => week ~/ (todayIndex + 1);

  /// This week against last week by the same day, in percent, or null when
  /// last week had nothing by then.
  int? get changePercent {
    final before = prevWeekToDate;
    if (before <= 0) return null;
    return ((week - before) * 100 / before).round();
  }

  /// The same with [seconds] more listened today.
  WidgetWeekStats plus(int seconds) {
    if (seconds <= 0) return this;
    final next = List<int>.of(days);
    next[todayIndex] += seconds;
    return WidgetWeekStats(
      dayKey: dayKey,
      today: today + seconds,
      week: week + seconds,
      month: month + seconds,
      days: next,
      prevDays: prevDays,
      todayIndex: todayIndex,
    );
  }
}

/// The week's numbers from the server's [dailyMap] as of [now]. Days are
/// built from year, month and day, so a clock change never skips or repeats
/// a date.
WidgetWeekStats widgetWeekStats(Map<String, dynamic> dailyMap, {required DateTime now, required int weekStart}) {
  final daysIn = statsDaysIntoWeek(now, weekStart);
  double seconds(int offset) => statsDaySeconds(dailyMap, statsDateKey(DateTime(now.year, now.month, now.day + offset)));
  final thisWeek = [for (var i = 0; i < 7; i++) i > daysIn ? 0.0 : seconds(i - daysIn)];
  final lastWeek = [for (var i = 0; i < 7; i++) seconds(i - daysIn - 7)];
  var month = 0.0;
  for (final day in calendarMonthDays(now)) {
    month += statsDaySeconds(dailyMap, statsDateKey(day));
  }
  return WidgetWeekStats(
    dayKey: statsDateKey(now),
    today: thisWeek[daysIn].round(),
    week: thisWeek.fold(0.0, (a, b) => a + b).round(),
    month: month.round(),
    days: [for (final s in thisWeek) s.round()],
    prevDays: [for (final s in lastWeek) s.round()],
    todayIndex: daysIn,
  );
}

/// The listening goals that are on, as the widget reads them: each period's
/// target and how much of it is done. [targetMinutes] holds each period's
/// target, 0 when that goal is off.
List<Map<String, Object>> widgetGoals(Map<String, int> targetMinutes, WidgetWeekStats stats) => [
      for (final period in const ['daily', 'weekly', 'monthly'])
        if ((targetMinutes[period] ?? 0) > 0)
          {
            'period': period,
            'targetS': targetMinutes[period]! * 60,
            'doneS': switch (period) {
              'weekly' => stats.week,
              'monthly' => stats.month,
              _ => stats.today,
            },
          },
    ];

String encodeWidgetGoals(List<Map<String, Object>> goals) => jsonEncode(goals);
