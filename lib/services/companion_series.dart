import '../providers/auth_provider.dart';
import 'companion_service.dart';

/// The companion's series scan as an admin sees it.
class SeriesScanStatus {
  /// 'off', 'daily', 'weekly' or 'monthly'.
  final String schedule;

  /// The day a weekly scan runs, 1 for Monday to 7 for Sunday.
  final int weekday;

  /// The day a monthly scan runs. Past the end of a short month it runs on
  /// that month's last day.
  final int monthDay;

  /// Whether the scheduled scan is a deep one.
  final bool scheduleDeep;

  /// The Audible store the scan reads, as a region code.
  final String region;
  final int finishedAfterYears;
  final bool hasKey;
  final bool running;
  final bool runningDeep;
  final int done;
  final int total;
  final String checking;
  final DateTime? at;
  final int upcoming;
  final int recent;
  final int missing;
  final bool failed;

  const SeriesScanStatus({
    required this.schedule,
    required this.weekday,
    required this.monthDay,
    required this.scheduleDeep,
    required this.region,
    required this.finishedAfterYears,
    required this.hasKey,
    required this.running,
    required this.runningDeep,
    required this.done,
    required this.total,
    required this.checking,
    required this.at,
    required this.upcoming,
    required this.recent,
    required this.missing,
    required this.failed,
  });

  static SeriesScanStatus? _from(Map<String, dynamic>? j) {
    if (j == null || j['schedule'] is! String) return null;
    final progress = j['progress'] as Map? ?? const {};
    final report = j['report'] as Map? ?? const {};
    final at = (j['at'] as num?)?.toInt() ?? 0;
    int count(Object? v, [int or = 0]) => (v as num?)?.toInt() ?? or;
    return SeriesScanStatus(
      schedule: j['schedule'] as String,
      weekday: count(j['weekday'], 1),
      monthDay: count(j['monthDay'], 1),
      scheduleDeep: j['scheduleDeep'] == true,
      region: '${j['region'] ?? 'us'}',
      finishedAfterYears: count(j['finishedAfterYears'], 3),
      hasKey: j['hasKey'] == true,
      running: j['running'] == true,
      runningDeep: progress['deep'] == true,
      done: count(progress['done']),
      total: count(progress['total']),
      checking: '${progress['name'] ?? ''}',
      at: at > 0 ? DateTime.fromMillisecondsSinceEpoch(at) : null,
      upcoming: count(report['upcoming']),
      recent: count(report['recent']),
      missing: count(report['missing']),
      failed: '${j['error'] ?? ''}'.isNotEmpty,
    );
  }
}

/// What the companion said to a request about one series or book.
typedef SeriesAnswer = ({int status, Map<String, dynamic>? body});

/// A book of a series that was added to the server.
class SeriesArrival {
  final String id;
  final String libraryId;
  final String itemId;
  final String title;
  final String author;
  final String seriesId;
  final String seriesName;

  /// Its place in the series, empty when it has none.
  final String number;

  /// When the companion noticed it, which is what "told up to" counts in.
  final int at;

  const SeriesArrival({
    required this.id,
    required this.libraryId,
    required this.itemId,
    required this.title,
    required this.author,
    required this.seriesId,
    required this.seriesName,
    required this.number,
    required this.at,
  });
}

/// The series scan the companion does for everyone on the server.
class CompanionSeries {
  /// The companion, when it scans series.
  static Future<CompanionSession?> session(AuthProvider auth, {bool fresh = false}) async {
    final s = await CompanionService.instance.session(auth, fresh: fresh);
    return s != null && s.info.hasSeries ? s : null;
  }

  /// What the scan holds for one library: what it found, what it skipped,
  /// and what this person may change. [brief] leaves the found books out.
  /// Null when the companion did not answer.
  static Future<Map<String, dynamic>?> found(CompanionSession s, String libraryId, {bool brief = false}) =>
      CompanionService.instance.request(s, 'GET', 'series/scan',
          query: {'library': libraryId, if (brief) 'brief': '1'});

  static Future<SeriesScanStatus?> status(CompanionSession s) async =>
      SeriesScanStatus._from(await CompanionService.instance.request(s, 'GET', 'admin/series'));

