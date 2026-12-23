library just_audio_media_kit;

import 'package:media_kit/media_kit.dart';

Future<void> setProperty(Player player, String key, dynamic value) {
  // noop
  return Future.value();
}

void addLoadHook(Player player, Future<void> Function(int index) hook) {
  // noop
}
