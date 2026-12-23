/// Streamed listening that a failed sync may not have delivered, by item.
///
/// A slow server can count a sync and still answer too late. The server adds
/// up every sync it gets, so seconds sent again on a guess pile up in the
/// stats. Seconds that went unanswered are checked against the session's own
/// total first, and only the part it doesn't have goes out again.
class MissedListening {
  final _undelivered = <String, int>{};
  final _unanswered = <String, ({String session, int seconds})>{};
  String? _session;
  int _confirmed = 0;

  /// These never reached the server.
  void notSent(String key, int seconds) {
    if (seconds <= 0) return;
    _undelivered[key] = (_undelivered[key] ?? 0) + seconds;
  }

  /// These were sent to [session], but no confirmation came back.
  void noAnswer(String key, String session, int seconds) {
    if (seconds <= 0) return;
    final before = _unanswered[key];
    final same = before != null && before.session == session;
    _unanswered[key] = (session: session, seconds: seconds + (same ? before.seconds : 0));
  }

  /// [session] confirmed these.
  void delivered(String session, int seconds) {
    if (_session != session) {
      _session = session;
      _confirmed = 0;
    }
    _confirmed += seconds;
  }

  /// Takes the seconds that can go with the next sync to [session]. [held]
  /// are still unanswered because [serverTotal], what the session has
  /// counted so far, couldn't be read.
  Future<({int send, int held})> take(
      String key, String session, Future<int?> Function() serverTotal) async {
    var send = _undelivered.remove(key) ?? 0;
    final waiting = _unanswered.remove(key);
    if (waiting == null || waiting.session != session) return (send: send, held: 0);
    final total = await serverTotal();
    if (total == null) {
      noAnswer(key, session, waiting.seconds);
      return (send: send, held: waiting.seconds);
    }
    final confirmed = _session == session ? _confirmed : 0;
    final arrived = (total - confirmed).clamp(0, waiting.seconds);
    delivered(session, arrived);
    send += waiting.seconds - arrived;
    return (send: send, held: 0);
  }
}
