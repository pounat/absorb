import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../screens/ratings_screen.dart';
import '../services/companion_ratings.dart';
import 'adaptive_modal.dart';
import 'expandable_text.dart';
import 'overlay_toast.dart';
import 'star_rating.dart';
import 'text_entry_dialog.dart';

/// The server's rating of a book as a pill, in the style of the Audible one
/// it sits beside: stars, the average, and how many gave one. Takes no room
/// until someone on the server has rated the book.
class CompanionRatingPill extends StatelessWidget {
  final BookRatingsModel model;
  final Color accent;
  final VoidCallback? onTap;

  const CompanionRatingPill({super.key, required this.model, required this.accent, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: model,
      builder: (context, _) {
        final ratings = model.ratings;
        if (!model.hasAny || ratings == null) return const SizedBox.shrink();
        final l = AppLocalizations.of(context)!;
        final cs = Theme.of(context).colorScheme;
        final small = TextStyle(fontSize: 11, color: cs.onSurfaceVariant);
        return GestureDetector(
          onTap: onTap,
          child: MouseRegion(
            cursor: onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: cs.onSurface.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: cs.onSurface.withValues(alpha: 0.08)),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                StarRating(
                  value: ratings.average!,
                  size: 16,
                  color: accent,
                  emptyColor: cs.onSurface.withValues(alpha: 0.24),
                ),
                const SizedBox(width: 6),
                Text(averageText(ratings.average!), style: small.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(width: 3),
                Text('(${ratings.count})', style: small),
                const SizedBox(width: 4),
                Text(l.ratingsOnServer, style: small),
              ]),
            ),
          ),
        );
      },
    );
  }
}

/// Who on the server gave this book what, with your own stars to set.
Future<void> showBookRatings(
  BuildContext context, {
  required BookRatingsModel model,
  required String title,
  required String author,
  required Color accent,
}) {
  return showAdaptiveActionMenu<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (ctx) => SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Text(title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        CompanionRatingSection(
          model: model,
          title: title,
          author: author,
          accent: accent,
          topGap: 8,
          everyone: true,
        ),
      ]),
    ),
  );
}

/// The ratings block on a book's detail page: your own stars to set, and what
/// everyone else on the server gave it. Takes no room at all unless the
/// server has an Absorb companion with ratings on, or is BookOrbit, which
/// keeps your own stars.
class CompanionRatingSection extends StatefulWidget {
  final BookRatingsModel model;
  final String title;
  final String author;
  final Color accent;

  /// Space above the block, only taken when there is a block.
  final double topGap;

  /// Lists every person at once, as the pop-up of who rated a book does.
  final bool everyone;

  const CompanionRatingSection({
    super.key,
    required this.model,
    required this.title,
    required this.author,
    required this.accent,
    this.topGap = 16,
    this.everyone = false,
  });

  @override
  State<CompanionRatingSection> createState() => _CompanionRatingSectionState();
}

class _CompanionRatingSectionState extends State<CompanionRatingSection> {
  static const _shownAtFirst = 5;

  // What the stars show while a finger is on them or a save is on its way.
  double? _pending;
  bool _showAll = false;

  Future<void> _save(double value) async {
    final model = widget.model;
    if (value == (model.ratings?.mine ?? 0)) {
      setState(() => _pending = null);
      return;
    }
    setState(() => _pending = value);
    final saved = await model.save(value, title: widget.title, author: widget.author);
    if (!mounted) return;
    setState(() => _pending = null);
    if (!saved) {
      showOverlayToast(context, AppLocalizations.of(context)!.ratingsSaveFailed,
          icon: Icons.error_outline_rounded);
    }
  }

  Future<void> _editReview() async {
    final l = AppLocalizations.of(context)!;
    final ratings = widget.model.ratings;
    final stars = ratings?.mine;
    if (ratings == null || stars == null) return;
    final wrote = await showTextEntryDialog(
      context,
      title: l.ratingsYourReview,
      initial: ratings.mineText,
      hint: l.ratingsReviewHint,
    );
    if (wrote == null || wrote.trim() == ratings.mineText || !mounted) return;
    final saved = await widget.model.save(stars, title: widget.title, author: widget.author, text: wrote);
    if (!mounted || saved) return;
    showOverlayToast(context, l.ratingsSaveFailed, icon: Icons.error_outline_rounded);
  }

