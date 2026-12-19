import 'package:flutter/material.dart';
import 'tints.dart';

/// One column of a [LibraryListRow]. A narrow pane drops the ones that need
/// more room than it has.
typedef LibraryRowCell = ({String text, int flex, double from});

/// How tall a list row is at the current text size.
double libraryListRowHeight(BuildContext context) =>
    32 + MediaQuery.textScalerOf(context).scale(36);

/// The room [LibraryListSliver] gives each row.
double libraryListRowExtent(BuildContext context) => libraryListRowHeight(context) + 2;

/// A library tile laid out as a row: cover, title and who it is by, then
/// whatever columns fit. Only the workspace layout shows these.
class LibraryListRow extends StatefulWidget {
  final Widget cover;
  final String title;
  final String subtitle;
  final List<LibraryRowCell> cells;

  /// Text at the far end, such as the length or a count.
  final String trailing;
  final double progress;
  final bool finished;
  final bool selectionMode;
  final bool selected;

  const LibraryListRow({
    super.key,
    required this.cover,
    required this.title,
    this.subtitle = '',
    this.cells = const [],
    this.trailing = '',
    this.progress = 0,
    this.finished = false,
    this.selectionMode = false,
    this.selected = false,
  });

  @override
  State<LibraryListRow> createState() => _LibraryListRowState();
}

class _LibraryListRowState extends State<LibraryListRow> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final LibraryListRow(
      :cover, :title, :subtitle, :cells, :trailing, :progress, :finished, :selectionMode, :selected,
    ) = widget;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final quiet = tt.bodySmall?.copyWith(color: cs.onSurfaceVariant);
    Widget line(String text, TextStyle? style, {TextAlign? align}) => Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: align,
          style: style,
        );
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: Container(
      height: libraryListRowHeight(context),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: selected
            ? cs.primary.withValues(alpha: Tints.soft)
            : _hovering
                ? cs.onSurface.withValues(alpha: 0.05)
                : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: LayoutBuilder(builder: (context, constraints) {
        final width = constraints.maxWidth;
        return Row(children: [
          if (selectionMode) ...[
            Icon(
              selected ? Icons.check_circle_rounded : Icons.circle_outlined,
              size: 22,
              color: selected ? cs.primary : cs.onSurfaceVariant,
            ),
            const SizedBox(width: 12),
          ],
          SizedBox(width: 52, height: 52, child: Center(child: cover)),
          const SizedBox(width: 16),
          Expanded(
            flex: 5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                line(title, tt.bodyLarge?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w600)),
                if (subtitle.isNotEmpty) line(subtitle, quiet),
              ],
            ),
          ),
          for (final cell in cells)
            if (width >= cell.from) ...[
              const SizedBox(width: 16),
              Expanded(flex: cell.flex, child: line(cell.text, quiet)),
            ],
          const SizedBox(width: 16),
          SizedBox(
            width: 92,
            child: finished
                ? Align(
                    alignment: Alignment.centerRight,
                    child: Icon(Icons.check_circle_rounded, size: 18, color: cs.onSurfaceVariant),
                  )
                : progress > 0
                    ? Row(children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: LinearProgressIndicator(
                              value: progress.clamp(0.0, 1.0),
                              minHeight: 4,
                              backgroundColor: cs.onSurface.withValues(alpha: Tints.faint),
                              valueColor: AlwaysStoppedAnimation(cs.primary),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text('${(progress * 100).round()}%',
                            style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                      ])
                    : null,
          ),
          if (trailing.isNotEmpty)
            SizedBox(width: 96, child: line(trailing, quiet, align: TextAlign.end)),
          // The hover buttons sit here, clear of the text.
          const SizedBox(width: 76),
        ]);
      }),
    ),
    );
  }
}

/// The grid sliver's counterpart for list rows. A wide window has two
/// columns of them, filled left to right, rather than rows stretched so far
/// that a title and its count are a screen apart.
class LibraryListSliver extends StatelessWidget {
  final int count;
  final NullableIndexedWidgetBuilder itemBuilder;

  /// Each row's height. Defaults to [libraryListRowExtent].
  final double? itemExtent;
  const LibraryListSliver({super.key, required this.count, required this.itemBuilder, this.itemExtent});

  static const twoColumnsFrom = 1100.0;

  @override
  Widget build(BuildContext context) {
    final extent = itemExtent ?? libraryListRowExtent(context);
    final delegate = SliverChildBuilderDelegate(itemBuilder, childCount: count);
    return SliverLayoutBuilder(
      builder: (context, constraints) => constraints.crossAxisExtent >= twoColumnsFrom
          ? SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: extent,
                crossAxisSpacing: 24,
              ),
              delegate: delegate,
            )
          : SliverFixedExtentList(itemExtent: extent, delegate: delegate),
    );
  }
}
