import 'dart:async';
import 'dart:io' show File;
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'dart:ui' show lerpDouble;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image_platform_interface/cached_network_image_platform_interface.dart'
    show ImageRenderMethodForWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/library_provider.dart';
import '../services/window_backdrop.dart';
import '../utils/screen_corner.dart';
import '../utils/desktop_workspace.dart';
import '../utils/local_path.dart';
import '../utils/phone_sideways.dart';
import '../services/frame_watch.dart';
import 'absorbing_shared.dart' show CoverPlaceholder, OutsideShadowDecoration;
import 'adaptive_modal.dart';
import 'books_sheet_shared.dart';
import 'desktop_wheel_scroll_region.dart';
import 'grow_from_origin.dart';
import 'tap_spot.dart';
import 'reader_frame.dart';
import 'reduce_motion.dart';

/// Where the player cards sit on screen, so a book's details opened anywhere
/// can take the same size and place.
abstract final class PlayerCardSlot {
  /// Set by the Absorbing page while it exists.
  static Rect? Function()? measure;

  static Rect? _last;
  static Size? _lastScreen;

  /// [context] is one the whole screen is measured from.
  static Rect of(BuildContext context, {required bool workspace}) {
    final screen = MediaQuery.sizeOf(context);
    if (workspace) return _inPane(context, screen);
    final measured = measure?.call();
    if (measured != null && (Offset.zero & screen).contains(measured.center)) {
      _last = measured;
      _lastScreen = screen;
      return measured;
    }
    final last = _last;
    if (last != null && _lastScreen == screen) return last;
    // The Absorbing page hasn't been opened yet: where its card will be,
    // going by its header, page dots and the tab bar.
    final p = MediaQuery.viewPaddingOf(context);
    if (PhoneSideways.of(context)) return PhoneSideways.card(screen, SidewaysScope.maybeOf(context)?.padding ?? p);
    final landscape = screen.width > screen.height;
    final top = p.top + (landscape ? 44 : 40 + MediaQuery.textScalerOf(context).scale(36));
    final bottom = screen.height - p.bottom - 86;
    final width = screen.width * (landscape ? 0.95 : 0.92) - 8;
    return Rect.fromLTRB((screen.width - width) / 2, top, (screen.width + width) / 2, math.max(top + 200, bottom));
  }

  /// The workspace layout's player fills its pane. Details would run too wide
  /// there, so they keep to the middle of it.
  static Rect _inPane(BuildContext context, Size window) {
    final box = contentNavigator(context).context.findRenderObject();
    final pane = box is RenderBox && box.attached && box.hasSize
        ? box.localToGlobal(Offset.zero) & box.size
        : Offset.zero & window;
    return detailsWithin(pane, window);
  }

  /// Where open details rest: the whole screen on a phone, the middle of the
  /// player's pane in the workspace layout.
  static Rect details(BuildContext context, {required bool workspace}) =>
      workspace ? _inPane(context, MediaQuery.sizeOf(context)) : Offset.zero & MediaQuery.sizeOf(context);

  static Rect detailsWithin(Rect pane, Size window) => Rect.fromCenter(
    center: pane.center,
    width: math.min(1040.0, pane.width - 48),
    height: math.min(window.height * 0.85, pane.height - 32),
  );
}

/// A book's cover on a tile. Details opened from the tile grow out of it, and
/// the cover itself flies to its place in them.
/// [picture] as a cover the details of [item] grow out of when it is tapped.
Widget coverToGrowFrom(Map<String, dynamic>? item, Widget picture, {double radius = 12}) =>
    CoverOrigin(item: item, radius: radius, cover: picture, child: picture);

class CoverOrigin extends StatefulWidget {
  const CoverOrigin({
    super.key,
    this.item,
    required Widget this.cover,
    this.radius = 12,
    this.round = false,
    required this.child,
  }) : pile = 0,
       decodeWidth = null;

  /// A pile of covers, as a series or a list has. They fan out to their own
  /// places when what opens has places for them.
  const CoverOrigin.pile({super.key, required this.pile, this.decodeWidth, this.radius = 10, required this.child})
    : item = null,
      cover = null,
      round = false;

  final Map<String, dynamic>? item;

  /// How many covers the tile shows behind each other.
  final int pile;

  /// How wide the covers of a pile were decoded, or null for as they are.
  /// The same ones can then be shown again without loading.
  final int? decodeWidth;

  /// A person's picture, which is a circle.
  final bool round;

  /// The picture on its own.
  final Widget? cover;
  final double radius;

  /// The picture as the tile shows it, with its badges.
  final Widget child;

  /// The one inside the tile [context] belongs to.
  static CoverOriginState? within(BuildContext context) {
    CoverOriginState? found;
    void look(Element e) {
      if (found != null) return;
      if (e is StatefulElement && e.state is CoverOriginState) {
        found = e.state as CoverOriginState;
        return;
      }
      e.visitChildElements(look);
    }

    // A whole page has many covers in it, so there it is the one in what was
    // tapped.
    if (growOriginOf(context) == null) {
      final tapped = TapSpot.of(context);
      if (tapped == null) return null;
      CoverOriginState? beside;
      for (final o in CoverOriginState._all) {
        final rect = o.shown ? o.rect : null;
        if (rect == null) continue;
        if (tapped.inflate(1).contains(rect.topLeft) && tapped.inflate(1).contains(rect.bottomRight)) return o;
        // A list row with its cover just beside what was tapped, as an
        // episode is with its show's.
        final gap = math.max(rect.left - tapped.right, tapped.left - rect.right);
        if (beside == null &&
            gap < 32 &&
            rect.center.dy > tapped.top &&
            rect.center.dy < tapped.bottom &&
            ModalRoute.of(o.context) == ModalRoute.of(context)) {
          beside = o;
        }
      }
      return beside;
    }
    if (context is Element) context.visitChildElements(look);
    return found;
  }

  @override
  State<CoverOrigin> createState() => CoverOriginState();
}

class CoverOriginState extends State<CoverOrigin> {
  static final _all = <CoverOriginState>{};

  bool _away = false;
  Rect? _lastRect;
  Size? _lastSize;

