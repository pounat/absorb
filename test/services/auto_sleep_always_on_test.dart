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
  @override
  bool get isPlaying => true;
  @override
  String? get currentItemId => 'book';
  @override
  String? get currentEpisodeId => null;
}

/// Auto sleep with a window that starts in two hours and lasts one.
AutoSleepSettings _outsideWindow({required bool alwaysOn}) {
  final now = DateTime.now();
  return AutoSleepSettings(
    enabled: true,
    alwaysOn: alwaysOn,
    startHour: now.add(const Duration(hours: 2)).hour,
    endHour: now.add(const Duration(hours: 3)).hour,
  );
}

void main() {
  late SleepTimerService timer;

  void setUpTimer() {
    SharedPreferences.setMockInitialValues({'shakeMode': 'off'});
    final cast = ChromecastService.forTesting();
    timer = SleepTimerService.forTesting(cast, player: _FakePlayer());
    addTearDown(cast.dispose);
    addTearDown(timer.dispose);
  }

  testWidgets('always on starts the timer outside the window', (tester) async {
    setUpTimer();
    timer.updateAutoSleepSettings(_outsideWindow(alwaysOn: false));
    await tester.pump();
    expect(timer.isActive, isFalse);

    timer.updateAutoSleepSettings(_outsideWindow(alwaysOn: true));
    await tester.pump();
    expect(timer.isActive, isTrue);
    timer.cancel();
  });

  testWidgets('a cancel lasts until the next play press', (tester) async {
    setUpTimer();
    timer.updateAutoSleepSettings(_outsideWindow(alwaysOn: true));
    await tester.pump();
    timer.cancelByUser();

    // Opening the app again is not a play press.
    await timer.checkAutoSleep();
    expect(timer.isActive, isFalse);

    await timer.checkAutoSleep(resumed: true);
    await tester.pump();
    expect(timer.isActive, isTrue);
    timer.cancel();
  });

  testWidgets('a cancel inside a window still outlasts a play press', (
    tester,
  ) async {
    setUpTimer();
    final hour = DateTime.now().hour;
    timer.updateAutoSleepSettings(
      AutoSleepSettings(
        enabled: true,
        startHour: hour,
        endHour: (hour + 2) % 24,
      ),
    );
    await tester.pump();
    expect(timer.isActive, isTrue);
    timer.cancelByUser();

    await timer.checkAutoSleep(resumed: true);
    expect(timer.isActive, isFalse);
  });

  test('always on is saved and is in backups', () async {
    PackageInfo.setMockInitialValues(
      appName: '',
      packageName: '',
      version: '',
      buildNumber: '',
      buildSignature: '',
    );
    SharedPreferences.setMockInitialValues({});
    await const AutoSleepSettings(alwaysOn: true).save();
    final data = await BackupService.exportSettings(includeAccounts: false);
    SharedPreferences.setMockInitialValues({});
    expect((await AutoSleepSettings.load()).alwaysOn, isFalse);
    await BackupService.importSettings(data);
    expect((await AutoSleepSettings.load()).alwaysOn, isTrue);
  });
}
