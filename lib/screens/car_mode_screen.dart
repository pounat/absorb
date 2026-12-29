import 'dart:async';
import 'dart:ui' as ui;
import '../widgets/expressive.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart' hide PlaybackEvent;
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import '../main.dart'
    show
        applyOrientationLock,
        colorSourceNotifier,
        manualColorScheme,
        manualSeedNotifier,
        useColorEverywhereNotifier;
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/audio_player_service.dart';
import '../services/bookmark_service.dart';
import '../utils/cover_accent.dart';
import '../utils/tonal_scheme.dart';
import '../widgets/card_buttons.dart';
import '../widgets/glass_look.dart';
import '../services/screen_wake.dart';
import '../widgets/overlay_toast.dart';
import '../l10n/app_localizations.dart';
import '../utils/episode_key.dart';
import '../utils/local_path.dart';
import '../widgets/adaptive_modal.dart';

class CarModeScreen extends StatefulWidget {
  /// How many car mode screens are up. The shell reads it so that playback
  /// started from here doesn't open the full screen player over it.
  static int open = 0;

  final AudioPlayerService player;
  final String? itemId;
  final String? fallbackTitle;
  final String? fallbackAuthor;
  final String? fallbackCoverUrl;
  final double fallbackDuration;
  final List<dynamic> fallbackChapters;
  final String? episodeId;
  final String? episodeTitle;

  const CarModeScreen({
    super.key,
    required this.player,
    this.itemId,
    this.fallbackTitle,
    this.fallbackAuthor,
    this.fallbackCoverUrl,
    this.fallbackDuration = 0,
    this.fallbackChapters = const [],
    this.episodeId,
    this.episodeTitle,
  });

  @override
  State<CarModeScreen> createState() => _CarModeScreenState();
}

class _CarModeScreenState extends State<CarModeScreen> {
  int _backSkip = 10;
  int _forwardSkip = 30;
  bool _preferChapterBar = false;
  bool _speedAdjustedTime = true;
  Timer? _displayTimer;

  // The cover the backdrop and accent were made for.
  String? _lookFor;
  Color? _coverSeed;
  ui.Image? _backdrop;
  ColorScheme? _scheme;
  String? _schemeKey;