  @override
  void initState() {
    super.initState();
    _all.add(this);
  }

  @override
  void dispose() {
    _all.remove(this);
    super.dispose();
  }

  double get radius => widget.round ? size.shortestSide / 2 : widget.radius;

  /// Where the [i]th cover of the pile is, 0 being the one in front.
  Rect _inPile(int i, Rect tile) {
    const step = 5.0;
    final at = math.min(i, widget.pile - 1);
    final all = step * (widget.pile - 1);
    return Rect.fromLTRB(
      tile.left + at * step,
      tile.top + all - at * step,
      tile.right - (all - at * step),
      tile.bottom - at * step,
    );
  }

  set away(bool value) {
    if (!mounted || value == _away) return;
    setState(() => _away = value);
  }

  /// Whether the tile can still be seen, or is on a tab that was left.
  bool get shown => mounted && Visibility.of(context);

  Rect? get rect {
    if (mounted) {
      final box = context.findRenderObject();
      if (box is RenderBox && box.attached && box.hasSize && !box.size.isEmpty) {
        _lastRect = MatrixUtils.transformRect(box.getTransformTo(null), Offset.zero & box.size);
        _lastSize = box.size;
      }
    }
    return _lastRect;
  }

  /// The tile's picture to show away from the page it is on, with the text
  /// and icons still styled as they are there.
  Widget get tile => Material(
    type: MaterialType.transparency,
    child: mounted ? InheritedTheme.captureAll(context, widget.child) : widget.child,
  );

  /// The tile's own laid out size, not as it shows on screen. A cover that
  /// picks its decode size from its room then asks for the very picture the
  /// tile already has, so it flies without first showing a stand-in.
  Size get size {
    rect;
    return _lastSize ?? const Size.square(120);
  }
  double get aspect => size.width / size.height;
  bool get isSquare => (aspect - 1).abs() < 0.02;

  @override
  Widget build(BuildContext context) => Opacity(opacity: _away ? 0 : 1, child: widget.child);
}

/// A player card that can be turned over to show the details on its back.
abstract interface class TurnsOver {
  Rect? get faceRect;
  double get faceRadius;

  /// Grown to the whole screen, so the back keeps clear of the status bar.
  bool get faceFillsScreen;

  /// A player with no card drawn round it, as in the workspace layout: it is
  /// given one while it turns.
  bool get faceIsBare;

  /// The color of the card's side, seen as it turns.
  Color get edgeColor;

  /// The cover as the front already shows it, so the back has it at once.
  ({Widget picture, double aspect})? get backCover;
  ValueNotifier<BookDetailsCardRoute<dynamic>?> get turning;
}

/// How a card stands when turned by [angle]. The depth follows the card's
/// width and it draws back a little halfway, so the near edge never reaches
/// past the card's own place into the tab bar.
///
/// [z] is how far in front of the card's middle to draw, negative being
/// nearer.
Matrix4 cardTurnMatrix(double angle, double width, {double z = 0}) {
  final lift = 1 - 0.1 * math.sin(angle.abs().clamp(0.0, math.pi));
  return Matrix4.identity()
    ..setEntry(3, 2, 0.24 / math.max(1.0, width))
    ..rotateY(angle)
    ..scale(lift, lift, 1.0)
    ..translate(0.0, 0.0, z);
}

/// How thick a card [width] wide is when turned by [angle]. Flat at rest, so
/// its faces sit exactly where they do without any thickness.
double cardThickness(double angle, double width) =>
    (width * 0.034).clamp(10.0, 18.0) * (math.sin(angle.abs().clamp(0.0, math.pi)) * 2.5).clamp(0.0, 1.0);

/// How much a face turned by [angle] takes on the color of the card's side.
/// Seen nearly edge on, both faces are the side's color, so the two look the
/// same as one gives way to the other.
double cardEdgeShade(double angle) => ((0.35 - math.cos(angle).abs()) / 0.35).clamp(0.0, 1.0);

/// [child] washed with the card's side color as it turns edge on.
///
/// It is always there, clear when the card faces you: putting it in only
/// near edge on would build the whole card again halfway through the turn.
Widget shadedFace({required double angle, required Color color, required double radius, required Widget child}) {
  final shade = cardEdgeShade(angle);
  return DecoratedBox(
    position: DecorationPosition.foreground,
    decoration: BoxDecoration(
      color: color.withValues(alpha: shade),
      borderRadius: BorderRadius.circular(radius),
    ),
    child: child,
  );
}

/// The body of a card behind its near face: thin slices one after another
/// from the far side to the near one, which read as a solid edge.
class _CardBodyPainter extends CustomPainter {
  const _CardBodyPainter({
    required this.angle,
    required this.color,
    required this.radius,
    this.body,
    this.face,
    this.fade = 1,
  });

  final double angle;
  final Color color;
  final double radius;

  /// The card's size when it isn't the size of what is painted on it.
  final Size? body;

  /// Fills the near side, for a front that has no card of its own.
  final Color? face;

  /// How much of the card is there, for one that comes up out of the page.
  final double fade;

