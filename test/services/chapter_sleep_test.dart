import 'dart:async';

import 'package:absorb/services/audio_player_service.dart';
import 'package:absorb/services/chapter_sleep_policy.dart';
import 'package:absorb/services/chromecast_service.dart';
import 'package:absorb/services/sleep_timer_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakePlayer extends Fake
    with ChangeNotifier
    implements AudioPlayerService {
  final positions = StreamController<Duration>.broadcast(sync: true);

  @override
  bool isPlaying = true;
  @override
  bool get isPauseRequested => !isPlaying;
  @override
  DateTime? get lastPlayRequestAt => null;
  @override
  String? get currentItemId => 'book';
  @override
  String? get currentEpisodeId => null;
  @override
  List<dynamic> chapters = _chapters(3);
  @override
  Duration position = Duration.zero;
  @override
  Stream<Duration> get positionStream => positions.stream;

  double? settledAt;
  int rewinds = 0;

  void moveTo(double seconds) {
    position = Duration(milliseconds: (seconds * 1000).round());
    positions.add(position);
  }

  @override
  Future<void> pause() async => isPlaying = false;
  @override
  Future<void> setVolume(double v) async {}
  @override
  Future<void> sleepTimerRewind(int seconds) async => rewinds++;
  @override
  Future<void> settleAfterSleep(double chapterStart) async =>
      settledAt = chapterStart;
}

/// [count] chapters of 1000 seconds each.
List<dynamic> _chapters(int count) => [
  for (var i = 0; i < count; i++)
    <String, dynamic>{'start': i * 1000.0, 'end': (i + 1) * 1000.0},
];

void main() {
  group('chapterSleepStop', () {
    test('is the start of the next chapter', () {
      expect(chapterSleepStop(_chapters(3), 0), 1000);
      // Chapters with a gap between them
      expect(
        chapterSleepStop([
          <String, dynamic>{'start': 0, 'end': 990},
          <String, dynamic>{'start': 1000, 'end': 2000},
        ], 0),
        1000,
      );
    });

    test('is just before the end on the final chapter', () {
      expect(chapterSleepStop(_chapters(3), 2), 3000 - finalChapterGuardSec);
    });

    test('is the end when the next start is missing', () {
      expect(
        chapterSleepStop([
          <String, dynamic>{'start': 0, 'end': 990},
          <String, dynamic>{'end': 2000},
        ], 0),
        990,
      );
    });
  });

  group('timer', () {
    late _FakePlayer player;
    late SleepTimerService timer;

    void setUpTimer({int sleepRewind = 0}) {
      SharedPreferences.setMockInitialValues({
        'shakeMode': 'off',
        'sleepRewindSeconds': sleepRewind,
      });
      player = _FakePlayer();
      final cast = ChromecastService.forTesting();
      timer = SleepTimerService.forTesting(cast, player: player);
      addTearDown(cast.dispose);
      addTearDown(timer.dispose);
    }

    testWidgets('plays the whole chapter and settles on the next start', (
      tester,
    ) async {
      setUpTimer();
      player.moveTo(500);
      timer.setChapterSleep(1);
      player.moveTo(999.9);
      await tester.pump();
      expect(player.isPlaying, isTrue);

      player.moveTo(1000.2);
      await tester.pump();
      expect(player.isPlaying, isFalse);
      expect(player.settledAt, 1000);
      expect(timer.isActive, isFalse);
    });

    testWidgets('a sleep rewind replaces settling', (tester) async {
      setUpTimer(sleepRewind: 30);
      player.moveTo(500);
      timer.setChapterSleep(1);
      player.moveTo(1000.2);
      await tester.pump();
      expect(player.rewinds, 1);
      expect(player.settledAt, isNull);
    });

    testWidgets('play just before a boundary reads as one chapter', (
      tester,
    ) async {
      setUpTimer();
      player.moveTo(995);
      timer.setChapterSleep(1);
      expect(timer.chaptersRemaining, 1);

      player.moveTo(1001);
      expect(timer.chaptersRemaining, 1);
      expect(player.isPlaying, isTrue);

      player.moveTo(2000.1);
      await tester.pump();
      expect(player.isPlaying, isFalse);
    });

    testWidgets('rewinding to the chapter start keeps the count', (
      tester,
    ) async {
      setUpTimer();
      player.moveTo(995);
      timer.setChapterSleep(1);
      player.moveTo(0);
      player.moveTo(1);
      expect(timer.chaptersRemaining, 1);

      player.moveTo(1000.1);
      await tester.pump();
      expect(player.isPlaying, isFalse);
    });

    testWidgets('a position of zero while reloading changes nothing', (
      tester,
    ) async {
      setUpTimer();
      player.moveTo(1500);
      timer.setChapterSleep(1);
      player.moveTo(0);
      player.moveTo(1501);
      await tester.pump();
      expect(player.isPlaying, isTrue);
      expect(timer.chaptersRemaining, 1);
      timer.cancel();
    });

    testWidgets('counts down over several chapters', (tester) async {
      setUpTimer();
      player.moveTo(500);
      timer.setChapterSleep(2);
      expect(timer.chaptersRemaining, 2);
      player.moveTo(1001);
      expect(timer.chaptersRemaining, 1);
      timer.addChapter();
      expect(timer.chaptersRemaining, 2);
      timer.cancel();
    });

    testWidgets('pauses before the book ends, then lets it finish', (
      tester,
    ) async {
      setUpTimer();
      player.moveTo(2500);
      timer.setChapterSleep(1, automatic: true);
      player.moveTo(2997.6);
      await tester.pump();
      expect(player.isPlaying, isFalse);
      expect(player.settledAt, isNull);

      player.isPlaying = true;
      timer.setChapterSleep(1, automatic: true);
      expect(timer.isActive, isFalse);
    });
  });
}
