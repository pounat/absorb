import 'dart:math' as math;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../services/wording.dart';
import '../providers/library_provider.dart';
import '../services/audio_player_service.dart';
import '../services/download_service.dart';
import '../services/progress_sync_service.dart';
import '../services/chromecast_service.dart';
import '../providers/auth_provider.dart';
import 'card_buttons.dart';
import 'html_description.dart';
import 'overlay_toast.dart';
import 'absorb_placement.dart';
import 'playlist_picker_sheet.dart';
import 'action_pill.dart';
import 'main_action_button.dart';
import 'grow_in.dart';
import 'absorbing_shared.dart' show AbsorbingWave;
import 'absorb_wave_icon.dart';
import 'book_detail_sheet.dart' show showItemFullCover;
import '../utils/phone_sideways.dart';
import 'adaptive_modal.dart';
import '../main.dart' show rootNavigatorKey;
import 'stackable_sheet.dart';
import 'book_details_card.dart';
import 'flip_to_player.dart';
import '../screens/app_shell.dart';
import 'episode_list_sheet.dart';
import '../utils/duration_format.dart';
import '../utils/app_platform.dart';
import '../utils/share_origin.dart';
import '../utils/url_file_download.dart';
import '../services/file_export.dart';
import '../services/api_service.dart';
import 'podcast_sheet_look.dart';
import 'tonal_book_theme.dart';

class EpisodeDetailSheet extends StatefulWidget {
  static final Set<String> _openEpisodeKeys = <String>{};

  final Map<String, dynamic> podcastItem;
  final Map<String, dynamic> episode;
  final ScrollController? scrollController;
  final String? sourcePlaylistId;
  /// Compact long-press layout: header + Play + Download + the action grid,
  /// skipping the description / chapters / all-episodes sections.
  final bool quick;

  const EpisodeDetailSheet({
    super.key,
    required this.podcastItem,
    required this.episode,
    this.sourcePlaylistId,
  })
      : scrollController = null, quick = false;

  const EpisodeDetailSheet._({
    required this.podcastItem,
    required this.episode,
    required this.scrollController,
    this.sourcePlaylistId,
    this.quick = false,
  }) : super(key: null);

  static void show(
    BuildContext context,
    Map<String, dynamic> podcastItem,
    Map<String, dynamic> episode, {
    String? sourcePlaylistId,
    TurnsOver? front,
    CoverOriginState? grownFrom,
  }) {
    final itemKey = podcastItem['id'] ?? identityHashCode(podcastItem);
    final episodeKey = episode['id'] ?? identityHashCode(episode);
    final openKey = '$itemKey::$episodeKey';
    if (!_openEpisodeKeys.add(openKey)) return;
    final showId = podcastItem['id'] as String?;
    final epId = episode['id'];

    showStackableSheet<void>(
      context: context,
      useSafeArea: true,
      card: true,
      front: front,
      grownFrom: grownFrom,
      coverOf: showId != null && epId is String && epId.isNotEmpty ? '$showId-$epId' : showId,
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      builder: (_, scrollController) => TonalBookTheme(child: EpisodeDetailSheet._(
        podcastItem: podcastItem,
        episode: episode,
        scrollController: scrollController,
        sourcePlaylistId: sourcePlaylistId,
      )),
    ).whenComplete(() => _openEpisodeKeys.remove(openKey));
  }

  /// Long-press shortcut: a compact quick-actions sheet for one episode.
  static void showQuick(
    BuildContext context,
    Map<String, dynamic> podcastItem,
    Map<String, dynamic> episode, {
    String? sourcePlaylistId,
  }) {
    showStackableSheet(
      context: context,
      useSafeArea: true,
      initialChildSize: 0.55,
      maxChildSize: 0.92,
      builder: (_, scrollController) => TonalBookTheme(child: EpisodeDetailSheet._(
        podcastItem: podcastItem,
        episode: episode,
        scrollController: scrollController,
        sourcePlaylistId: sourcePlaylistId,
        quick: true,
      )),
    );
  }

  @override
  State<EpisodeDetailSheet> createState() => _EpisodeDetailSheetState();
}

class _EpisodeDetailSheetState extends State<EpisodeDetailSheet> {
  bool _chaptersExpanded = false;
  late Map<String, dynamic> _show = widget.podcastItem;
  late Map<String, dynamic> _episode = widget.episode;
  final _arrived = <String>{};

  @override
  void initState() {
    super.initState();
    if (!widget.quick && _rawDescription.trim().isEmpty) unawaited(_loadWhole());
  }