  @override
  void paint(Canvas canvas, Size size) {
    if (angle == 0 || fade <= 0) return;
    final card = body ?? size;
    final thick = cardThickness(angle, card.width);
    if (thick <= 0) return;
    if (fade < 1) canvas.saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, fade));
    final shape = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset.zero, width: card.width, height: card.height),
      Radius.circular(radius),
    );
    final slices = (thick * 1.5).ceil();
    final paint = Paint()..isAntiAlias = true;
    // Only the rim of each slice is ever seen, the face being over the rest,
    // so they are drawn as outlines; filling them all would paint the whole
    // card over and over. The turn squeezes an outline's sides along with the
    // card, so they are drawn wider the further it has turned, and near edge
    // on, where a slice is only a sliver and cheap to fill, filled. The one in
    // the face's own place is always filled, for a face that can be seen
    // through.
    final squeeze = math.cos(angle).abs();
    final filled = squeeze < 0.25;
    final rimWidth = 3.0 / math.max(squeeze, 0.25);
    final rim = shape.deflate(rimWidth / 2);
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    for (var i = 0; i <= slices; i++) {
      final at = i / slices;
      canvas.save();
      canvas.transform(cardTurnMatrix(angle, size.width, z: thick * (0.5 - at)).storage);
      // Lighter along the middle and darker at the two rims, like a rounded
      // edge catching the light.
      final edge = (at * 2 - 1).abs();
      paint.color = i == slices && face != null ? face! : Color.lerp(color, Colors.black, 0.45 * edge * edge)!;
      if (i == slices || filled) {
        paint.style = PaintingStyle.fill;
        canvas.drawRRect(shape, paint);
      } else {
        paint
          ..style = PaintingStyle.stroke
          ..strokeWidth = rimWidth;
        canvas.drawRRect(rim, paint);
      }
      canvas.restore();
    }
    // The two long sides and their rounded corners as strips facing out,
    // shaded across the thickness the way the slices are. Edge on, every
    // slice is a line with nothing to fill, and these are all of the card
    // there is.
    final shades = [for (var k = 0; k <= 8; k++) Color.lerp(color, Colors.black, 0.45 * math.pow((k / 4 - 1).abs(), 2))!];
    paint
      ..style = PaintingStyle.fill
      ..shader = ui.Gradient.linear(
        Offset(-thick / 2, 0),
        Offset(thick / 2, 0),
        shades,
        [for (var k = 0; k <= 8; k++) k / 8],
      );
    void strip(Offset at, double facing, double length) {
      canvas.save();
      canvas.transform((cardTurnMatrix(angle, size.width)
            ..translate(at.dx, at.dy, 0.0)
            ..rotateZ(facing)
            ..rotateY(math.pi / 2))
          .storage);
      canvas.drawRect(Rect.fromCenter(center: Offset.zero, width: thick, height: length), paint);
      canvas.restore();
    }

    final r = math.min(radius, math.min(card.width, card.height) / 2);
    final straight = math.max(0.0, card.height - r * 2);
    const bends = 8;
    final bend = r * math.pi / 2 / bends;
    // Only the side facing out of the screen. The far one is behind the card,
    // but a flat drawing has no depth, so drawn it shows through the near
    // one wherever that one's straight part gives way to its corners.
    double distance(double side) =>
        (cardTurnMatrix(angle, size.width)..translate(side * card.width / 2, 0.0, 0.0)).entry(3, 3);
    for (final side in [distance(-1) < distance(1) ? -1.0 : 1.0]) {
      strip(Offset(side * card.width / 2, 0), side < 0 ? math.pi : 0, straight + 1);
      if (r < 1) continue;
      for (final end in [-1.0, 1.0]) {
        final centre = Offset(side * (card.width / 2 - r), end * (card.height / 2 - r));
        for (var k = 0; k < bends; k++) {
          final turn = (k + 0.5) / bends * math.pi / 2;
          final out = Offset(side * math.cos(turn), end * math.sin(turn));
          strip(centre + out * r, math.atan2(out.dy, out.dx), bend * 1.3);
        }
      }
    }
    paint.shader = null;
    canvas.restore();
    if (fade < 1) canvas.restore();
  }

  @override
  bool shouldRepaint(_CardBodyPainter old) =>
      old.angle != angle ||
      old.color != color ||
      old.radius != radius ||
      old.body != body ||
      old.face != face ||
      old.fade != fade;
}

/// The front of a card that can turn over.
class CardFace extends StatelessWidget {
  const CardFace({super.key, required this.turning, required this.child});

  final ValueNotifier<BookDetailsCardRoute<dynamic>?> turning;
  final Widget child;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: turning,
    child: child,
    builder: (context, route, child) => AnimatedBuilder(
      animation: route?.animation ?? kAlwaysDismissedAnimation,
      child: child,
      builder: (context, child) {
        final t = route?.shown ?? 0;
        final front = route?.face;
        final angle = t * math.pi;
        return LayoutBuilder(
          builder: (context, box) {
            final bare = front != null && front.faceIsBare;
            final screen = MediaQuery.sizeOf(context);
            return CustomPaint(
              painter: front == null || t == 0 || t >= 0.5
                  ? null
                  : _CardBodyPainter(
                      angle: angle,
                      color: front.edgeColor,
                      radius: bare ? 20 : front.faceRadius,
                      body: bare ? PlayerCardSlot.detailsWithin(Offset.zero & box.biggest, screen).size : null,
                      face: bare ? Theme.of(context).colorScheme.surfaceContainerLow : null,
                      // Comes up out of the page, whatever is behind it, as
                      // the turn starts, and sinks back into it as it ends.
                      fade: bare ? Curves.easeOut.transform((t * 5).clamp(0.0, 1.0)) : 1,
                    ),
              child: Transform(
                alignment: Alignment.center,
                transform: t == 0
                    ? Matrix4.identity()
                    : cardTurnMatrix(angle, box.maxWidth, z: -cardThickness(angle, box.maxWidth) / 2),
                child: Opacity(
                  opacity: t >= 0.5 ? 0 : 1,
                  child: shadedFace(
                    angle: front == null || bare ? 0 : angle,
                    color: front?.edgeColor ?? Colors.transparent,
                    radius: front?.faceRadius ?? 0,
                    child: child!,
                  ),
                ),
              ),
            );
          },
        );
      },
    ),
  );
}

/// What the details inside the card need to know about the card.
class BookDetailsCardScope extends InheritedWidget {
  const BookDetailsCardScope({
    super.key,
    required this.route,
    required this.width,
    required this.topInset,
    required super.child,
  });

  final BookDetailsCardRoute<dynamic> route;
  final double width;
  final double topInset;

  static BookDetailsCardScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<BookDetailsCardScope>();

  @override
  bool updateShouldNotify(BookDetailsCardScope old) =>
      old.width != width || old.topInset != topInset || old.route != route;
}

/// The cover's place in the details. It stays empty while the cover is on
/// its way there or back.
class CoverLanding extends StatelessWidget {
  const CoverLanding({super.key, required this.route, this.place, required this.child});

  final BookDetailsCardRoute<dynamic> route;

