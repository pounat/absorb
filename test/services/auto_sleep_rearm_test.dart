import 'dart:async';

import 'package:absorb/services/audio_player_service.dart';
import 'package:absorb/services/backup_service.dart';
import 'package:absorb/services/chromecast_service.dart';
import 'package:absorb/services/sleep_timer_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakePlayer extends Fake
    with ChangeNotifier
    implements AudioPlayerService {
  final positions = StreamController<Duration>.broadcast(sync: true);

  /// Holds pause() open, as a slow server does while the pause is synced.
  Completer<void>? pauseSync;

  @override
  bool isPlaying = true;
  @override
  bool isPauseRequested = false;
  @override
  DateTime? lastPlayRequestAt;
  @override
  String? currentItemId = 'book-a';
  @override
  String? currentEpisodeId;
  @override
  List<dynamic> chapters = _chaptersOf(5);
  @override
  Duration position = const Duration(seconds: 100);
  @override
  double volume = 1;
  @override
  Stream<Duration> get positionStream => positions.stream;

  int rewinds = 0;

  void moveTo(int seconds) {
    position = Duration(seconds: seconds);
    positions.add(position);
  }

  void pressPlay() {
    isPauseRequested = false;
    lastPlayRequestAt = DateTime.now();
    isPlaying = true;
  }

  @override
  Future<void> pause() async {
    isPauseRequested = true;
    isPlaying = false;
    await pauseSync?.future;
  }

  @override
  Future<void> setVolume(double v) async => volume = v;

  @override
  Future<void> sleepTimerRewind(int seconds) async => rewinds++;
}

/// [count] chapters of 1000 seconds each.
List<dynamic> _chaptersOf(int count) => [
  for (var i = 0; i < count; i++)
    <String, dynamic>{'start': i * 1000.0, 'end': (i + 1) * 1000.0},
];

const _allDay = AutoSleepSettings(
  enabled: true,
  startHour: 0,
  endHour: 0,
);

void main() {
  late _FakePlayer player;
  late SleepTimerService timer;

  void setUpTimer(WidgetTester tester, {Map<String, Object> prefs = const {}}) {
    SharedPreferences.setMockInitialValues({
      'shakeMode': 'off',
      'sleepFadeOut': false,
      ...prefs,
    });
    player = _FakePlayer();
    final cast = ChromecastService.forTesting();
    timer = SleepTimerService.forTesting(cast, player: player);
    addTearDown(cast.dispose);
    addTearDown(timer.dispose);
  }

  testWidgets('a timer set by hand after a cancel lets auto sleep start again', (
    tester,
  ) async {
    setUpTimer(tester);
    timer.updateAutoSleepSettings(_allDay);
    await tester.pump();
    expect(timer.isActive, isTrue);

    timer.cancelByUser();
    await timer.checkAutoSleep();
    expect(timer.isActive, isFalse, reason: 'a cancel holds on its own');

    timer.setTimeSleep(const Duration(seconds: 1));
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    expect(player.isPlaying, isFalse);
    expect(timer.isActive, isFalse);

    player.pressPlay();
    await timer.checkAutoSleep();
    expect(timer.isActive, isTrue);
    timer.cancel();
  });

  testWidgets('play pressed while the sleep pause is still syncing gets a timer', (
    tester,
  ) async {
    setUpTimer(tester, prefs: {'sleepRewindSeconds': 60});
    timer.updateAutoSleepSettings(_allDay);
    await tester.pump();
    final sync = player.pauseSync = Completer<void>();
    timer.setTimeSleep(const Duration(seconds: 1));
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    expect(player.isPlaying, isFalse);

    player.pressPlay();
    await timer.checkAutoSleep();
    await tester.pump();
    sync.complete();
    await tester.pump(const Duration(seconds: 2));

    expect(timer.isActive, isTrue);
    expect(player.rewinds, 0, reason: 'the book is playing again');
    timer.cancel();
  });

  testWidgets('a chapter timer follows the listener into another book', (
    tester,
  ) async {
    setUpTimer(tester, prefs: {'sleepRewindSeconds': 60});
    timer.updateAutoSleepSettings(_allDay.copyWith(useEndOfChapter: true));
    await tester.pump();
    expect(timer.mode, SleepTimerMode.chapters);

    // Past where the timer would have stopped the first book.
    player.currentItemId = 'book-b';
    player.moveTo(3100);
    await tester.pump();
    expect(player.isPlaying, isTrue);

    await timer.checkAutoSleep();
    player.moveTo(3500);
    await tester.pump();
    expect(player.isPlaying, isTrue);
    expect(timer.chaptersRemaining, 1);

    player.moveTo(4001);
    await tester.pump();
    expect(player.isPlaying, isFalse);
  });

  testWidgets('a cancel outside the window leaves the next window alone', (
    tester,
  ) async {
    setUpTimer(tester);
    final now = DateTime.now();
    final later = now.add(const Duration(hours: 2));
    final end = now.add(const Duration(hours: 3));
    timer.updateAutoSleepSettings(
      AutoSleepSettings(
        enabled: true,
        startHour: later.hour,
        endHour: end.hour,
      ),
    );
    await tester.pump();
    expect(timer.isActive, isFalse);

    timer.setTimeSleep(const Duration(minutes: 5));
    timer.cancelByUser();
    timer.updateAutoSleepSettings(_allDay);
    await tester.pump();
    expect(timer.isActive, isTrue);
    timer.cancel();
  });

  test('a backup keeps the end of chapter choice', () async {
    PackageInfo.setMockInitialValues(
      appName: '',
      packageName: '',
      version: '',
      buildNumber: '',
      buildSignature: '',
    );
    SharedPreferences.setMockInitialValues({});
    await const AutoSleepSettings(useEndOfChapter: true).save();
    final data = await BackupService.exportSettings(includeAccounts: false);
    SharedPreferences.setMockInitialValues({});
    await BackupService.importSettings(data);
    expect((await AutoSleepSettings.load()).useEndOfChapter, isTrue);
  });

  group('window', () {
    test('the same start and end is the whole day', () {
      expect(
        const AutoSleepSettings(startHour: 12, endHour: 12).isInWindow(),
        isTrue,
      );
    });

    test('ends at the next end time', () {
      const overnight = AutoSleepSettings(startHour: 22, endHour: 6);
      expect(
        overnight.nextWindowEnd(DateTime(2026, 12, 30, 23)),
        DateTime(2026, 12, 31, 6),
      );
      expect(
        overnight.nextWindowEnd(DateTime(2026, 12, 31, 1)),
        DateTime(2026, 12, 31, 6),
      );
    });
  });
}
