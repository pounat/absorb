import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../services/player_settings.dart';
import 'tints.dart';
import 'reduce_motion.dart';

/// One column of a [LibraryListRow]. A narrow pane drops the ones that need
/// more room than it has.
typedef LibraryRowCell = ({String text, int flex, double from});

/// A small sign after the title of a [LibraryListRow], such as downloaded or
/// comes with an ebook. [label] is what hovering over it says.
typedef LibraryRowMark = ({IconData icon, String? label});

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
  final List<LibraryRowMark> marks;

  /// Text at the far end, such as the length or a count.
  final String trailing;

  /// How many are still to play, in a pill at the far end like the one on a
  /// cover tile. [unplayedLabel] is what hovering over it says.
  final int unplayed;
  final String? unplayedLabel;
  final double progress;
  final bool finished;

  /// Finished by skimming, worded as the cover tile words it.
  final bool skimmed;
  final bool selectionMode;
  final bool selected;

  const LibraryListRow({
    super.key,
    required this.cover,
    required this.title,
    this.subtitle = '',
    this.cells = const [],
    this.marks = const [],
    this.trailing = '',
    this.unplayed = 0,
    this.unplayedLabel,
    this.progress = 0,
    this.finished = false,
    this.skimmed = false,
    this.selectionMode = false,
    this.selected = false,
  });

  @override
  State<LibraryListRow> createState() => _LibraryListRowState();
}

class _LibraryListRowState extends State<LibraryListRow> {
  static const _markSize = 15.0;
  static const _markWidth = 21.0;

  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final LibraryListRow(
      :cover, :title, :subtitle, :cells, :marks, :trailing, :unplayed, :unplayedLabel,
      :progress, :finished, :skimmed, :selectionMode, :selected,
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
    Widget hint(String? label, Widget child) =>
        label == null ? child : Tooltip(message: label, child: child);
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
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
            child: LayoutBuilder(builder: (context, box) {
              // Only as many marks as leave the title some room.
              final fit = ((box.maxWidth - 64) / _markWidth).floor().clamp(0, marks.length);
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Flexible(
                      child: line(title, tt.bodyLarge?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w600)),
                    ),
                    // A mark that comes in later, as when a download
                    // finishes, opens up room for itself.
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: fit * _markWidth),
                      child: AnimatedSize(
                        duration: still ? Duration.zero : paced(const Duration(milliseconds: 220)),
                        curve: Curves.easeOutCubic,
                        alignment: Alignment.centerLeft,
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          for (final mark in marks.take(fit))
                            Padding(
                              padding: const EdgeInsets.only(left: _markWidth - _markSize),
                              child: hint(mark.label, Icon(mark.icon, size: _markSize, color: cs.onSurfaceVariant)),
                            ),
                        ]),
                      ),
                    ),
                  ]),
                  if (subtitle.isNotEmpty) line(subtitle, quiet),
                ],
              );
            }),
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
                    child: hint(
                      skimmed ? AppLocalizations.of(context)!.readStatusSkimmed : AppLocalizations.of(context)!.finished,
                      Icon(skimmed ? Icons.fast_forward_rounded : Icons.check_circle_rounded,
                          size: 18, color: cs.onSurfaceVariant),
                    ),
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
            SizedBox(width: 96, child: line(trailing, quiet, align: TextAlign.end))
          else if (unplayed > 0)
            SizedBox(
              width: 96,
              child: Align(
                alignment: Alignment.centerRight,
                child: hint(
                  unplayedLabel,
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(color: cs.primary, borderRadius: BorderRadius.circular(10)),
                    child: Text('$unplayed',
                        style: tt.labelSmall?.copyWith(color: cs.onPrimary, fontWeight: FontWeight.w700)),
                  ),
                ),
              ),
            ),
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
