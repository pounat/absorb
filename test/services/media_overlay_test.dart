import 'package:absorb/services/media_overlay.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const first = 'Audio/00001-00001.mp4';
  const second = 'Audio/00001-00002.mp4';
  const last = 'Audio/00002-00001.mp4';

  Map<String, dynamic> clip(String audio, int section, int begin, int end) => {
    'audioHref': audio,
    'textHref': 'part$section.xhtml',
    'sectionIndex': section,
    'clipBeginSeconds': begin,
    'clipEndSeconds': end,
  };

  // The copyright page points to the last ten seconds of the recording.
  final playlist = {
    'items': [clip(last, 0, 90, 100), clip(first, 1, 0, 50), clip(second, 2, 0, 50), clip(last, 3, 0, 90)],
  };

  test('paired BookOrbit tracks follow the recording even when credits appear first', () {
    final overlay = MediaOverlay.fromBookOrbit(playlist, pairedAudiobook: true)!;

    expect(overlay.tracks.map((t) => t.href), [first, second, last]);
    expect(overlay.tracks.map((t) => t.start), [0, 50, 100]);
    expect(overlay.clips.map(overlay.startOf), [190, 0, 50, 100]);
    expect(overlay.clipAt(0)!.section, 1);
    expect(overlay.clipAt(189)!.section, 3);
    expect(overlay.clipAt(190)!.section, 0);
  });

  test('EPUB narration keeps first-use order', () {
    final overlay = MediaOverlay.fromBookOrbit(playlist)!;

    expect(overlay.tracks.map((t) => t.href), [last, first, second]);
  });

  for (final entry in {
    'mixed names': [last, first, 'intro.mp3'],
    'missing first file': ['Audio/00002-00002.mp4', last],
    'missing first track': [last, second],
    'skipped file': ['Audio/00003-00001.mp4', first],
    'skipped track': ['Audio/00001-00003.mp4', first],
    'missing first track in a later file': ['Audio/00002-00002.mp4', first],
    'duplicate numbers': [second, first, 'Audio/00001-00001.mp3'],
    'zero-based numbers': [first, 'Audio/00000-00001.mp4'],
  }.entries) {
    test('a paired book with ${entry.key} keeps first-use order', () {
      final overlay = MediaOverlay.fromBookOrbit({
        'items': [for (final (i, href) in entry.value.indexed) clip(href, i, 0, 10)],
      }, pairedAudiobook: true)!;

      expect(overlay.tracks.map((t) => t.href), entry.value);
    });
  }
}
