import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../services/audio_player_service.dart';
import 'absorbing_card.dart';
import 'book_details_card.dart';
import 'reduce_motion.dart';

/// The workspace cover growing from the playing bar into the player and back.
abstract final class PlayerCoverFlight {
  /// The same times as a book's details growing out of a tile and closing.
  static const _grow = Duration(milliseconds: 480);
  static const _shrink = Duration(milliseconds: 320);

  /// Longest it waits for either end to be there before giving up.
  static const _patience = Duration(seconds: 1);

  static const barRadius = 8.0;

  /// The bar's own cover is hidden while the moving one stands for it.
  static final ValueNotifier<bool> barCoverAway = ValueNotifier(false);

  static _Flight? _running;

  // Where the bar's cover was last seen, to head for before the bar is back.
  static Rect? _barRect;
  static Size? _barWindow;

  static bool get growing => _running?.grow ?? false;

  /// [pageShift] is how far the sliding pages are from their place just now.
  static void toPlayer(
    BuildContext context, {
    required AudioPlayerService player,
    required GlobalKey bar,
    required String itemId,
    String? episodeId,
    Offset Function()? pageShift,
  }) => _start(context, true, player, bar, itemId, episodeId, pageShift);

  static void toBar(
    BuildContext context, {
    required AudioPlayerService player,
    required GlobalKey bar,
    required String itemId,
    String? episodeId,
    Offset Function()? pageShift,
  }) => _start(context, false, player, bar, itemId, episodeId, pageShift);

  /// Ends any flight at once, with both covers showing where they are.
  static void stop() => _running?.finish();

  static void _start(
    BuildContext context,
    bool grow,
    AudioPlayerService player,
    GlobalKey bar,
    String itemId,
    String? episodeId,
    Offset Function()? pageShift,
  ) {
    final running = _running;
    final startAt = running?.at;
    running?.finish();
    if (PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context)) return;
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;
    final cover = AbsorbingCard.workspaceCover(itemId, episodeId);
    // Leaving a player that isn't showing what plays, there is nothing to fly.
    if (!grow && (cover == null || !cover.shown) && startAt == null) return;
    final flight = _Flight(
      grow: grow,
      player: player,
      bar: bar,
      itemId: itemId,
      episodeId: episodeId,
      startAt: startAt,
      window: MediaQuery.sizeOf(context),
      pageShift: pageShift,
    );
    _running = flight;
    flight.begin(overlay, cover);
  }
}

class _Flight {
  _Flight({
    required this.grow,
    required this.player,
    required this.bar,
    required this.itemId,
    required this.episodeId,
    required this.startAt,
    required this.window,
    required this.pageShift,
  });

  final bool grow;
  final AudioPlayerService player;
  final GlobalKey bar;
  final String itemId;
  final String? episodeId;

  /// Where a flight this one cut short had got to.
  final Rect? startAt;
  final Size window;
  final Offset Function()? pageShift;

  late final OverlayEntry _entry = OverlayEntry(builder: _build);
  late final Ticker _ticker = Ticker(_tick);
  CoverOriginState? _cover;
  Rect? _barLast;
  bool _barSeen = false;
  Duration? _movedAt;
  Duration? _waitFrom;
  bool _landed = false;
  bool _done = false;
  bool _inserted = false;

  Rect? at;
  double _corner = PlayerCoverFlight.barRadius;
  double _lift = 0;
  ({Widget picture, Size size})? _picture;

  void begin(OverlayState overlay, CoverOriginState? cover) {
    _take(cover);
    PlayerCoverFlight.barCoverAway.value = true;
    _measure();
    overlay.insert(_entry);
    _inserted = true;
    _ticker.start();
  }

  void _take(CoverOriginState? cover) {
    if (cover == null || identical(cover, _cover)) return;
    _cover = cover;
    cover.away = true;
  }

