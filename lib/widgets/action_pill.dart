import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../services/player_settings.dart';
import 'book_details_card.dart';

import 'expressive.dart';
import 'tonal_book_theme.dart';

/// One action in an [ActionPillGrid]: a centered icon over a short label.
class ActionPillData {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool enabled;
  final Color? tint;

  /// Shows a spinner in the icon's place. [ActionTileRows] only.
  final bool busy;

  /// How far along it is, filled in behind it. [ActionTileRows] only.
  final double? fill;

  /// Optional hold action, for grids the user can rearrange.
  final VoidCallback? onLongPress;

  /// Which action it is when its label changes, as a switch's does.
  /// [ActionTileRows] only; the label is used without it.
  final Object? id;
  const ActionPillData({
    required this.icon,
    required this.label,
    required this.onTap,
    this.enabled = true,
    this.tint,
    this.busy = false,
    this.fill,
    this.onLongPress,
    this.id,
  });
}

/// Responsive grid of action pills (the book-menu / admin-Users-page style):
/// 3 across normally, dropping to 2 on a narrow screen or a large system font
/// scale, with cell height that tracks the text scale so a 2-line label stays
/// inside its cell instead of overflowing.
class ActionPillGrid extends StatelessWidget {
  final List<ActionPillData> items;
  const ActionPillGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return LayoutBuilder(builder: (ctx, constraints) {
      const gap = 10.0;
      final textScale = MediaQuery.textScalerOf(context).scale(1.0);
      final cols = (constraints.maxWidth < 340 || textScale >= 1.3) ? 2 : 3;
      final cellW = (constraints.maxWidth - gap * (cols - 1)) / cols;
      final cellH = (cols == 2 ? 72.0 : 80.0) * textScale.clamp(1.0, 1.7) + 8;
      return Wrap(spacing: gap, runSpacing: gap, children: [
        for (final it in items)
          SizedBox(width: cellW, height: cellH, child: _ActionPill(data: it, cs: cs)),
      ]);
    });
  }
}

class _ActionPill extends StatelessWidget {
  final ActionPillData data;
  final ColorScheme cs;
  const _ActionPill({required this.data, required this.cs});

  @override
  Widget build(BuildContext context) {
    final iconColor = data.enabled
        ? (data.tint ?? cs.onSurfaceVariant)
        : cs.onSurface.withValues(alpha: 0.24);
    final textColor = data.enabled ? cs.onSurface : cs.onSurface.withValues(alpha: 0.24);
    return GestureDetector(
      onTap: data.onTap,
      onLongPress: data.onLongPress,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        decoration: BoxDecoration(
          color: cs.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cs.onSurface.withValues(alpha: 0.08)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(data.icon, size: 22, color: iconColor),
            const SizedBox(height: 7),
            // Loose Flexible so a long label ellipsises inside the cell at big
            // font scales rather than overflowing it.
            Flexible(child: Text(data.label, textAlign: TextAlign.center, maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: textColor, fontSize: 11, fontWeight: FontWeight.w500, height: 1.15))),
          ],
        ),
      ),
    );
  }
}

/// Actions as tiles in as few rows as their labels allow, for a header with
/// little room to spare. They are joined up in the expressive and glass looks
/// and stand apart without them. An action with a [ActionPillData.tint] is
/// switched on and drawn in it.
///
/// One that comes later opens up in its place as the others move over for
/// it, and one that goes closes up the same way.
class ActionTileRows extends StatefulWidget {
  final List<ActionPillData> items;
  const ActionTileRows({super.key, required this.items});

  static const _side = 4.0;
  static double get _gap => ExpressiveListItem.on ? connectedGap : 8;
  static const _style = TextStyle(fontSize: 11, fontWeight: FontWeight.w500, height: 1.15);

  @override
  State<ActionTileRows> createState() => _ActionTileRowsState();
}

class _ActionTileRowsState extends State<ActionTileRows> with TickerProviderStateMixin {
  static const _moving = Duration(milliseconds: 380);

  // Every tile on show, those on their way out included, in order.
  late List<ActionPillData> _shown = [...widget.items];
  final _amount = <Object, AnimationController>{};

  Object _key(ActionPillData item) => item.id ?? item.label;

  AnimationController _controller(Object key, double value) => _amount[key] ??= AnimationController(
        vsync: this,
        duration: _moving,
        value: value,
      );

  @override
  void initState() {
    super.initState();
    for (final item in _shown) {
      _controller(_key(item), 1);
    }
  }

