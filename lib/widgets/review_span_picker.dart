import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/year_review.dart';
import 'year_review_card.dart';

/// Week, month or year, and which one.
class ReviewSpanPicker extends StatelessWidget {
  final ReviewSpan span;

  /// The first day of a week, as picked for Stats. 0 is Sunday.
  final int weekStart;
  final ValueChanged<ReviewSpan> onChanged;

  const ReviewSpanPicker({
    super.key,
    required this.span,
    required this.weekStart,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final spans = reviewSpansFor(span.period, now, weekStart);
    String label(ReviewSpan s) => !s.rolling
        ? reviewSpanLabel(s, l.localeName)
        : switch (s.period) {
            ReviewPeriod.week => l.yirPastWeek,
            ReviewPeriod.month => l.yirPastMonth,
            ReviewPeriod.year => l.yirPastYear,
          };
    return LayoutBuilder(builder: (context, box) => Wrap(
      spacing: 16,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Wrap(spacing: 8, children: [
          for (final (period, name) in [
            (ReviewPeriod.week, l.yirWeek),
            (ReviewPeriod.month, l.yirMonth),
            (ReviewPeriod.year, l.yirYear),
          ])
            ChoiceChip(
              label: Text(name),
              selected: period == span.period,
              showCheckmark: false,
              onSelected: (_) {
                if (period != span.period) onChanged(reviewSpansFor(period, now, weekStart).first);
              },
            ),
        ]),
        // As wide as its longest dates, but never past the edge of the
        // screen when the text is made large.
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: box.maxWidth),
          child: IntrinsicWidth(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<ReviewSpan>(
                value: span,
                isDense: true,
                isExpanded: true,
                menuMaxHeight: 420,
                borderRadius: BorderRadius.circular(12),
                style: tt.bodyMedium?.copyWith(color: cs.onSurface),
                items: [
                  // Midnight can pass with the page open.
                  for (final s in {if (!spans.contains(span)) span, ...spans})
                    DropdownMenuItem(
                      value: s,
                      child: Text(label(s), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: (s) {
                  if (s != null && s != span) onChanged(s);
                },
              ),
            ),
          ),
        ),
      ],
    ));
  }
}