  /// Its place in a fan of covers, the last one painted being on top.
  final int? place;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final place = this.place;
    final GlobalKey key;
    if (place == null) {
      key = route._landingKey;
    } else {
      final landing = route._fan.putIfAbsent(place, _FanLanding.new);
      landing.child = child;
      key = landing.key;
    }
    return AnimatedBuilder(
      animation: route.animation!,
      child: child,
      builder: (context, child) => Opacity(key: key, opacity: route._flying ? 0 : 1, child: child),
    );
  }
}

class _FanLanding {
  final GlobalKey key = GlobalKey();
  Widget child = const SizedBox.shrink();
  Rect? last;
}

/// The picture at the top of a card: the one that flew there from the tile,
/// the one off the front of a player card, or [picture] when it was opened
/// from something without one.
class CardCover extends StatelessWidget {
  const CardCover({super.key, required this.height, this.radius = 12, required this.picture});

  final double height;
  final double radius;
  final Widget picture;

  @override
  Widget build(BuildContext context) {
    final route = BookDetailsCardScope.maybeOf(context)?.route;
    final origin = route?.origin;
    final back = route?.front?.backCover;
    final flown = origin?.widget.cover;
    final aspect = back?.aspect ?? (flown == null ? 1.0 : origin!.aspect);
    final cover = Container(
      width: height * aspect,
      height: height,
      decoration: OutsideShadowDecoration(
        borderRadius: BorderRadius.circular(radius),
        shadow: BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 4)),
      ),
      clipBehavior: Clip.antiAlias,
      child:
          back?.picture ??
          (flown == null
              ? picture
              : Stack(
                  fit: StackFit.expand,
                  children: [
                    FittedBox(
                      fit: BoxFit.fill,
                      child: SizedBox.fromSize(size: origin!.size, child: flown),
                    ),
                    if (route!.cover != null) route.cover!,
                  ],
                )),
    );
    return flown == null ? cover : CoverLanding(route: route!, child: cover);
  }
}

/// An item's cover at list size, so the one its tile already loaded is used.
class ItemCover extends StatelessWidget {
  const ItemCover({super.key, required this.itemId, this.title});

  final String itemId;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final lib = context.read<LibraryProvider>();
    final url = lib.getCoverUrl(itemId);
    final none = CoverPlaceholder(title: title);
    if (url == null || url.isEmpty) return none;
    if (isLocalFilePath(url)) return Image.file(File(url), fit: BoxFit.cover, errorBuilder: (_, __, ___) => none);
    return CachedNetworkImage(
      imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
      imageUrl: url,
      fit: BoxFit.cover,
      httpHeaders: lib.mediaHeaders,
      errorWidget: (_, __, ___) => none,
    );
  }
}

/// Everything in the details but the cover, coming in as the card grows.
class CardContentFade extends StatelessWidget {
  const CardContentFade({super.key, required this.route, required this.child});

  final BookDetailsCardRoute<dynamic> route;
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: route.animation!,
    child: RepaintBoundary(
      child: Material(type: MaterialType.transparency, child: child),
    ),
    builder: (context, child) => Opacity(
      opacity: route.origin == null && route.from == null || route._turnsTo != null
          ? 1
          : ((route.shown - 0.3) / 0.5).clamp(0.0, 1.0),
      child: child,
    ),
  );
}

/// Something that reached an open card late: it grows into its place and
/// fades up there, rather than being there all at once.
class LateArrival extends StatefulWidget {
  const LateArrival({
    super.key,
    required this.late,
    this.alignment = Alignment.topCenter,
    this.axis = Axis.vertical,
    required this.child,
  });

  /// Read once, when it is first put in.
  final bool late;
  final Alignment alignment;

  /// Which way it makes room for itself: down, or across for one in a row.
  final Axis axis;
  final Widget child;

  @override
  State<LateArrival> createState() => _LateArrivalState();
}

/// A list that came in after its card opened, fading up where it stands.
class SliverArrival extends StatefulWidget {
  const SliverArrival({super.key, required this.sliver});
  final Widget sliver;

  @override
  State<SliverArrival> createState() => _SliverArrivalState();
}

class _SliverArrivalState extends State<SliverArrival> with SingleTickerProviderStateMixin {
  late final _in = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
    value: cardOpened(context) ? 0 : 1,
  );

  @override
  void initState() {
    super.initState();
    if (_in.value == 0) _in.forward();
  }

  @override
  void dispose() {
    _in.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SliverFadeTransition(opacity: _in, sliver: widget.sliver);
}

/// The card [context] is on has stopped moving, or there is none.
Future<void> cardSettled(BuildContext context) async {
  final route = context.getInheritedWidgetOfExactType<BookDetailsCardScope>()?.route;
  if (route != null && !route.unseen) await route.settled;
}

/// Whether something put on the card now would be seen appearing.
bool cardOpened(BuildContext context) {
  final route = context.getInheritedWidgetOfExactType<BookDetailsCardScope>()?.route;
  return route != null && !route.still && !route.unseen;
}

class _LateArrivalState extends State<LateArrival> with SingleTickerProviderStateMixin {
  late final _in = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
    value: widget.late ? 0 : 1,
  );
  late final _room = CurvedAnimation(parent: _in, curve: Curves.easeInOutCubic);
  late final _look = CurvedAnimation(
    parent: _in,
    curve: const Interval(0.35, 1, curve: Curves.easeOut),
  );

  @override
  void initState() {
    super.initState();
    if (widget.late) _in.forward();
  }

  @override
  void dispose() {
    _room.dispose();
    _look.dispose();
    _in.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizeTransition(
    sizeFactor: _room,
    axis: widget.axis,
    alignment: widget.alignment,
    child: FadeTransition(opacity: _look, child: widget.child),
  );
}

/// A book's details on a card that fills the screen. They grow out of the
/// cover that was tapped, or are the back of the player card, which turns over
/// and grows to show them.
class BookDetailsCardRoute<T> extends PopupRoute<T> {
  BookDetailsCardRoute({
    required this.builder,
    required this.workspace,
    required this.still,
    CoverOriginState? origin,
    this.from,
    this.front,
    this.cover,
    this.onClosed,
  }) : _origin = origin;

  final Widget Function(BuildContext, ScrollController) builder;
  final bool workspace;

  /// No motion: e-ink, or animations are off.
  final bool still;