  bool get _animate {
    if (PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context)) return false;
    // Nothing on a card can be seen moving until it faces this way.
    final route = context.getInheritedWidgetOfExactType<BookDetailsCardScope>()?.route;
    return route == null || !route.unseen;
  }

  @override
  void didUpdateWidget(ActionTileRows old) {
    super.didUpdateWidget(old);
    final animate = _animate;
    final now = {for (final item in widget.items) _key(item)};
    final merged = [...widget.items];
    for (final (i, item) in _shown.indexed) {
      final key = _key(item);
      if (now.contains(key)) continue;
      if (!animate) {
        _amount.remove(key)?.dispose();
        continue;
      }
      // Stays where it was, after what was before it, while it closes up.
      final before = i == 0 ? -1 : merged.indexWhere((m) => _key(m) == _key(_shown[i - 1]));
      merged.insert(before + 1, item);
      final c = _controller(key, 1);
      if (c.status != AnimationStatus.reverse && c.value > 0) {
        c.reverse().whenComplete(() {
          if (!mounted || _amount[key] != c || c.value > 0) return;
          setState(() {
            _shown.removeWhere((s) => _key(s) == key);
            _amount.remove(key)?.dispose();
          });
        });
      }
    }
    for (final item in widget.items) {
      final key = _key(item);
      final c = _controller(key, animate ? 0 : 1);
      if (!animate) {
        c.value = 1;
      } else if (c.status != AnimationStatus.forward && c.value < 1) {
        c.forward();
      }
    }
    _shown = merged;
  }

  @override
  void dispose() {
    for (final c in _amount.values) {
      c.dispose();
    }
    super.dispose();
  }

  /// How many tiles go in each of [rows] for [count] of them, the fuller ones
  /// first.
  static List<int> _split(int count, int rows) => [
        for (var r = 0; r < rows; r++) count ~/ rows + (r < count % rows ? 1 : 0),
      ];

  /// Whether every label fits its tile on three lines with no word broken up.
  bool _fits(BuildContext context, double width, List<int> split, TextStyle style) {
    var at = 0;
    final items = widget.items;
    for (final count in split) {
      final room = (width - ActionTileRows._gap * (count - 1)) / count - ActionTileRows._side * 2;
      for (final item in items.sublist(at, at += count)) {
        final painter = TextPainter(
          text: TextSpan(text: item.label, style: style),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          locale: Localizations.maybeLocaleOf(context),
          maxLines: 3,
        )..layout(maxWidth: math.max(0, room));
        final fits = !painter.didExceedMaxLines && painter.minIntrinsicWidth <= room;
        painter.dispose();
        if (!fits) return false;
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    if (_shown.isEmpty) return const SizedBox.shrink();
    final cs = Theme.of(context).colorScheme;
    final style = DefaultTextStyle.of(context).style.merge(ActionTileRows._style);
    final gap = ActionTileRows._gap;
    return LayoutBuilder(builder: (context, box) {
      final count = widget.items.length;
      final most = (count / 2).ceil();
      var rows = 1;
      while (rows < most && !_fits(context, box.maxWidth, _split(count, rows), style)) {
        rows++;
      }
      final staying = {for (final item in widget.items) _key(item)};
      // The tiles on their way out keep a place in the rows they are in. An
      // old layout fading out keeps its own tiles.
      final shown = [..._shown];
      final split = _split(shown.length, rows);
      final joined = ExpressiveListItem.on;
      Radius corner(bool outside) => Radius.circular(!joined ? 12 : (outside ? 16 : 6));
      final tiles = AnimatedBuilder(
        key: ValueKey(rows),
        animation: Listenable.merge([for (final item in shown) _amount[_key(item)]]),
        builder: (context, _) => LayoutBuilder(builder: (context, box) {
          var at = 0;
          return Column(mainAxisSize: MainAxisSize.min, children: [
            for (final (r, inRow) in split.indexed) ...[
              if (r > 0) SizedBox(height: gap),
              () {
                final row = shown.sublist(at, at += inRow);
                final amounts = [
                  for (final item in row) Curves.easeInOutCubic.transform(_amount[_key(item)]?.value ?? 1),
                ];
                final settled = row.where((item) => staying.contains(_key(item))).length;
                // What each tile's insides are laid out at: their width once
                // everything has moved, so no label wraps on the way.
                final full = settled == 0 ? box.maxWidth : (box.maxWidth - gap * (settled - 1)) / settled;
                final total = amounts.fold(0.0, (a, b) => a + b);
                final gaps = gap * (total - amounts.first);
                final unit = total <= 0 ? 0.0 : math.max(0.0, box.maxWidth - gaps) / total;
                return IntrinsicHeight(
                  child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    for (final (c, item) in row.indexed) ...[
                      if (c > 0) SizedBox(width: gap * amounts[c]),
                      SizedBox(
                        width: unit * amounts[c],
                        child: _tile(
                          cs,
                          item,
                          style,
                          BorderRadiusDirectional.only(
                            topStart: corner(r == 0 && c == 0),
                            topEnd: corner(r == 0 && c == inRow - 1),
                            bottomStart: corner(r == rows - 1 && c == 0),
                            bottomEnd: corner(r == rows - 1 && c == inRow - 1),
                          ),
                          full: full,
                          shown: amounts[c],
                          gone: !staying.contains(_key(item)),
                        ),
                      ),
                    ],
                  ]),
                );
              }(),
            ],
          ]);
        }),
      );
      if (PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context)) return tiles;
      // Going to more or fewer rows, the old ones fade across to the new.
      return AnimatedSize(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: AnimatedSwitcher(duration: const Duration(milliseconds: 220), child: tiles),
      );
    });
  }

  Widget _tile(
    ColorScheme cs,
    ActionPillData item,
    TextStyle style,
    BorderRadiusDirectional corners, {
    required double full,
    required double shown,
    required bool gone,
  }) {
    final tint = item.tint;
    final color = tint == null ? cs.onSurfaceVariant : inkOnCard(context, tint);
    final fill = item.fill;
    // Its icon and words come up once there is room for them.
    final look = ((shown - 0.45) / 0.55).clamp(0.0, 1.0);
    final content = _FixedWidth(
      width: full,
      child: Opacity(
        opacity: look,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: ActionTileRows._side, vertical: 8),
          child: Column(children: [
            SizedBox(
              height: 18,
              child: item.busy
                  ? SizedBox(width: 18, child: AdaptiveSpinner(strokeWidth: 2, color: color))
                  : Icon(item.icon, size: 18, color: color),
            ),
            const SizedBox(height: 4),
            Text(item.label, textAlign: TextAlign.center, style: style.copyWith(color: color)),
          ]),
        ),
      ),
    );
    return IgnorePointer(
      ignoring: gone,
      child: ExpressiveSquish(child: Material(
        color: item.tint?.withValues(alpha: 0.14) ?? cs.onSurface.withValues(alpha: 0.06),
        borderRadius: corners,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: item.enabled ? item.onTap : null,
          onLongPress: item.onLongPress,
          child: fill == null
              ? content
              : Stack(fit: StackFit.passthrough, children: [
                  Positioned.fill(
                    child: FractionallySizedBox(
                      alignment: AlignmentDirectional.centerStart,
                      widthFactor: fill.clamp(0.0, 1.0),
                      child: ColoredBox(color: color.withValues(alpha: 0.18)),
                    ),
                  ),
                  content,
                ]),
        ),
      )),
    );
  }
}

