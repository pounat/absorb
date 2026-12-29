import 'package:flutter/material.dart';
import 'tints.dart';

/// How tall a [LibraryBookRow] is, divider included, at the current text size.
double libraryBookRowHeight(BuildContext context) =>
    25 + MediaQuery.textScalerOf(context).scale(102);

/// A book in the library's list view on phones and tablets: the cover, then
/// who it is by and when, the title, its series, the narrator, and a pill
/// with its length and how far along it is.
class LibraryBookRow extends StatelessWidget {
  final Widget cover;
  final double coverAspectRatio;
  final String byline;
  final String title;
  final String series;
  final String narrator;

  /// What the pill says, such as the length or time left. Empty hides it.
  final String pill;
  final IconData pillIcon;
  final double progress;
  final bool finished;
  final bool selectionMode;
  final bool selected;

  const LibraryBookRow({
    super.key,
    required this.cover,
    required this.coverAspectRatio,
    required this.title,
    this.byline = '',
    this.series = '',
    this.narrator = '',
    this.pill = '',
    this.pillIcon = Icons.headphones_rounded,
    this.progress = 0,
    this.finished = false,
    this.selectionMode = false,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final quiet = tt.bodySmall?.copyWith(color: cs.onSurfaceVariant);
    Widget line(String text, TextStyle? style) => Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: style,
        );
    final coverHeight = MediaQuery.textScalerOf(context).scale(102).clamp(72.0, 140.0);
    return Container(
      decoration: BoxDecoration(
        color: selected ? cs.primary.withValues(alpha: Tints.soft) : null,
        border: Border(
          bottom: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.35), width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          if (selectionMode) ...[
            Icon(
              selected ? Icons.check_circle_rounded : Icons.circle_outlined,
              size: 22,
              color: selected ? cs.primary : cs.onSurfaceVariant,
            ),
            const SizedBox(width: 12),
          ],
          SizedBox(
            height: coverHeight,
            width: coverHeight * coverAspectRatio.clamp(0.5, 1.0),
            child: cover,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: ClipRect(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (byline.isNotEmpty) line(byline, quiet),
                  line(
                    title,
                    tt.bodyLarge?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w600),
                  ),
                  if (series.isNotEmpty) line(series, tt.bodySmall?.copyWith(color: cs.onSurface)),
                  if (narrator.isNotEmpty) line(narrator, quiet),
                  if (pill.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    _ProgressPill(
                      text: pill,
                      icon: finished ? Icons.check_circle_rounded : pillIcon,
                      progress: finished ? 0 : progress,
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(width: 4),
          Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.6)),
        ],
      ),
    );
  }
}

/// A small rounded label whose background fills up with [progress].
class _ProgressPill extends StatelessWidget {
  final String text;
  final IconData icon;
  final double progress;
  const _ProgressPill({required this.text, required this.icon, required this.progress});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        color: cs.primary.withValues(alpha: Tints.soft),
        child: Stack(
          children: [
            if (progress > 0)
              Positioned.fill(
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: progress.clamp(0.0, 1.0),
                  child: ColoredBox(color: cs.primary.withValues(alpha: 0.28)),
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 15, color: cs.primary),
                  const SizedBox(width: 6),
                  Text(
                    text,
                    maxLines: 1,
                    style: tt.labelMedium?.copyWith(
                      color: cs.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
