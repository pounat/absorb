library just_audio_media_kit;

import 'package:media_kit/media_kit.dart';

Future<void> setProperty(Player player, String key, dynamic value) async {
  if (player.platform is! NativePlayer) return;
  await (player.platform as NativePlayer).setProperty(key, value);
}

/// Runs [hook] with the playlist index of each file just before it opens.
void addLoadHook(Player player, Future<void> Function(int index) hook) {
  final native = player.platform;
  if (native is! NativePlayer) return;
  native.onLoadHooks.add(() async =>
      hook(int.tryParse(await native.getProperty('playlist-pos')) ?? -1));
}