  Future<void> _removeReview(PersonRating r) async {
    final l = AppLocalizations.of(context)!;
    final who = r.who;
    if (who == null) return;
    final sure = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.ratingsRemoveReviewConfirm),
        content: Text(r.text, maxLines: 6, overflow: TextOverflow.ellipsis),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.remove)),
        ],
      ),
    );
    if (sure != true || !mounted) return;
    final removed = await widget.model.removeReview(who);
    if (!mounted || removed) return;
    showOverlayToast(context, l.ratingsRemoveReviewFailed, icon: Icons.error_outline_rounded);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(listenable: widget.model, builder: (context, _) => _block(context));
  }

  Widget _block(BuildContext context) {
    final ratings = widget.model.ratings;
    if (ratings == null) return const SizedBox.shrink();
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final muted = cs.onSurfaceVariant;
    final saving = widget.model.saving;
    final shared = widget.model.shared;
    final shown = _pending ?? ratings.mine ?? 0;
    final all = widget.everyone || _showAll;
    final others = all ? ratings.ratings : ratings.ratings.take(_shownAtFirst).toList();

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(height: widget.topGap),
      Row(children: [
        Expanded(
          child: Text(l.ratingsTitle,
              style: tt.titleSmall?.copyWith(color: muted, fontWeight: FontWeight.w600)),
        ),
        if (shared)
          TextButton(
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              foregroundColor: muted,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            onPressed: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => const RatingsScreen())),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(l.ratingsSeeAll),
              const Icon(Icons.chevron_right_rounded, size: 18),
            ]),
          ),
      ]),
      Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
        decoration: BoxDecoration(
          color: cs.onSurface.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: cs.onSurface.withValues(alpha: 0.06)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l.ratingsYours, style: tt.labelMedium?.copyWith(color: muted)),
          Row(children: [
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: StarRatingInput(
                  value: shown,
                  color: widget.accent,
                  enabled: !saving,
                  step: widget.model.step,
                  semanticLabel: l.ratingsYours,
                  onChanged: (v) => setState(() => _pending = v),
                  onChangeEnd: _save,
                  onChangeCancel: () => setState(() => _pending = null),
                ),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 40,
              child: Text(
                shown > 0 ? ratingText(shown) : '',
                style: tt.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            if (ratings.mine != null && _pending == null)
              TextButton(
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  foregroundColor: muted,
                ),
                onPressed: saving ? null : () => _save(0),
                child: Text(l.ratingsClear),
              ),
          ]),
          if (ratings.mine == null && _pending == null)
            Text(l.ratingsTapOrDrag, style: tt.bodySmall?.copyWith(color: muted)),
          if (shared && ratings.mine != null && _pending == null)
            if (ratings.mineText.isEmpty)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    foregroundColor: muted,
                    padding: EdgeInsets.zero,
                  ),
                  onPressed: saving ? null : _editReview,
                  icon: const Icon(Icons.edit_note_rounded, size: 18),
                  label: Text(l.ratingsWriteReview),
                ),
              )
            else ...[
              const SizedBox(height: 6),
              ExpandableText(ratings.mineText, style: tt.bodyMedium?.copyWith(height: 1.4)),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    foregroundColor: muted,
                    padding: EdgeInsets.zero,
                  ),
                  onPressed: saving ? null : _editReview,
                  child: Text(l.edit),
                ),
              ),
            ],
          if (shared) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Divider(height: 1, color: cs.onSurface.withValues(alpha: 0.08)),
            ),
            Text(l.ratingsEveryone, style: tt.labelMedium?.copyWith(color: muted)),
            const SizedBox(height: 4),
            if (ratings.count == 0 || ratings.average == null)
              Text(l.ratingsNone, style: tt.bodySmall?.copyWith(color: muted))
            else ...[
              Row(children: [
                StarRating(value: ratings.average!, size: 18, color: widget.accent),
                const SizedBox(width: 8),
                Text(averageText(ratings.average!),
                    style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(width: 4),
                Text('(${ratings.count})', style: tt.bodySmall?.copyWith(color: muted)),
              ]),
              for (final r in others) ...[
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(children: [
                    Expanded(
                      child: Text(
                        r.mine ? l.ratingsYou : (r.name.isEmpty ? l.unknown : r.name),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: tt.bodyMedium?.copyWith(
                            fontWeight: r.mine ? FontWeight.w600 : FontWeight.w400),
                      ),
                    ),
                    StarRating(value: r.value, size: 14, color: cs.onSurface.withValues(alpha: 0.6)),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 34,
                      child: Text(ratingText(r.value),
                          textAlign: TextAlign.end,
                          style: tt.bodySmall?.copyWith(
                            color: muted,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          )),
                    ),
                  ]),
                ),
                // Your own review is already up beside your stars.
                if (!r.mine && r.text.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  ExpandableText(r.text, style: tt.bodySmall?.copyWith(color: muted, height: 1.4)),
                  if (ratings.admin && r.who != null)
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TextButton(
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          foregroundColor: muted,
                          padding: EdgeInsets.zero,
                        ),
                        onPressed: saving ? null : () => _removeReview(r),
                        child: Text(l.ratingsRemoveReview),
                      ),
                    ),
                ],
              ],
              if (!widget.everyone && ratings.ratings.length > _shownAtFirst)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      foregroundColor: muted,
                      padding: EdgeInsets.zero,
                    ),
                    onPressed: () => setState(() => _showAll = !_showAll),
                    child: Text(_showAll ? l.showLess : l.showMore),
                  ),
                ),
            ],
          ],
        ]),
      ),
    ]);
  }
}
