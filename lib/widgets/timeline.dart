import 'package:flutter/material.dart';

/// How a timeline entry is joined to the one above or below it.
enum TimelineLink { none, solid, dotted }

/// One day of a timeline: its label over a card holding the day's entries.
class TimelineDay extends StatelessWidget {
  final String label;
  final List<Widget> entries;

  const TimelineDay({super.key, required this.label, required this.entries});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 14, 6, 6),
          child: Text(
            label,
            style: tt.labelMedium?.copyWith(
              color: cs.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Material(
          color: cs.onSurface.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(22),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(children: entries),
          ),
        ),
      ],
    );
  }
}

/// One entry of a [TimelineDay]: the time, a mark on the line, a title and,
/// under it, a pill with where in the book it happened.
class TimelineEntry extends StatelessWidget {
  final String time;

  /// What sits on the line. Left out, the entry is a small dot.
  final Widget? mark;

  /// Fills the mark with [accent], for the entries that start listening.
  final bool filled;
  final Color accent;
  final String title;

  /// The quieter first part of the pill, cut short when it does not fit.
  final String? pillLead;
  final String? pill;

  /// A lesser entry: smaller, gray, on one line.
  final bool minor;
  final TimelineLink above;
  final TimelineLink below;
  final VoidCallback? onTap;

  const TimelineEntry({
    super.key,
    required this.time,
    required this.title,
    required this.accent,
    this.mark,
    this.filled = false,
    this.pillLead,
    this.pill,
    this.minor = false,
    this.above = TimelineLink.none,
    this.below = TimelineLink.none,
    this.onTap,
  });

  static const _markSize = 26.0;
  static const _pad = 7.0;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final timeWidth = MediaQuery.textScalerOf(context).scale(52);
    final markFill = filled ? accent : cs.onSurface.withValues(alpha: 0.08);
    final onMark = !filled
        ? cs.onSurfaceVariant
        : ThemeData.estimateBrightnessForColor(accent) == Brightness.dark
            ? Colors.white
            : Colors.black;
    final lead = pillLead;
    final pillText = pill;

    return InkWell(
      onTap: onTap,
      child: CustomPaint(
        painter: _TimelineLinePainter(
          x: 14 + timeWidth + 10 + _markSize / 2,
          rtl: Directionality.of(context) == TextDirection.rtl,
          markY: _pad + _markSize / 2,
          clear: (mark == null ? 4 : _markSize / 2) + 3,
          above: above,
          below: below,
          solid: Color.alphaBlend(accent.withValues(alpha: 0.6), cs.surface),
          dotted: Color.alphaBlend(cs.onSurfaceVariant.withValues(alpha: 0.4), cs.surface),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: _pad),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: timeWidth,
                height: _markSize,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    time,
                    maxLines: 1,
                    softWrap: false,
                    style: tt.labelSmall?.copyWith(
                      color: cs.onSurfaceVariant.withValues(alpha: minor ? 0.6 : 0.9),
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: _markSize,
                height: _markSize,
                child: Center(
                  child: mark == null
                      ? Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: cs.onSurfaceVariant.withValues(alpha: 0.55),
                          ),
                        )
                      : Container(
                          width: _markSize,
                          height: _markSize,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(shape: BoxShape.circle, color: markFill),
                          child: IconTheme(
                            data: IconThemeData(size: 15, color: onMark),
                            child: mark!,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: _markSize),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: minor
                              ? tt.bodySmall?.copyWith(color: cs.onSurfaceVariant.withValues(alpha: 0.75))
                              : tt.bodyMedium?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                    if (pillText != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 3, bottom: 2),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: cs.onSurface.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (lead != null && lead.isNotEmpty) ...[
                                Flexible(
                                  child: Text(
                                    lead,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                                  ),
                                ),
                                Text(' · ', style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                              ],
                              Text(
                                pillText,
                                maxLines: 1,
                                style: tt.labelSmall?.copyWith(
                                  color: cs.onSurface,
                                  fontWeight: FontWeight.w600,
                                  fontFeatures: const [FontFeature.tabularFigures()],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineLinePainter extends CustomPainter {
  final double x;
  final bool rtl;
  final double markY;

  /// How far from the mark's middle the line stops.
  final double clear;
  final TimelineLink above;
  final TimelineLink below;
  final Color solid;
  final Color dotted;

  _TimelineLinePainter({
    required this.x,
    required this.rtl,
    required this.markY,
    required this.clear,
    required this.above,
    required this.below,
    required this.solid,
    required this.dotted,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final at = rtl ? size.width - x : x;
    // Half a pixel past each end, so the line has no seam between entries.
    _draw(canvas, at, -0.5, markY - clear, above);
    _draw(canvas, at, markY + clear, size.height + 0.5, below);
  }

  void _draw(Canvas canvas, double at, double from, double to, TimelineLink link) {
    if (link == TimelineLink.none || to <= from) return;
    if (link == TimelineLink.solid) {
      canvas.drawLine(
        Offset(at, from),
        Offset(at, to),
        Paint()
          ..color = solid
          ..strokeWidth = 2.5,
      );
      return;
    }
    final paint = Paint()..color = dotted;
    const step = 5.0;
    final count = ((to - from) / step).floor();
    if (count <= 0) return;
    final start = from + ((to - from) - (count - 1) * step) / 2;
    for (var i = 0; i < count; i++) {
      canvas.drawCircle(Offset(at, start + i * step), 1.1, paint);
    }
  }

  @override
  bool shouldRepaint(_TimelineLinePainter old) =>
      old.x != x ||
      old.rtl != rtl ||
      old.markY != markY ||
      old.clear != clear ||
      old.above != above ||
      old.below != below ||
      old.solid != solid ||
      old.dotted != dotted;
}
