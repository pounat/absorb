import 'package:absorb/services/audio_player_service.dart';
import 'package:absorb/widgets/card_playback_controls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final large in [false, true]) {
    testWidgets('large controls opt-in: $large', (tester) async {
      SharedPreferences.setMockInitialValues({
        if (large) 'largePlaybackControls': true,
      });
      final enabled = await PlayerSettings.getLargePlaybackControls();
      expect(enabled, large);
      var starts = 0;
      final player = AudioPlayerService();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 280,
              child: CardPlaybackControls(
                player: player,
                accent: Colors.blue,
                isActive: false,
                isStarting: false,
                onStart: () => starts++,
                largeControls: enabled,
                showPlayButton: true,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final play = find.byIcon(Icons.play_arrow_rounded);
      final previous = find.byIcon(Icons.skip_previous_rounded);
      final next = find.byIcon(Icons.skip_next_rounded);
      expect(tester.getCenter(previous).dy, tester.getCenter(next).dy);
      expect(
        tester.getCenter(previous).dy > tester.getCenter(play).dy + 40,
        large,
      );
      await tester.tap(play);
      await tester.pump();
      expect(starts, 1);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}