  /// Lists and downloads can carry little more than an episode's title.
  Future<void> _loadWhole() async {
    final api = context.read<AuthProvider>().apiService;
    if (api == null || _itemId.isEmpty || context.read<LibraryProvider>().isOffline) return;
    try {
      final whole = await api.getLibraryItem(_itemId);
      final episodes = (whole?['media'] as Map?)?['episodes'];
      if (!mounted || whole == null || episodes is! List) return;
      for (final e in episodes) {
        if (e is! Map<String, dynamic> || e['id'] != _episodeId) continue;
        await cardSettled(context);
        if (!mounted) return;
        setState(() {
          _show = {..._show, ...whole};
          _episode = {..._episode, ...e};
        });
        return;
      }
    } catch (e) {
      debugPrint('[EpisodeDetail] loading the whole episode failed: $e');
    }
  }

  Widget _arrive(String what, Widget child) => LateArrival(
        key: ValueKey('arrive-$what'),
        late: _arrived.add(what) && cardOpened(context),
        child: child,
      );

  String get _itemId => _show['id'] as String? ?? '';

  String get _showTitle {
    final media = _show['media'] as Map<String, dynamic>? ?? {};
    final meta = media['metadata'] as Map<String, dynamic>? ?? {};
    return meta['title'] as String? ?? '';
  }

  String get _episodeTitle {
    final t = _episode['title'] as String?;
    if (t != null && t.isNotEmpty) return t;
    return mounted ? AppLocalizations.of(context)!.episodeDetailEpisodeFallback : 'Episode';
  }
  String get _episodeId => _episode['id'] as String? ?? '';
  String get _coverKey => _episodeId.isEmpty ? _itemId : '$_itemId-$_episodeId';
  double get _duration {
    final d = (_episode['duration'] as num?)?.toDouble() ?? 0;
    if (d > 0) return d;
    // recentEpisode from ABS personalized sections often omits top-level duration
    final af = _episode['audioFile'] as Map<String, dynamic>?;
    return (af?['duration'] as num?)?.toDouble() ?? 0;
  }
  int get _publishedAt => (_episode['publishedAt'] as num?)?.toInt() ?? 0;
  String? get _episodeNumber => _episode['episode'] as String?;
  String? get _season => _episode['season'] as String?;
  List<dynamic> get _chapters => _episode['chapters'] as List<dynamic>? ?? [];

  String get _rawDescription => _episode['description'] as String? ?? '';

  Future<void> _activateQueueSource() async {
    final playlistId = widget.sourcePlaylistId;
    if (playlistId != null && playlistId.isNotEmpty) {
      await PlayerSettings.setQueueModePlaylist(playlistId);
    }
  }

  Future<void> _restoreActivatedQueueSource(QueueModeSnapshot backup) async {
    final playlistId = widget.sourcePlaylistId;
    if (playlistId != null && playlistId.isNotEmpty) {
      await PlayerSettings.restoreQueueModeIfPlaylistActive(playlistId, backup);
    }
  }

  Future<void> _play() async {
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    if (api == null) return;

    final cast = ChromecastService();
    if (cast.isConnected) {
      await cast.castItem(
        api: api, itemId: _itemId, title: _episodeTitle, author: _showTitle,
        coverUrl: api.coverForEpisode(_itemId, _episodeId), totalDuration: _duration, chapters: _chapters,
        episodeId: _episodeId,
        libraryId: _show['libraryId'] as String?,
      );
      if (mounted) Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
      return;
    }

    // Close sheets BEFORE starting playback so the callback-driven tab switch
    // inside playItem() lands on a clean nav stack. Fixes iOS nav bar stuck
    // collapsed after tab transition races with sheet pop animations.
    final rootNav = Navigator.of(context, rootNavigator: true);
    final rootContext = rootNav.context;
    final lib = context.read<LibraryProvider>();
    final queueModeBackup = await PlayerSettings.queueModeSnapshot();
    await _activateQueueSource();
    if (!rootNav.mounted) {
      await _restoreActivatedQueueSource(queueModeBackup);
      return;
    }
    debugPrint('[PodcastPlay] Popping stacked sheets before playItem (item=$_itemId episode=$_episodeId)');
    final flip = mounted ? FlipToPlayer.begin(context, _itemId, episodeId: _episodeId, starting: true) : null;
    if (flip == null) {
      rootNav.popUntil((route) => route.isFirst);
    } else {
      AppShell.goToAbsorbingGlobal();
    }
    debugPrint('[PodcastPlay] Sheets popped, calling playItem');

    final t0 = DateTime.now();
    final error = await AudioPlayerService().playItem(
      api: api, itemId: _itemId, title: _episodeTitle, author: _showTitle,
      coverUrl: api.coverForEpisode(_itemId, _episodeId), totalDuration: _duration, chapters: _chapters,
      episodeId: _episodeId,
      episodeTitle: _episodeTitle,
      // The show's own library, not the browsing library (wrong with unified
      // libraries on). Null lets the player resolve it from the session.
      libraryId: _show['libraryId'] as String?,
      fromUi: true,
    );
    debugPrint('[PodcastPlay] playItem returned in ${DateTime.now().difference(t0).inMilliseconds}ms (error=${error ?? 'none'})');
    if (error != null) {
      flip?.giveUp();
      unawaited(_restoreActivatedQueueSource(queueModeBackup));
      if (rootContext.mounted) showErrorToast(rootContext, error);
    } else {
      unawaited(lib.syncQueueAutoDownloads());
    }
  }