  @override
  void initState() {
    super.initState();
    CarModeScreen.open++;
    _loadSkipSettings();
    PlayerSettings.settingsChanged.addListener(_loadSkipSettings);
    PlayerSettings.getSpeedAdjustedTime().then((v) {
      if (mounted && v != _speedAdjustedTime) setState(() => _speedAdjustedTime = v);
    });
    widget.player.addListener(_onPlayerChanged);
    // Tick every second so the speed-adjusted time display updates smoothly
    // even when the position stream fires less often (e.g. at 0.5x speed).
    _displayTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && widget.player.isPlaying) setState(() {});
    });
    // Allow both portrait and landscape — many in-car mounts are landscape.
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  String? _lastLibraryId;

  void _loadSkipSettings() {
    final libraryId = widget.player.currentLibraryId;
    _lastLibraryId = libraryId;
    PlayerSettings.getEffectiveBackSkip(libraryId: libraryId).then((v) {
      if (mounted && v != _backSkip) setState(() => _backSkip = v);
    });
    PlayerSettings.getEffectiveForwardSkip(libraryId: libraryId).then((v) {
      if (mounted && v != _forwardSkip) setState(() => _forwardSkip = v);
    });
    PlayerSettings.getNotificationChapterProgress().then((v) {
      if (mounted && v != _preferChapterBar) setState(() => _preferChapterBar = v);
    });
    PlayerSettings.getKeepScreenOnInCarMode().then((v) {
      if (mounted) ScreenWake.hold('car', v);
    });
  }

  void _onPlayerChanged() {
    // Reload skips when the playing item's library changes.
    if (widget.player.currentLibraryId != _lastLibraryId) _loadSkipSettings();
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    CarModeScreen.open--;
    _displayTimer?.cancel();
    PlayerSettings.settingsChanged.removeListener(_loadSkipSettings);
    widget.player.removeListener(_onPlayerChanged);
    ScreenWake.hold('car', false);
    _backdrop?.dispose();
    // Back to the user's saved rotation preference - the old empty list
    // ("all allowed") silently dropped the portrait lock until a restart.
    applyOrientationLock();
    super.dispose();
  }

  bool _isStarting = false;

  String? _getCoverUrl(BuildContext context) {
    final lib = context.read<LibraryProvider>();
    final playing = widget.player.currentItemId;
    final itemId = playing ?? widget.itemId;
    if (itemId == null) return null;
    final episodeId = playing != null ? widget.player.currentEpisodeId : widget.episodeId;
    return lib.getCoverUrl(episodeKeyFor(itemId, episodeId), width: 800);
  }

  Future<void> _startPlayback() async {
    if (_isStarting || widget.itemId == null) return;
    setState(() => _isStarting = true);
    final l = AppLocalizations.of(context)!;
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    if (api == null) { setState(() => _isStarting = false); return; }
    await widget.player.playItem(
      api: api,
      itemId: widget.itemId!,
      title: widget.fallbackTitle ?? l.unknown,
      author: widget.fallbackAuthor ?? '',
      coverUrl: widget.fallbackCoverUrl,
      totalDuration: widget.fallbackDuration,
      chapters: widget.fallbackChapters,
      episodeId: widget.episodeId,
      episodeTitle: widget.episodeTitle,
      libraryId: context.read<LibraryProvider>().selectedLibraryId,
      fromUi: true,
    );
    if (mounted) setState(() => _isStarting = false);
  }

  bool get _isLocalCover {
    final url = _getCoverUrl(context);
    return url != null && isLocalFilePath(url);
  }

  /// Starts the cover's accent and blurred backdrop the first time a cover is
  /// shown. Until they arrive the screen keeps what it had.
  void _ensureCoverLook(String? url, Map<String, String> headers) {
    if (url == null || url == _lookFor || PlayerSettings.einkMode) return;
    _lookFor = url;
    final ImageProvider provider = isLocalFilePath(url)
        ? FileImage(File(url))
        : CachedNetworkImageProvider(
            url,
            headers: headers,
            imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
          );
    _coverSeed = CoverAccents.known(url);
    if (_coverSeed == null && !pickedColorEverywhere()) {
      CoverAccents.seed(url, provider).then((color) {
        if (!mounted || _lookFor != url || color == null) return;
        setState(() => _coverSeed = color);
      }).catchError((Object e) {
        debugPrint('[CarMode] cover color failed: $e');
      });
    }
    _drawBackdrop(url, provider);
  }

  /// The cover drawn small and blurred, the same backdrop the player card
  /// uses. A cover that can't be read leaves the plain color backdrop.
  Future<void> _drawBackdrop(String url, ImageProvider provider) async {
    ui.Image? blurred;
    try {
      final completer = Completer<ui.Image>();
      final stream = provider.resolve(ImageConfiguration.empty);
      late ImageStreamListener listener;
      listener = ImageStreamListener((info, _) {
        if (!completer.isCompleted) completer.complete(info.image.clone());
        stream.removeListener(listener);
      }, onError: (e, _) {
        if (!completer.isCompleted) completer.completeError(e);
        stream.removeListener(listener);
      });
      stream.addListener(listener);

      final source = await completer.future;
      const width = 200;
      final height = (width * source.height / source.width).round();
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder, Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()));
      canvas.drawImageRect(
        source,
        Rect.fromLTWH(0, 0, source.width.toDouble(), source.height.toDouble()),
        Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
        Paint()..imageFilter = ui.ImageFilter.blur(sigmaX: 30, sigmaY: 30, tileMode: TileMode.decal),
      );
      final picture = recorder.endRecording();
      blurred = await picture.toImage(width, height);
      picture.dispose();
      source.dispose();
    } catch (e) {
      debugPrint('[CarMode] backdrop failed for $url: $e');
    }
    // Closed, or on to another cover, while this was drawn.
    if (!mounted || _lookFor != url) {
      blurred?.dispose();
      return;
    }
    if (blurred == null) return;
    final previous = _backdrop;
    setState(() => _backdrop = blurred);
    previous?.dispose();
  }

  /// The book's colors for [brightness]: the fixed app color when that is set
  /// to apply everywhere, else the cover's, else the app's own.
  ColorScheme _schemeFor(Brightness brightness) {
    if (colorSourceNotifier.value == 'manual' && useColorEverywhereNotifier.value) {
      // The picked color is drawn as picked, and a deep one does not read
      // on this screen's black (or white, in light).
      return readableAccentOn(
        manualColorScheme(manualSeedNotifier.value, brightness),
        brightness == Brightness.dark ? Colors.black : Colors.white,
      );
    }
    final seed = _coverSeed;
    if (seed != null) return schemeFromCover(seed, brightness);
    final theme = Theme.of(context).colorScheme;
    if (theme.brightness == brightness) return theme;
    return ColorScheme.fromSeed(seedColor: theme.primary, brightness: brightness);
  }

  bool get _dark => Theme.of(context).brightness == Brightness.dark;

  /// What is drawn over the backdrop, and the backdrop's own plain color:
  /// white on black in the dark theme, black on white in the light one.
  Color get _fg => _dark ? Colors.white : Colors.black;
  Color get _paper => _dark ? Colors.black : Colors.white;

  /// The book's colors, light or dark as the app theme is.
  ColorScheme _bookScheme() {
    final brightness = Theme.of(context).brightness;
    final key = '$brightness|${_coverSeed?.toARGB32()}|${colorSourceNotifier.value}|'
        '${useColorEverywhereNotifier.value}|${manualSeedNotifier.value.toARGB32()}|'
        '${Theme.of(context).colorScheme.primary.toARGB32()}';
    final have = _scheme;
    if (have != null && _schemeKey == key) return have;
    _schemeKey = key;
    return _scheme = _schemeFor(brightness);
  }

  String _currentChapterTitle() {
    final chapters = widget.player.chapters;
    if (chapters.isEmpty) return '';
    final pos = widget.player.position.inSeconds.toDouble();
    for (final ch in chapters) {
      final start = (ch['start'] as num?)?.toDouble() ?? 0;
      final end = (ch['end'] as num?)?.toDouble() ?? 0;
      if (pos >= start && pos < end) {
        return ch['title'] as String? ?? '';
      }
    }
    return '';
  }

  /// Returns (chapterProgress, chapterElapsed, chapterRemaining)
  (double, Duration, Duration) _chapterProgress() {
    final chapters = widget.player.chapters;
    if (chapters.isEmpty) return (0, Duration.zero, Duration.zero);
    final pos = widget.player.position.inSeconds.toDouble();
    final speed = _speedAdjustedTime ? widget.player.speed : 1.0;
    for (final ch in chapters) {
      final start = (ch['start'] as num?)?.toDouble() ?? 0;
      final end = (ch['end'] as num?)?.toDouble() ?? 0;
      if (pos >= start && pos < end) {
        final chLen = end - start;
        final chPos = pos - start;
        final progress = chLen > 0 ? (chPos / chLen).clamp(0.0, 1.0) : 0.0;
        return (
          progress,
          Duration(seconds: (chPos / speed).round()),
          Duration(seconds: ((chLen - chPos) / speed).round()),
        );
      }
    }
    return (0, Duration.zero, Duration.zero);
  }

  /// Returns (bookProgress, bookElapsed, bookRemaining)
  (double, Duration, Duration) _bookProgress() {
    final player = widget.player;
    final pos = player.position;
    final total = Duration(seconds: player.totalDuration.round());
    final speed = _speedAdjustedTime ? player.speed : 1.0;
    final progress = total.inMilliseconds > 0
        ? (pos.inMilliseconds / total.inMilliseconds).clamp(0.0, 1.0)
        : 0.0;
    return (
      progress,
      Duration(milliseconds: (pos.inMilliseconds / speed).round()),
      Duration(milliseconds: ((total - pos).inMilliseconds / speed).round()),
    );
  }

  String _formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60);
    if (h > 0) return '${h}h ${m.toString().padLeft(2, '0')}m';
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  String _formatRemaining(Duration remaining) {
    if (remaining.isNegative) return '0:00';
    return '-${_formatDuration(remaining)}';
  }

  String _speedLabel(double speed) {
    var text = speed.toStringAsFixed(2);
    if (text.endsWith('0')) text = text.substring(0, text.length - 1);
    return '${text}x';
  }

  void _addBookmark(AppLocalizations l) {
    final player = widget.player;
    final pos = player.position.inMilliseconds / 1000.0;
    final chTitle = _currentChapterTitle();
    final itemId = player.currentEpisodeId != null
        ? '${player.currentItemId}-${player.currentEpisodeId}'
        : player.currentItemId;
    if (itemId == null) return;
    BookmarkService().addBookmark(
      itemId: itemId,
      positionSeconds: pos,
      title: chTitle.isNotEmpty ? chTitle : l.carModeBookmarkDefault,
      api: player.currentApi ?? context.read<AuthProvider>().apiService,
    );
    showOverlayToast(context, l.carModeBookmarkAdded,
        icon: Icons.bookmark_added_rounded);
  }

  void _showSpeedSheet() {
    final player = widget.player;
    showAppSheet(
      context: context,
      backgroundColor: Colors.transparent,
      useSafeArea: true,
      builder: (_) => CardSpeedSheet(
        player: player,
        accent: PlayerSettings.einkMode
            ? Theme.of(context).colorScheme.onSurface
            : _bookScheme().primary,
        itemId: player.currentItemId,
        libraryId: player.currentLibraryId,
      ),
    );
  }

  /// Builds with whether the book is playing and whether it is still loading.
  Widget _playState(Widget Function(bool playing, bool loading) build) {
    final player = widget.player;
    return StreamBuilder<PlayerState>(
      stream: player.hasBook ? player.playerStateStream : const Stream.empty(),
      builder: (_, snapshot) {
        final playing = snapshot.data?.playing ?? player.isPlaying;
        final processing = snapshot.data?.processingState ?? ProcessingState.ready;
        final loading = _isStarting ||
            (player.hasBook &&
                (processing == ProcessingState.loading ||
                    processing == ProcessingState.buffering));
        return build(playing, loading);
      },
    );
  }

  /// A big flat button that fills the room it is given: the whole tile
  /// takes the press.
  Widget _tile({
    required double radius,
    required VoidCallback? onTap,
    required Widget child,
  }) {
    return Pressable(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _fg.withValues(alpha: PlayerSettings.einkMode ? 0.18 : 0.12),
          borderRadius: BorderRadius.circular(radius),
        ),
        child: child,
      ),
    );
  }

  Widget _playButton({
    required double size,
    required bool playing,
    required bool loading,
    required Color fill,
    required Color onFill,
    required VoidCallback? onTap,
  }) {
    final Widget spinner = SizedBox(
      width: size * 0.4,
      height: size * 0.4,
      child: AdaptiveSpinner(strokeWidth: 3, color: onFill),
    );
    final Widget inner = loading
        ? spinner
        : Icon(
            playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
            size: size * 0.54,
            color: onFill,
          );
    return Pressable(
      focusCircle: true,
      onTap: onTap,
      child: expressiveNotifier.value
          ? ExpressivePlayShape(
              size: size,
              playing: playing,
              color: fill,
              child: PlayPauseGlyph(
                playing: playing,
                loading: loading,
                size: size * 0.54,
                color: onFill,
                loader: spinner,
              ),
            )
          : Container(
              width: size,
              height: size,
              alignment: Alignment.center,
              decoration: BoxDecoration(shape: BoxShape.circle, color: fill),
              child: inner,
            ),
    );
  }

  Widget _backdropLayer(Color accent, bool eink) {
    final paper = _paper;
    if (eink) return ColoredBox(color: paper);
    final image = _backdrop;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (image != null)
          RepaintBoundary(child: RawImage(image: image, fit: BoxFit.cover))
        else
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.alphaBlend(accent.withValues(alpha: _dark ? 0.4 : 0.3), paper),
                  paper,
                ],
              ),
            ),
          ),
        // Heavier than the card's scrim: this has to read at a glance, and in
        // daylight.
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                paper.withValues(alpha: _dark ? 0.55 : 0.6),
                paper.withValues(alpha: _dark ? 0.7 : 0.76),
                paper.withValues(alpha: _dark ? 0.9 : 0.92),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final player = widget.player;
    final title = player.currentTitle ?? widget.fallbackTitle ?? l.carModeNoBookLoaded;
    final author = player.currentAuthor ?? widget.fallbackAuthor ?? '';
    final coverUrl = _getCoverUrl(context);
    final auth = context.read<AuthProvider>();
    final mediaHeaders = auth.apiService?.mediaHeaders ?? const <String, String>{};
    final hasChapters = player.chapters.length > 1;
    final eink = PlayerSettings.einkMode;
    _ensureCoverLook(coverUrl, mediaHeaders);
    final cs = _bookScheme();
    final fg = _fg;
    final accent = eink ? fg : cs.primary;
    final onAccent = eink ? _paper : cs.onPrimary;
    final ink = player.hasBook ? fg : fg.withValues(alpha: 0.24);
    final VoidCallback? togglePlay = player.hasBook
        ? () => player.togglePlayPause(fromUi: true)
        : widget.itemId != null ? _startPlayback : null;

    return Scaffold(
      backgroundColor: _paper,
      body: Stack(
        fit: StackFit.expand,
        children: [
          _backdropLayer(accent, eink),
          SafeArea(
        bottom: false,
        child: LayoutBuilder(builder: (context, constraints) {
          final h = constraints.maxHeight;
          // Landscape: the book on the left, the controls on the right.
          final wide = constraints.maxWidth > h;
          // Three tiers by height.
          final ultra = h < (wide ? 380 : 460);
          final compact = h < (wide ? 520 : 700);
          final titleSize = ultra ? 20.0 : compact ? 24.0 : 30.0;
          final authorSize = compact ? 17.0 : 21.0;
          final chapterSize = ultra ? 16.0 : compact ? 19.0 : 23.0;
          final timeSize = ultra ? 16.0 : compact ? 20.0 : 25.0;
          final labelSize = compact ? 16.0 : 19.0;
          final barHeight = ultra ? 6.0 : compact ? 9.0 : 12.0;
          final thinBarHeight = compact ? 5.0 : 6.0;
          // The cover is a thumbnail, and the controls get the room it took:
          // they grow with the screen.
          final double mainHeight = wide
              ? (h * 0.36).clamp(84.0, 190.0)
              : ultra ? 76.0 : compact ? 120.0 + (h - 460) * 0.2 : (190.0 + (h - 700) * 0.3).clamp(190.0, 220.0);
          final double rowHeight = wide
              ? (h * 0.2).clamp(52.0, 100.0)
              : ultra ? 52.0 : compact ? 72.0 + (h - 460) * 0.08 : (104.0 + (h - 700) * 0.12).clamp(104.0, 124.0);
          final hPad = ultra ? 16.0 : compact ? 20.0 : 24.0;
          // Never so wide that the skips beside it are squeezed thin.
          final controlsWidth = constraints.maxWidth * (wide ? 0.6 : 1) - hPad * 2;
          final double playSize = (mainHeight * 0.82).clamp(56.0, 150.0).clamp(48.0, controlsWidth * 0.36);
          final double skipIconSize = (mainHeight * 0.4).clamp(36.0, 76.0);
          final double rowIconSize = (rowHeight * 0.42).clamp(24.0, 44.0);
          // The least the cover is drawn at; it takes whatever room is left.
          final coverLeast = ultra ? 48.0 : compact ? 64.0 : 96.0;
          final gap = ultra ? 8.0 : compact ? 10.0 : 12.0;
          final closeBox = ultra ? 40.0 : compact ? 48.0 : 56.0;
          final closeIcon = ultra ? 24.0 : compact ? 28.0 : 32.0;
          final soft = softCardCorners;
          // The thick bar by the controls is the chapter when the book has
          // chapters. With room, the whole book gets a thin bar as well.
          final chapterIsMain = hasChapters && (!ultra || _preferChapterBar);
          final showBookBar = hasChapters && !ultra && (wide ? !compact : h >= 560);
          final showAuthor = author.isNotEmpty && !ultra;

          final carLabel = Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.directions_car_rounded, color: fg.withValues(alpha: 0.6), size: labelSize + 6),
              const SizedBox(width: 8),
              Text(l.carModeTitle, style: TextStyle(color: fg.withValues(alpha: 0.6), fontSize: labelSize, fontWeight: FontWeight.w600)),
            ],
          );

          final headerSection = Padding(
            padding: EdgeInsets.fromLTRB(hPad, compact ? 2 : 6, hPad, compact ? 2 : 6),
            child: Row(
              children: [
                Semantics(
                  button: true,
                  label: MaterialLocalizations.of(context).closeButtonLabel,
                  child: Pressable(
                    focusCircle: true,
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: closeBox,
                      height: closeBox,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: fg.withValues(alpha: eink ? 0.18 : 0.12),
                      ),
                      child: Icon(Icons.close_rounded, color: fg, size: closeIcon),
                    ),
                  ),
                ),
                const Spacer(),
                // Sideways the label sits over the controls instead.
                if (!wide) carLabel,
              ],
            ),
          );

          Widget progressBlock({required bool chapter, required bool main}) {
            return StreamBuilder<Duration>(
              stream: player.positionStream,
              builder: (context, _) {
                final (value, elapsed, remaining) = chapter ? _chapterProgress() : _bookProgress();
                final label = chapter ? _currentChapterTitle() : '';
                final height = main ? barHeight : thinBarHeight;
                final timeStyle = TextStyle(
                  color: fg.withValues(alpha: main ? 0.92 : 0.66),
                  fontSize: main ? timeSize : timeSize - 4,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                );
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: hPad),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    if (main && label.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(bottom: compact ? 4 : 8),
                        child: Text(label,
                          style: TextStyle(color: fg.withValues(alpha: 0.88), fontSize: chapterSize, fontWeight: FontWeight.w600),
                          textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(height / 2),
                      child: LinearProgressIndicator(
                        value: value,
                        minHeight: height,
                        backgroundColor: fg.withValues(alpha: 0.16),
                        valueColor: AlwaysStoppedAnimation(main ? accent : fg.withValues(alpha: 0.7)),
                      ),
                    ),
                    SizedBox(height: compact ? 4 : 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(_formatDuration(elapsed), style: timeStyle),
                        Text(_formatRemaining(remaining), style: timeStyle),
                      ],
                    ),
                  ]),
                );
              },
            );
          }

          Widget titleAuthor({required bool centered}) {
            final align = centered ? TextAlign.center : TextAlign.start;
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(color: fg, fontSize: titleSize, fontWeight: FontWeight.bold, height: 1.15),
                  textAlign: align,
                  maxLines: ultra ? 1 : 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (showAuthor) ...[
                  SizedBox(height: compact ? 2 : 4),
                  Text(
                    author,
                    style: TextStyle(color: fg.withValues(alpha: 0.7), fontSize: authorSize, fontWeight: FontWeight.w500),
                    textAlign: align,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            );
          }

          // Tapping the cover plays and pauses too.
          Widget cover(double radius) {
            final corners = BorderRadius.circular(radius);
            return GestureDetector(
              onTap: togglePlay,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: corners,
                  boxShadow: eink ? null : [
                    BoxShadow(color: Colors.black.withValues(alpha: _dark ? 0.4 : 0.2), blurRadius: 18, offset: const Offset(0, 6)),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: corners,
                  child: coverUrl != null
                      ? (_isLocalCover
                          ? Image.file(File(coverUrl), fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => _placeholderCover(cs))
                          : CachedNetworkImage(imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
                              imageUrl: coverUrl,
                              fit: BoxFit.cover,
                              httpHeaders: mediaHeaders,
                              errorWidget: (_, __, ___) => _placeholderCover(cs),
                            ))
                      : _placeholderCover(cs),
                ),
              ),
            );
          }

          final mainControls = Padding(
            padding: EdgeInsets.symmetric(horizontal: hPad),
            child: SizedBox(
              height: mainHeight,
              child: _playState((playing, loading) => Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _tile(
                    radius: soft ? 40 : 24,
                    onTap: player.hasBook ? () => player.skipBackward(_backSkip) : null,
                    child: _buildSkipIcon(_backSkip, false, player.hasBook, skipIconSize),
                  )),
                  SizedBox(width: gap),
                  Center(child: _playButton(
                    size: playSize,
                    playing: playing,
                    loading: loading,
                    fill: accent,
                    onFill: onAccent,
                    onTap: togglePlay,
                  )),
                  SizedBox(width: gap),
                  Expanded(child: _tile(
                    radius: soft ? 40 : 24,
                    onTap: player.hasBook ? () => player.skipForward(_forwardSkip) : null,
                    child: _buildSkipIcon(_forwardSkip, true, player.hasBook, skipIconSize),
                  )),
                ],
              )),
            ),
          );

          final speed = player.speed;
          final rowRadius = soft ? 30.0 : 20.0;
          final secondControls = Padding(
            padding: EdgeInsets.symmetric(horizontal: hPad),
            child: SizedBox(
              height: rowHeight,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _tile(
                    radius: rowRadius,
                    onTap: player.hasBook ? player.skipToPreviousChapter : null,
                    child: Icon(Icons.skip_previous_rounded, size: rowIconSize + 4, color: ink),
                  )),
                  SizedBox(width: gap),
                  Expanded(child: _tile(
                    radius: rowRadius,
                    onTap: _showSpeedSheet,
                    // The number only when it isn't the plain 1x, as on the card.
                    child: (speed - 1.0).abs() < 0.01
                        ? Icon(Icons.speed_rounded, size: rowIconSize, color: fg)
                        : Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(_speedLabel(speed),
                                style: TextStyle(color: accent, fontSize: rowIconSize * 0.72, fontWeight: FontWeight.w800)),
                            ),
                          ),
                  )),
                  SizedBox(width: gap),
                  Expanded(child: _tile(
                    radius: rowRadius,
                    onTap: player.hasBook ? () => _addBookmark(l) : null,
                    child: Icon(Icons.bookmark_add_outlined, size: rowIconSize, color: ink),
                  )),
                  SizedBox(width: gap),
                  Expanded(child: _tile(
                    radius: rowRadius,
                    onTap: player.hasBook ? player.skipToNextChapter : null,
                    child: Icon(Icons.skip_next_rounded, size: rowIconSize + 4, color: ink),
                  )),
                ],
              ),
            ),
          );

          final bottomPad = SizedBox(height: (compact ? 6 : 12) + MediaQuery.of(context).viewPadding.bottom);

          if (wide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 4, child: Column(
                  children: [
                    headerSection,
                    Expanded(child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: ultra ? 4 : 8),
                      child: Center(child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: h * 0.46, maxHeight: h * 0.46),
                        child: AspectRatio(aspectRatio: 1, child: cover(soft ? 22 : 14)),
                      )),
                    )),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: hPad),
                      child: titleAuthor(centered: true),
                    ),
                    SizedBox(height: ultra ? 4 : 10),
                    bottomPad,
                  ],
                )),
                // Shrinks as a whole when the screen is shorter than the
                // controls, so nothing is cut off.
                Expanded(flex: 6, child: LayoutBuilder(builder: (context, box) => FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                    width: box.maxWidth,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(hPad, 0, hPad, ultra ? 4 : 10),
                            child: carLabel,
                          ),
                        ),
                        if (showBookBar) ...[
                          progressBlock(chapter: false, main: false),
                          const SizedBox(height: 10),
                        ],
                        progressBlock(chapter: chapterIsMain, main: true),
                        SizedBox(height: ultra ? 4 : compact ? 8 : 16),
                        mainControls,
                        SizedBox(height: gap),
                        secondControls,
                        bottomPad,
                      ],
                    ),
                  ),
                ))),
              ],
            );
          }

          // The controls sit at the bottom, in reach, and the cover takes
          // what room is left above them, square. On a screen too short for
          // it all, the whole column shrinks to fit.
          return FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              width: constraints.maxWidth,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: h),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      headerSection,
                      // Only the box below counts toward the column's own
                      // height, so the cover grows into spare room without
                      // asking for any.
                      Expanded(child: Stack(
                        children: [
                          SizedBox(width: double.infinity, height: coverLeast),
                          Positioned.fill(child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: hPad, vertical: ultra ? 2 : 6),
                            child: Center(child: AspectRatio(aspectRatio: 1, child: cover(soft ? 26 : 16))),
                          )),
                        ],
                      )),
                      SizedBox(height: ultra ? 4 : compact ? 6 : 10),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: hPad),
                        child: titleAuthor(centered: true),
                      ),
                      if (showBookBar) ...[
                        SizedBox(height: compact ? 8 : 12),
                        progressBlock(chapter: false, main: false),
                      ],
                      SizedBox(height: ultra ? 6 : compact ? 10 : 16),
                      progressBlock(chapter: chapterIsMain, main: true),
                      SizedBox(height: ultra ? 6 : compact ? 8 : 14),
                      mainControls,
                      SizedBox(height: gap),
                      secondControls,
                      bottomPad,
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
        ],
      ),
    );
  }

  Widget _buildSkipIcon(int seconds, bool isForward, bool active, [double iconSize = 52]) {
    final hasBuiltIn = [5, 10, 30].contains(seconds);
    final color = active ? _fg : _fg.withValues(alpha: 0.24);
    if (hasBuiltIn) {
      IconData icon;
      if (isForward) {
        icon = seconds == 5
            ? Icons.forward_5_rounded
            : seconds == 10
                ? Icons.forward_10_rounded
                : Icons.forward_30_rounded;
      } else {
        icon = seconds == 5
            ? Icons.replay_5_rounded
            : seconds == 10
                ? Icons.replay_10_rounded
                : Icons.replay_30_rounded;
      }
      return Icon(icon, size: iconSize, color: color);
    }
    return Stack(alignment: Alignment.center, children: [
      Icon(
        isForward ? Icons.rotate_right_rounded : Icons.rotate_left_rounded,
        size: iconSize,
        color: color,
      ),
      Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Text(
          '$seconds',
          style: TextStyle(
            fontSize: iconSize * 0.27,
            fontWeight: FontWeight.w900,
            color: color,
          ),
        ),
      ),
    ]);
  }

  Widget _placeholderCover(ColorScheme cs) {
    return Container(
      color: cs.surfaceContainerHighest,
      child: Center(
        child: Icon(Icons.headphones_rounded, size: 64, color: _fg.withValues(alpha: 0.24)),
      ),
    );
  }
}
