import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import '../l10n/app_localizations.dart';
import 'adaptive_modal.dart';
import 'cover_badges.dart';
import '../services/wording.dart';
import '../providers/library_provider.dart';
import '../services/audio_player_service.dart';
import '../services/download_service.dart';
import 'book_detail_sheet.dart';
import 'books_sheet_shared.dart' show coverGridCount;
import 'episode_detail_sheet.dart';
import 'absorb_placement.dart';
import 'swipe_action.dart';
import 'stackable_sheet.dart';
import '../utils/episode_key.dart';
import '../utils/local_path.dart';
import 'book_details_card.dart';

/// Open the right detail sheet for a section entity: episode detail for
/// podcast entries (which carry a `recentEpisode`), book detail otherwise.
/// Falls back to book detail if a podcast entry is missing its episode payload.
void _openEntityDetail(BuildContext context, Map<String, dynamic> item) {
  final recentEpisode = item['recentEpisode'] as Map<String, dynamic>?;
  if (recentEpisode != null) {
    EpisodeDetailSheet.show(context, item, recentEpisode);
    return;
  }
  final itemId = item['id'] as String? ?? '';
  if (itemId.isEmpty) return;
  showBookDetailSheet(context, itemId);
}

/// Generic detail sheet for any home screen section (Continue Listening,
/// Recently Added, Downloads, etc.). Shows items in a list or 3-column grid
/// with progress bars, saved/done badges, and explicit badges.
class SectionDetailSheet extends StatefulWidget {
  final String title;
  final IconData icon;
  final List<dynamic> entities;
  final double coverAspectRatio;
  final ScrollController? scrollController;

  const SectionDetailSheet({
    super.key,
    required this.title,
    required this.icon,
    required this.entities,
    this.coverAspectRatio = 1.0,
    this.scrollController,
  });

  static void show(BuildContext context, {
    required String title,
    required IconData icon,
    required List<dynamic> entities,
    double coverAspectRatio = 1.0,
  }) {
    showStackableSheet(
      context: context,
      useSafeArea: true,
      card: true,
      showHandle: true,
      maxChildSize: 0.95,
      builder: (context, scrollController) => SectionDetailSheet(
        title: title,
        icon: icon,
        entities: entities,
        coverAspectRatio: coverAspectRatio,
        scrollController: scrollController,
      ),
    );
  }

  @override
  State<SectionDetailSheet> createState() => _SectionDetailSheetState();
}

class _SectionDetailSheetState extends State<SectionDetailSheet> {
  bool _gridView = false;

  @override
  void initState() {
    super.initState();
    PlayerSettings.getSectionGridView().then((v) {
      if (mounted && v != _gridView) setState(() => _gridView = v);
    });
  }

  void _toggleGridView() {
    setState(() => _gridView = !_gridView);
    PlayerSettings.setSectionGridView(_gridView);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final lib = context.watch<LibraryProvider>();
    final l = AppLocalizations.of(context)!;

    return Column(children: [
      SheetHeader(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(children: [
          Icon(widget.icon, size: 20, color: cs.onSurfaceVariant),
          const SizedBox(width: 10),
          Expanded(
            child: Text(widget.title,
              style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          Text('${widget.entities.length}',
            style: tt.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: _toggleGridView,
            child: Icon(
              _gridView ? Icons.view_list_rounded : Icons.grid_view_rounded,
              size: 20, color: cs.onSurfaceVariant,
            ),
          ),
        ]),
      )),
      const SizedBox(height: 4),
      Expanded(
        child: _gridView
            ? _buildGrid(cs, tt, lib, l)
            : _buildList(cs, tt, lib, l),
      ),
    ]);
  }

  Widget _buildList(ColorScheme cs, TextTheme tt, LibraryProvider lib, AppLocalizations l) {
    return ListView.builder(
      controller: widget.scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4)
          .copyWith(bottom: 40),
      itemCount: widget.entities.length,
      itemBuilder: (context, index) {
        final item = widget.entities[index] as Map<String, dynamic>;
        final itemId = item['id'] as String? ?? '';
        final media = item['media'] as Map<String, dynamic>? ?? {};
        final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
        // Episode entities (e.g. Newest Episodes) carry the show in metadata
        // and the episode itself in recentEpisode.
        final episode = item['recentEpisode'] as Map<String, dynamic>?;
        final episodeId = episode?['id'] as String?;
        final title = episode?['title'] as String? ??
            metadata['title'] as String? ?? l.unknown;
        final author = episode != null
            ? (metadata['title'] as String? ?? '')
            : (metadata['authorName'] as String? ?? '');
        final coverUrl = lib.getCoverUrl(episodeKeyFor(itemId, episodeId));
        final isExplicit = PlayerSettings.showExplicitBadge &&
            metadata['explicit'] == true;
        final progress = episodeId != null
            ? lib.getEpisodeProgress(itemId, episodeId)
            : lib.getProgress(itemId);
        final isFinished = episodeId != null
            ? (lib.getEpisodeProgressData(itemId, episodeId)?['isFinished'] == true)
            : (lib.getProgressData(itemId)?['isFinished'] == true);
        final isSkimmed =
            episodeId == null && lib.getProgressData(itemId)?['skimmed'] == true;
        final isDownloaded = DownloadService()
            .isDownloaded(episodeId != null ? '$itemId-$episodeId' : itemId);
        final isOnAbsorbing = lib.isOnAbsorbingList(itemId);

        final card = Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Card(
            elevation: 0,
            color: cs.surfaceContainerHigh,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => _openEntityDetail(context, item),
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                height: 112,
                child: Row(children: [
                  AspectRatio(
                    aspectRatio: widget.coverAspectRatio,
                    child: Stack(children: [
                      Positioned.fill(child: coverToGrowFrom(item, radius: 14, _cover(coverUrl, lib, cs))),
                      if (isExplicit) _explicitBadge(l),
                      if (progress > 0 && !isFinished) _progressBar(cs, progress),
                      if (isFinished || isDownloaded)
                        Positioned(
                          left: 0, right: 0, bottom: 0,
                          child: CoverStateBadges(isDownloaded: isDownloaded, isFinished: isFinished, isSkimmed: isSkimmed),
                        ),
                    ]),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: tt.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: cs.onSurface)),
                          const SizedBox(height: 4),
                          Text(author,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: tt.labelSmall
                                  ?.copyWith(color: cs.onSurfaceVariant)),
                        ],
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        );

        return SwipeAction(
          key: ValueKey('absorb-$itemId'),
          onStartToEnd: isOnAbsorbing
              ? null
              : SwipeActionSpec(
                  icon: Icons.add_circle_outline_rounded,
                  color: cs.primary,
                  onTrigger: () async {
                    await addToAbsorbingWithPicker(context, itemId,
                        item: item,
                        addedToast: Wording.of(context).sectionDetailAddedToAbsorbing(title));
                  },
                ),
          child: card,
        );
      },
    );
  }

