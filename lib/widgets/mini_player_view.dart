import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/library_provider.dart';
import '../services/audio_player_service.dart';
import '../services/mini_window.dart';
import '../utils/episode_key.dart';
import '../utils/local_path.dart';
import '../utils/web_mini_stub.dart'
    if (dart.library.js_interop) '../utils/web_mini_web.dart';
import 'absorbing_shared.dart';

/// What the mini player shows: the book that is loaded, or with nothing
/// loaded the book waiting in the full player, ready to start.
class _MiniInfo {
  _MiniInfo(AudioPlayerService player, AppLocalizations l, {String? problem})
      : hasBook = player.hasBook,
        waiting = player.hasBook ? null : MiniWindow.standby {
    title = hasBook
        ? player.currentEpisodeTitle ?? player.currentTitle ?? ''
        : waiting?.miniTitle ?? '';
    author = hasBook ? player.currentAuthor ?? '' : waiting?.miniAuthor ?? '';
    final playing = player.currentItemId;
    coverItemId = hasBook
        ? (playing == null ? null : episodeKeyFor(playing, player.currentEpisodeId))
        : waiting?.miniItemId;
    if (title.isEmpty && !hasBook) title = l.absorbingNothingPlayingYet;
    final total = player.totalDuration;
    final pos = player.position.inMilliseconds / 1000.0;
    final chapter = player.currentChapter;
    final start = (chapter?['start'] as num?)?.toDouble() ?? 0.0;
    final end = (chapter?['end'] as num?)?.toDouble() ?? total;
    final span = end - start;
    final speed = player.speed <= 0 ? 1.0 : player.speed;
    final left = span > 0 ? ((end - pos) / speed).clamp(0.0, double.infinity).toDouble() : 0.0;
    final chapterTitle = (chapter?['title'] as String?)?.trim() ?? '';
    progress = hasBook && span > 0 ? ((pos - start) / span).clamp(0.0, 1.0).toDouble() : 0.0;
    line = !hasBook
        ? problem ?? ''
        : [
            if (chapterTitle.isNotEmpty) chapterTitle,
            if (span > 0) l.nowPlayingTimeLeft(fmtDur(left)),
          ].join(', ');
  }

  final bool hasBook;
  final MiniStandby? waiting;
  late String title;
  late final String author;
  late final String? coverItemId;
  late final double progress;
  late final String line;

  bool get canPlay => hasBook || waiting != null;
}

Color _playFill(ColorScheme cs) =>
    Color.alphaBlend(cs.primary.withValues(alpha: 0.38), cs.surface);

Color _onPlayFill(ColorScheme cs) =>
    ThemeData.estimateBrightnessForColor(_playFill(cs)) == Brightness.dark
        ? Colors.white
        : Colors.black;

/// Keeps a mini player up to date: told when the player changes, twice a
/// second for the time, and holding the skip lengths from the settings.
mixin _MiniFeed<T extends StatefulWidget> on State<T> {
  final player = AudioPlayerService();
  Timer? _tick;
  bool _feeding = false;
  int backSkip = 10;
  int forwardSkip = 30;
  bool starting = false;
  String? startProblem;

  void feedChanged();

  /// Play and pause for the loaded book. With nothing loaded it starts the
  /// book waiting in the full player.
  Future<void> pressPlay() async {
    if (player.hasBook) {
      player.togglePlayPause(fromUi: true);
      return;
    }
    final waiting = MiniWindow.standby;
    // A start already under way from somewhere else must not get a second
    // one on top of it.
    if (waiting == null || starting || player.isLoadingNewItem) return;
    starting = true;
    startProblem = null;
    feedChanged();
    String? problem;
    try {
      problem = await waiting.miniStart();
    } catch (e) {
      problem = '$e';
    }
    starting = false;
    startProblem = problem;
    if (mounted) feedChanged();
  }

  void startFeed() {
    if (_feeding) return;
    _feeding = true;
    player.addListener(feedChanged);
    PlayerSettings.settingsChanged.addListener(_loadSkips);
    _tick = Timer.periodic(const Duration(milliseconds: 500), (_) => feedChanged());
    _loadSkips();
  }

  void stopFeed() {
    if (!_feeding) return;
    _feeding = false;
    _tick?.cancel();
    player.removeListener(feedChanged);
    PlayerSettings.settingsChanged.removeListener(_loadSkips);
  }

  void _loadSkips() {
    final libraryId = player.currentLibraryId;
    PlayerSettings.getEffectiveBackSkip(libraryId: libraryId).then((v) {
      if (!mounted || v == backSkip) return;
      backSkip = v;
      feedChanged();
    });
    PlayerSettings.getEffectiveForwardSkip(libraryId: libraryId).then((v) {
      if (!mounted || v == forwardSkip) return;
      forwardSkip = v;
      feedChanged();
    });
  }
}