  /// The cover it grew out of and goes back into.
  CoverOriginState? get origin => _origin;
  CoverOriginState? _origin;

  /// Where a tapped thing without a [CoverOrigin] is.
  final Rect? from;
  final TurnsOver? front;

  // A player card this turns into on the way out, though it was opened from
  // somewhere else.
  TurnsOver? _turnsTo;

  /// The player card on the other side.
  TurnsOver? get face => _turnsTo ?? front;

  /// The cover at full size, drawn over the tile's smaller one.
  final Widget? cover;
  final void Function(Route<dynamic>)? onClosed;

  final GlobalKey _landingKey = GlobalKey();
  final GlobalKey _contentKey = GlobalKey();
  // Keeps the details as they are when the card starts to turn.
  final GlobalKey _bodyKey = GlobalKey();
  final _fan = <int, _FanLanding>{};

  /// Closes into [cover] instead of where it came from, which may be out of
  /// sight by now, as when what it shows starts playing in the workspace
  /// player.
  void closeInto(CoverOriginState cover) {
    if (!isCurrent) return;
    if (!still && face == null) {
      _origin?.away = false;
      _origin = cover;
      cover.away = true;
      changedInternalState();
    }
    navigator!.pop();
  }

  /// Closes by turning over into [player], which is in this card's place.
  void turnInto(TurnsOver player) {
    if (still || face != null || !isCurrent) return;
    _turnsTo = player;
    origin?.away = false;
    player.turning.value = this;
    controller!.reverseDuration = const Duration(milliseconds: 560);
    changedInternalState();
    navigator!.pop();
  }

  @override
  Color? get barrierColor =>
      Colors.black.withValues(alpha: front != null || (workspace && WindowBackdrop.frost.value) ? 0.3 : 0.6);
  @override
  bool get barrierDismissible => true;
  @override
  String? get barrierLabel => 'Dismiss';
  @override
  Duration get transitionDuration => still ? Duration.zero : paced(Duration(milliseconds: front != null ? 560 : 480));
  @override
  Duration get reverseTransitionDuration => still ? Duration.zero : paced(Duration(milliseconds: front != null ? 480 : 320));

  // Off gently, then slowing for a long way as it settles.
  static const _growCurve = Cubic(0.35, 0, 0.1, 1);

  /// For other covers that grow the way these do.
  static const growCurve = _growCurve;

  /// From here down the card is home: what it came from is all there is to
  /// see, so letting go of it or closing it all the way changes nothing.
  static const _home = 0.06;
  static const _landed = 0.005;

  /// [shown] for how big the card is and where its cover is. It comes to rest
  /// gently, a little before [shown] gets to 0.
  double get _travelled {
    const give = 0.08;
    final x = ((shown - _home) / (1 - _home)).clamp(0.0, 1.0);
    return x * x / (x + give) * (1 + give);
  }

  /// How much of the tile itself is back over the covers of its pile.
  double get _tileBack => ((_home - shown) / (_home - _landed)).clamp(0.0, 1.0);

  double _shown = 0;
  // Going back it starts from wherever it had got to.
  double _backFrom = 1;
  double _backValue = 1;
  // What it came from is gone from view (Absorb was pressed and the player is
  // up), so it turns away where it is and shows what is under it.
  double? _leaveFrom;
  double _pulled = 0;
  bool _following = false;
  bool _closedReported = false;

  /// Done once the card is open and still. What the server sends while it is
  /// moving waits for this, so nothing changes shape on the way.
  Future<void> get settled {
    final a = animation;
    if (a == null || a.isCompleted || a.isDismissed && !isActive) return Future.value();
    final done = Completer<void>();
    void listen(AnimationStatus status) {
      if (status != AnimationStatus.completed && status != AnimationStatus.dismissed) return;
      a.removeStatusListener(listen);
      done.complete();
    }

    a.addStatusListener(listen);
    return done.future;
  }

  /// Nothing written on the card can be seen yet: it is still facing the
  /// other way, or has only just left the tile.
  bool get unseen =>
      !still &&
      shown <
          (front != null
              ? 0.5
              : origin != null || from != null
              ? 0.3
              : 0);

  bool get _flying => origin != null && _turnsTo == null && !(animation?.isCompleted ?? false);

  /// 0 at the tile or on the card's front, 1 as the open details.
  double get shown {
    final a = animation;
    if (a == null) return 0;
    final v = a.value;
    if (a.status == AnimationStatus.reverse && !_following) {
      if (_leaveFrom == null && _wentOutOfView) _leaveFrom = v;
      if (_leaveFrom != null) return _shown;
      final left = _backValue <= 0 ? 0.0 : (v / _backValue).clamp(0.0, 1.0);
      return _shown = _backFrom * (face != null ? Curves.easeInOutCubic : Curves.easeInCubic).transform(left);
    }
    if (_following) {
      if (a.isCompleted && _pulled == 0) _following = false;
      return _shown = v;
    }
    return _shown = (front != null ? Curves.easeInOutCubic : _growCurve).transform(v);
  }

  bool get _wentOutOfView {
    final face = this.face;
    if (face != null) return face.faceRect == null;
    final origin = this.origin;
    return origin != null && !origin.shown;
  }

  /// How far it has turned away, 0 to 1 when only its edge would be left.
  double get _leaving {
    final from = _leaveFrom;
    return from == null || from <= 0 ? 0 : 1 - ((animation?.value ?? 0) / from).clamp(0.0, 1.0);
  }

  Rect? _lastFace;

  /// Where the player card on the other side is.
  Rect _faceAt(BuildContext context) =>
      _lastFace = face?.faceRect ?? _lastFace ?? PlayerCardSlot.of(context, workspace: workspace);

  /// Where the details rest once open.
  Rect _place(BuildContext context) {
    if (face == null || !workspace) return PlayerCardSlot.details(context, workspace: workspace);
    return PlayerCardSlot.detailsWithin(_faceAt(context), MediaQuery.sizeOf(context));
  }

  /// How far a card turning over has grown from the player card's size to
  /// the details' own: none until it is edge on, all of it once open.
  double _grownAt(double t) => workspace ? 1 : Curves.easeInOutCubic.transform(((t - 0.5) * 2).clamp(0.0, 1.0));