  Widget _buildGrid(ColorScheme cs, TextTheme tt, LibraryProvider lib, AppLocalizations l) {
    final isRect = widget.coverAspectRatio < 1.0;
    // Text area is ~50px; cover uses aspect ratio to determine height
    final childAspectRatio = isRect ? 0.45 : 0.62;

    return GridView.builder(
      controller: widget.scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4)
          .copyWith(bottom: 40),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: coverGridCount(context),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: childAspectRatio,
      ),
      itemCount: widget.entities.length,
      itemBuilder: (context, index) {
        final item = widget.entities[index] as Map<String, dynamic>;
        final itemId = item['id'] as String? ?? '';
        final media = item['media'] as Map<String, dynamic>? ?? {};
        final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
        final episode = item['recentEpisode'] as Map<String, dynamic>?;
        final episodeId = episode?['id'] as String?;
        final title = episode?['title'] as String? ??
            metadata['title'] as String? ?? l.unknown;
        final author = episode != null
            ? (metadata['title'] as String? ?? '')
            : (metadata['authorName'] as String? ?? '');
        final coverUrl = lib.getCoverUrl(episodeKeyFor(itemId, episodeId));
        final isExplicit = PlayerSettings.showExplicitBadge &&
            metadata['explicit'] == true;
        final progress = episodeId != null
            ? lib.getEpisodeProgress(itemId, episodeId)
            : lib.getProgress(itemId);
        final isFinished = episodeId != null
            ? (lib.getEpisodeProgressData(itemId, episodeId)?['isFinished'] == true)
            : (lib.getProgressData(itemId)?['isFinished'] == true);
        final isSkimmed =
            episodeId == null && lib.getProgressData(itemId)?['skimmed'] == true;
        final isDownloaded = DownloadService()
            .isDownloaded(episodeId != null ? '$itemId-$episodeId' : itemId);

        return GestureDetector(
          onTap: () => _openEntityDetail(context, item),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: widget.coverAspectRatio,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Stack(children: [
                    Positioned.fill(child: coverToGrowFrom(item, radius: 10, _cover(coverUrl, lib, cs))),
                    if (isExplicit) _explicitBadge(l),
                    if (progress > 0 && !isFinished)
                      _progressBar(cs, progress),
                    if (isFinished || isDownloaded)
                      Positioned(
                        left: 0, right: 0, bottom: 0,
                        child: CoverStateBadges(isDownloaded: isDownloaded, isFinished: isFinished, isSkimmed: isSkimmed),
                      ),
                  ]),
                ),
              ),
              const SizedBox(height: 6),
              Text(title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: tt.labelSmall?.copyWith(
                      fontWeight: FontWeight.w600, color: cs.onSurface)),
              if (author.isNotEmpty)
                Text(author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tt.labelSmall?.copyWith(
                        fontSize: 10, color: cs.onSurfaceVariant)),
            ],
          ),
        );
      },
    );
  }

  // ── Shared widgets ──

  Widget _cover(String? coverUrl, LibraryProvider lib, ColorScheme cs) {
    if (coverUrl == null) return _placeholder(cs);
    if (isLocalFilePath(coverUrl)) {
      return Image.file(File(coverUrl), fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _placeholder(cs));
    }
    return CachedNetworkImage(imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet, 
      imageUrl: coverUrl, fit: BoxFit.cover,
      httpHeaders: lib.mediaHeaders,
      placeholder: (_, __) => _placeholder(cs),
      errorWidget: (_, __, ___) => _placeholder(cs),
    );
  }

  Widget _placeholder(ColorScheme cs) => Container(
        color: cs.surfaceContainerHighest,
        child: Icon(Icons.book_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.3)),
      );

  Widget _explicitBadge(AppLocalizations l) => Positioned(
        top: 4, right: 4,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
          decoration: BoxDecoration(
            color: Colors.red.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(l.bookCardExplicitBadge,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.w800)),
        ),
      );

  Widget _progressBar(ColorScheme cs, double progress) => Positioned(
        left: 0, right: 0, bottom: 0,
        child: LinearProgressIndicator(
          value: progress.clamp(0.0, 1.0),
          minHeight: 3,
          backgroundColor: Colors.black38,
          valueColor: AlwaysStoppedAnimation(cs.primary),
        ),
      );
}
