import 'companion_service.dart';

/// How asking for the companion's log went.
enum CompanionLogsOutcome { ok, notAdmin, tooOld, signIn, unreachable, failed }

/// One answer about the companion's log. [stamp] is set only by a companion
/// that can hold a request until there is a new line; [added] says [lines]
/// holds only the lines written since the stamp that was sent.
typedef CompanionLogs = ({
  CompanionLogsOutcome outcome,
  List<String> lines,
  String? version,
  int? status,
  String? stamp,
  bool added,
});

class CompanionLogsService {
  CompanionLogsService._();

  static const CompanionLogs unreachable = (
    outcome: CompanionLogsOutcome.unreachable,
    lines: <String>[],
    version: null,
    status: null,
    stamp: null,
    added: false,
  );

  /// The newest [lines] lines of the companion's own log, oldest first. With
  /// [since] and [wait], the companion holds the ask until a line is written
  /// after [since] or [wait] seconds pass, and answers with only the new ones.
  static Future<CompanionLogs> fetch(
    CompanionSession s, {
    int lines = 2000,
    String? since,
    int? wait,
  }) async {
    final answer = await CompanionService.instance.requestWithReason(
      s,
      'GET',
      'admin/logs',
      query: {
        'lines': '$lines',
        if (since != null) 'since': since,
        if (since != null && wait != null) 'wait': '$wait',
      },
      timeout: wait == null ? null : Duration(seconds: wait + 10),
    );
    if (answer == null) return unreachable;
    return parse(answer.status, answer.body);
  }

  /// What an answer with [status] and [body] says.
  static CompanionLogs parse(int status, Map<String, dynamic>? body) {
    final outcome = switch (status) {
      200 => CompanionLogsOutcome.ok,
      401 => CompanionLogsOutcome.signIn,
      403 => CompanionLogsOutcome.notAdmin,
      404 => CompanionLogsOutcome.tooOld,
      _ => CompanionLogsOutcome.failed,
    };
    final list = body?['lines'];
    if (outcome == CompanionLogsOutcome.ok && list is! List) {
      return (
        outcome: CompanionLogsOutcome.failed,
        lines: const <String>[],
        version: null,
        status: status,
        stamp: null,
        added: false,
      );
    }
    final stamp = body?['stamp'];
    return (
      outcome: outcome,
      lines: [if (list is List) for (final l in list) '$l'],
      version: body?['version'] is String ? body!['version'] as String : null,
      status: status,
      stamp: outcome == CompanionLogsOutcome.ok && stamp is String && stamp.isNotEmpty ? stamp : null,
      added: outcome == CompanionLogsOutcome.ok && body?['added'] == true,
    );
  }
}

/// The companion log lines a screen shows, kept to [cap] lines.
class CompanionLogLines {
  static const cap = 5000;

  final List<String> lines = [];

  /// Where the next held ask starts from. Null when the companion cannot
  /// hold one, so nothing is live.
  String? stamp;

  bool get live => stamp != null;

  /// Takes in an ok answer: new lines are added at the end, a whole tail
  /// replaces what was there.
  void take(CompanionLogs answer) {
    if (answer.outcome != CompanionLogsOutcome.ok) return;
    if (!answer.added) lines.clear();
    lines.addAll(answer.lines);
    if (lines.length > cap) lines.removeRange(0, lines.length - cap);
    stamp = answer.stamp;
  }
}