  @override
  void install() {
    super.install();
    origin?.away = true;
    front?.turning.value = this;
    animation!.addStatusListener((status) {
      if (status == AnimationStatus.reverse && !_following) {
        _backFrom = _shown;
        _backValue = animation!.value;
      } else if (status == AnimationStatus.dismissed) {
        _close();
      }
    });
  }

  void _close() {
    origin?.away = false;
    if (face?.turning.value == this) face?.turning.value = null;
    if (_closedReported) return;
    _closedReported = true;
    onClosed?.call(this);
  }

  @override
  void dispose() {
    // Taken away without closing, when nothing may be rebuilt on the spot.
    WidgetsBinding.instance.addPostFrameCallback((_) => _close());
    super.dispose();
  }

  /// Takes as much of a downward drag as closes the card, and gives back
  /// what is left for scrolling. A card that does not move only counts it.
  double _pull(double delta, double height) {
    final c = controller;
    if (c == null || !isCurrent) return delta;
    if (_pulled == 0 && (delta <= 0 || !animation!.isCompleted)) return delta;
    final next = math.max(0.0, _pulled + delta);
    final used = next - _pulled;
    _pulled = next;
    _pullHeight = height;
    if (still) return delta - used;
    _following = true;
    c.value = (1 - next / (height * 0.7)).clamp(_landed, 1.0);
    return delta - used;
  }

  double _pullHeight = 1;

  bool _letGo(double downward) {
    if (_pulled == 0) return false;
    final pulled = _pulled;
    _pulled = 0;
    if (still) {
      if (downward > 700 || (downward > -300 && pulled > _pullHeight * 0.2)) navigator?.pop();
      return true;
    }
    final c = controller!;
    if (downward > 700 || (downward > -300 && c.value < 0.72)) {
      _following = false;
      navigator?.pop();
    } else {
      c.animateTo(1, duration: const Duration(milliseconds: 220), curve: Curves.easeOutCubic);
    }
    return true;
  }

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) =>
      KeepInsets(child: _BookDetailsCard(route: this));

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => child;
}

class _BookDetailsCard extends StatefulWidget {
  const _BookDetailsCard({required this.route});
  final BookDetailsCardRoute<dynamic> route;

  @override
  State<_BookDetailsCard> createState() => _BookDetailsCardState();
}

class _BookDetailsCardState extends State<_BookDetailsCard> {
  static const _edge = 20.0;

  Size? _size;
  final ScrollController _scroll = ScrollController();
  BookDetailsCardRoute<dynamic> get _route => widget.route;

  @override
  void initState() {
    super.initState();
    FrameWatch.opening('book details');
    _route.animation!.addStatusListener(_onStatus);
  }