  /// Changes how the scan runs. A schedule is kept with this device's
  /// clock, so the day chosen is the admin's own day.
  static Future<SeriesScanStatus?> set(
    CompanionSession s, {
    String? schedule,
    int? weekday,
    int? monthDay,
    bool? scheduleDeep,
    String? region,
    int? finishedAfterYears,
  }) async {
    final timed = schedule != null || weekday != null || monthDay != null;
    return SeriesScanStatus._from(await CompanionService.instance.request(s, 'PUT', 'admin/series', body: {
      if (schedule != null) 'schedule': schedule,
      if (weekday != null) 'weekday': weekday,
      if (monthDay != null) 'monthDay': monthDay,
      if (timed) 'offset': DateTime.now().timeZoneOffset.inMinutes,
      if (scheduleDeep != null) 'scheduleDeep': scheduleDeep,
      if (region != null) 'region': region,
      if (finishedAfterYears != null) 'finishedAfterYears': finishedAfterYears,
    }));
  }

  /// Starts a scan of every library. A deep one checks every series and
  /// reads long ones whole.
  static Future<SeriesScanStatus?> scanNow(CompanionSession s, {bool deep = false}) async =>
      SeriesScanStatus._from(
          await CompanionService.instance.request(s, 'POST', 'admin/series/scan', body: {'deep': deep}));

  static Future<SeriesScanStatus?> stop(CompanionSession s) async =>
      SeriesScanStatus._from(await CompanionService.instance.request(s, 'DELETE', 'admin/series/scan'));

  /// Has the companion check one series again. Anyone can ask.
  static Future<SeriesAnswer?> scanSeries(
          CompanionSession s, String libraryId, String seriesId, String name) =>
      CompanionService.instance.requestWithReason(s, 'POST', 'series/scan/series',
          body: {'library': libraryId, 'series': seriesId, 'name': name});

  /// Has the companion check one book again: its date, and whether it is
  /// in the library now. Anyone can ask.
  static Future<SeriesAnswer?> scanBook(CompanionSession s, String libraryId, String asin) =>
      CompanionService.instance.requestWithReason(s, 'POST', 'series/scan/book',
          body: {'library': libraryId, 'asin': asin});

  /// An admin's say over one series: its Audible series, or whether the
  /// scan always checks it ('always'), never does ('never') or decides for
  /// itself ('default').
  static Future<SeriesAnswer?> setSeries(
    CompanionSession s,
    String libraryId,
    String seriesId, {
    String name = '',
    String? asin,
    String? scan,
  }) =>
      CompanionService.instance.requestWithReason(s, 'PUT', 'admin/series/series', body: {
        'library': libraryId,
        'series': seriesId,
        'name': name,
        if (asin != null) 'asin': asin,
        if (scan != null) 'scan': scan,
      });

  /// Books of a series added to the server since this person was last
  /// told, oldest first, and whether they turned these notes off. Null when
  /// the companion did not answer.
  static Future<({List<SeriesArrival> items, bool off})?> newBooks(CompanionSession s) async {
    final j = await CompanionService.instance.request(s, 'GET', 'series/new');
    final list = j?['items'];
    if (list is! List) return null;
    final items = [
      for (final i in list.whereType<Map>())
        if ('${i['book'] ?? ''}'.isNotEmpty && '${i['series'] ?? ''}'.isNotEmpty && i['at'] is num)
          SeriesArrival(
            id: '${i['id'] ?? ''}',
            libraryId: '${i['library'] ?? ''}',
            itemId: '${i['book']}',
            title: '${i['title'] ?? ''}',
            author: '${i['author'] ?? ''}',
            seriesId: '${i['series']}',
            seriesName: '${i['seriesName'] ?? ''}',
            number: '${i['number'] ?? ''}',
            at: (i['at'] as num).toInt(),
          ),
    ]..sort((a, b) => a.at.compareTo(b.at));
    return (items: items, off: j?['off'] == true);
  }

  /// Turns the notes about new books off or back on for this person.
  static Future<bool> setNewOff(CompanionSession s, bool off) async =>
      await CompanionService.instance.request(s, 'PUT', 'series/new/off', body: {'off': off}) != null;

  /// Everything up to [at] has been dealt with for this person.
  static Future<bool> markNewSeen(CompanionSession s, int at) async =>
      await CompanionService.instance.request(s, 'PUT', 'series/new/seen', body: {'at': at}) != null;

  /// Takes a book off the scan for good, or puts it back. From an admin it
  /// goes for everyone.
  static Future<Map<String, dynamic>?> setRemoved(
    CompanionSession s,
    String libraryId,
    String asin,
    bool removed, {
    Map<String, dynamic>? entry,
  }) =>
      CompanionService.instance.request(s, 'PUT', 'series/removed', body: {
        'library': libraryId,
        'asin': asin,
        'removed': removed,
        if (entry != null) 'entry': entry,
      });
}
