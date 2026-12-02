import '../../lib/web_playback/web_playback_session.dart';
Future<void> main() async {
  var now = Duration.zero;
  var reads = 0, writes = 0;
  final owner = WebPlaybackSession(bookOrbitNativeSync: true, clock: () => now,
    readProgress: () async { reads++; return null; },
    send: (_, __) async { writes++; return 200; });
  owner.sample(0, audible: true);
  now = const Duration(seconds: 10);
  owner.sample(10, audible: true);
  await owner.checkpoint();
  if (reads != 0 || writes != 1) throw StateError('native parity: expected zero checkpoint GETs, got $reads reads / $writes writes');
  print('PASS BookOrbit checkpoint: zero GETs / one write');
}
