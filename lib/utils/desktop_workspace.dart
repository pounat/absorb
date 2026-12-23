import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'app_platform.dart';

// Low enough that a window snapped to half of a 1440 wide screen keeps the
// workspace layout. Anything narrower is phone shaped.
const double kDesktopWorkspaceBreakpoint = 700;

/// From here up the workspace layout shows however short the window is.
/// Narrower than this, a window too short for the sidebar keeps the
/// sideways layout a turned phone gets, with its tabs down one side.
const double kWorkspaceAnyHeightBreakpoint = 960;
const double kShortWindowHeight = 600;
const double kStandardWorkspaceBreakpoint = 1200;
const double kWideWorkspaceBreakpoint = 1440;

enum WorkspaceLayoutTier { mobile, compact, standard, wide }

WorkspaceLayoutTier workspaceLayoutTierForWidth(double width) {
  if (width < kDesktopWorkspaceBreakpoint) {
    return WorkspaceLayoutTier.mobile;
  }
  if (width < kStandardWorkspaceBreakpoint) {
    return WorkspaceLayoutTier.compact;
  }
  if (width < kWideWorkspaceBreakpoint) {
    return WorkspaceLayoutTier.standard;
  }
  return WorkspaceLayoutTier.wide;
}

WorkspaceLayoutTier workspaceLayoutTierFor(Size window) {
  if (window.width < kWorkspaceAnyHeightBreakpoint && window.height < kShortWindowHeight) {
    return WorkspaceLayoutTier.mobile;
  }
  return workspaceLayoutTierForWidth(window.width);
}

bool usesExtendedDesktopSidebar(WorkspaceLayoutTier tier) =>
    tier == WorkspaceLayoutTier.standard || tier == WorkspaceLayoutTier.wide;

double desktopSidebarWidth(WorkspaceLayoutTier tier) =>
    usesExtendedDesktopSidebar(tier) ? 248 : 72;

/// Registration point for the desktop workspace's content-pane navigator.
/// AppShell registers a resolver on mount; anything that pushes full pages
/// resolves through [contentNavigator] so pages land inside the pane on
/// desktop and on the root navigator everywhere else.
abstract final class DesktopWorkspaceNavigator {
  static NavigatorState? Function()? _resolver;
  static Object? _exitGuardOwner;
  static Future<bool> Function()? _exitGuard;
  static final ValueNotifier<int> _exitGuardChanges = ValueNotifier<int>(0);

  static ValueListenable<int> get exitGuardChanges => _exitGuardChanges;

  static void register(NavigatorState? Function() resolver) =>
      _resolver = resolver;

  static void registerExitGuard(Object owner, Future<bool> Function() guard) {
    _exitGuardOwner = owner;
    _exitGuard = guard;
    notifyExitGuardChanged();
  }

  static void unregisterExitGuard(Object owner) {
    if (!identical(_exitGuardOwner, owner)) return;
    _exitGuardOwner = null;
    _exitGuard = null;
    notifyExitGuardChanged();
  }

  static void notifyExitGuardChanged() => _exitGuardChanges.value++;

  static Future<bool> prepareForPaneReset() =>
      _exitGuard?.call() ?? Future.value(true);

  static void unregister() {
    _resolver = null;
    _exitGuardOwner = null;
    _exitGuard = null;
    notifyExitGuardChanged();
  }
}

class DesktopWorkspaceScope extends InheritedWidget {
  const DesktopWorkspaceScope({
    super.key,
    this.pageColor,
    this.frost = false,
    required super.child,
  });

  /// What the top-level pages paint behind themselves in place of the
  /// theme's page color. Clear while a window material is on, so the pane's
  /// tint and the material show through them.
  final Color? pageColor;

  /// Panels and headers that sit over the page blur what is under them.
  final bool frost;

  static bool frostOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<DesktopWorkspaceScope>()
          ?.frost ??
      false;

  static bool isActive(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DesktopWorkspaceScope>() !=
      null;

  static Color? pageColorOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<DesktopWorkspaceScope>()
      ?.pageColor;

  @override
  bool updateShouldNotify(DesktopWorkspaceScope oldWidget) =>
      oldWidget.pageColor != pageColor || oldWidget.frost != frost;
}

NavigatorState contentNavigator(BuildContext context) =>
    DesktopWorkspaceNavigator._resolver?.call() ??
    Navigator.of(context, rootNavigator: true);

/// Whether the app is showing the desktop web workspace (sidebar shell).
/// Measures the window via the View, not MediaQuery: pages run inside a
/// MediaQuery whose size is overridden to the content pane, which would
/// disagree with the shell's own breakpoint just above it.
bool isDesktopWorkspace(BuildContext context) {
  if (!AppPlatform.lacksPhonePlugins) return false;
  if (DesktopWorkspaceScope.isActive(context)) return true;
  // Subscribe to size changes so callers rebuild on window resize.
  MediaQuery.sizeOf(context);
  final view = View.of(context);
  return workspaceLayoutTierFor(view.physicalSize / view.devicePixelRatio) != WorkspaceLayoutTier.mobile;
}