  // Scrolled down, the cover is above the card: it rolls back into view
  // while the card shrinks, so there is something to fly home.
  void _onStatus(AnimationStatus status) {
    if (status != AnimationStatus.reverse || _route.origin == null || _route._turnsTo != null || _route.still) return;
    if (!_scroll.hasClients || _scroll.offset <= 0) return;
    _scroll.animateTo(0, duration: const Duration(milliseconds: 180), curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _route.animation!.removeStatusListener(_onStatus);
    _scroll.dispose();
    super.dispose();
  }

  Widget _content(BuildContext context, Size size, EdgeInsets inset) {
    final cs = Theme.of(context).colorScheme;
    final route = _route;
    final showClose = route.workspace || route.front != null || PhoneSideways.onComputer;
    Widget details = BookDetailsCardScope(
      route: route,
      width: size.width,
      topInset: inset.top,
      child: ModalSurface(
        desktop: route.workspace,
        closeButton: showClose,
        framed: true,
        child: CoverGridScope(child: Builder(builder: (ctx) => route.builder(ctx, _scroll))),
      ),
    );
    if (!route.workspace) {
      final behavior = ScrollConfiguration.of(context);
      details = ScrollConfiguration(
        behavior: behavior.copyWith(
          physics: _PullToClosePhysics(
            pull: (d) => route._pull(d, size.height),
            letGo: route._letGo,
            parent: behavior.getScrollPhysics(context),
          ),
        ),
        child: details,
      );
    }
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        padding: EdgeInsets.only(left: inset.left, right: inset.right, bottom: inset.bottom),
        viewPadding: EdgeInsets.only(left: inset.left, right: inset.right, bottom: inset.bottom),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Stack(
          key: route._contentKey,
          fit: StackFit.expand,
          children: [
            details,
            // A swipe in from the left edge closes it, as going back does on
            // iOS. Only from the edge, so a sideways swipe on what is on the
            // card still does what it does there.
            if (!route.workspace)
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: _edge + inset.left,
                child: GestureDetector(
                  key: const ValueKey('details-edge-swipe'),
                  behavior: HitTestBehavior.translucent,
                  onHorizontalDragUpdate: (d) => route._pull(d.primaryDelta ?? 0, size.width * 1.1),
                  onHorizontalDragEnd: (d) => route._letGo(d.velocity.pixelsPerSecond.dx),
                  onHorizontalDragCancel: () => route._letGo(0),
                ),
              ),
            if (showClose)
              Positioned(
                top: 8 + inset.top,
                right: 8 + inset.right,
                child: Material(
                  color: cs.surfaceContainerHighest.withValues(alpha: 0.85),
                  shape: const CircleBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: IconButton(
                    key: const ValueKey('book-card-close'),
                    visualDensity: VisualDensity.compact,
                    tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                    icon: Icon(Icons.close_rounded, size: 20, color: cs.onSurfaceVariant),
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Fully open on a phone its corners are square, as the full player's are.
  /// The screen rounds them itself, and rounded here they showed as cut
  /// corners in the recent apps view.
  bool _open(double t) => !_route.workspace && t >= 1;

  Rect? _landing() {
    final landing = _route._landingKey.currentContext?.findRenderObject();
    final content = _route._contentKey.currentContext?.findRenderObject();
    if (landing is! RenderBox || content is! RenderBox || !landing.attached || !landing.hasSize) return null;
    return landing.localToGlobal(Offset.zero, ancestor: content) & landing.size;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final screen = MediaQuery.sizeOf(context);
    final route = _route;
    // Turning into a card that is growing, it stays laid out as it was.
    final slotSize = _size = route._turnsTo != null && _size != null ? _size! : route._place(context).size;
    // Open on a phone it fills the screen, so what is on it keeps clear of
    // the status bar, and of the camera on its side.
    final EdgeInsets inset;
    if (route.workspace) {
      inset = EdgeInsets.zero;
    } else if (PhoneSideways.of(context)) {
      inset = PhoneSideways.covered(MediaQuery.paddingOf(context));
    } else {
      inset = MediaQuery.paddingOf(context);
    }
    final radius = route.workspace ? 20.0 : ScreenCorner.of(context);
    final content = RepaintBoundary(key: route._bodyKey, child: _content(context, slotSize, inset));

    // Frosted like the workspace's other pop-ups when that look is on.
    final frosted = route.workspace && WindowBackdrop.frost.value;
    Widget card(Widget inside, double radius, {bool edge = true}) => DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: frosted ? null : Theme.of(context).scaffoldBackgroundColor,
      ),
      position: DecorationPosition.background,
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: edge ? Border.all(color: cs.outlineVariant.withValues(alpha: 0.4)) : null,
        ),
        child: frosted
            ? FrostedPanel(
                fill: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(radius),
                child: inside,
              )
            : ClipRRect(borderRadius: BorderRadius.circular(radius), child: inside),
      ),
    );

    final built = AnimatedBuilder(
      animation: route.animation!,
      child: content,
      builder: (context, child) {
        final t = route.shown;
        final place = route._place(context);
        final slot = place.topLeft & slotSize;
        final List<Widget> layers;
        final front = route.face;
        if (front != null) {
          final angle = (t - 1) * math.pi;
          // Edge on it is the player card's size, and it grows to its own as
          // it comes round, or shrinks the other way.
          final grown = route._grownAt(t);
          final shape = grown == 1 ? slot : Rect.lerp(route._faceAt(context), slot, grown)!;
          final scale = math.max(shape.width / slot.width, shape.height / slot.height);
          final corner = _open(math.min(grown, t)) ? 0.0 : lerpDouble(front.faceRadius, radius, grown)!;
          layers = [
            Positioned.fromRect(
              rect: shape,
              child: IgnorePointer(
                ignoring: t < 0.5,
                child: CustomPaint(
                  painter: t < 0.5 || t == 1
                      ? null
                      : _CardBodyPainter(angle: angle, color: front.edgeColor, radius: corner),
                  child: Transform(
                    alignment: Alignment.center,
                    transform: t == 1
                        ? Matrix4.identity()
                        : cardTurnMatrix(angle, shape.width, z: -cardThickness(angle, shape.width) / 2),
                    child: Opacity(
                      opacity: t < 0.5 ? 0 : 1,
                      child: shadedFace(
                        angle: angle,
                        color: front.edgeColor,
                        radius: corner,
                        child: card(
                          OverflowBox(
                            minWidth: slotSize.width,
                            maxWidth: slotSize.width,
                            minHeight: slotSize.height,
                            maxHeight: slotSize.height,
                            alignment: Alignment.topCenter,
                            child: Transform.scale(scale: scale, alignment: Alignment.topCenter, child: child),
                          ),
                          corner,
                          edge: route.workspace || grown < 1,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ];
        } else {
          final origin = route.origin;
          final from = origin?.rect ?? route.from;
          final t = from == null ? route.shown : route._travelled;
          // Only the cover lands. What is around it is gone by then.
          final around = from == null ? 1.0 : (t * 9).clamp(0.0, 1.0);
          // Opened from something too big to grow out of, it rises into place.
          final shape = from == null
              ? slot.shift(Offset(0, (screen.height - slot.top) * (1 - t)))
              : Rect.lerp(from, slot, t)!;
          final scale = math.max(shape.width / slot.width, shape.height / slot.height);
          final corner = _open(t) ? 0.0 : lerpDouble(from == null ? radius : origin?.radius ?? 12, radius, t)!;
          layers = [
            Positioned.fromRect(
              rect: shape,
              child: Opacity(
                opacity: around,
                child: card(
                  OverflowBox(
                    minWidth: slot.width,
                    maxWidth: slot.width,
                    minHeight: slot.height,
                    maxHeight: slot.height,
                    alignment: Alignment.topCenter,
                    child: Transform.scale(scale: scale, alignment: Alignment.topCenter, child: child),
                  ),
                  corner,
                  edge: route.workspace || t < 1,
                ),
              ),
            ),
            if (origin != null && from != null && route._flying)
              Positioned.fromRect(
                rect: shape,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(corner),
                  // The shadow round the tile's covers is part of it, and a
                  // fan's covers lean out past the card's edge on the way.
                  // Only covers scrolled up out of the card stay inside it.
                  clipBehavior: around < 1 || (origin.widget.pile > 0 && _fanInCard) ? Clip.none : Clip.antiAlias,
                  child: Stack(clipBehavior: Clip.none, children: _flights(origin, from, slot, shape, t)),
                ),
              ),
          ];
        }
        final leaving = Curves.easeInCubic.transform(route._leaving);
        return Transform(
          origin: slot.center,
          transform: leaving == 0 ? Matrix4.identity() : cardTurnMatrix(leaving * math.pi / 2, slot.width),
          child: Stack(fit: StackFit.expand, children: layers),
        );
      },
    );
    return route.workspace ? DesktopWheelScrollRegion(behavior: HitTestBehavior.translucent, child: built) : built;
  }

  /// What flies between the tile and the card.
  List<Widget> _flights(CoverOriginState origin, Rect from, Rect slot, Rect shape, double t) {
    if (_route._tileBack == 1) {
      return [
        Positioned.fromRect(
          rect: from.shift(-shape.topLeft),
          child: IgnorePointer(
            child: origin.widget.pile > 0
                ? origin.tile
                : ClipRRect(borderRadius: BorderRadius.circular(origin.radius), child: origin.tile),
          ),
        ),
      ];
    }
    if (origin.widget.pile > 0 && _route._fan.isNotEmpty) return _fanOut(origin, from, slot, shape, t);
    if (origin.widget.cover != null && (_landing() ?? _lastLanding) != null) {
      return [_flight(origin, from, slot, shape, t)];
    }
    // The card has no place for it, so it spreads over the top and gives way
    // to what is written there.
    final gone = ((t - 0.08) / 0.4).clamp(0.0, 1.0);
    if (gone == 1) return const [];
    return [
      Positioned(
        left: 0,
        top: 0,
        width: shape.width,
        height: shape.width / origin.aspect,
        child: IgnorePointer(
          child: Opacity(
            opacity: 1 - gone,
            child: FittedBox(
              fit: BoxFit.fill,
              child: SizedBox.fromSize(size: origin.size, child: origin.tile),
            ),
          ),
        ),
      ),
    ];
  }

  bool get _fanInCard => _route._fan.values.every((landing) => (landing.last?.top ?? 0) >= 0);

  List<Widget> _fanOut(CoverOriginState origin, Rect from, Rect slot, Rect shape, double t) {
    final content = _route._contentKey.currentContext?.findRenderObject();
    final places = _route._fan.keys.toList()..sort();
    final pieces = <Widget>[];
    final tops = places.length - 1;
    // The front of the pile opens to the top of the fan, and each cover under
    // it comes out from one step further down.
    for (final (i, place) in places.indexed) {
      final landing = _route._fan[place]!;
      final box = landing.key.currentContext?.findRenderObject();
      if (box is RenderBox && content is RenderBox && box.attached && box.hasSize) {
        landing.last = box.localToGlobal(Offset.zero, ancestor: content) & box.size;
      }
      final to = landing.last?.shift(slot.topLeft);
      if (to == null) continue;
      final start = origin._inPile(tops - i, from);
      final rect = Rect.lerp(start, to, t)!.shift(-shape.topLeft);
      final lean = ((to.center.dx - slot.center.dx) / slot.width).clamp(-0.5, 0.5);
      pieces.add(
        Positioned.fromRect(
          rect: rect,
          child: Transform.rotate(
            angle: lean * 0.9 * math.sin(math.pi * t),
            child: FittedBox(
              fit: BoxFit.fill,
              child: SizedBox.fromSize(size: to.size, child: landing.child),
            ),
          ),
        ),
      );
    }
    // Only once the covers are back in their pile does the tile itself show,
    // right over them, so no cover is ever seen in two places.
    final tile = _route._tileBack;
    return [
      for (final piece in pieces) piece,
      if (tile > 0)
        Positioned.fromRect(
          rect: from.shift(-shape.topLeft),
          child: IgnorePointer(
            child: Opacity(opacity: tile, child: origin.tile),
          ),
        ),
    ];
  }

  Rect? _lastLanding;

  Widget _flight(CoverOriginState origin, Rect from, Rect slot, Rect shape, double t) {
    final landing = _landing();
    if (landing != null) _lastLanding = landing;
    final last = _lastLanding;
    // Scrolled so far down that the cover's place isn't built: just above.
    final to = landing ?? (last == null ? null : Rect.fromLTWH(last.left, -last.height, last.width, last.height));
    final rect = (to == null ? from : Rect.lerp(from, to.shift(slot.topLeft), t)!).shift(-shape.topLeft);
    final landed = origin.widget.round && to != null ? to.shortestSide / 2 : 12.0;
    final corner = BorderRadius.circular(lerpDouble(origin.radius, landed, t)!);
    Widget asTile(Widget w) => FittedBox(
      fit: BoxFit.fill,
      child: SizedBox.fromSize(size: origin.size, child: w),
    );
    final badges = (1 - t * 5).clamp(0.0, 1.0);
    return Positioned.fromRect(
      rect: rect,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: corner,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3 * t),
                blurRadius: 16 * t,
                offset: Offset(0, 4 * t),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: corner,
            child: Material(
              type: MaterialType.transparency,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  asTile(origin.widget.cover!),
                  if (_route.cover != null) _route.cover!,
                  if (badges > 0) Opacity(opacity: badges, child: asTile(origin.tile)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// At the top of the details, dragging further down closes the card instead.
class _PullToClosePhysics extends ScrollPhysics {
  const _PullToClosePhysics({required this.pull, required this.letGo, super.parent});

  final double Function(double delta) pull;
  final bool Function(double downward) letGo;

  @override
  _PullToClosePhysics applyTo(ScrollPhysics? ancestor) =>
      _PullToClosePhysics(pull: pull, letGo: letGo, parent: buildParent(ancestor));

  @override
  bool shouldAcceptUserOffset(ScrollMetrics position) =>
      position.axis == Axis.vertical || super.shouldAcceptUserOffset(position);

  @override
  double applyPhysicsToUserOffset(ScrollMetrics position, double offset) {
    if (position.axis != Axis.vertical || position.pixels > position.minScrollExtent) {
      return super.applyPhysicsToUserOffset(position, offset);
    }
    final left = pull(offset);
    return left == 0 ? 0 : super.applyPhysicsToUserOffset(position, left);
  }

  @override
  Simulation? createBallisticSimulation(ScrollMetrics position, double velocity) {
    if (position.axis == Axis.vertical && letGo(-velocity)) return null;
    return super.createBallisticSimulation(position, velocity);
  }
}

/// An item's cover at full size, laid over the tile's smaller one while it
/// grows so it lands sharp and with the card's own corners.
Widget? fullSizeCover(LibraryProvider lib, String itemId, {required bool square}) {
  final url = lib.getCoverUrl(itemId, width: 800);
  if (url == null) return null;
  final fit = square ? BoxFit.contain : BoxFit.cover;
  if (isLocalFilePath(url)) {
    return Image.file(File(url), fit: fit, errorBuilder: (_, __, ___) => const SizedBox.shrink());
  }
  return CachedNetworkImage(
    imageRenderMethodForWeb: ImageRenderMethodForWeb.HttpGet,
    imageUrl: url,
    fit: fit,
    httpHeaders: lib.mediaHeaders,
    fadeInDuration: const Duration(milliseconds: 150),
    placeholder: (_, __) => const SizedBox.shrink(),
    errorWidget: (_, __, ___) => const SizedBox.shrink(),
  );
}
