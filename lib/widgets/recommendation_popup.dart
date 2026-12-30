import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../services/companion_recommendations.dart';
import 'book_detail_sheet.dart';
import 'small_cover.dart';

/// Shows the books recommended to this person that they have not seen yet.
/// They count as seen once a button is pressed; after that they stay on the
/// Recommendations page. Does nothing on a server without recommendations.
class RecommendationPopup {
  RecommendationPopup._();

  // Shown in this run of the app, by account, so one closed without a button
  // does not keep coming back.
  static final _shownTo = <String, Set<String>>{};

  /// Called by the announcement check, which does the pacing.
  static Future<void> check(BuildContext context, AuthProvider auth, String account) async {
    final session = await CompanionRecommendations.session(auth);
    if (session == null) return;
    final lists = await CompanionRecommendations.list(session);
    if (lists == null) return;
    final shown = _shownTo.putIfAbsent(account, () => <String>{});
    final unseen = [for (final r in lists.received) if (!r.seen && !shown.contains(r.id)) r];
    if (unseen.isEmpty || !context.mounted) return;
    final picked = await _show(context, unseen);
    shown.addAll(unseen.map((r) => r.id));
    if (picked == null) return;
    await CompanionRecommendations.markSeen(session, unseen.map((r) => r.id));
    if (picked.isNotEmpty && context.mounted) showBookDetailSheet(context, picked);
  }

  /// The book to open, an empty string for the plain button, or null when it
  /// was closed some other way.
  static Future<String?> _show(BuildContext context, List<Recommendation> books) {
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        final l = AppLocalizations.of(ctx)!;
        final cs = Theme.of(ctx).colorScheme;
        final tt = Theme.of(ctx).textTheme;
        return AlertDialog(
          icon: const Icon(Icons.recommend_rounded),
          title: Text(l.recommendationsPopupTitle),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < books.length; i++) ...[
                    if (i > 0)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Divider(height: 1, color: cs.onSurface.withValues(alpha: 0.1)),
                      ),
                    Row(children: [
                      SmallCover(itemId: books[i].itemId, size: 56),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(books[i].title.isEmpty ? l.unknown : books[i].title,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                          if (books[i].author.isNotEmpty)
                            Text(books[i].author,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                        ]),
                      ),
                    ]),
                    if (books[i].note.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(books[i].note, style: tt.bodyMedium?.copyWith(height: 1.4)),
                    ],
                    const SizedBox(height: 4),
                    Row(children: [
                      Expanded(
                        child: Text(
                          l.recommendationFrom(books[i].from.isEmpty ? l.unknown : books[i].from),
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                        ),
                      ),
                      TextButton(
                        style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                        onPressed: () => Navigator.pop(ctx, books[i].itemId),
                        child: Text(l.recommendationOpen),
                      ),
                    ]),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            FilledButton(onPressed: () => Navigator.pop(ctx, ''), child: Text(l.gotIt)),
          ],
        );
      },
    );
  }
}