/// Fills in the browser's small window while it is open. The app itself
/// stays as it is in its tab.
class WebMiniHost extends StatefulWidget {
  const WebMiniHost({super.key, required this.child});

  final Widget child;

  @override
  State<WebMiniHost> createState() => _WebMiniHostState();
}

class _WebMiniHostState extends State<WebMiniHost> with _MiniFeed {
  @override
  void initState() {
    super.initState();
    MiniWindow.active.addListener(_activeChanged);
    MiniWindow.onWebAction = _action;
  }

  @override
  void dispose() {
    MiniWindow.active.removeListener(_activeChanged);
    if (MiniWindow.onWebAction == _action) MiniWindow.onWebAction = null;
    stopFeed();
    super.dispose();
  }

  void _activeChanged() {
    if (MiniWindow.active.value) {
      startFeed();
      feedChanged();
    } else {
      stopFeed();
    }
  }

  void _action(String action) {
    if (action == 'back') {
      MiniWindow.exit();
      return;
    }
    if (action == 'play') {
      pressPlay();
      return;
    }
    if (!player.hasBook) return;
    switch (action) {
      case 'prev':
        player.skipToPreviousChapter();
      case 'rew':
        player.skipBackward(backSkip);
      case 'fwd':
        player.skipForward(forwardSkip);
      case 'next':
        player.skipToNextChapter();
    }
    feedChanged();
  }

  static String _css(Color c) =>
      'rgba(${(c.r * 255).round()},${(c.g * 255).round()},${(c.b * 255).round()},${c.a.toStringAsFixed(3)})';

