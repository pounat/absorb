import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../screens/app_shell.dart';
import '../services/audio_player_service.dart';
import '../utils/duration_format.dart';
import 'overlay_toast.dart';

/// How someone's place in a book reads: "Chapter 12 · 4h 32m".
String spotText(double position, String chapter) =>
    chapter.isEmpty ? formatHm(position) : '$chapter  ·  ${formatHm(position)}';

/// Starts a book at the place someone else is in it, after asking: it moves
/// this person's own place. The audio starts there; it is never started
/// somewhere else and then moved.
Future<void> listenFromSpot(
  BuildContext context, {
  required String itemId,
  required String who,
  required double position,
  String chapter = '',
}) async {
  final l = AppLocalizations.of(context)!;
  final sure = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l.readingListenConfirmTitle(who)),
      content: Text(l.readingListenConfirmBody(spotText(position, chapter))),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.readingListen)),
      ],
    ),
  );
  if (sure != true || !context.mounted) return;

  final api = context.read<AuthProvider>().apiService;
  final lib = context.read<LibraryProvider>();
  final item = api == null ? null : await api.getLibraryItem(itemId);
  if (!context.mounted) return;
  final media = item?['media'] as Map<String, dynamic>? ?? const {};
  final duration = (media['duration'] as num?)?.toDouble() ?? 0;
  if (api == null || item == null || duration <= 0) {
    showOverlayToast(context, l.readingListenFailed, icon: Icons.error_outline_rounded);
    return;
  }
  final metadata = media['metadata'] as Map<String, dynamic>? ?? const {};
  final error = await AudioPlayerService().playItem(
    api: api,
    itemId: itemId,
    title: metadata['title'] as String? ?? '',
    author: metadata['authorName'] as String? ?? '',
    coverUrl: lib.getCoverUrl(itemId),
    totalDuration: duration,
    chapters: (media['chapters'] as List<dynamic>?) ?? const [],
    startTime: position.clamp(0, duration - 1).toDouble(),
    forceStartTime: true,
    libraryId: item['libraryId'] as String?,
  );
  if (!context.mounted) return;
  if (error != null) {
    showOverlayToast(context, error, icon: Icons.error_outline_rounded);
    return;
  }
  Navigator.of(context).popUntil((route) => route.isFirst);
  AppShell.goToAbsorbingGlobal();
}
