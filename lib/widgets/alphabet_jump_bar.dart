import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

const _letters = [
  '#', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', //
  'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z',
];

// Accented capitals and the letter they are filed under.
const _folds = {
  'ÀÁÂÃÄÅĀĂĄÆ': 'A', 'ÇĆĈĊČ': 'C', 'ĎĐ': 'D', 'ÈÉÊËĒĔĖĘĚ': 'E', 'ĜĞĠĢ': 'G',
  'ĤĦ': 'H', 'ÌÍÎÏĨĪĬĮİ': 'I', 'Ĵ': 'J', 'Ķ': 'K', 'ĹĻĽĿŁ': 'L', 'ÑŃŅŇ': 'N',
  'ÒÓÔÕÖØŌŎŐŒ': 'O', 'ŔŖŘ': 'R', 'ŚŜŞŠ': 'S', 'ŢŤŦ': 'T', 'ÙÚÛÜŨŪŬŮŰŲ': 'U',
  'Ŵ': 'W', 'ÝŶŸ': 'Y', 'ŹŻŽ': 'Z',
};

/// The letter [text] is filed under on an alphabet bar: A to Z with accents
/// folded away, or # for anything that doesn't start with a Latin letter.
String alphabetLetterOf(String? text) {
  final t = (text ?? '').trimLeft();
  if (t.isEmpty) return '#';
  final c = t.characters.first.toUpperCase();
  if (c.length == 1) {
    final code = c.codeUnitAt(0);
    if (code >= 65 && code <= 90) return c;
  }
  for (final fold in _folds.entries) {
    if (fold.key.contains(c)) return fold.value;
  }
  return '#';
}

int _rank(String letter) => letter == '#' ? 0 : letter.codeUnitAt(0) - 64;

/// Where a jump to [target] lands in [letters], the loaded part of a list
/// sorted by name. `index` is null while the list ends before the letter and
/// [hasMore] says more pages may still hold it.
({int? index, bool needsMore}) alphabetJumpTarget(
  List<String> letters,
  String target, {
  required bool descending,
  required bool hasMore,
}) {
  final exact = letters.indexOf(target);
  if (exact >= 0) return (index: exact, needsMore: false);
  final t = _rank(target);
  bool reached(String l) => descending ? _rank(l) <= t : _rank(l) >= t;
  final i = letters.indexWhere(reached);
  if (i >= 0) return (index: i, needsMore: false);
  if (hasMore) return (index: null, needsMore: true);
  return (index: letters.isEmpty ? null : letters.length - 1, needsMore: false);
}

/// Puts an A to Z strip down the right edge of [child], a scroll view whose
/// items sit in one fixed-extent list or grid inside a padding sliver. Tapping or dragging over a letter
/// scrolls to the first item filed under it. While the loaded items stop
/// short of the letter, it asks for more pages and goes on once they land.
class AlphabetJumpBar extends StatefulWidget {
  final Widget child;

  /// Whether the strip shows. Off, [child] is returned as it is.
  final bool enabled;
  final ScrollController? controller;

  /// On the padding sliver around the list or grid that holds the items.
  final GlobalKey sliverKey;

  /// One letter per loaded item, from [alphabetLetterOf].
  final List<String> letters;
  final bool descending;
  final bool hasMore;
  final VoidCallback? onLoadMore;

  /// Room left clear above and below the strip, for the header and the
  /// bars that sit over the bottom of the page.
  final double top;
  final double bottom;

  const AlphabetJumpBar({
    super.key,
    required this.child,
    required this.enabled,
    required this.controller,
    required this.sliverKey,
    required this.letters,
    this.descending = false,
    this.hasMore = false,
    this.onLoadMore,
    this.top = 0,
    this.bottom = 0,
  });

  /// How wide the strip is, for lists that keep their rows clear of it.
  static const double width = 24;

  @override
  State<AlphabetJumpBar> createState() => _AlphabetJumpBarState();
}

class _AlphabetJumpBarState extends State<AlphabetJumpBar> {
  String? _active;
  String? _pending;

