import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../screens/app_shell.dart';
import '../services/audio_player_service.dart';
import '../services/chapter_lookup.dart';
import '../services/chromecast_service.dart';
import '../services/jump_undo.dart';
import 'absorbing_shared.dart';
import 'adaptive_modal.dart';
import 'expressive.dart';
import 'tints.dart';
import 'tonal_book_theme.dart';

void showChaptersSheet({
  required BuildContext context,
  required Color accent,
  required TextTheme tt,
  required List<dynamic> chapters,
  required double totalDuration,
  required double currentPosition,
  required bool isPlaybackActive,
  required bool isCastingThis,
  required double displaySpeed,
  required AudioPlayerService player,
  String? itemId,
}) {
  if (chapters.isEmpty) return;

  final currentIdx =
      ChapterLookup.indexAtWithGrace(chapters, currentPosition, totalDuration) ?? -1;
  var didInitialScroll = false;

  showAdaptiveSheetDialog(
    context: context,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    widthClass: DialogWidthClass.action,
    initialChildSize: 0.6,
    minChildSize: 0.05,
    snap: true,
    maxChildSize: 0.9,
    builder: (ctx, sc) {
      final rowExtent = (MediaQuery.textScalerOf(ctx).scale(20.0) + 16.0).clamp(48.0, double.infinity) +
          ExpressiveListItem.extraHeight;
      if (currentIdx > 0 && !didInitialScroll) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!sc.hasClients || didInitialScroll) return;
          didInitialScroll = true;
          final target = (currentIdx - 1) * rowExtent;
          sc.jumpTo(target.clamp(0.0, sc.position.maxScrollExtent));
        });
      }
      final l = AppLocalizations.of(ctx)!;
      return Container(
        decoration: BoxDecoration(
          color: PopupCover.themeFor(context).bottomSheetTheme.backgroundColor,
          borderRadius: sheetCorners(ctx),
          border: Border(
            top: BorderSide(color: PopupCover.themeFor(context).colorScheme.outlineVariant.withValues(alpha: 0.2), width: 1),
          ),
        ),
        child: Column(
          children: [
            SheetHandle(child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.24),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            )),
            SheetHeader(
              centered: true,
              child: Text(
                l.chaptersCount(chapters.length),
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: CardChaptersList(
                accent: accent,
                chapters: chapters,
                totalDuration: totalDuration,
                currentPosition: currentPosition,
                isPlaybackActive: isPlaybackActive,
                isCastingThis: isCastingThis,
                displaySpeed: displaySpeed,
                player: player,
                itemId: itemId,
                scrollController: sc,
                closeOnSelection: true,
              ),
            ),
          ],
        ),
      );
    },
  );
}

/// Chapter list shared by the card chapter sheet and embedded player panels.
///
/// Set [closeOnSelection] to false when the list is embedded in a persistent
/// desktop panel. Chapter taps will still seek or start playback without
/// closing the surrounding route.
class CardChaptersList extends StatelessWidget {
  final Color accent;
  final List<dynamic> chapters;
  final double totalDuration;
  final double currentPosition;
  final bool isPlaybackActive;
  final bool isCastingThis;
  final double displaySpeed;
  final AudioPlayerService player;
  final String? itemId;
  final ScrollController? scrollController;
  final bool closeOnSelection;

  /// Just the chapter's name and length on each row.
  final bool plain;

  /// Called once a chapter has been picked.
  final VoidCallback? onSelected;

  /// The height of one row, for scrolling the list to a chapter.
  static double get rowHeight => 48.0 + ExpressiveListItem.extraHeight;