/// Lays [child] out [width] wide whatever room it is given, in the middle of
/// it, and asks it how tall it is at that width too.
class _FixedWidth extends SingleChildRenderObjectWidget {
  const _FixedWidth({required this.width, required super.child});

  final double width;

  @override
  _RenderFixedWidth createRenderObject(BuildContext context) => _RenderFixedWidth(width);

  @override
  void updateRenderObject(BuildContext context, _RenderFixedWidth renderObject) => renderObject.width = width;
}

class _RenderFixedWidth extends RenderProxyBox {
  _RenderFixedWidth(this._width);

  double _width;
  set width(double value) {
    if (value == _width) return;
    _width = value;
    markNeedsLayout();
  }

  double get _dx => (size.width - _width) / 2;

  @override
  double computeMinIntrinsicHeight(double width) => child?.getMinIntrinsicHeight(_width) ?? 0;
  @override
  double computeMaxIntrinsicHeight(double width) => child?.getMaxIntrinsicHeight(_width) ?? 0;

  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    child.layout(
      BoxConstraints(minWidth: _width, maxWidth: _width, minHeight: constraints.minHeight, maxHeight: constraints.maxHeight),
      parentUsesSize: true,
    );
    size = constraints.constrain(Size(constraints.maxWidth.isFinite ? constraints.maxWidth : _width, child.size.height));
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final child = this.child;
    if (child != null) context.paintChild(child, offset + Offset(_dx, 0));
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) => transform.translate(_dx, 0.0);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    final child = this.child;
    if (child == null) return false;
    return result.addWithPaintOffset(
      offset: Offset(_dx, 0),
      position: position,
      hitTest: (result, transformed) => child.hitTest(result, position: transformed),
    );
  }
}
