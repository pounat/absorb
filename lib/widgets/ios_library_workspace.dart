import 'package:flutter/material.dart';

const double _railWidth = 68;

bool useExpandedIOSWorkspace(
  Size size,
  EdgeInsets padding, {
  required bool isIPhoneDuo,
}) =>
    isIPhoneDuo &&
    size.width - padding.horizontal >= 680 &&
    size.height - padding.vertical >= 440;

/// Keeps the browsing and detail subtrees mounted while the window resizes.
/// A selected book takes over the content area when the two panes no longer fit.
class IOSLibraryWorkspace extends StatelessWidget {
  const IOSLibraryWorkspace({
    super.key,
    required this.expanded,
    required this.showDetails,
    required this.hasSelectedBook,
    required this.navigation,
    required this.browsing,
    required this.details,
  });

  final bool expanded;
  final bool showDetails;
  final bool hasSelectedBook;
  final Widget navigation;
  final Widget browsing;
  final Widget details;

  @override
  Widget build(BuildContext context) {
    final detailCoversBrowsing = !expanded && showDetails && hasSelectedBook;
    final insetSides = expanded || detailCoversBrowsing;
    return SafeArea(
      left: insetSides,
      right: insetSides,
      top: false,
      bottom: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final railWidth = expanded ? _railWidth : 0.0;
          final sidePaneWidth = expanded && showDetails
              ? ((width - railWidth) * 0.45).clamp(300.0, 430.0)
              : 0.0;
          return Stack(
            fit: StackFit.expand,
            children: [
              if (expanded)
                PositionedDirectional(
                  start: 0,
                  width: railWidth,
                  top: 0,
                  bottom: 0,
                  child: navigation,
                ),
              PositionedDirectional(
                key: const ValueKey('browsing'),
                start: railWidth,
                end: sidePaneWidth,
                top: 0,
                bottom: 0,
                child: ExcludeFocus(
                  excluding: detailCoversBrowsing,
                  child: IgnorePointer(
                    ignoring: detailCoversBrowsing,
                    child: ExcludeSemantics(
                      excluding: detailCoversBrowsing,
                      child: _PaneMediaQuery(child: browsing),
                    ),
                  ),
                ),
              ),
              if (showDetails)
                PositionedDirectional(
                  key: const ValueKey('book-details'),
                  end: 0,
                  width: detailCoversBrowsing ? width : sidePaneWidth,
                  top: 0,
                  bottom: 0,
                  child: _PaneMediaQuery(child: details),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _PaneMediaQuery extends StatelessWidget {
  const _PaneMediaQuery({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => MediaQuery(
        // Keep the view's height for insets and floating controls. Only the
        // horizontal space is partitioned by the workspace.
        data: MediaQuery.of(context).copyWith(
          size: Size(constraints.maxWidth, MediaQuery.sizeOf(context).height),
        ),
        child: child,
      ),
    );
  }
}
