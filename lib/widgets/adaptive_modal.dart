import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import '../services/window_backdrop.dart';
import '../utils/desktop_workspace.dart';
import 'desktop_wheel_scroll_region.dart';
import 'glass_look.dart';
import 'reduce_motion.dart';
import 'tonal_book_theme.dart';

/// Opens a bottom sheet. It is [showModalBottomSheet] with the same options,
/// and every sheet in the app goes through it so the iOS glass look can
/// change them all in one place: with that look on, a sheet slides up the
/// way iOS sheets do, and one that would have been a solid color is a
/// floating glass panel too.
///
/// A sheet opened with a clear background draws its own surface, so it is
/// left alone unless [glass] says the panel may go round all of it. One that
/// fills the screen behind its content, such as a full-height draggable
/// sheet, wraps the content itself in a [GlassSheetFrame] instead.
///
/// On Windows with a window material on, a sheet that would have been a
/// solid color is frosted over what is behind it.
Future<T?> showAppSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color? backgroundColor,
  String? barrierLabel,
  double? elevation,
  ShapeBorder? shape,
  Clip? clipBehavior,
  BoxConstraints? constraints,
  Color? barrierColor,
  bool isScrollControlled = false,
  bool useRootNavigator = false,
  bool isDismissible = true,
  bool enableDrag = true,
  bool? showDragHandle,
  bool useSafeArea = false,
  RouteSettings? routeSettings,
  AnimationController? transitionAnimationController,
  Offset? anchorPoint,
  AnimationStyle? sheetAnimationStyle,
  bool glass = false,
}) {
  final motion = MediaQuery.disableAnimationsOf(context)
      ? AnimationStyle.noAnimation
      : pacedStyle(
          sheetAnimationStyle ?? (glassLook && transitionAnimationController == null ? glassSheetMotion : null),
          enter: const Duration(milliseconds: 250),
          exit: const Duration(milliseconds: 200),
        );
  final solid = backgroundColor == null || backgroundColor.a > 0;
  // Opened from a player card under the Tonal background, the sheet wears
  // that card's book color, which is not always the playing book's.
  final cover = PopupCover.of(context);
  if (_frosted(context) && solid) {
    final theme = PopupCover.themeFor(context);
    final sheetTheme = theme.bottomSheetTheme;
    final outline = shape ?? sheetTheme.shape;
    return showModalBottomSheet<T>(
      context: context,
      builder: (ctx) => PopupCover.wrap(
        cover,
        FrostedPanel(
          fill: backgroundColor ??
              sheetTheme.backgroundColor ??
              theme.colorScheme.surfaceContainerLow,
          borderRadius: outline is RoundedRectangleBorder
              ? outline.borderRadius.resolve(Directionality.of(ctx))
              : const BorderRadius.vertical(top: Radius.circular(24)),
          handle: showDragHandle ?? sheetTheme.showDragHandle ?? false,
          child: Builder(builder: builder),
        ),
      ),
      backgroundColor: Colors.transparent,
      barrierLabel: barrierLabel,
      elevation: 0,
      constraints: constraints,
      barrierColor: barrierColor ?? Colors.black.withValues(alpha: 0.3),
      isScrollControlled: isScrollControlled,
      useRootNavigator: useRootNavigator,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      showDragHandle: false,
      useSafeArea: useSafeArea,
      routeSettings: routeSettings,
      transitionAnimationController: transitionAnimationController,
      anchorPoint: anchorPoint,
      sheetAnimationStyle: motion,
    );
  }
  if (!glassLook || !(glass || solid)) {
    return showModalBottomSheet<T>(
      context: context,
      builder: cover == null ? builder : (ctx) => PopupCover.wrap(cover, Builder(builder: builder)),
      backgroundColor: backgroundColor ??
          (cover == null ? null : PopupCover.themeFor(context).bottomSheetTheme.backgroundColor),
      barrierLabel: barrierLabel,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      barrierColor: barrierColor,
      isScrollControlled: isScrollControlled,
      useRootNavigator: useRootNavigator,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      showDragHandle: showDragHandle,
      useSafeArea: useSafeArea,
      routeSettings: routeSettings,
      transitionAnimationController: transitionAnimationController,
      anchorPoint: anchorPoint,
      sheetAnimationStyle: motion,
    );
  }
  final handle = showDragHandle ??
      Theme.of(context).bottomSheetTheme.showDragHandle ??
      false;
  return showModalBottomSheet<T>(
    context: context,
    builder: (ctx) => PopupCover.wrap(
      cover,
      GlassSheetFrame(fill: backgroundColor, handle: handle, child: Builder(builder: builder)),
    ),
    backgroundColor: Colors.transparent,
    barrierLabel: barrierLabel,
    elevation: 0,
    constraints: constraints,
    barrierColor: barrierColor ?? Colors.black.withValues(alpha: 0.3),
    isScrollControlled: isScrollControlled,
    useRootNavigator: useRootNavigator,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    showDragHandle: false,
    useSafeArea: useSafeArea,
    routeSettings: routeSettings,
    transitionAnimationController: transitionAnimationController,
    anchorPoint: anchorPoint,
    sheetAnimationStyle: motion,
  );
}

