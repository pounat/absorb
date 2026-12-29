import 'package:flutter/material.dart';

import '../main.dart' show einkModeNotifier;
import '../utils/phone_sideways.dart';
import 'expressive.dart';
import 'reduce_motion.dart';

/// The tabs on a phone turned on its side, standing at its charger end: the
/// same bar as on the phone held upright, with only what is on it turned.
class SideTabs extends StatelessWidget {
  const SideTabs({
    super.key,
    required this.height,
    required this.selectedIndex,
    required this.destinations,
    required this.onSelected,
    required this.onLongPress,
  });

  final double height;
  final int selectedIndex;
  final List<NavigationDestination> destinations;
  final ValueChanged<int> onSelected;
  final ValueChanged<int> onLongPress;

  static const _ends = 8.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final barTheme = theme.navigationBarTheme;
    final eink = einkModeNotifier.value;
    final count = destinations.length;
    final chargerOnLeft = PhoneSideways.tabsOnLeft;
    final order = [for (var i = 0; i < count; i++) chargerOnLeft ? i : count - 1 - i];
    final pillColor = barTheme.indicatorColor ?? cs.secondaryContainer;

    final slot = (height - _ends * 2) / count;
    // Six tabs on a small phone stand closer together.
    final icon = slot < 56 ? 28.0 : 32.0;
    final gap = slot < 56 ? 1.0 : 4.0;
    final textScaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.15);
    // The label under it puts the icon above the middle of its place.
    final up = (gap + textScaler.scale(16)) / 2;
    final pill = Size(56, icon);

    final tabs = Column(
      children: [
        for (final i in order) Expanded(child: _tab(context, i, icon, gap, textScaler)),
      ],
    );
    return Material(
      color: eink ? cs.surface : cs.surfaceContainerHigh.withValues(alpha: 0.94),
      elevation: eink ? 0 : 6,
      shadowColor: Colors.black,
      clipBehavior: Clip.antiAlias,
      shape: StadiumBorder(
        side: BorderSide(color: eink ? cs.onSurface : cs.outlineVariant.withValues(alpha: 0.35)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: _ends),
        child: expressiveNotifier.value && !eink
            ? Stack(fit: StackFit.expand, children: [
                Transform.translate(
                  offset: Offset(0, -up),
                  child: RotatedBox(
                    quarterTurns: chargerOnLeft ? 1 : 3,
                    child: MediaQuery.removePadding(
                      context: context,
                      removeLeft: true,
                      removeRight: true,
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: ExpressiveNavHighlight(
                          selectedIndex: selectedIndex,
                          count: count,
                          centerY: 32,
                          pillSize: pill.flipped,
                          background: Colors.transparent,
                          pillColor: pillColor,
                          shapeColor: cs.primary.withValues(alpha: 0.5),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                  ),
                ),
                tabs,
              ])
            : Stack(fit: StackFit.expand, children: [
                AnimatedAlign(
                  duration: eink || MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : paced(const Duration(milliseconds: 260)),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment(0, count < 2 ? 0 : order.indexOf(selectedIndex) * 2 / (count - 1) - 1),
                  child: FractionallySizedBox(
                    heightFactor: 1 / count,
                    child: Center(
                      child: Transform.translate(
                        offset: Offset(0, -up),
                        child: Container(
                          width: pill.width,
                          height: pill.height,
                          decoration: ShapeDecoration(color: pillColor, shape: const StadiumBorder()),
                        ),
                      ),
                    ),
                  ),
                ),
                tabs,
              ]),
      ),
    );
  }

  Widget _tab(BuildContext context, int i, double icon, double gap, TextScaler textScaler) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final d = destinations[i];
    final selected = i == selectedIndex;
    final iconTheme = theme.navigationBarTheme.iconTheme?.resolve({if (selected) WidgetState.selected}) ??
        IconThemeData(size: 24, color: selected ? cs.primary : cs.onSurfaceVariant);
    final labelStyle = theme.navigationBarTheme.labelTextStyle?.resolve({if (selected) WidgetState.selected}) ??
        theme.textTheme.labelMedium?.copyWith(
          color: selected ? cs.onSurface : cs.onSurfaceVariant,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        );
    return Semantics(
      button: true,
      selected: selected,
      label: d.label,
      child: GestureDetector(
        key: ValueKey('side-tab-$i'),
        behavior: HitTestBehavior.opaque,
        onTap: () => onSelected(i),
        onLongPress: () => onLongPress(i),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: icon,
              child: Center(
                child: IconTheme.merge(data: iconTheme, child: selected ? (d.selectedIcon ?? d.icon) : d.icon),
              ),
            ),
            SizedBox(height: gap),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ExcludeSemantics(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(d.label, maxLines: 1, softWrap: false, textScaler: textScaler, style: labelStyle),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