  @override
  void feedChanged() {
    if (!mounted || !MiniWindow.active.value) return;
    final l = AppLocalizations.of(context);
    if (l == null) return;
    final cs = Theme.of(context).colorScheme;
    final info = _MiniInfo(player, l, problem: startProblem);
    webMiniUpdate(
      title: info.title,
      line: info.line,
      progress: info.progress,
      playing: player.isPlaying,
      enabled: info.hasBook,
      canPlay: info.canPlay && !starting,
      backSeconds: backSkip,
      forwardSeconds: forwardSkip,
      backLabel: l.miniPlayerBack,
      colors: {
        'bg': _css(cs.surface),
        'fg': _css(cs.onSurface),
        'muted': _css(cs.onSurfaceVariant),
        'dim': _css(cs.onSurface.withValues(alpha: 0.12)),
        'accent': _css(cs.primary),
        'fill': _css(_playFill(cs)),
        'onfill': _css(_onPlayFill(cs)),
      },
    );
    final lib = context.read<LibraryProvider>();
    final itemId = info.coverItemId;
    webMiniSetCover(
      itemId == null ? null : lib.getCoverUrl(itemId, width: 600),
      lib.mediaHeaders,
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Swaps the app for the mini player while the window is the mini one. The
/// app stays alive underneath, so it comes back exactly as it was left.
class MiniWindowHost extends StatelessWidget {
  const MiniWindowHost({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: MiniWindow.active,
      builder: (context, mini, _) => Stack(
        children: [
          Offstage(
            offstage: mini,
            child: TickerMode(enabled: !mini, child: child),
          ),
          if (mini) const Positioned.fill(child: _MiniLayer()),
        ],
      ),
    );
  }
}

/// The mini player sits above the app's own pages, where there is nothing
/// for a tooltip to be drawn on. This gives it a layer of its own for that;
/// without one the view fails as soon as a tooltip tries to show.
class _MiniLayer extends StatefulWidget {
  const _MiniLayer();

  @override
  State<_MiniLayer> createState() => _MiniLayerState();
}

class _MiniLayerState extends State<_MiniLayer> {
  late final OverlayEntry _entry =
      OverlayEntry(builder: (_) => const MiniPlayerView());

  @override
  void dispose() {
    _entry.remove();
    _entry.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Overlay(initialEntries: [_entry]);
}

class MiniPlayerView extends StatefulWidget {
  const MiniPlayerView({super.key});

  @override
  State<MiniPlayerView> createState() => _MiniPlayerViewState();
}

class _MiniPlayerViewState extends State<MiniPlayerView> with _MiniFeed {
  AudioPlayerService get _player => player;
  int get _backSkip => backSkip;
  int get _forwardSkip => forwardSkip;

  @override
  void initState() {
    super.initState();
    startFeed();
  }

  @override
  void dispose() {
    stopFeed();
    super.dispose();
  }

  @override
  void feedChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    final lib = context.read<LibraryProvider>();
    final info = _MiniInfo(_player, l, problem: startProblem);
    final hasBook = info.hasBook;
    final canPlay = info.canPlay;
    final title = info.title;
    final author = info.author;
    final progress = info.progress;
    final line = info.line;
    final fill = _playFill(cs);
    final onFill = _onPlayFill(cs);
    final loading = starting || (_player.isLoadingOrBuffering && !_player.isPlaying);

    return Material(
      key: const ValueKey('mini-player'),
      color: cs.surface,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: _cover(lib, info.coverItemId, title, author),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: cs.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        line,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  key: const ValueKey('mini-player-back'),
                  tooltip: l.miniPlayerBack,
                  visualDensity: VisualDensity.compact,
                  onPressed: MiniWindow.exit,
                  icon: Icon(Icons.open_in_full_rounded, size: 20, color: cs.onSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 4,
                backgroundColor: cs.onSurface.withValues(alpha: 0.12),
                color: cs.primary,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _button(
                  Icon(Icons.skip_previous_rounded, size: 28, color: _ink(cs, hasBook)),
                  hasBook ? _player.skipToPreviousChapter : null,
                ),
                _button(
                  _skipIcon(cs, _backSkip, false, hasBook),
                  hasBook ? () => _player.skipBackward(_backSkip) : null,
                ),
                InkResponse(
                  key: const ValueKey('mini-player-play'),
                  radius: 28,
                  onTap: canPlay ? pressPlay : null,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: canPlay ? fill : cs.onSurface.withValues(alpha: 0.08),
                    ),
                    child: loading
                        ? Padding(
                            padding: const EdgeInsets.all(14),
                            child: CircularProgressIndicator(strokeWidth: 2, color: onFill),
                          )
                        : Icon(
                            _player.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                            size: 26,
                            color: canPlay ? onFill : cs.onSurface.withValues(alpha: 0.24),
                          ),
                  ),
                ),
                _button(
                  _skipIcon(cs, _forwardSkip, true, hasBook),
                  hasBook ? () => _player.skipForward(_forwardSkip) : null,
                ),
                _button(
                  Icon(Icons.skip_next_rounded, size: 28, color: _ink(cs, hasBook)),
                  hasBook ? _player.skipToNextChapter : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _ink(ColorScheme cs, bool on) =>
      on ? cs.onSurfaceVariant : cs.onSurface.withValues(alpha: 0.24);

  Widget _button(Widget icon, VoidCallback? onTap) => InkResponse(
        radius: 24,
        onTap: onTap,
        child: SizedBox(width: 44, height: 44, child: Center(child: icon)),
      );

  Widget _skipIcon(ColorScheme cs, int seconds, bool forward, bool on) {
    final color = _ink(cs, on);
    final builtIn = switch (seconds) {
      5 => forward ? Icons.forward_5_rounded : Icons.replay_5_rounded,
      10 => forward ? Icons.forward_10_rounded : Icons.replay_10_rounded,
      30 => forward ? Icons.forward_30_rounded : Icons.replay_30_rounded,
      _ => null,
    };
    if (builtIn != null) return Icon(builtIn, size: 30, color: color);
    return Stack(
      alignment: Alignment.center,
      children: [
        Icon(forward ? Icons.rotate_right_rounded : Icons.rotate_left_rounded, size: 30, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(
            '$seconds',
            style: TextStyle(fontSize: 8, fontWeight: FontWeight.w900, color: color),
          ),
        ),
      ],
    );
  }

  Widget _cover(LibraryProvider lib, String? itemId, String title, String author) {
    final placeholder = CoverPlaceholder(title: title, author: author);
    if (itemId == null) return placeholder;
    final url = lib.getCoverUrl(itemId, width: 600);
    if (url == null || url.isEmpty) return placeholder;
    if (isLocalFilePath(url)) {
      return Image.file(
        File(url),
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) => placeholder,
      );
    }
    return CachedNetworkImage(
      imageUrl: url,
      httpHeaders: lib.mediaHeaders,
      fit: BoxFit.cover,
      fadeInDuration: Duration.zero,
      fadeOutDuration: Duration.zero,
      placeholder: (_, _) => placeholder,
      errorWidget: (_, _, _) => placeholder,
    );
  }
}
