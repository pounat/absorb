import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../screens/app_shell.dart';
import '../services/audio_player_service.dart';
import '../services/chromecast_service.dart';
import '../services/jump_undo.dart';
import '../services/sponsor_skip_service.dart';
import 'absorbing_shared.dart';
import 'adaptive_modal.dart';
import 'expressive.dart';
import 'overlay_toast.dart';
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
  if (chapters.isEmpty && player.currentEpisodeId == null) return;

  int currentIdx = -1;
  for (int i = 0; i < chapters.length; i++) {
    final ch = chapters[i] as Map<String, dynamic>;
    final start = (ch['start'] as num?)?.toDouble() ?? 0;
    final end = (ch['end'] as num?)?.toDouble() ?? 0;
    if (currentPosition >= start && currentPosition < end) {
      currentIdx = i;
      break;
    }
  }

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
      if (currentIdx > 0) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final row = 48.0 + ExpressiveListItem.extraHeight;
          final target = currentIdx * row - row;
          if (sc.hasClients)
            sc.jumpTo(target.clamp(0, sc.position.maxScrollExtent));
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
            if (isPlaybackActive && player.currentEpisodeId != null)
              ListenableBuilder(
                listenable: player,
                builder: (context, _) {
                  final liveChapters =
                      player.chapters.isNotEmpty ? player.chapters : chapters;
                  return Expanded(
                    child: Column(
                      children: [
                        SheetHeader(
                          centered: true,
                          child: Text(
                            liveChapters.isNotEmpty
                                ? l.chaptersCount(liveChapters.length)
                                : l.podcastSponsorBlockSheetTitle,
                            style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                        _SponsorBlockStatusBar(player: player, accent: accent),
                        const SizedBox(height: 8),
                        Expanded(
                          child: liveChapters.isNotEmpty
                              ? CardChaptersList(
                                  accent: accent,
                                  chapters: liveChapters,
                                  totalDuration: player.totalDuration > 0
                                      ? player.totalDuration
                                      : totalDuration,
                                  currentPosition: currentPosition,
                                  isPlaybackActive: isPlaybackActive,
                                  isCastingThis: isCastingThis,
                                  displaySpeed: displaySpeed,
                                  player: player,
                                  itemId: itemId,
                                  scrollController: sc,
                                  closeOnSelection: true,
                                )
                              : _SponsorSegmentsOnlyList(
                                  player: player,
                                  accent: accent,
                                  scrollController: sc,
                                ),
                        ),
                      ],
                    ),
                  );
                },
              )
            else ...[
              SheetHeader(
                centered: true,
                child: Text(
                  chapters.isNotEmpty
                      ? l.chaptersCount(chapters.length)
                      : l.podcastSponsorBlockSheetTitle,
                  style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: chapters.isNotEmpty
                    ? CardChaptersList(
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
                      )
                    : _SponsorSegmentsOnlyList(
                        player: player,
                        accent: accent,
                        scrollController: sc,
                      ),
              ),
            ],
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
            ? cast.castPosition.inMilliseconds / 1000.0
            : isPlaybackActive
            ? (snapshot.data ?? player.position).inMilliseconds / 1000.0
            : currentPosition;
        final tt = Theme.of(context).textTheme;
        final cs = Theme.of(context).colorScheme;
        final l = AppLocalizations.of(context)!;
        final accent = popupAccent(context, this.accent);

        return ListView.builder(
          controller: scrollController,
          // The pop-up list opens scrolled to the current chapter, so its
          // rows are held to the height that scroll is worked out with. A
          // desktop draws list rows shorter than a phone does.
          itemExtent: plain ? rowHeight : null,
          itemCount: chapters.length,
          itemBuilder: (_, i) {
            final chapter = chapters[i] as Map<String, dynamic>;
            final chapterTitle =
                chapter['title'] as String? ?? l.chapterNumber(i + 1);
            final start = (chapter['start'] as num?)?.toDouble() ?? 0;
            final end = (chapter['end'] as num?)?.toDouble() ?? 0;
            final isCurrent = (isPlaybackActive || plain) &&
                position >= start &&
                position < end;
            final isFinished = isPlaybackActive && position >= end;
            final percent = totalDuration > 0
                ? (end / totalDuration * 100).round()
                : 0;
            final isSponsorSegment =
                isPlaybackActive &&
                end > start &&
                SponsorSkipService.findSegmentAt(
                      player.sponsorSegments,
                      start + (end - start) * 0.5,
                    ) !=
                    null;

            return ExpressiveListItem(
              index: i,
              count: chapters.length,
              selected: isCurrent,
              accent: accent,
              child: ListTile(
              dense: true,
              selected: isCurrent,
              selectedTileColor: ExpressiveListItem.on ? Colors.transparent : accent.withValues(alpha: Tints.faint),
              leading: plain ? null : SizedBox(
                width: 28,
                child: isFinished
                    ? Icon(
                        Icons.check_rounded,
                        size: 16,
                        color: cs.onSurfaceVariant.withValues(alpha: 0.4),
                      )
                    : Text(
                        '${i + 1}',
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
                maxLines: plain ? 1 : null,
                overflow: plain ? TextOverflow.ellipsis : null,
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
                  if (isSponsorSegment) ...[
                    Icon(
                      Icons.fast_forward_rounded,
                      size: 14,
                      color: cs.onSurfaceVariant.withValues(alpha: 0.7),
                    ),
                    const SizedBox(width: 6),
                  ],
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

class _SponsorBlockStatusBar extends StatefulWidget {
  final AudioPlayerService player;
  final Color accent;

  const _SponsorBlockStatusBar({
    required this.player,
    required this.accent,
  });

  @override
  State<_SponsorBlockStatusBar> createState() => _SponsorBlockStatusBarState();
}

class _SponsorBlockStatusBarState extends State<_SponsorBlockStatusBar> {
  bool _refreshing = false;

  Future<void> _refreshChapters() async {
    if (_refreshing) return;
    setState(() => _refreshing = true);
    try {
      final count = await widget.player.refreshEpisodeChapters();
      if (!mounted) return;
      final l = AppLocalizations.of(context)!;
      showOverlayToast(
        context,
        count > 0
            ? l.podcastChaptersUpdatedToast(count)
            : l.podcastChaptersNoneFoundToast,
        icon: Icons.refresh_rounded,
      );
    } finally {
      if (mounted) setState(() => _refreshing = false);
    }
  }

  Future<void> _showLinkDialog(BuildContext context) async {
    final l = AppLocalizations.of(context)!;
    final ctrl = TextEditingController(
      text: widget.player.currentEpisodeYouTubeId ?? '',
    );
    String? errorText;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(l.podcastSponsorBlockLinkTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.podcastSponsorBlockLinkBody),
              const SizedBox(height: 12),
              TextField(
                controller: ctrl,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l.podcastSponsorBlockLinkHint,
                  errorText: errorText,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            if (widget.player.currentEpisodeYouTubeId != null)
              TextButton(
                onPressed: () async {
                  await widget.player.setManualYouTubeVideoId(null);
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: Text(l.clear),
              ),
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () async {
                final ok = await widget.player.setManualYouTubeVideoId(ctrl.text);
                if (!ok) {
                  setState(() {
                    errorText = l.podcastSponsorBlockInvalidId;
                  });
                  return;
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: Text(l.save),
            ),
          ],
        ),
      ),
    );
    ctrl.dispose();
  }

  void _showSegmentsDialog(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final segs = widget.player.sponsorSegments;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.fast_forward_rounded, size: 20, color: widget.accent),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '${segs.length} skip${segs.length == 1 ? '' : 's'} (${fmtDur(widget.player.totalSponsorSavedSeconds)} saved)',
                style: tt.titleMedium,
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: segs.isEmpty
              ? Text(
                  AppLocalizations.of(ctx)!.podcastSponsorBlockEmptyHint,
                  style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                )
              : ListView.separated(
                  shrinkWrap: true,
                  itemCount: segs.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final seg = segs[i];
                    return ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text(seg.label, style: tt.bodyMedium),
                      subtitle: Text(
                        '${fmtDur(seg.start)} → ${fmtDur(seg.end)} (${fmtDur(seg.duration)})',
                        style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                      ),
                      trailing: Icon(
                        Icons.play_arrow_rounded,
                        size: 18,
                        color: widget.accent,
                      ),
                      onTap: () {
                        Navigator.pop(ctx);
                        widget.player.seekTo(
                          Duration(milliseconds: (seg.end * 1000).round()),
                          logDetail: 'Jump past ${seg.label}',
                        );
                      },
                    );
                  },
                ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(MaterialLocalizations.of(ctx).closeButtonLabel),
          ),
        ],
      ),
    );
  }

  String _formatOffsetLabel(SponsorAlignment alignment) {
    final sec = alignment.preRollOffsetSeconds.round();
    final sign = sec > 0 ? '+' : '';
    final mode = alignment.isManualOverride ? 'Manual' : 'Auto';
    return 'Sync $sign${sec}s ($mode)';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    return ListenableBuilder(
      listenable: widget.player,
      builder: (context, _) {
        final enabled = widget.player.isSponsorSkipEnabled;
        final ytId = widget.player.currentEpisodeYouTubeId;
        final segCount = widget.player.sponsorSegments.length;
        final savedSec = widget.player.totalSponsorSavedSeconds;
        final alignment = widget.player.sponsorAlignment;

        final String statusText;
        if (!enabled) {
          statusText = 'Sponsor skip off';
        } else if (segCount > 0) {
          statusText =
              '$segCount skip${segCount == 1 ? '' : 's'} · ${fmtDur(savedSec)} saved';
        } else if (ytId != null) {
          statusText = 'Linked ($ytId) · 0 skips';
        } else {
          statusText = l.podcastSponsorBlockNotLinkedStatus(segCount);
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHighest.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(
                      enabled && (ytId != null || segCount > 0)
                          ? Icons.fast_forward_rounded
                          : Icons.link_off_rounded,
                      size: 16,
                      color: enabled && (ytId != null || segCount > 0)
                          ? widget.accent
                          : cs.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: segCount > 0
                            ? () => _showSegmentsDialog(context)
                            : null,
                        child: Text(
                          statusText,
                          style: tt.labelMedium?.copyWith(
                            color: enabled
                                ? cs.onSurface
                                : cs.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    if (_refreshing)
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    else
                      IconButton(
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        tooltip: l.podcastChaptersRefreshTooltip,
                        visualDensity: VisualDensity.compact,
                        onPressed: _refreshChapters,
                      ),
                    TextButton(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      onPressed: () => _showLinkDialog(context),
                      child: Text(
                        ytId != null
                            ? l.podcastSponsorBlockChangeButton
                            : l.podcastSponsorBlockLinkButton,
                      ),
                    ),
                    SizedBox(
                      height: 28,
                      child: Switch.adaptive(
                        value: enabled,
                        onChanged: (_) => widget.player.toggleSponsorSkip(),
                      ),
                    ),
                  ],
                ),
                if (enabled && (ytId != null || segCount > 0)) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.tune_rounded,
                        size: 14,
                        color: cs.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          _formatOffsetLabel(alignment),
                          style: tt.labelSmall?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (segCount > 0)
                        TextButton(
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            minimumSize: Size.zero,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                          ),
                          onPressed: () => _showSegmentsDialog(context),
                          child: Text('Skips', style: tt.labelSmall),
                        ),
                      TextButton(
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          minimumSize: Size.zero,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 4,
                          ),
                        ),
                        onPressed: () => widget.player.nudgeSponsorOffset(-5),
                        child: Text('-5s', style: tt.labelSmall),
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          minimumSize: Size.zero,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 4,
                          ),
                        ),
                        onPressed: () => widget.player.nudgeSponsorOffset(5),
                        child: Text('+5s', style: tt.labelSmall),
                      ),
                      if (alignment.isManualOverride)
                        TextButton(
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            minimumSize: Size.zero,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 4,
                            ),
                          ),
                          onPressed: () =>
                              widget.player.setSponsorOffsetSeconds(null),
                          child: Text('Auto', style: tt.labelSmall),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SponsorSegmentsOnlyList extends StatelessWidget {
  final AudioPlayerService player;
  final Color accent;
  final ScrollController scrollController;

  const _SponsorSegmentsOnlyList({
    required this.player,
    required this.accent,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    return ListenableBuilder(
      listenable: player,
      builder: (context, _) {
        final segs = player.sponsorSegments;
        if (segs.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                l.podcastSponsorBlockEmptyHint,
                textAlign: TextAlign.center,
                style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
              ),
            ),
          );
        }
        return ListView.builder(
          controller: scrollController,
          itemCount: segs.length,
          itemBuilder: (_, i) {
            final seg = segs[i];
            return ListTile(
              dense: true,
              leading: Icon(Icons.fast_forward_rounded, size: 18, color: accent),
              title: Text(seg.label, style: tt.bodyMedium),
              trailing: Text(
                '${fmtDur(seg.start)} → ${fmtDur(seg.end)}',
                style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
              ),
              onTap: () => player.seekTo(
                Duration(milliseconds: (seg.end * 1000).round()),
                logDetail: 'Skip segment ${seg.label}',
              ),
            );
          },
        );
      },
    );
  }
}