/// A dialog, menu or sheet surface while a window material is on: what is
/// behind it blurred and tinted with [fill], in place of a solid panel.
/// Content that paints the theme's sheet color finds it clear here.
class FrostedPanel extends StatelessWidget {
  const FrostedPanel({
    super.key,
    required this.fill,
    this.borderRadius = BorderRadius.zero,
    this.handle = false,
    required this.child,
  });

  final Color fill;
  final BorderRadius borderRadius;
  final bool handle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 28, sigmaY: 28),
        child: ColoredBox(
          color: fill.withValues(alpha: dark ? 0.62 : 0.72),
          child: Theme(
            data: theme.copyWith(
              bottomSheetTheme: theme.bottomSheetTheme.copyWith(
                backgroundColor: Colors.transparent,
              ),
            ),
            child: GlassSheetScope(
              child: Material(
                type: MaterialType.transparency,
                child: !handle
                    ? child
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            height: 36,
                            child: Center(
                              child: Container(
                                width: 32,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.onSurfaceVariant
                                      .withValues(alpha: 0.4),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ),
                          ),
                          Flexible(child: child),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Pop-ups opened from inside this stay solid with the frosted window look
/// on. Over a page of a book, its words showing through would be hard to
/// read past.
class SolidPopups extends InheritedWidget {
  const SolidPopups({super.key, required super.child});

  static bool of(BuildContext context) => context.getInheritedWidgetOfExactType<SolidPopups>() != null;

  @override
  bool updateShouldNotify(SolidPopups oldWidget) => false;
}

bool _frosted(BuildContext context) => WindowBackdrop.frost.value && !SolidPopups.of(context);

/// A fill that sheet content paints over its own surface. In a frosted
/// desktop dialog it is thinned to [keep] of its strength, so the frost
/// shows through it.
Color sheetFill(BuildContext context, Color color, {double keep = 0}) =>
    GlassSheetScope.of(context) && ModalSurface.isDesktopOf(context)
        ? color.withValues(alpha: color.a * keep)
        : color;

enum DialogWidthClass {
  action(480),
  content(720);

  const DialogWidthClass(this.width);
  final double width;
}

/// Where the mouse last pressed, so a menu can open beside the click instead
/// of across the window from it. The app shell notes every press on desktop.
abstract final class DesktopPointer {
  static Offset? _position;
  static DateTime? _at;

  static void notePress(Offset position) {
    _position = position;
    _at = DateTime.now();
  }

  /// The press that just opened something. Null when the last one was long
  /// enough ago that the keyboard more likely did.
  static Offset? get recentPress {
    final at = _at;
    if (at == null || DateTime.now().difference(at) > const Duration(seconds: 4)) return null;
    return _position;
  }
}

/// Marks which surface a modal's content is rendered in so shared content can
/// adapt (hide drag handles, square off sheet corners) without new params.
class ModalSurface extends InheritedWidget {
  const ModalSurface({
    super.key,
    required this.desktop,
    this.closeButton = false,
    this.framed = false,
    required super.child,
  });

  final bool desktop;

  /// What is around the content already rounds it, on a phone too.
  final bool framed;

  /// The dialog's close button sits on the content's top right corner, so a
  /// header there leaves room for it. See [SheetHeader].
  final bool closeButton;

  static bool isDesktopOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ModalSurface>()?.desktop ??
      false;

  static bool isFramed(BuildContext context) {
    final surface = context.dependOnInheritedWidgetOfExactType<ModalSurface>();
    return surface != null && (surface.desktop || surface.framed);
  }

  static bool hasCloseButton(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ModalSurface>()?.closeButton ??
      false;

  @override
  bool updateShouldNotify(ModalSurface oldWidget) =>
      oldWidget.desktop != desktop || oldWidget.closeButton != closeButton || oldWidget.framed != framed;
}

/// A sheet's drag handle and the space around it. A desktop dialog has
/// nothing to drag, so it is left out there.
class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      ModalSurface.isDesktopOf(context) ? const SizedBox.shrink() : child;
}

/// The top line of a sheet. On a desktop dialog it lines up with the close
/// button and stops short of it; on a phone it is just [child].
class SheetHeader extends StatelessWidget {
  const SheetHeader({
    super.key,
    this.above = 0,
    this.centered = false,
    required this.child,
  });

  /// Space the sheet already leaves over this line.
  final double above;

  /// For a title in the middle: leaves the same room on both sides.
  final bool centered;
  final Widget child;

  static const _room = 36.0;

  @override
  Widget build(BuildContext context) {
    if (!ModalSurface.hasCloseButton(context)) return child;
    return Padding(
      padding: EdgeInsets.only(left: centered ? _room : 0, right: _room),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: math.max(0, 56 - above * 2)),
        child: Align(
          alignment: centered ? Alignment.center : Alignment.centerLeft,
          heightFactor: 1,
          child: child,
        ),
      ),
    );
  }
}

/// Corners for a sheet that draws its own surface: rounded at the top on a
/// phone, square in a desktop dialog, which rounds itself.
BorderRadius sheetCorners(BuildContext context) => ModalSurface.isFramed(context)
    ? BorderRadius.zero
    : const BorderRadius.vertical(top: Radius.circular(24));

/// Keeps sheet-style content draggable on mobile while giving it a finite,
/// conventional dialog height on desktop. The same builder and scroll
/// controller work in both surfaces.
class AdaptiveDraggableScrollableSheet extends StatelessWidget {
  const AdaptiveDraggableScrollableSheet({
    super.key,
    required this.builder,
    this.initialChildSize = 0.5,
    this.minChildSize = 0.25,
    this.maxChildSize = 1.0,
    this.expand = true,
    this.desktopHeightFraction = 0.76,
    this.desktopMaxHeight = 720,
  });

  final ScrollableWidgetBuilder builder;
  final double initialChildSize;
  final double minChildSize;
  final double maxChildSize;
  final bool expand;
  final double desktopHeightFraction;
  final double desktopMaxHeight;

  @override
  Widget build(BuildContext context) {
    if (ModalSurface.isDesktopOf(context)) {
      final availableHeight =
          MediaQuery.sizeOf(context).height * desktopHeightFraction;
      final height = availableHeight < desktopMaxHeight
          ? availableHeight
          : desktopMaxHeight;
      return SizedBox(
        height: height,
        child: _SheetDialogScrollHost(builder: builder),
      );
    }

    return DraggableScrollableSheet(
      initialChildSize: initialChildSize,
      minChildSize: minChildSize,
      maxChildSize: maxChildSize,
      expand: expand,
      builder: builder,
    );
  }
}

/// Scrollable browse/detail surface: draggable bottom sheet on mobile,
/// centered dialog on the desktop workspace. The builder's ScrollController
/// comes from the DraggableScrollableSheet on mobile and a dialog-owned
/// controller on desktop, so existing sheet bodies work unchanged.
Future<T?> showAdaptiveSheetDialog<T>({
  required BuildContext context,
  required Widget Function(BuildContext, ScrollController) builder,
  DialogWidthClass widthClass = DialogWidthClass.content,
  double desktopMaxHeightFraction = 0.85,
  bool desktopCloseButton = true,
  double initialChildSize = 0.7,
  double minChildSize = 0.5,
  double maxChildSize = 1.0,
  bool snap = false,
  bool expand = false,
  bool useSafeArea = true,
  Color? backgroundColor,
  bool isDismissible = true,
  bool showDragHandle = false,
}) {
  if (isDesktopWorkspace(context)) {
    return showDesktopSheetDialog<T>(
      context: context,
      builder: builder,
      maxWidth: widthClass.width,
      maxHeightFraction: desktopMaxHeightFraction,
      closeButton: desktopCloseButton,
      backgroundColor: backgroundColor,
      isDismissible: isDismissible,
    );
  }
  // The draggable sheet fills the screen behind its content, so the glass
  // panel goes round the content itself.
  final glass = glassLook;
  final handle = showDragHandle;
  return showAppSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: useSafeArea,
    backgroundColor: glass ? Colors.transparent : backgroundColor,
    elevation: glass ? 0 : null,
    barrierColor: glass ? Colors.black.withValues(alpha: 0.3) : null,
    isDismissible: isDismissible,
    showDragHandle: glass ? false : showDragHandle,
    builder: (ctx) => DraggableScrollableSheet(
      expand: expand,
      initialChildSize: initialChildSize,
      minChildSize: minChildSize,
      maxChildSize: maxChildSize,
      snap: snap,
      builder: (c, sc) {
        if (!glass) return ModalSurface(desktop: false, child: builder(c, sc));
        return GlassSheetFrame(
          fill: backgroundColor,
          handle: handle,
          child: ModalSurface(desktop: false, child: Builder(builder: (inner) => builder(inner, sc))),
        );
      },
    ),
  );
}

/// Intrinsic-height action menu / picker: plain bottom sheet on mobile. On
/// the desktop workspace it is a small panel that opens where the mouse
/// clicked, or in the middle of the window when the keyboard opened it. Set
/// [desktopScrollWrap] false when the content manages its own scrolling.
Future<T?> showAdaptiveActionMenu<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  double desktopWidth = 480,
  double desktopMaxHeightFraction = 0.85,
  bool desktopScrollWrap = true,
  bool isScrollControlled = false,
  bool useSafeArea = false,
  Color? backgroundColor,
  ShapeBorder? shape,
  bool isDismissible = true,
  bool showDragHandle = false,
  BoxConstraints? constraints,
  Color? barrierColor,
}) {
  if (isDesktopWorkspace(context)) {
    final anchor = DesktopPointer.recentPress;
    return showDesktopModalDialog<T>(
      context: context,
      anchor: anchor,
      maxWidth: anchor == null ? desktopWidth : math.min(desktopWidth, 380),
      maxHeightFraction: desktopMaxHeightFraction,
      closeButton: false,
      backgroundColor: backgroundColor,
      isDismissible: isDismissible,
      builder: desktopScrollWrap
          ? (ctx) => SingleChildScrollView(child: Builder(builder: builder))
          : builder,
    );
  }
  return showAppSheet<T>(
    context: context,
    glass: true,
    isScrollControlled: isScrollControlled,
    useSafeArea: useSafeArea,
    backgroundColor: backgroundColor,
    shape: shape,
    isDismissible: isDismissible,
    showDragHandle: showDragHandle,
    constraints: constraints,
    barrierColor: barrierColor,
    builder: (ctx) => ModalSurface(desktop: false, child: Builder(builder: builder)),
  );
}