  @override
  void didUpdateWidget(AlphabetJumpBar old) {
    super.didUpdateWidget(old);
    if (_pending != null &&
        (widget.letters.length != old.letters.length || widget.hasMore != old.hasMore)) {
      final letter = _pending!;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _pending == letter) _jumpTo(letter);
      });
    }
    if (!widget.enabled) _pending = null;
  }

  void _jumpTo(String letter) {
    final target = alphabetJumpTarget(
      widget.letters,
      letter,
      descending: widget.descending,
      hasMore: widget.hasMore,
    );
    if (target.needsMore) {
      // Show the end of what's there while the next page comes in.
      _pending = letter;
      _scrollToIndex(widget.letters.length - 1);
      widget.onLoadMore?.call();
      return;
    }
    _pending = null;
    final index = target.index;
    if (index != null) _scrollToIndex(index);
  }

  void _scrollToIndex(int index) {
    final controller = widget.controller;
    final sliver = widget.sliverKey.currentContext?.findRenderObject();
    if (index < 0 || controller == null || !controller.hasClients || sliver is! RenderSliverPadding) {
      return;
    }
    // Where the item sits within the list or grid.
    double? within() {
      var items = sliver.child;
      // A list that switches to two columns on wide windows sits inside a
      // layout builder; look through it to the list or grid it built.
      while (items is RenderObjectWithChildMixin<RenderSliver> &&
          items is! RenderSliverFixedExtentList &&
          items is! RenderSliverGrid) {
        items = (items as RenderObjectWithChildMixin<RenderSliver>).child;
      }
      if (items is RenderSliverFixedExtentList) return index * items.itemExtent;
      if (items is RenderSliverGrid) {
        return items.gridDelegate
            .getLayout(items.constraints)
            .getGeometryForChildIndex(index)
            .scrollOffset;
      }
      return null;
    }

    final start = within();
    if (start == null) return;
    double offsetFor(double overlap) {
      final pos = controller.position;
      final padding = sliver.resolvedPadding?.top ?? 0;
      final at = sliver.constraints.precedingScrollExtent + padding + start - overlap;
      return at.clamp(pos.minScrollExtent, pos.maxScrollExtent);
    }

    controller.jumpTo(offsetFor(0));
    // A header that stays pinned covers the top of the list: once it has
    // laid out at the new spot, step back by what it covers.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !controller.hasClients || !sliver.attached) return;
      final overlap = sliver.constraints.overlap;
      if (overlap > 0) controller.jumpTo(offsetFor(overlap));
    });
  }

  void _pick(double dy, double height) {
    final i = (dy / height * _letters.length).floor().clamp(0, _letters.length - 1);
    final letter = _letters[i];
    if (letter == _active) return;
    HapticFeedback.selectionClick();
    setState(() => _active = letter);
    _jumpTo(letter);
  }

  void _release() {
    if (_active != null) setState(() => _active = null);
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;
    final cs = Theme.of(context).colorScheme;
    return Stack(
      children: [
        widget.child,
        Positioned(
          top: widget.top,
          bottom: widget.bottom,
          right: 0,
          width: AlphabetJumpBar.width,
          child: LayoutBuilder(builder: (context, constraints) {
            final height = constraints.maxHeight;
            final slot = height / _letters.length;
            final fontSize = (slot * 0.78).clamp(6.0, 11.0);
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onVerticalDragStart: (d) => _pick(d.localPosition.dy, height),
              onVerticalDragUpdate: (d) => _pick(d.localPosition.dy, height),
              onVerticalDragEnd: (_) => _release(),
              onVerticalDragCancel: _release,
              onTapDown: (d) => _pick(d.localPosition.dy, height),
              onTapUp: (_) => _release(),
              onTapCancel: _release,
              child: Semantics(
                label: 'A–Z',
                child: Column(
                  children: [
                    for (final letter in _letters)
                      SizedBox(
                        height: slot,
                        child: Center(
                          child: Text(
                            letter,
                            textScaler: TextScaler.noScaling,
                            style: TextStyle(
                              fontSize: fontSize,
                              height: 1,
                              fontWeight: FontWeight.w600,
                              color: letter == _active ? cs.onSurface : cs.primary,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
        ),
        if (_active != null)
          Positioned.fill(
            child: IgnorePointer(
              child: Center(
                child: Container(
                  width: 72,
                  height: 72,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: cs.primaryContainer.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _active!,
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: cs.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