  const CardChaptersList({
    super.key,
    required this.accent,
    required this.chapters,
    required this.totalDuration,
    required this.currentPosition,
    required this.isPlaybackActive,
    required this.isCastingThis,
    required this.displaySpeed,
    required this.player,
    this.itemId,
    this.scrollController,
    this.closeOnSelection = false,
    this.plain = false,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final cast = ChromecastService();
    final Stream<Duration>? positionStream = isCastingThis
        ? cast.castPositionStream
        : isPlaybackActive
        ? player.absolutePositionStream
        : null;

    return StreamBuilder<Duration>(
      stream: positionStream,
      initialData: Duration(milliseconds: (currentPosition * 1000).round()),
      builder: (context, snapshot) {
        final position = isCastingThis
            ? (cast.castPosition.inMilliseconds > 0
                ? cast.castPosition.inMilliseconds / 1000.0
                : currentPosition)
            : (isPlaybackActive && player.currentItemId != null
                ? (snapshot.data ?? player.position).inMilliseconds / 1000.0
                : currentPosition);
        final tileHeight = (MediaQuery.textScalerOf(context).scale(20.0) + 16.0).clamp(48.0, double.infinity);
        final rowExtent = tileHeight + ExpressiveListItem.extraHeight;
        final tt = Theme.of(context).textTheme;
        final cs = Theme.of(context).colorScheme;
        final l = AppLocalizations.of(context)!;
        final accent = popupAccent(context, this.accent);

        return ListView.builder(
          controller: scrollController,
          // The pop-up list opens scrolled to the current chapter, so its
          // rows are held to the height that scroll is worked out with. A
          // desktop draws list rows shorter than a phone does.
          itemExtent: plain ? rowHeight : rowExtent,
          itemCount: chapters.length,
          itemBuilder: (_, i) {
            final chapter = chapters[i] as Map<String, dynamic>;
            final chapterTitle =
                chapter['title'] as String? ?? l.chapterNumber(i + 1);
            final start = (chapter['start'] as num?)?.toDouble() ?? 0;
            final end = (chapter['end'] as num?)?.toDouble() ?? 0;
            final hasProgress = isPlaybackActive || currentPosition > 0;
            final isLastGrace = i == chapters.length - 1 &&
                position >= end &&
                position <= end + ChapterLookup.graceSeconds;
            final isCurrent = (hasProgress || plain) &&
                position >= start &&
                (position < end || isLastGrace);
            final isFinished = hasProgress && position >= end && !isLastGrace;
            final percent = totalDuration > 0
                ? (end / totalDuration * 100).round()
                : 0;

            return ExpressiveListItem(
              index: i,
              count: chapters.length,
              selected: isCurrent,
              accent: accent,
              child: ListTile(
              dense: true,
              minTileHeight: plain ? null : tileHeight,
              selected: isCurrent,
              selectedTileColor: ExpressiveListItem.on ? Colors.transparent : accent.withValues(alpha: Tints.faint),
              leading: plain ? null : ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 28),
                child: isFinished
                    ? Icon(
                        Icons.check_rounded,
                        size: 16,
                        color: cs.onSurfaceVariant.withValues(alpha: 0.4),
                      )
                    : Text(
                        '${i + 1}',
                        maxLines: 1,
                        softWrap: false,
                        textAlign: TextAlign.center,
                        style: tt.labelMedium?.copyWith(
                          fontWeight: isCurrent
                              ? FontWeight.w700
                              : FontWeight.w400,
                          color: isCurrent ? accent : cs.onSurfaceVariant,
                        ),
                      ),
              ),
              title: Text(
                chapterTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: tt.bodyMedium?.copyWith(
                  fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w400,
                  color: isCurrent
                      ? cs.onSurface
                      : isFinished
                      ? cs.onSurface.withValues(alpha: 0.4)
                      : cs.onSurface.withValues(alpha: 0.7),
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!plain) Text(
                    '$percent%',
                    style: tt.labelSmall?.copyWith(
                      color: isCurrent
                          ? accent.withValues(alpha: 0.7)
                          : cs.onSurface.withValues(alpha: 0.24),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (!plain) const SizedBox(width: 8),
                  Text(
                    fmtDur((end - start) / displaySpeed),
                    style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ],
              ),
              onTap: () => _selectChapter(
                context,
                chapterTitle: chapterTitle,
                start: start,
              ),
            ));
          },
        );
      },
    );
  }

  Future<void> _selectChapter(
    BuildContext context, {
    required String chapterTitle,
    required double start,
  }) async {
    final seekPosition = Duration(seconds: start.round());
    if (isPlaybackActive) {
      if (isCastingThis) {
        JumpUndo.around(() => ChromecastService().seekTo(seekPosition), casting: true);
      } else {
        JumpUndo.around(() => player.seekTo(seekPosition));
      }
      if (closeOnSelection && context.mounted) Navigator.pop(context);
      onSelected?.call();
      return;
    }

    if (itemId == null) return;
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l.cardChaptersPlayFromChapterTitle),
        content: Text(l.cardChaptersPlayFromChapterContent(chapterTitle)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l.cardChaptersPlay),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final auth = context.read<AuthProvider>();
    final lib = context.read<LibraryProvider>();
    if (closeOnSelection) Navigator.pop(context);
    onSelected?.call();
    final api = auth.apiService;
    if (api == null) return;

    final fullItem = await api.getLibraryItem(itemId!);
    if (fullItem == null) return;
    final media = fullItem['media'] as Map<String, dynamic>? ?? {};
    final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
    final title = metadata['title'] as String? ?? '';
    final author = metadata['authorName'] as String? ?? '';
    final coverUrl = lib.getCoverUrl(itemId!);
    final duration = (media['duration'] is num)
        ? (media['duration'] as num).toDouble()
        : 0.0;
    final resolvedChapters = (media['chapters'] as List<dynamic>?) ?? [];
    await player.playItem(
      api: api,
      itemId: itemId!,
      title: title,
      author: author,
      coverUrl: coverUrl,
      totalDuration: duration,
      chapters: resolvedChapters,
      startTime: start,
      forceStartTime: true,
      libraryId: fullItem['libraryId'] as String?,
    );
    AppShell.goToAbsorbingGlobal();
  }
}