/// Desktop dialog surface for sheet-style builders that expect a
/// ScrollController. Used by the adaptive helpers and showStackableSheet.
Future<T?> showDesktopSheetDialog<T>({
  required BuildContext context,
  required Widget Function(BuildContext, ScrollController) builder,
  double maxWidth = 720,
  double maxHeightFraction = 0.85,
  bool closeButton = true,
  Color? backgroundColor,
  bool isDismissible = true,
  void Function(Route<dynamic>)? onRouteCaptured,
  void Function(Route<dynamic>)? onRouteDisposed,
}) => showDesktopModalDialog<T>(
  context: context,
  maxWidth: maxWidth,
  maxHeightFraction: maxHeightFraction,
  closeButton: closeButton,
  backgroundColor: backgroundColor,
  isDismissible: isDismissible,
  onRouteCaptured: onRouteCaptured,
  onRouteDisposed: onRouteDisposed,
  builder: (ctx) => _SheetDialogScrollHost(builder: builder),
);

/// Centered dialog with the shared desktop modal chrome (matches the
/// settings surfaces). Always presents on the root navigator so it covers
/// the whole window. With an [anchor] it is a menu instead: its corner sits
/// at that point, kept inside the window, with nothing dimmed behind it.
Future<T?> showDesktopModalDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  double maxWidth = 720,
  double maxHeightFraction = 0.85,
  bool closeButton = true,
  Color? backgroundColor,
  bool isDismissible = true,
  Offset? anchor,
  void Function(Route<dynamic>)? onRouteCaptured,
  void Function(Route<dynamic>)? onRouteDisposed,
}) {
  // Opened from a player card under the Tonal background, the dialog wears
  // that card's book color.
  final cover = PopupCover.of(context);
  final cs = PopupCover.themeFor(context).colorScheme;
  // Transparent means "the sheet body paints its own rounded container";
  // inside a clipped dialog that container needs a real backdrop instead.
  final bg = backgroundColor == null || backgroundColor == Colors.transparent
      ? cs.surfaceContainerHigh
      : backgroundColor;
  final shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(anchor == null ? 20 : 16),
    side: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.4)),
  );
  Widget body(BuildContext dialogContext) => ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(dialogContext).height * maxHeightFraction,
        ),
        child: SizedBox(
          width: maxWidth,
          child: _DesktopDialogBody(
            builder: builder,
            closeButton: closeButton,
            onRouteCaptured: onRouteCaptured,
            onRouteDisposed: onRouteDisposed,
          ),
        ),
      );
  // With the frosted look on, the panel is frosted over what is behind it.
  final frosted = _frosted(context);
  Widget surface(BuildContext dialogContext) => frosted
      ? FrostedPanel(fill: bg, child: body(dialogContext))
      : body(dialogContext);
  if (anchor != null) {
    return showDialog<T>(
      context: context,
      useRootNavigator: true,
      barrierDismissible: isDismissible,
      animationStyle: MediaQuery.disableAnimationsOf(context) ? AnimationStyle.noAnimation : null,
      barrierColor: Colors.transparent,
      builder: (dialogContext) => PopupCover.wrap(cover, DesktopWheelScrollRegion(
        child: Stack(
          fit: StackFit.expand,
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: isDismissible
                  ? () => Navigator.of(dialogContext).maybePop()
                  : null,
            ),
            CustomSingleChildLayout(
              delegate: _MenuAtPointLayout(anchor),
              child: Material(
                color: frosted ? Colors.transparent : bg,
                elevation: 12,
                shadowColor: Colors.black,
                clipBehavior: Clip.antiAlias,
                shape: shape,
                child: surface(dialogContext),
              ),
            ),
          ],
        ),
      )),
    );
  }
  return showDialog<T>(
    context: context,
    useRootNavigator: true,
    barrierDismissible: isDismissible,
    animationStyle: MediaQuery.disableAnimationsOf(context) ? AnimationStyle.noAnimation : null,
    barrierColor: frosted ? Colors.black.withValues(alpha: 0.3) : null,
    builder: (dialogContext) => PopupCover.wrap(cover, DesktopWheelScrollRegion(
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: isDismissible
                ? () => Navigator.of(dialogContext).maybePop()
                : null,
          ),
          Dialog(
            backgroundColor: frosted ? Colors.transparent : bg,
            clipBehavior: Clip.antiAlias,
            insetPadding: const EdgeInsets.all(24),
            shape: shape,
            child: surface(dialogContext),
          ),
        ],
      ),
    )),
  );
}