  Rect? _barNow() {
    final box = bar.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize || box.size.isEmpty) return null;
    final rect = MatrixUtils.transformRect(box.getTransformTo(null), Offset.zero & box.size);
    PlayerCoverFlight._barRect = rect;
    PlayerCoverFlight._barWindow = window;
    return rect;
  }

  Widget? get _barPicture {
    final shown = bar.currentWidget;
    return shown is KeyedSubtree ? shown.child : null;
  }

  /// Both ends as they are now. Null for an end that isn't known yet.
  ({Rect? from, Rect? to})? _measure() {
    final cover = _cover;
    if (cover != null && !cover.mounted) return null;
    final live = _barNow();
    if (live != null) {
      _barSeen = true;
      _barLast = live;
    } else if (_barSeen && (!grow || cover == null)) {
      // The bar went, and with it the workspace layout or what was playing.
      return null;
    }
    final remembered = PlayerCoverFlight._barWindow == window ? PlayerCoverFlight._barRect : null;
    final barRect = live ?? _barLast ?? (grow ? null : remembered);
    // Where it rests: the sliding page jumps from one side to the other.
    final playerRect = cover?.rect?.shift(-(pageShift?.call() ?? Offset.zero));
    final own = cover?.widget.cover;
    if (cover != null && own != null) {
      _picture = (picture: InheritedTheme.captureAll(cover.context, own), size: cover.size);
    } else if (_barPicture case final picture?) {
      _picture = (picture: picture, size: _barLast?.size ?? const Size.square(54));
    }
    return grow
        ? (from: startAt ?? barRect, to: playerRect)
        : (from: startAt ?? playerRect, to: barRect);
  }

  bool get _arrived {
    if (grow) return _cover?.shown ?? false;
    return bar.currentContext != null;
  }

  void _tick(Duration elapsed) {
    if (_done) return;
    if (_landed ||
        !player.hasBook ||
        player.currentItemId != itemId ||
        (episodeId != null && player.currentEpisodeId != episodeId)) {
      return finish();
    }
    if (_cover == null) _take(AbsorbingCard.workspaceCover(itemId, episodeId));
    final ends = _measure();
    final from = ends?.from;
    if (ends == null || from == null || _picture == null) return finish();
    final to = ends.to;
    final double t;
    if (to == null) {
      _waitFrom ??= elapsed;
      if (elapsed - _waitFrom! > PlayerCoverFlight._patience) return finish();
      t = 0;
    } else {
      final moved = _movedAt ??= elapsed;
      final length = paced(grow ? PlayerCoverFlight._grow : PlayerCoverFlight._shrink);
      t = ((elapsed - moved).inMicroseconds / length.inMicroseconds).clamp(0.0, 1.0);
      if (t < 1) _waitFrom = null;
    }
    final travelled = to == null
        ? 0.0
        : (grow ? BookDetailsCardRoute.growCurve : Curves.easeOutCubic).transform(t);
    at = to == null ? from : Rect.lerp(from, to, travelled);
    final playerCorner = _cover?.radius ?? PlayerCoverFlight.barRadius;
    _corner = grow
        ? lerpDouble(PlayerCoverFlight.barRadius, playerCorner, travelled)!
        : lerpDouble(playerCorner, PlayerCoverFlight.barRadius, travelled)!;
    _lift = math.sin(math.pi * travelled);
    if (t == 1) {
      if (_arrived) {
        // Shown once more right on its place, then the real one takes over.
        _landed = true;
      } else {
        _waitFrom ??= elapsed;
        if (elapsed - _waitFrom! > PlayerCoverFlight._patience) return finish();
      }
    }
    _entry.markNeedsBuild();
  }

  Widget _build(BuildContext context) {
    final rect = at;
    final picture = _picture;
    if (rect == null || picture == null) return const SizedBox.shrink();
    final corner = BorderRadius.circular(_corner);
    return Stack(
      children: [
        Positioned.fromRect(
          rect: rect,
          child: IgnorePointer(
            child: DecoratedBox(
              key: const ValueKey('player-cover-flight'),
              decoration: BoxDecoration(
                borderRadius: corner,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3 * _lift),
                    blurRadius: 16 * _lift,
                    offset: Offset(0, 4 * _lift),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: corner,
                child: Material(
                  type: MaterialType.transparency,
                  child: FittedBox(
                    fit: BoxFit.cover,
                    clipBehavior: Clip.hardEdge,
                    child: SizedBox.fromSize(size: picture.size, child: picture.picture),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void finish() {
    if (_done) return;
    _done = true;
    _ticker.dispose();
    _cover?.away = false;
    if (identical(PlayerCoverFlight._running, this)) {
      PlayerCoverFlight._running = null;
      PlayerCoverFlight.barCoverAway.value = false;
    }
    if (_inserted) _entry.remove();
    _inserted = false;
  }
}
