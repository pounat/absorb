import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';

import '../main.dart' show einkModeNotifier, flatNotifier;
import '../providers/library_provider.dart';
import '../services/audio_player_service.dart';
import '../services/chromecast_service.dart';
import '../services/frame_watch.dart';
import '../utils/absorbing_list.dart';
import '../utils/after_slide_in.dart';
import 'absorbing_card.dart';
import 'cover_glow.dart';

/// The real card of the book playing (or the first one on the Absorbing
/// page), shrunk to sit at the top of the Appearance
/// settings. It is the card itself, so every setting under it shows as it
/// will really look; it just can't be touched.
class AbsorbingCardPreview extends StatefulWidget {
  static const double height = 300;

  const AbsorbingCardPreview({super.key});

  @override
  State<AbsorbingCardPreview> createState() => _AbsorbingCardPreviewState();
}

class _AbsorbingCardPreviewState extends State<AbsorbingCardPreview> {
  static const height = AbsorbingCardPreview.height;

  // A whole player card is a lot to build, so it waits until the page has
  // slid in. Meanwhile a picture of it from last time slides in with the
  // page, and the card takes its place unseen; with no picture to show, it
  // fades up in its frame.
  bool _ready = false;
  AfterSlideIn? _wait;

  static ui.Image? _picture;
  static String? _pictureOf;
  final _boundary = GlobalKey();
  Timer? _keep;
  String? _of;
  Animation<double>? _page;

  @override
  void initState() {
    super.initState();
    PlayerSettings.settingsChanged.addListener(_onSettings);
  }

  void _onSettings() {
    final of = _of;
    if (_ready && of != null) _keepPicture(of);
  }

  // Taken again as the page goes, with whatever was changed on it.
  void _onPage(AnimationStatus status) {
    final of = _of;
    if (status == AnimationStatus.reverse && _ready && of != null) _takePicture(of);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _page ??= ModalRoute.of(context)?.animation?..addStatusListener(_onPage);
    if (_ready || _wait != null) return;
    _wait = AfterSlideIn(context, _onIn);
  }

  void _onIn() {
    if (!mounted) return;
    // The rest of the page goes in over the frames after the slide. With
    // the picture showing, the card can wait until that's done.
    Future.delayed(Duration(milliseconds: _pictureOf == null ? 0 : 250), () {
      if (!mounted) return;
      FrameWatch.mark('|card|');
      setState(() => _ready = true);
    });
  }

  @override
  void dispose() {
    _wait?.cancel();
    _page?.removeStatusListener(_onPage);
    PlayerSettings.settingsChanged.removeListener(_onSettings);
    _keep?.cancel();
    super.dispose();
  }

  /// Keeps a picture of the card once it has stopped changing.
  void _keepPicture(String of) {
    _keep?.cancel();
    _keep = Timer(const Duration(milliseconds: 700), () => _takePicture(of));
  }

  Future<void> _takePicture(String of) async {
    _keep?.cancel();
    final box = _boundary.currentContext?.findRenderObject();
    if (!mounted || box is! RenderRepaintBoundary || !box.attached || !box.hasSize) return;
    try {
      final image = await box.toImage(pixelRatio: MediaQuery.devicePixelRatioOf(context));
      _picture = image;
      _pictureOf = of;
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final lib = context.watch<LibraryProvider>();
    final player = AudioPlayerService();
    final books = buildAbsorbingList(lib, player: player, cast: ChromecastService(), mergeLibraries: true);
    final screen = MediaQuery.sizeOf(context);
    final cardWidth = math.min(screen.width, 440.0) - 40;
    final cardHeight = math.min(cardWidth * 1.8, math.max(screen.height * 0.74, 420.0));
    final of = books.isEmpty
        ? null
        : '${absorbingKeyOf(books.first)}|${Theme.of(context).brightness}|${screen.width}|${cs.primary.toARGB32()}';
    final picture = of != null && of == _pictureOf ? _picture : null;
    _of = of;
    if (_ready && of != null) _keepPicture(of);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ListenableBuilder(
              listenable: Listenable.merge([flatNotifier, einkModeNotifier]),
              builder: (_, __) => flatNotifier.value || einkModeNotifier.value
                  ? const SizedBox.shrink()
                  : const CoverGlow(height: height - 18),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: !_ready
                  ? (picture == null
                      ? const SizedBox.expand()
                      : Center(child: RawImage(image: picture, scale: MediaQuery.devicePixelRatioOf(context))))
                  : books.isEmpty
                  ? Center(child: Icon(Icons.headphones_rounded, size: 40, color: cs.onSurfaceVariant))
                  : TweenAnimationBuilder<double>(
                      tween: Tween(begin: MediaQuery.disableAnimationsOf(context) || picture != null ? 1 : 0, end: 1),
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      builder: (context, t, child) => Opacity(
                        opacity: t,
                        child: Transform.scale(scale: 0.96 + 0.04 * t, child: child),
                      ),
                      child: RepaintBoundary(
                        key: _boundary,
                        child: FittedBox(
                          fit: BoxFit.contain,
                          child: SizedBox(
                            width: cardWidth,
                            height: cardHeight,
                            child: IgnorePointer(
                              child: ExcludeSemantics(
                                child: AbsorbingCard(
                                  key: ValueKey('preview-${absorbingKeyOf(books.first)}'),
                                  item: books.first,
                                  player: player,
                                  preview: true,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