/// Puts a menu's corner at [anchor]: below and to the right of it when there
/// is room, flipped to the left or pushed up when there isn't.
class _MenuAtPointLayout extends SingleChildLayoutDelegate {
  const _MenuAtPointLayout(this.anchor);

  final Offset anchor;

  static const _margin = 12.0;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      BoxConstraints.loose(Size(
        math.max(0, constraints.maxWidth - _margin * 2),
        math.max(0, constraints.maxHeight - _margin * 2),
      ));

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    var x = anchor.dx;
    if (x + childSize.width > size.width - _margin) x = anchor.dx - childSize.width;
    var y = anchor.dy;
    if (y + childSize.height > size.height - _margin) {
      y = size.height - _margin - childSize.height;
    }
    final maxX = math.max(_margin, size.width - _margin - childSize.width);
    final maxY = math.max(_margin, size.height - _margin - childSize.height);
    return Offset(x.clamp(_margin, maxX), y.clamp(_margin, maxY));
  }

  @override
  bool shouldRelayout(_MenuAtPointLayout oldDelegate) => oldDelegate.anchor != anchor;
}

class _SheetDialogScrollHost extends StatefulWidget {
  const _SheetDialogScrollHost({required this.builder});

  final Widget Function(BuildContext, ScrollController) builder;

