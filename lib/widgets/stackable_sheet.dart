import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/library_provider.dart';
import '../services/audio_player_service.dart' show PlayerSettings;
import '../utils/app_platform.dart';
import '../services/web_address.dart';
import '../utils/desktop_workspace.dart';
import 'adaptive_modal.dart';
import 'book_details_card.dart';
import 'books_sheet_shared.dart';
import 'glass_look.dart';
import 'grow_from_origin.dart';
import 'tap_spot.dart';

const int maxSheetDepth = 3;
final List<Route<dynamic>> _activeSheetRoutes = [];

/// Shows a modal bottom sheet that supports stacking.
///
/// Drag to minimum size closes the current sheet only (revealing any sheet below).
/// Back button / barrier tap also closes only the current sheet.
/// Stack is capped at [maxSheetDepth] - opening beyond that evicts the oldest sheet.
/// On the desktop workspace the sheet presents as a centered dialog instead;
/// the stack cap applies across both presentations.
///
/// [address] is the sheet's part of the page address in a browser, such as
/// `book/<id>`, for sheets that can be reached by Back, Forward or a
/// bookmark.
///
/// [card] shows it as a card in a player card's place instead, see
/// [showDetailsCard].
Future<T?> showStackableSheet<T>({
  required BuildContext context,
  required Widget Function(BuildContext, ScrollController) builder,
  double initialChildSize = 0.7,
  double minChildSize = 0.05,
  double maxChildSize = 0.9,
  Color? backgroundColor,
  bool useSafeArea = false,
  bool showHandle = false,
  double desktopWidth = 720,
  String? address,
  bool card = false,
  TurnsOver? front,
  String? coverOf,
  CoverOriginState? grownFrom,
}) {
  if (card && !AppPlatform.isTv) {
    return showDetailsCard<T>(
      context,
      builder: builder,
      handle: showHandle,
      front: front,
      address: address,
      coverOf: coverOf,
      grownFrom: grownFrom,
    );
  }
  _makeRoom(context);

  if (isDesktopWorkspace(context)) {
    return showDesktopSheetDialog<T>(
      context: context,
      builder: (ctx, sc) => CoverGridScope(child: builder(ctx, sc)),
      maxWidth: desktopWidth,
      backgroundColor: backgroundColor,
      onRouteCaptured: (route) => _sheetOpened(route, address),
      onRouteDisposed: _sheetClosed,
    );
  }

  // Opened from a cover or another small thing that was tapped, the sheet
  // grows out of it instead of sliding up from the bottom.
  final origin = growOriginOf(context);
  final growing = ValueNotifier(true);

  // Under the glass look the sheet is a floating glass panel. One growing out
  // of a cover keeps that motion; the rest slide up.
  final glass = glassLook;
  return showAppSheet<T>(
    context: context,
    isScrollControlled: true,
    enableDrag: true,
    useSafeArea: useSafeArea,
    backgroundColor: glass ? Colors.transparent : backgroundColor ?? (showHandle ? null : Colors.transparent),
    elevation: glass ? 0 : null,
    barrierColor: glass ? Colors.black.withValues(alpha: 0.3) : null,
    sheetAnimationStyle: origin != null ? const AnimationStyle() : null,
    // Sheets are capped narrower than a landscape screen; cover grids inside
    // size their columns from the sheet, not the screen.
    builder: (_) => GrowFromOrigin(
      origin: origin,
      active: growing,
      child: CoverGridScope(
        child: _StackableSheet(
          initialChildSize: initialChildSize,
          minChildSize: minChildSize,
          maxChildSize: maxChildSize,
          showHandle: showHandle,
          glass: glass,
          glassFill: backgroundColor,
          // Swiped down, the sheet is already at the bottom of the screen,
          // so it leaves from there instead of shrinking back to the cover.
          onSwipedAway: () => growing.value = false,
          address: address,
          builder: builder,
        ),
      ),
    ),
  );
}

/// Shows details as a card the size of a player card, in its place. It grows
/// out of the picture or the button that was tapped, or is the back of the
/// player card [front].
Future<T?> showDetailsCard<T>(
  BuildContext context, {
  required Widget Function(BuildContext, ScrollController) builder,
  bool handle = false,
  TurnsOver? front,
  String? address,
  String? coverOf,
  CoverOriginState? grownFrom,
}) {
  final origin = front == null ? grownFrom ?? CoverOrigin.within(context) : null;
  final route = BookDetailsCardRoute<T>(
    workspace: isDesktopWorkspace(context),
    still: PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context),
    front: front,
    origin: origin,
    from: front == null && origin == null ? cardSpot(context) : null,
    cover: origin == null || coverOf == null
        ? null
        : fullSizeCover(context.read<LibraryProvider>(), coverOf, square: origin.isSquare),
    onClosed: stackableCardClosed,
    builder: (ctx, sc) => Builder(builder: (ctx) {
      final inner = Builder(builder: (ctx) => builder(ctx, sc));
      return CardContentFade(
        route: BookDetailsCardScope.maybeOf(ctx)!.route,
        child: handle
            ? Padding(
                padding: MediaQuery.paddingOf(ctx).copyWith(top: 0, bottom: 0),
                child: Column(children: [const _CardHandle(), Expanded(child: inner)]),
              )
            : inner,
      );
    }),
  );
  showStackableCard(context, route, address: address);
  return route.popped;
}

