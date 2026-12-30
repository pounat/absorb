import 'dart:convert';
import '../widgets/expressive.dart';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/audio_player_service.dart';
import '../services/download_cleanup.dart';
import '../services/download_service.dart';
import '../services/ebook_cache.dart';
import '../services/metadata_override_service.dart';
import '../widgets/ebook_router.dart';
import '../services/wording.dart';
import '../widgets/absorb_page_header.dart';
import '../widgets/card_buttons.dart' show showErrorToast;
import 'app_shell.dart';
import '../widgets/overlay_toast.dart';
import '../l10n/app_localizations.dart';
import '../utils/local_path.dart';

class DownloadsScreen extends StatefulWidget {
  const DownloadsScreen({super.key});
  @override
  State<DownloadsScreen> createState() => _DownloadsScreenState();
}

class _DownloadsScreenState extends State<DownloadsScreen> {
  bool _loading = true;
  List<DownloadInfo> _items = [];
  Map<String, int> _fileSizes = {};
  Map<String, DateTime?> _lastUsed = {};
  bool _selecting = false;
  final Set<String> _selected = {};
  bool _mergeLibraries = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = DownloadService().storedItems;
    final sizes = <String, int>{};
    for (final item in items) {
      sizes[item.itemId] = DownloadService().getItemFileSize(item.itemId);
    }
    final merge = await PlayerSettings.getMergeAbsorbingLibraries();
    if (!mounted) return;
    setState(() {
      _items = items;
      _fileSizes = sizes;
      _mergeLibraries = merge;
      _loading = false;
    });
    await _loadCleanupFacts([...items, ...DownloadService().keptEbooks]);
  }

  /// Sizes for books in a custom folder and when each download was last used,
  /// filled in after the list is up since they mean reading every file's date.
  Future<void> _loadCleanupFacts(List<DownloadInfo> items) async {
    final lib = context.read<LibraryProvider>();
    final sizes = <String, int>{};
    final used = <String, DateTime?>{};
    for (final info in items) {
      final id = info.itemId;
      if ((_fileSizes[id] ?? 0) == 0) {
        final on = await DownloadService().onPhone(id);
        sizes[id] = (on.audioBytes ?? 0) + (on.ebookBytes ?? 0);
      }
      final progress = id.length > 36
          ? lib.getEpisodeProgressData(id.substring(0, 36), id.substring(37))
          : lib.getProgressData(id);
      used[id] = await DownloadCleanup.lastUsed(info,
          progressUpdatedMs: (progress?['lastUpdate'] as num?)?.toInt());
    }
    if (!mounted) return;
    setState(() {
      _fileSizes = {..._fileSizes, ...sizes};
      _lastUsed = used;
    });
  }

  Map<CleanupPick, Set<String>> _cleanupPicks() {
    final lib = context.read<LibraryProvider>();
    final player = AudioPlayerService();
    final episode = player.currentEpisodeId;
    return DownloadCleanup.picks(
      items: _visibleCompleted().map((d) => d.itemId),
      isFinished: lib.isItemFinishedByKey,
      lastUsed: (id) => _lastUsed[id],
      bytes: (id) => _fileSizes[id] ?? 0,
      now: DateTime.now(),
      playing: episode == null ? player.currentItemId : '${player.currentItemId}-$episode',
    );
  }

  int _bytesOf(Iterable<String> ids) => ids.fold(0, (sum, id) => sum + (_fileSizes[id] ?? 0));

  void _togglePick(Set<String> ids, bool on) {
    setState(() {
      on ? _selected.addAll(ids) : _selected.removeAll(ids);
      _selecting = _selected.isNotEmpty;
    });
  }

  Widget _cleanupRow(ColorScheme cs, TextTheme tt, AppLocalizations l) {
    final picks = _cleanupPicks();
    if (picks.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 4),
            child: Text(l.downloadsFreeUpSpace,
                style: tt.labelMedium
                    ?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final MapEntry(key: pick, value: ids) in picks.entries)
                FilterChip(
                  label: Text([
                    switch (pick) {
                      CleanupPick.finished => l.downloadsPickFinished,
                      CleanupPick.unopened => l.downloadsPickUnopened,
                      CleanupPick.large => l.downloadsPickLarge,
                    },
                    if (_bytesOf(ids) > 0) _formatBytes(_bytesOf(ids)),
                  ].join(' · ')),
                  selected: ids.every(_selected.contains),
                  onSelected: (on) => _togglePick(ids, on),
                ),
            ],
          ),
        ],
      ),
    );
  }

  void _toggleSelect(String itemId) {
    setState(() {
      if (_selected.contains(itemId)) {
        _selected.remove(itemId);
        if (_selected.isEmpty) _selecting = false;
      } else {
        _selected.add(itemId);
      }
    });
  }

  void _enterSelection(String itemId) {
    setState(() {
      _selecting = true;
      _selected.add(itemId);
    });
  }

  void _exitSelection() {
    setState(() {
      _selecting = false;
      _selected.clear();
    });
  }

  /// The completed downloads and kept ebooks currently visible, honoring the
  /// same library filter as the list - select-all must never grab hidden
  /// items or a bulk delete would remove downloads the user can't see.
  List<DownloadInfo> _visibleCompleted() {
    final lib = context.read<LibraryProvider>();
    final activeLibId = lib.selectedLibraryId;
    final shouldFilter = !lib.isOffline && !_mergeLibraries && activeLibId != null;
    final ds = DownloadService();
    final completed = ds.storedItems;
    final downloadedIds = completed.map((d) => d.itemId).toSet();
    final all = [...completed, ...ds.keptEbooks.where((e) => !downloadedIds.contains(e.itemId))];
    if (!shouldFilter) return all;
    return all
        .where((d) => d.libraryId == null || d.libraryId == activeLibId)
        .toList();
  }

  void _toggleSelectAll() {
    final visible = _visibleCompleted().map((d) => d.itemId).toList();
    setState(() {
      final allSelected =
          visible.isNotEmpty && visible.every(_selected.contains);
      _selected.clear();
      if (!allSelected) _selected.addAll(visible);
    });
  }

  Future<void> _deleteSelected() async {
    if (_selected.isEmpty) return;

    final l = AppLocalizations.of(context)!;
    final count = _selected.length;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.delete_outline_rounded),
        title: Text(l.downloadsDeleteCount(count)),
        content: Text(l.downloadsDeleteContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final ds = DownloadService();
    final downloadedIds = ds.storedItems.map((d) => d.itemId).toSet();
    for (final itemId in _selected.toList()) {
      if (downloadedIds.contains(itemId)) {
        await ds.deleteDownload(itemId, byUser: true);
      } else {
        await ds.deleteKeptEbook(itemId);
      }
    }

    _exitSelection();
    await _load();

    if (mounted) {
      showOverlayToast(context, l.downloadsDeletedCount(count),
          icon: Icons.delete_outline_rounded);
    }
  }

  Future<void> _deleteSingle(DownloadInfo info) async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.delete_outline_rounded),
        title: Text(l.downloadsRemoveTitle),
        content: Text(l.downloadsRemoveContent(info.title ?? '')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await DownloadService().deleteDownload(info.itemId, byUser: true);
    await _load();
    if (mounted) {
      showOverlayToast(context, l.downloadsRemovedTitle(info.title ?? ''),
          icon: Icons.delete_outline_rounded);
    }
  }

  Future<void> _openEbook(DownloadInfo info) async {
    final l = AppLocalizations.of(context)!;
    final ebookFile = await cachedEbookFileFor(info.itemId);
    if (!mounted) return;
    if (ebookFile == null) {
      showOverlayToast(context, l.findInEbookNoEbook,
          icon: Icons.menu_book_outlined);
      return;
    }
    await openEbookReader(
      context,
      itemId: info.itemId,
      title: info.title ?? '',
      ebookFile: ebookFile,
    );
  }

  Future<void> _deleteEbook(DownloadInfo info) async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.delete_outline_rounded),
        title: Text(l.downloadsDeleteCount(1)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await DownloadService().deleteKeptEbook(info.itemId);
    await _load();
    if (mounted) {
      showOverlayToast(context, l.downloadsRemovedTitle(info.title ?? ''),
          icon: Icons.delete_outline_rounded);
    }
  }

  /// Plays straight from the download record, so it works offline and from
  /// any library - the one way to reach a downloaded podcast when the app
  /// started offline stuck in a book library.
  Future<void> _play(DownloadInfo info) async {
    final api = context.read<AuthProvider>().apiService;
    if (api == null || (!api.isAudnext && info.localPaths.isEmpty)) return;
    if (DownloadService().interrupted(info.itemId)) {
      final error = await DownloadService().downloadItem(
        api: api, itemId: info.itemId, title: info.title ?? '',
        author: info.author, libraryId: info.libraryId,
      );
      if (!mounted) return;
      if (error != null) showErrorToast(context, error);
      await _load();
      return;
    }
    debugPrint(
        '[Downloads] Play ${info.itemId} from the downloads list (library=${info.libraryId})');
    final isEpisode = info.itemId.length > 36;
    final itemId = isEpisode ? info.itemId.substring(0, 36) : info.itemId;
    final episodeId = isEpisode ? info.itemId.substring(37) : null;
    double duration = 0;
    List<dynamic> chapters = const [];
    final sessionJson = info.sessionData;
    if (sessionJson != null) {
      try {
        final session = jsonDecode(sessionJson) as Map<String, dynamic>;
        duration = (session['duration'] as num?)?.toDouble() ?? 0;
        chapters = session['chapters'] as List<dynamic>? ?? const [];
      } catch (_) {}
    }
    final title = info.title ?? '';
    // Episode downloads store the episode as the title and the show as the
    // author, which is what playItem wants for an episode.
    final error = await AudioPlayerService().playItem(
      api: api,
      itemId: itemId,
      title: title,
      author: info.author ?? '',
      coverUrl: api.coverForEpisode(itemId, episodeId),
      totalDuration: duration,
      chapters: isEpisode ? const [] : chapters,
      episodeId: episodeId,
      episodeTitle: isEpisode ? title : null,
      libraryId: info.libraryId,
      fromUi: true,
    );
    if (!mounted) return;
    if (error != null) {
      showErrorToast(context, error);
      return;
    }
    context.read<LibraryProvider>().addToAbsorbing(info.itemId);
    Navigator.of(context).popUntil((route) => route.isFirst);
    AppShell.goToAbsorbingGlobal();
  }

  static String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: _loading
            ? const Center(child: AdaptiveSpinner())
            : Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 8, 0),
                    child: Row(children: [
                      Expanded(
                        child: AbsorbPageHeader(
                          title: l.downloadsTitle,
                          padding: EdgeInsets.zero,
                        ),
                      ),
                      if (_selecting) ...[
                        // Listens to DownloadService so a download completing
                        // mid-selection doesn't leave a stale all-selected look.
                        ListenableBuilder(
                          listenable: DownloadService(),
                          builder: (_, __) {
                            final visible = _visibleCompleted();
                            final allSelected = visible.isNotEmpty &&
                                visible.every((d) => _selected.contains(d.itemId));
                            return IconButton(
                              icon: Icon(
                                  allSelected
                                      ? Icons.deselect_rounded
                                      : Icons.select_all_rounded,
                                  color: cs.onSurfaceVariant),
                              tooltip: allSelected ? l.deselectAll : l.selectAll,
                              onPressed: _toggleSelectAll,
                            );
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.close_rounded,
                              color: cs.onSurfaceVariant),
                          tooltip: l.downloadsCancelSelection,
                          onPressed: _exitSelection,
                        ),
                      ] else ...[
                        if (_items.isNotEmpty || _visibleCompleted().isNotEmpty)
                          IconButton(
                            icon: Icon(Icons.checklist_rounded,
                                color: cs.onSurfaceVariant),
                            tooltip: l.downloadsSelect,
                            onPressed: () =>
                                setState(() => _selecting = true),
                          ),
                        IconButton(
                          icon: Icon(Icons.close_rounded,
                              color: cs.onSurfaceVariant),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ]),
                  ),
                  const SizedBox(height: 12),

                  // Content
                  Expanded(
                    child: ListenableBuilder(
                      listenable: DownloadService(),
                      builder: (ctx, _) {
                        final ds = DownloadService();
                        final lib = context.watch<LibraryProvider>();
                        final activeLibId = lib.selectedLibraryId;
                        final shouldFilter = !lib.isOffline && !_mergeLibraries && activeLibId != null;

                        List<DownloadInfo> filterByLibrary(List<DownloadInfo> items) {
                          if (!shouldFilter) return items;
                          return items.where((d) => d.libraryId == null || d.libraryId == activeLibId).toList();
                        }

                        final active = filterByLibrary(ds.activeDownloads);
                        final queued = filterByLibrary(ds.queuedDownloads);
                        final completed = filterByLibrary(ds.storedItems);
                        final downloadedIds = completed.map((d) => d.itemId).toSet();
                        final ebooks = filterByLibrary(ds.keptEbooks)
                            .where((e) => !downloadedIds.contains(e.itemId))
                            .toList();
                        final hasAny = active.isNotEmpty ||
                            queued.isNotEmpty ||
                            completed.isNotEmpty ||
                            ebooks.isNotEmpty;

                        if (!hasAny) {
                          return Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.download_done_rounded,
                                    size: 48,
                                    color: cs.onSurfaceVariant
                                        .withValues(alpha: 0.4)),
                                const SizedBox(height: 12),
                                Text(l.downloadsNoDownloads,
                                    style: tt.bodyLarge?.copyWith(
                                        color: cs.onSurfaceVariant)),
                              ],
                            ),
                          );
                        }

                        return ListView(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                          children: [
                            // Active downloads
                            if (active.isNotEmpty) ...[
                              Padding(
                                padding: const EdgeInsets.only(left: 4, bottom: 8),
                                child: Text(l.downloadsDownloading,
                                    style: tt.labelMedium?.copyWith(
                                        color: cs.onSurfaceVariant,
                                        fontWeight: FontWeight.w600)),
                              ),
                              for (final info in active)
                                _ActiveDownloadCard(
                                  info: info,
                                  cs: cs,
                                  tt: tt,
                                  onCancel: () => ds.cancelDownload(info.itemId),
                                  mediaHeaders: context.read<LibraryProvider>().mediaHeaders,
                                ),
                            ],
                            // Queued downloads
                            if (queued.isNotEmpty) ...[
                              Padding(
                                padding: const EdgeInsets.only(left: 4, top: 4, bottom: 8),
                                child: Text(l.downloadsQueued,
                                    style: tt.labelMedium?.copyWith(
                                        color: cs.onSurfaceVariant,
                                        fontWeight: FontWeight.w600)),
                              ),
                              for (final info in queued)
                                _ActiveDownloadCard(
                                  info: info,
                                  cs: cs,
                                  tt: tt,
                                  isQueued: true,
                                  onCancel: () => ds.cancelDownload(info.itemId),
                                  mediaHeaders: context.read<LibraryProvider>().mediaHeaders,
                                ),
                            ],
                            _cleanupRow(cs, tt, l),
                            // Completed downloads
                            if (completed.isNotEmpty) ...[
                              if (active.isNotEmpty || queued.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(left: 4, top: 4, bottom: 8),
                                  child: Text(l.downloadsCompleted,
                                      style: tt.labelMedium?.copyWith(
                                          color: cs.onSurfaceVariant,
                                          fontWeight: FontWeight.w600)),
                                ),
                              for (final info in completed)
                                _DownloadCard(
                                  info: info,
                                  fileSize: _fileSizes[info.itemId] ?? ds.getItemFileSize(info.itemId),
                                  cs: cs,
                                  tt: tt,
                                  selecting: _selecting,
                                  isSelected: _selected.contains(info.itemId),
                                  onToggle: () => _toggleSelect(info.itemId),
                                  onPlay: () => _play(info),
                                  playIcon: ds.interrupted(info.itemId)
                                      ? Icons.refresh_rounded : Icons.play_circle_outline_rounded,
                                  playTooltip: ds.interrupted(info.itemId) ? l.retry : null,
                                  onLongPress: () => _enterSelection(info.itemId),
                                  onDelete: () => _deleteSingle(info),
                                  formatBytes: _formatBytes,
                                  mediaHeaders: context.read<LibraryProvider>().mediaHeaders,
                                ),
                            ],
                            // Ebooks kept from the reader, no audio on the phone
                            if (ebooks.isNotEmpty) ...[
                              Padding(
                                padding: const EdgeInsets.only(left: 4, top: 4, bottom: 8),
                                child: Text(l.downloadsEbooks,
                                    style: tt.labelMedium?.copyWith(
                                        color: cs.onSurfaceVariant,
                                        fontWeight: FontWeight.w600)),
                              ),
                              for (final info in ebooks)
                                _DownloadCard(
                                  info: info,
                                  fileSize: cachedEbookBytesSync(info.itemId),
                                  cs: cs,
                                  tt: tt,
                                  selecting: _selecting,
                                  isSelected: _selected.contains(info.itemId),
                                  onToggle: () => _toggleSelect(info.itemId),
                                  onPlay: () => _openEbook(info),
                                  onLongPress: () => _enterSelection(info.itemId),
                                  onDelete: () => _deleteEbook(info),
                                  formatBytes: _formatBytes,
                                  mediaHeaders: context.read<LibraryProvider>().mediaHeaders,
                                  playIcon: Icons.menu_book_rounded,
                                  playTooltip: l.readEbook,
                                ),
                            ],
                          ],
                        );
                      },
                    ),
                  ),

                  // Bottom delete bar
                  if (_selecting && _selected.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                      decoration: BoxDecoration(
                        color: cs.surfaceContainerHigh,
                        border: Border(
                          top: BorderSide(
                            color: cs.outlineVariant
                                .withValues(alpha: 0.3),
                          ),
                        ),
                      ),
                      child: SafeArea(
                        top: false,
                        child: Row(children: [
                          Expanded(
                            child: Text(
                              [
                                l.downloadsSelectedCount(_selected.length),
                                if (_bytesOf(_selected) > 0) _formatBytes(_bytesOf(_selected)),
                              ].join(' · '),
                              style: tt.bodyMedium
                                  ?.copyWith(color: cs.onSurface),
                            ),
                          ),
                          FilledButton.tonalIcon(
                            icon: const Icon(
                                Icons.delete_outline_rounded,
                                size: 18),
                            label: Text(l.delete),
                            style: FilledButton.styleFrom(
                              backgroundColor: cs.errorContainer,
                              foregroundColor: cs.onErrorContainer,
                            ),
                            onPressed: _deleteSelected,
                          ),
                        ]),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}

class _DownloadCard extends StatelessWidget {
  final DownloadInfo info;
  final int fileSize;
  final ColorScheme cs;
  final TextTheme tt;
  final bool selecting;
  final bool isSelected;
  final VoidCallback onToggle;
  final VoidCallback onPlay;
  final VoidCallback onLongPress;
  final VoidCallback onDelete;
  final String Function(int) formatBytes;
  final Map<String, String> mediaHeaders;
  final IconData playIcon;
  final String? playTooltip;

  const _DownloadCard({
    required this.info,
    required this.fileSize,
    required this.cs,
    required this.tt,
    required this.selecting,
    required this.isSelected,
    required this.onToggle,
    required this.onPlay,
    required this.onLongPress,
    required this.onDelete,
    required this.formatBytes,
    required this.mediaHeaders,
    this.playIcon = Icons.play_circle_outline_rounded,
    this.playTooltip,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: selecting ? onToggle : onPlay,
        onLongPress: !selecting ? onLongPress : null,
        child: Card(
          elevation: 0,
          color: cs.surfaceContainerHigh,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                if (selecting)
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Icon(
                      isSelected
                          ? Icons.check_circle_rounded
                          : Icons.circle_outlined,
                      size: 22,
                      color: isSelected
                          ? cs.primary
                          : cs.onSurfaceVariant.withValues(alpha: 0.5),
                    ),
                  ),
                // Cover art
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: 48,
                    height: 48,
                    child: _buildCover(),
                  ),
                ),
                const SizedBox(width: 12),
                // Title, author, size
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        info.title ?? l.unknown,
                        style: tt.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (info.author != null && info.author!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            info.author!,
                            style: tt.bodySmall
                                ?.copyWith(color: cs.onSurfaceVariant),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      if (info.status == DownloadStatus.error)
                        Text(DownloadService().interrupted(info.itemId)
                            ? l.audnextInterrupted : l.audnextCheckDownload,
                            style: tt.bodySmall?.copyWith(color: cs.error)),
                      if (fileSize > 0)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            formatBytes(fileSize),
                            style: tt.labelSmall?.copyWith(
                              color:
                                  cs.onSurfaceVariant.withValues(alpha: 0.7),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (!selecting)
                  IconButton(
                    icon: Icon(playIcon, color: cs.primary, size: 26),
                    tooltip: playTooltip ?? Wording.of(context).absorb,
                    onPressed: onPlay,
                  ),
                if (!selecting)
                  IconButton(
                    icon: Icon(Icons.delete_outline_rounded,
                        color: cs.error, size: 22),
                    tooltip: l.delete,
                    onPressed: onDelete,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCover() {
    // Try local cover first (offline-safe)
    final localCover =
        MetadataOverrideService().coverFileFor(info.itemId) ?? info.localCoverPath;
    if (localCover != null && localCover.isNotEmpty) {
      final file = File(localCover);
      if (file.existsSync()) {
        return Image.file(file,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _coverPlaceholder());
      }
    }

    // Try coverUrl via CachedNetworkImage
    if (info.coverUrl != null && info.coverUrl!.isNotEmpty) {
      if (isLocalFilePath(info.coverUrl!)) {
        final file = File(info.coverUrl!);
        if (file.existsSync()) {
          return Image.file(file,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _coverPlaceholder());
        }
        return _coverPlaceholder();
      }
      return CachedNetworkImage(imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet, 
        imageUrl: info.coverUrl!,
        fit: BoxFit.cover,
        httpHeaders: mediaHeaders,
        placeholder: (_, __) => _coverPlaceholder(),
        errorWidget: (_, __, ___) => _coverPlaceholder(),
      );
    }

    return _coverPlaceholder();
  }

  Widget _coverPlaceholder() {
    return Container(
      color: cs.surfaceContainerHighest,
      child: Center(
        child: Icon(Icons.headphones_rounded,
            size: 24, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
      ),
    );
  }
}

class _ActiveDownloadCard extends StatelessWidget {
  final DownloadInfo info;
  final ColorScheme cs;
  final TextTheme tt;
  final bool isQueued;
  final VoidCallback onCancel;
  final Map<String, String> mediaHeaders;

  const _ActiveDownloadCard({
    required this.info,
    required this.cs,
    required this.tt,
    this.isQueued = false,
    required this.onCancel,
    required this.mediaHeaders,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final progress = info.progress;
    final pct = (progress * 100).round();

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        elevation: 0,
        color: cs.surfaceContainerHigh,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Cover art
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: _buildCover(),
                ),
              ),
              const SizedBox(width: 12),
              // Title, status, progress
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      info.title ?? l.unknown,
                      style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    if (isQueued)
                      Text(l.downloadsWaiting,
                          style: tt.bodySmall?.copyWith(
                              color: cs.onSurfaceVariant))
                    else ...[
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 6,
                                backgroundColor: cs.surfaceContainerHighest,
                                valueColor: AlwaysStoppedAnimation(cs.primary),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text('$pct%',
                              style: tt.labelSmall?.copyWith(
                                  color: cs.onSurfaceVariant,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 4),
              IconButton(
                icon: Icon(Icons.close_rounded,
                    color: cs.onSurfaceVariant, size: 20),
                tooltip: l.cancel,
                onPressed: onCancel,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCover() {
    final coverUrl = MetadataOverrideService().coverUrlFor(info.itemId) ?? info.coverUrl;
    if (coverUrl != null && coverUrl.isNotEmpty) {
      if (isLocalFilePath(coverUrl)) {
        final file = File(coverUrl);
        if (file.existsSync()) {
          return Image.file(file,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _coverPlaceholder());
        }
        return _coverPlaceholder();
      }
      return CachedNetworkImage(imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet, 
        imageUrl: coverUrl,
        fit: BoxFit.cover,
        httpHeaders: mediaHeaders,
        placeholder: (_, __) => _coverPlaceholder(),
        errorWidget: (_, __, ___) => _coverPlaceholder(),
      );
    }
    return _coverPlaceholder();
  }

  Widget _coverPlaceholder() {
    return Container(
      color: cs.surfaceContainerHighest,
      child: Center(
        child: Icon(Icons.headphones_rounded,
            size: 24, color: cs.onSurfaceVariant.withValues(alpha: 0.4)),
      ),
    );
  }
}