  Future<void> _download() async {
    if (AppPlatform.lacksDownloads) return;
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    if (api == null) return;

    final error = await DownloadService().downloadItem(
      api: api,
      itemId: '$_itemId-$_episodeId',
      title: _episodeTitle,
      author: _showTitle,
      coverUrl: api.coverForEpisode(_itemId, _episodeId),
      episodeId: _episodeId,
      libraryId: _show['libraryId'] as String? ??
          context.read<LibraryProvider>().selectedLibraryId,
    );
    if (error != null && mounted) {
      showOverlayToast(context, error, icon: Icons.error_outline_rounded);
    }
  }

  Future<void> _toggleFinished() async {
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    if (api == null) return;
    final lib = context.read<LibraryProvider>();
    final key = '$_itemId-$_episodeId';
    final progressData = lib.getEpisodeProgressData(_itemId, _episodeId);
    final isFinished = progressData?['isFinished'] == true;
    final currentTime = (progressData?['currentTime'] as num?)?.toDouble() ?? 0;

    final l = AppLocalizations.of(context)!;
    try {
      if (isFinished) {
        // Confirm before un-finishing
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l.markAsNotFinishedQuestion),
            content: Text(l.markAsNotFinishedContent),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.unmark)),
            ],
          ),
        );
        if (confirmed != true) return;
        // Un-finish. The server clears the position to 0, same as the web UI.
        await api.updateEpisodeProgress(
          _itemId, _episodeId,
          currentTime: currentTime,
          duration: _duration,
          isFinished: false,
        );
        await lib.markNotFinishedLocally(key);
        await lib.refresh();
        if (mounted) {
          showOverlayToast(
            context,
            l.episodeDetailMarkedNotFinished,
            icon: Icons.replay_rounded,
          );
        }
      } else {
        // Confirm before marking finished
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(Wording.of(context).markAsFullyAbsorbedQuestion),
            content: Text(l.episodeDetailMarkAbsorbedContent),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(Wording.of(context).fullyAbsorbAction)),
            ],
          ),
        );
        if (confirmed != true) return;
        // Mark finished — update server then local state for instant UI
        final pushed = await api.updateEpisodeProgress(
          _itemId, _episodeId,
          currentTime: _duration,
          duration: _duration,
          isFinished: true,
        );
        if (!pushed) await ProgressSyncService().saveFinishedOffline(key, _duration);
        lib.markFinishedLocally(key, skipAutoAdvance: true);
        if (mounted) {
          showOverlayToast(
            context,
            l.episodeDetailMarkedFinishedNice,
            icon: Icons.check_circle_outline_rounded,
          );
        }
      }
    } catch (_) {
      if (mounted) {
        showOverlayToast(
          context,
          l.failedToUpdateCheckConnection,
          icon: Icons.error_outline_rounded,
        );
      }
    }
  }

  void _confirmDeleteDownload(BuildContext context, String dlKey) {
    final l = AppLocalizations.of(context)!;
    showDialog(context: context, builder: (ctx) => AlertDialog(
      title: Text(l.removeDownloadQuestion),
      content: Text(l.removeDownloadContent),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
        TextButton(onPressed: () {
          DownloadService().deleteDownload(dlKey, byUser: true);
          Navigator.pop(ctx);
          showOverlayToast(
            context,
            l.downloadRemoved,
            icon: Icons.delete_outline_rounded,
          );
        },
          child: Text(l.remove, style: const TextStyle(color: Colors.redAccent))),
      ],
    ));
  }

  String? get _coverUrl {
    final auth = context.read<AuthProvider>();
    return auth.apiService?.coverForEpisode(_itemId, _episodeId, width: 800);
  }

  bool _tinted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_tinted) return;
    _tinted = true;
    tintPodcastSheet(context, _coverUrl, context.read<LibraryProvider>().mediaHeaders);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final lib = context.watch<LibraryProvider>();
    final coverUrl = _coverUrl;
    final inCard = BookDetailsCardScope.maybeOf(context);

    final dlKey = '$_itemId-$_episodeId';

    final progress = lib.getEpisodeProgress(_itemId, _episodeId);
    final progressData = lib.getEpisodeProgressData(_itemId, _episodeId);
    final isFinished = progressData?['isFinished'] == true;

    String dateLabel = '';
    if (_publishedAt > 0) {
      final date = DateTime.fromMillisecondsSinceEpoch(_publishedAt);
      final diff = DateTime.now().difference(date);
      if (diff.inDays == 0) dateLabel = l.episodeDetailToday;
      else if (diff.inDays == 1) dateLabel = l.episodeDetailYesterday;
      else if (diff.inDays < 7) dateLabel = l.episodeDetailDaysAgo(diff.inDays);
      else if (diff.inDays < 30) dateLabel = l.episodeDetailWeeksAgo((diff.inDays / 7).floor());
      else dateLabel = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    }

    String durationLabel = '';
    if (_duration > 0) {
      final h = (_duration / 3600).floor();
      final m = ((_duration % 3600) / 60).floor();
      durationLabel = h > 0 ? l.episodeDetailDurationHm(h, m) : l.episodeDetailDurationM(m);
    }

    // Long-press quick layout: header + Play + Download + the action grid.
    if (widget.quick) {
      return _scaffold(context, coverUrl, lib,
        _quickChildren(cs, tt, l, lib, dlKey, progress, isFinished));
    }

    final sideways = inCard != null && PhoneSideways.of(context);
    final cover = GestureDetector(
      onTap: () => showItemFullCover(context, _coverKey, _showTitle),
      child: CardCover(
          height: math.min(200.0, MediaQuery.sizeOf(context).height * 0.26),
          picture: ItemCover(itemId: _coverKey, title: _showTitle)),
    );
    return _scaffold(context, coverUrl, lib, beside: sideways ? cover : null, [
            if (inCard?.route.front != null)
              SizedBox(height: 12 + inCard!.topInset)
            else
              SheetHandle(child: Center(child: Container(width: 40, height: 4,
                margin: EdgeInsets.only(top: inCard?.topInset ?? 0, bottom: 16),
                decoration: BoxDecoration(color: cs.onSurface.withValues(alpha: 0.24), borderRadius: BorderRadius.circular(2))))),

            if (inCard != null && !sideways) ...[
              if (ModalSurface.isDesktopOf(context)) const SizedBox(height: 12),
              Center(
                child: cover,
              ),
              const SizedBox(height: 16),
            ],

            // Episode title (centered)
            if (inCard != null)
              Text(_episodeTitle, textAlign: TextAlign.center,
                style: tt.headlineSmall?.copyWith(fontWeight: FontWeight.w700, color: cs.onSurface))
            else
              SheetHeader(above: 8, centered: true, child: Text(_episodeTitle, textAlign: TextAlign.center,
                style: tt.headlineSmall?.copyWith(fontWeight: FontWeight.w700, color: cs.onSurface))),
            const SizedBox(height: 4),

            // Show title
            if (_showTitle.isNotEmpty)
              Text(_showTitle, textAlign: TextAlign.center,
                style: tt.bodyMedium?.copyWith(color: cs.onSurface.withValues(alpha: 0.6))),

            const SizedBox(height: 12),

            // Play button (full width, matching book detail)
            _playButton(cs, tt, l, progress, isFinished),
            const SizedBox(height: 12),

            _optionTiles(context, cs, l, lib, dlKey, progress, isFinished),

            // Metadata chips
            const SizedBox(height: 16),
            Wrap(spacing: 8, runSpacing: 8, children: [
              if (dateLabel.isNotEmpty) _chip(Icons.calendar_today_rounded, dateLabel),
              if (durationLabel.isNotEmpty) _chip(Icons.schedule_rounded, durationLabel),
              if (_episodeNumber != null) _chip(Icons.tag_rounded, l.episodeDetailEpisodeNumber(_episodeNumber!)),
              if (_season != null) _chip(Icons.layers_rounded, l.episodeDetailSeasonNumber(_season!)),
            ]),

            // All Episodes button (series-style)
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                EpisodeListSheet.show(
                  context,
                  _show,
                  sourcePlaylistId: widget.sourcePlaylistId,
                  sourcePlaylistEpisodeId: _episodeId,
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: cs.onSurface.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.15)),
                ),
                child: Row(children: [
                  Icon(Icons.podcasts_rounded, size: 16, color: cs.onSurfaceVariant),
                  const SizedBox(width: 8),
                  Expanded(child: Text(l.allEpisodes,
                    style: tt.bodySmall?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w500))),
                  Icon(Icons.chevron_right_rounded, size: 18, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                ]),
              ),
            ),

            // Chapters
            if (_chapters.isNotEmpty) ...[const SizedBox(height: 16),
              GestureDetector(onTap: () => setState(() => _chaptersExpanded = !_chaptersExpanded),
                child: Row(children: [
                  Text(l.chaptersCount(_chapters.length), style: tt.titleSmall?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
                  const Spacer(), Icon(_chaptersExpanded ? Icons.expand_less : Icons.expand_more, color: cs.onSurface.withValues(alpha: 0.3), size: 20)])),
              GrowIn(show: _chaptersExpanded, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [const SizedBox(height: 8),
                ..._chapters.asMap().entries.map((e) {
                  final ch = e.value as Map<String, dynamic>;
                  return Padding(padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(children: [
                      SizedBox(width: 28, child: Text('${e.key + 1}', style: tt.labelSmall?.copyWith(color: cs.onSurface.withValues(alpha: 0.3)))),
                      Expanded(child: Text(ch['title'] as String? ?? l.chapterNumber(e.key + 1), maxLines: 1, overflow: TextOverflow.ellipsis, style: tt.bodySmall?.copyWith(color: cs.onSurface.withValues(alpha: 0.6)))),
                      Text(formatHm(((ch['end'] as num?)?.toDouble() ?? 0) - ((ch['start'] as num?)?.toDouble() ?? 0)), style: tt.labelSmall?.copyWith(color: cs.onSurface.withValues(alpha: 0.3))),
                    ]));
                })]))],

            // Description
            if (_rawDescription.isNotEmpty)
              _arrive('about', Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                const SizedBox(height: 16),
                Text(l.aboutThisEpisode, style: tt.titleSmall?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                HtmlDescription(
                  html: _rawDescription,
                  maxLines: 4,
                  style: tt.bodySmall?.copyWith(color: cs.onSurface.withValues(alpha: 0.7), height: 1.5),
                  linkColor: cs.primary,
                ),
              ])),
          ],
        );
  }

  // ─── Shared scaffold + extracted buttons (full + quick layouts) ─────
  Widget _scaffold(BuildContext context, String? coverUrl, LibraryProvider lib, List<Widget> children,
      {Widget? beside}) {
    // The workspace's card is wider than these read well.
    final width = BookDetailsCardScope.maybeOf(context)?.width ?? 0;
    final side = beside == null && width > 720 ? (width - 680) / 2 : 20.0;
    final clear = MediaQuery.paddingOf(context);
    final list = ListView(
      controller: widget.scrollController,
      padding: EdgeInsets.fromLTRB(side + (beside == null ? clear.left : 0), 8, side + clear.right,
          32 + MediaQuery.of(context).viewPadding.bottom),
      children: children,
    );
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: sheetFill(context, Theme.of(context).scaffoldBackgroundColor),
        borderRadius: sheetCorners(context),
      ),
      child: Stack(children: [
        ...podcastSheetBackground(context, coverUrl, lib.mediaHeaders),
        if (beside == null)
          list
        else
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(padding: EdgeInsets.fromLTRB(22 + clear.left, 22, 8, 0), child: beside),
            Expanded(child: list),
          ]),
      ]),
    );
  }

  Widget _playButton(ColorScheme cs, TextTheme tt, AppLocalizations l, double progress, bool isFinished) {
    return ListenableBuilder(
      listenable: AudioPlayerService(),
      builder: (context, _) {
        final player = AudioPlayerService();
        final playing = player.currentItemId == _itemId && player.currentEpisodeId == _episodeId && player.isPlaying;
        final w = Wording.of(context);
        return MainActionButton(
          icon: playing
              ? AbsorbingWave(color: cs.onPrimary)
              : isFinished
                  ? AbsorbReplayIcon(size: 24, color: cs.onPrimary)
                  : Icon(Icons.waves_rounded, size: 24, color: cs.onPrimary),
          label: playing ? w.absorbing : isFinished ? w.absorbAgain : w.absorb,
          color: cs.primary,
          onColor: cs.onPrimary,
          progress: progress > 0 && !isFinished ? progress : null,
          onTap: playing ? _showPlayer : _play,
        );
      },
    );
  }

  /// Already playing, the button goes to its card as a book's does.
  void _showPlayer() {
    if (FlipToPlayer.begin(context, _itemId, episodeId: _episodeId) == null) {
      Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
    }
    AppShell.goToAbsorbingGlobal();
  }

  /// Download, Fully Absorb and More as a row of tiles, as a book's
  /// details have them.
  Widget _optionTiles(BuildContext context, ColorScheme cs, AppLocalizations l, LibraryProvider lib, String dlKey,
      double progress, bool isFinished) {
    return ListenableBuilder(
      listenable: DownloadService(),
      builder: (context, _) {
        final dl = DownloadService();
        final downloaded = dl.isDownloaded(dlKey);
        final downloading = dl.isDownloading(dlKey);
        final dlProgress = dl.downloadProgress(dlKey);
        final dlGreen = Theme.of(context).brightness == Brightness.dark ? Colors.greenAccent : Colors.green.shade700;
        return ActionTileRows(items: [
          if (!AppPlatform.lacksDownloads)
            ActionPillData(
              id: 'download',
              icon: downloaded
                  ? Icons.download_done_rounded
                  : downloading
                  ? Icons.downloading_rounded
                  : Icons.download_rounded,
              label: downloaded
                  ? l.saved
                  : downloading
                  ? '${(dlProgress * 100).toStringAsFixed(0)}%'
                  : l.download,
              tint: downloaded
                  ? dlGreen
                  : downloading
                  ? cs.primary
                  : null,
              fill: downloading ? dlProgress.clamp(0.0, 1.0) : null,
              onTap: downloaded
                  ? () => _confirmDeleteDownload(context, dlKey)
                  : downloading
                  ? () => DownloadService().cancelDownload(dlKey)
                  : _download,
            ),
          ActionPillData(
            id: 'finish',
            icon: isFinished ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
            label: isFinished ? Wording.of(context).fullyAbsorbed : Wording.of(context).fullyAbsorbAction,
            tint: isFinished ? dlGreen : null,
            onTap: _toggleFinished,
          ),
          ActionPillData(
            icon: Icons.more_horiz_rounded,
            label: l.moreActions,
            onTap: () => _showMoreSheet(context, lib, dlKey, progress, isFinished),
          ),
        ]);
      },
    );
  }

  Widget _downloadCell(ColorScheme cs, AppLocalizations l, String dlKey) {
    return ListenableBuilder(
      listenable: DownloadService(),
      builder: (context, _) {
        final dl = DownloadService();
        final downloaded = dl.isDownloaded(dlKey);
        final downloading = dl.isDownloading(dlKey);
        final dlProgress = dl.downloadProgress(dlKey);
        final dlGreen = (Theme.of(context).brightness == Brightness.dark ? Colors.greenAccent : Colors.green.shade700);

        final IconData icon;
        final String label;
        final Color color;
        if (downloaded) {
          icon = Icons.download_done_rounded;
          label = l.saved;
          color = dlGreen.withValues(alpha: 0.7);
        } else if (downloading) {
          icon = Icons.downloading_rounded;
          label = '${(dlProgress * 100).toStringAsFixed(0)}%';
          color = cs.primary;
        } else {
          icon = Icons.download_outlined;
          label = l.download;
          color = cs.onSurfaceVariant;
        }

        return GestureDetector(
          onTap: downloaded
              ? () => _confirmDeleteDownload(context, dlKey)
              : downloading
                  ? () => DownloadService().cancelDownload(dlKey)
                  : _download,
          child: Container(
            height: 36,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: downloaded ? dlGreen.withValues(alpha: 0.06) : cs.onSurface.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: downloaded ? dlGreen.withValues(alpha: 0.15) : cs.onSurface.withValues(alpha: 0.08)),
            ),
            child: Stack(children: [
              if (downloading)
                FractionallySizedBox(
                  widthFactor: dlProgress.clamp(0.0, 1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: cs.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                ),
              Center(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(icon, size: 16, color: color),
                const SizedBox(width: 6),
                Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w500)),
              ])),
            ]),
          ),
        );
      },
    );
  }

  Widget _finishedCell(ColorScheme cs, bool isFinished) {
    return GestureDetector(
      onTap: _toggleFinished,
      child: Container(
        height: 36,
        decoration: BoxDecoration(
          color: isFinished ? Colors.green.withValues(alpha: 0.06) : cs.onSurface.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: isFinished ? Colors.green.withValues(alpha: 0.15) : cs.onSurface.withValues(alpha: 0.08)),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(
            isFinished ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
            size: 16,
            color: isFinished ? Colors.green : cs.onSurfaceVariant,
          ),
          const SizedBox(width: 6),
          Flexible(child: Text(
            isFinished ? Wording.of(context).fullyAbsorbed : Wording.of(context).fullyAbsorbAction,
            maxLines: 1, overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: isFinished ? Colors.green : cs.onSurfaceVariant,
              fontSize: 12, fontWeight: FontWeight.w500,
            ),
          )),
        ]),
      ),
    );
  }

  // Compact long-press layout children.
  List<Widget> _quickChildren(ColorScheme cs, TextTheme tt, AppLocalizations l,
      LibraryProvider lib, String dlKey, double progress, bool isFinished) {
    return [
      SheetHandle(child: Center(child: Container(width: 40, height: 4, margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(color: cs.onSurface.withValues(alpha: 0.24), borderRadius: BorderRadius.circular(2))))),
      SheetHeader(above: 8, centered: true, child: Text(_episodeTitle, textAlign: TextAlign.center, maxLines: 3, overflow: TextOverflow.ellipsis,
        style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w700, color: cs.onSurface))),
      if (_showTitle.isNotEmpty) ...[
        const SizedBox(height: 4),
        Text(_showTitle, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis,
          style: tt.bodyMedium?.copyWith(color: cs.onSurface.withValues(alpha: 0.6))),
      ],
      const SizedBox(height: 18),
      _playButton(cs, tt, l, progress, isFinished),
      const SizedBox(height: 10),
      Row(children: [
        if (!AppPlatform.lacksDownloads) ...[
          Expanded(child: _downloadCell(cs, l, dlKey)),
          const SizedBox(width: 8),
        ],
        Expanded(child: _finishedCell(cs, isFinished)),
      ]),
      const SizedBox(height: 18),
      ActionPillGrid(items: _episodeActionItems(lib, dlKey, progress, isFinished,
        dismiss: () {}, includeOpenDetails: true)),
    ];
  }

  // The episode's secondary actions, shared by the overflow menu (dismiss pops
  // the menu) and the quick sheet (dismiss is a no-op, sheet stays open).
  List<ActionPillData> _episodeActionItems(LibraryProvider lib,
      String dlKey, double progress, bool isFinished,
      {required VoidCallback dismiss, bool includeOpenDetails = false}) {
    final l = AppLocalizations.of(context)!;
    return [
      ActionPillData(
        icon: lib.isOnAbsorbingList(dlKey)
            ? Icons.remove_circle_outline_rounded : Icons.add_circle_outline_rounded,
        label: lib.isOnAbsorbingList(dlKey) ? Wording.of(context).removeFromAbsorbing : Wording.of(context).addToAbsorbing,
        onTap: () async {
          dismiss();
          if (lib.isOnAbsorbingList(dlKey)) {
            await lib.removeFromAbsorbing(dlKey);
            if (context.mounted) {
              showOverlayToast(
                context,
                Wording.of(context).removedFromAbsorbing,
                icon: Icons.remove_circle_outline_rounded,
              );
            }
          } else {
            await addToAbsorbingWithPicker(context, dlKey,
                item: {
                  ..._show,
                  'recentEpisode': Map<String, dynamic>.from(_episode),
                },
                addedToast: Wording.of(context).addedToAbsorbing);
          }
        }),
      if (!lib.isOffline)
        ActionPillData(icon: Icons.playlist_add_rounded, label: l.addToPlaylist,
          onTap: () {
            dismiss();
            PlaylistPickerSheet.show(
              context,
              _show['id'] as String,
              episodeId: _episode['id'] as String?,
            );
          }),
      if (!lib.isOffline && _audioIno != null && _canSave)
        ActionPillData(
          icon: Icons.save_alt_rounded,
          label: l.fileInfoSave,
          onTap: () {
            dismiss();
            _saveEpisodeFile();
          },
        ),
      if (!includeOpenDetails && !lib.isOffline)
        ActionPillData(
          icon: Icons.history_rounded,
          label: l.historyServerTab,
          onTap: () {
            dismiss();
            showPlaybackHistorySheet(
              context,
              itemId: _itemId,
              episodeId: _episodeId,
              initialTab: PlaybackHistoryTab.sessions,
            );
          },
        ),
      if (progress > 0 || isFinished)
        ActionPillData(icon: Icons.restart_alt_rounded, label: l.resetProgress,
          onTap: () { dismiss(); _resetProgress(context); }),
      if (includeOpenDetails)
        ActionPillData(icon: Icons.open_in_full_rounded, label: l.episodeDetailsLabel,
          onTap: () {
            final rc = rootNavigatorKey.currentContext;
            Navigator.of(context).pop();
            if (rc != null) {
              EpisodeDetailSheet.show(
                rc,
                _show,
                _episode,
                sourcePlaylistId: widget.sourcePlaylistId,
              );
            }
          }),
    ];
  }

  void _showMoreSheet(BuildContext context, LibraryProvider lib, String dlKey, double progress, bool isFinished) {
    final cs = Theme.of(context).colorScheme;
    showAdaptiveActionMenu(
      context: context,
      backgroundColor: Theme.of(context).bottomSheetTheme.backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              if (!ModalSurface.isDesktopOf(ctx)) Center(child: Container(width: 40, height: 4, margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(color: cs.onSurface.withValues(alpha: 0.24), borderRadius: BorderRadius.circular(2)))),
              ActionPillGrid(items: _episodeActionItems(lib, dlKey, progress, isFinished,
                dismiss: () => Navigator.pop(ctx))),
            ]),
          ),
        );
      },
    );
  }

  // Who may save a file is the same as for a book's File info.
  bool get _canSave {
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    return api != null && (api.isBookOrbit || auth.canDownload);
  }

  // A name every system takes: no control or reserved characters, no dots
  // or spaces at the end, and not too long.
  static String _safeFileName(String base, String ext) {
    var name = base.replaceAll(RegExp(r'[\x00-\x1f\\/:*?"<>|]'), '_').trim();
    if (name.length > 150) name = name.substring(0, 150).trim();
    name = name.replaceAll(RegExp(r'[. ]+$'), '');
    if (name.isEmpty || RegExp(r'^(con|prn|aux|nul|com\d|lpt\d)$', caseSensitive: false).hasMatch(name)) {
      name = 'episode${name.isEmpty ? '' : '-$name'}';
    }
    final cleanExt = RegExp(r'^\.[a-z0-9]{1,8}$', caseSensitive: false).hasMatch(ext) ? ext : '';
    return '$name$cleanExt';
  }

  String? get _audioIno {
    final af = widget.episode['audioFile'];
    final ino = af is Map ? af['ino'] : null;
    return ino is String && ino.isNotEmpty ? ino : null;
  }

  /// Saves the episode's audio file to a place picked each time, or on the
  /// web lets the browser save it, the way File info saves a book's files.
  Future<void> _saveEpisodeFile() async {
    final ino = _audioIno;
    final api = context.read<AuthProvider>().apiService;
    final job = FileExportJob.instance;
    if (ino == null || api == null || job.busy) return;
    final l = AppLocalizations.of(context)!;
    final af = widget.episode['audioFile'] as Map;
    final meta = af['metadata'];
    var ext = meta is Map ? '${meta['ext'] ?? ''}' : '';
    if (ext.isNotEmpty && !ext.startsWith('.')) ext = '.$ext';
    final base = _episodeTitle.trim().isEmpty ? ino : _episodeTitle.trim();
    final name = _safeFileName(base, ext);
    final size = meta is Map ? (meta['size'] as num?)?.toInt() : null;
    final origin = shareOriginFor(context);

    if (AppPlatform.isWeb) {
      var started = false;
      try {
        await api.ensureMediaReady();
        // A browser save sends no sign-in, so the file goes by a link that
        // carries its own where the server has one.
        await api.prepareDownload(_itemId);
        // Without its link the browser would only get a refusal.
        if (api is! BookOrbitApiService || api.podcastLinkReady(_itemId)) {
          started = await downloadUrlFile(Uri.parse(api.buildFileUrl(_itemId, ino)), name: name);
        }
      } catch (e) {
        debugPrint('[Episode] Save in the browser failed: $e');
      }
      if (!started && mounted) {
        showOverlayToast(context, l.fileInfoSaveFailed, icon: Icons.error_outline_rounded);
      }
      return;
    }

    unawaited(job.run(
      key: 'episode-$_itemId-$_episodeId',
      fileName: name,
      size: size,
      dialogTitle: l.fileInfoSave,
      savedMessage: l.ebookSaved(name),
      failedMessage: l.fileInfoSaveFailed,
      shareOrigin: origin,
      fetch: (out, onProgress, stopped) async {
        await api.ensureMediaReady();
        await api.prepareDownload(_itemId);
        final headers = await api.renewedMediaHeaders();
        await FileExport.download(api.buildFileUrl(_itemId, ino), headers, out,
            onProgress: onProgress, cancelled: stopped);
      },
    ));
  }

  Future<void> _resetProgress(BuildContext context) async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.resetProgressQuestion),
        content: Text(l.episodeDetailResetProgressContent),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: Theme.of(ctx).colorScheme.error),
            child: Text(l.reset)),
        ],
      ),
    );
    if (confirmed != true) return;
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    if (api == null) return;
    final player = AudioPlayerService();

    if (player.currentItemId == _itemId && player.currentEpisodeId == _episodeId) {
      await player.stopWithoutSaving();
    }

    final compoundKey = '$_itemId-$_episodeId';
    final progressId = context
        .read<LibraryProvider>()
        .getEpisodeProgressData(_itemId, _episodeId)?['id'] as String?;
    await ProgressSyncService().deleteLocal(compoundKey);
    // Deleting the record is what the web UI does. Fall back to zeroing it in
    // place when there is no record id to delete or the delete is refused.
    var ok = progressId != null && await api.deleteMediaProgress(progressId);
    if (!ok) {
      ok = await api.zeroEpisodeProgress(_itemId, _episodeId, duration: _duration);
    }

    if (context.mounted) {
      context.read<LibraryProvider>().resetProgressFor(compoundKey);
      showOverlayToast(
        context,
        ok ? l.progressResetFreshStart : l.resetMayNotHaveSynced,
        icon: ok
            ? Icons.restart_alt_rounded
            : Icons.warning_amber_rounded,
      );
    }
  }

  Widget _chip(IconData icon, String text) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(maxWidth: 200),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: cs.onSurface.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.onSurface.withValues(alpha: 0.08))),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 12, color: cs.onSurfaceVariant), const SizedBox(width: 4),
        Flexible(child: Text(text, overflow: TextOverflow.ellipsis, maxLines: 1,
          style: TextStyle(color: cs.onSurfaceVariant, fontSize: 11)))]));
  }
}