/// What a card without a cover to fly grows out of.
Rect? cardSpot(BuildContext context) => growOriginOf(context) ?? TapSpot.of(context);

class _CardHandle extends StatelessWidget {
  const _CardHandle();

  @override
  Widget build(BuildContext context) {
    final top = BookDetailsCardScope.maybeOf(context)?.topInset ?? 0;
    if (ModalSurface.isDesktopOf(context)) return const SizedBox(height: 8);
    return Padding(
      padding: EdgeInsets.only(top: 12 + top, bottom: 12),
      child: Container(
        width: 32,
        height: 4,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

/// Opens [route] as one of the stacked sheets, under the same cap and with
/// the same page address handling.
void showStackableCard(BuildContext context, BookDetailsCardRoute<dynamic> route, {String? address}) {
  _makeRoom(context);
  Navigator.of(context, rootNavigator: true).push(route);
  _sheetOpened(route, address);
}

/// Takes away the sheets under [top], which hides them.
void dropSheetsUnder(Route<dynamic> top) {
  for (final route in [..._activeSheetRoutes]) {
    if (route == top) continue;
    final nav = route.navigator;
    _sheetClosed(route);
    if (nav != null && route.isActive) nav.removeRoute(route);
  }
}

void stackableCardClosed(Route<dynamic> route) => _sheetClosed(route);

void _makeRoom(BuildContext context) {
  FocusManager.instance.primaryFocus?.unfocus();
  // Enforce stack cap: evict the oldest sheet before opening a new one
  if (_activeSheetRoutes.length < maxSheetDepth) return;
  final oldest = _activeSheetRoutes.first;
  try {
    Navigator.of(context, rootNavigator: true).removeRoute(oldest);
  } catch (_) {
    // Route may already be disposed (e.g. rapid navigation)
    _activeSheetRoutes.remove(oldest);
  }
}

void _sheetOpened(Route<dynamic> route, String? address) {
  _activeSheetRoutes.add(route);
  if (address != null) WebAddress.instance.opened(route, address);
}

void _sheetClosed(Route<dynamic> route) {
  _activeSheetRoutes.remove(route);
  WebAddress.instance.closed(route);
}

class _StackableSheet extends StatefulWidget {
  final double initialChildSize;
  final double minChildSize;
  final double maxChildSize;
  final bool showHandle;
  final bool glass;
  final Color? glassFill;
  final VoidCallback? onSwipedAway;
  final String? address;
  final Widget Function(BuildContext, ScrollController) builder;

  const _StackableSheet({
    required this.initialChildSize,
    required this.minChildSize,
    required this.maxChildSize,
    required this.showHandle,
    this.glass = false,
    this.glassFill,
    this.onSwipedAway,
    this.address,
    required this.builder,
  });

  @override
  State<_StackableSheet> createState() => _StackableSheetState();
}

class _StackableSheetState extends State<_StackableSheet> {
  final _controller = DraggableScrollableController();
  bool _dismissed = false;
  Route<dynamic>? _ownRoute;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onSizeChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ownRoute = ModalRoute.of(context);
      if (_ownRoute != null) {
        _sheetOpened(_ownRoute!, widget.address);
      }
    });
  }

  @override
  void dispose() {
    if (_ownRoute != null) _sheetClosed(_ownRoute!);
    _controller.removeListener(_onSizeChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onSizeChanged() {
    if (!_dismissed && _controller.size <= widget.minChildSize) {
      _dismissed = true;
      widget.onSwipedAway?.call();
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      controller: _controller,
      initialChildSize: widget.initialChildSize,
      minChildSize: widget.minChildSize,
      maxChildSize: widget.maxChildSize,
      snap: true,
      expand: false,
      builder: (ctx, scrollController) {
        if (widget.glass) {
          return GlassSheetFrame(
            fill: widget.glassFill,
            handle: widget.showHandle,
            child: Builder(builder: (inner) => widget.builder(inner, scrollController)),
          );
        }
        final content = widget.builder(ctx, scrollController);
        if (widget.showHandle) {
          final cs = Theme.of(context).colorScheme;
          return Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Theme.of(context).bottomSheetTheme.backgroundColor ??
                  cs.surface,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: Column(
              children: [
                const SizedBox(height: 12),
                Center(
                  child: Container(
                    width: 32,
                    height: 4,
                    decoration: BoxDecoration(
                      color: cs.onSurfaceVariant.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(child: content),
              ],
            ),
          );
        }
        return content;
      },
    );
  }
}