  @override
  State<_SheetDialogScrollHost> createState() => _SheetDialogScrollHostState();
}

class _SheetDialogScrollHostState extends State<_SheetDialogScrollHost> {
  final _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _controller);
}

class _DesktopDialogBody extends StatefulWidget {
  const _DesktopDialogBody({
    required this.builder,
    required this.closeButton,
    this.onRouteCaptured,
    this.onRouteDisposed,
  });

  final WidgetBuilder builder;
  final bool closeButton;
  final void Function(Route<dynamic>)? onRouteCaptured;
  final void Function(Route<dynamic>)? onRouteDisposed;

  @override
  State<_DesktopDialogBody> createState() => _DesktopDialogBodyState();
}

class _DesktopDialogBodyState extends State<_DesktopDialogBody> {
  Route<dynamic>? _route;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _route = ModalRoute.of(context);
      if (_route != null) widget.onRouteCaptured?.call(_route!);
    });
  }

  @override
  void dispose() {
    if (_route != null) widget.onRouteDisposed?.call(_route!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final content = ModalSurface(
      desktop: true,
      closeButton: widget.closeButton,
      child: Builder(builder: widget.builder),
    );
    if (!widget.closeButton) return content;
    final close = Material(
      color: cs.surfaceContainerHighest.withValues(alpha: 0.85),
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: IconButton(
        key: const ValueKey('desktop-dialog-close-button'),
        visualDensity: VisualDensity.compact,
        tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
        icon: Icon(
          Icons.close_rounded,
          size: 20,
          color: cs.onSurfaceVariant,
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
    );
    return Stack(
      fit: StackFit.passthrough,
      children: [
        content,
        Positioned(top: 8, right: 8, child: close),
      ],
    );
  }
}
