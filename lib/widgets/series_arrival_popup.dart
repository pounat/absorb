import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/companion_series.dart';
import 'book_detail_sheet.dart';
import 'overlay_toast.dart';
import 'small_cover.dart';

/// Tells a person when a book was added to a series they had finished
/// every book of. The companion only says which books came; which series
/// this person read is worked out here and never sent. Does nothing on a server
/// whose companion does not scan series.
class SeriesArrivalPopup {
  SeriesArrivalPopup._();

  // Dealt with in this run of the app, by account, so one the companion
  // could not be told about does not keep coming back.
  static final _doneFor = <String, Set<String>>{};

  /// Called by the announcement check, which does the pacing.
  static Future<void> check(BuildContext context, AuthProvider auth, String account) async {
    final session = await CompanionSeries.session(auth);
    final api = auth.apiService;
    if (session == null || api == null || !context.mounted) return;
    final lib = context.read<LibraryProvider>();
    final done = _doneFor.putIfAbsent(account, () => <String>{});
    final got = await CompanionSeries.newBooks(session);
    if (got == null || got.off) return;
    final arrivals = [for (final a in got.items) if (!done.contains(a.id)) a];
    if (arrivals.isEmpty) return;

    // One look at each series, whatever number of its books came.
    final readSeries = <String, bool?>{};
    final started = <String>{};
    for (final a in arrivals) {
      final key = '${a.libraryId}|${a.seriesId}';
      if (readSeries.containsKey(key)) continue;
      final books = await api.getBooksBySeries(a.libraryId, a.seriesId, limit: 500);
      // The new book is in its own series, so an empty answer is no answer.
      if (books.isEmpty) {
        readSeries[key] = null;
        continue;
      }
      final came = {for (final b in arrivals) if (b.seriesId == a.seriesId && b.libraryId == a.libraryId) b.itemId};
      // Someone partway through a series may not mean to go on with it, so
      // only a series with nothing left unfinished counts.
      var others = 0;
      var unfinished = 0;
      for (final b in books.whereType<Map>()) {
        final id = '${b['id']}';
        final own = (b['bookOrbit'] as Map?) ?? const {};
        final status = (own['readStatus'] as Map?)?['status'];
        final finished = lib.isItemFinishedByKey(id) || status == 'read' || status == 'skimmed';
        final progress = (lib.getProgressData(id)?['progress'] as num?) ?? (own['readingProgress'] as num?) ?? 0;
        if (came.contains(id)) {
          if (finished || progress > 0) started.add(id);
        } else {
          others++;
          if (!finished) unfinished++;
        }
      }
      readSeries[key] = others > 0 && unfinished == 0;
    }

    // Told up to the first one that could not be worked out, so that one is
    // asked about again another time.
    final unsure = arrivals.where((a) => readSeries['${a.libraryId}|${a.seriesId}'] == null);
    final stopAt = unsure.isEmpty ? null : unsure.first.at;
    final settled = [for (final a in arrivals) if (stopAt == null || a.at < stopAt) a];
    final shown = <String>{};
    final mine = [
      for (final a in settled)
        if (readSeries['${a.libraryId}|${a.seriesId}'] == true && !started.contains(a.itemId) && shown.add(a.itemId)) a,
    ];
    done.addAll(arrivals.map((a) => a.id));

    String? picked = '';
    if (mine.isNotEmpty) {
      if (!context.mounted) return;
      picked = await _show(context, mine);
      if (picked == null) return;
    }
    if (settled.isNotEmpty) await CompanionSeries.markNewSeen(session, settled.last.at);
    if (picked == _turnOff) {
      final saved = await CompanionSeries.setNewOff(session, true);
      if (context.mounted) {
        final l = AppLocalizations.of(context)!;
        showOverlayToast(context, saved ? l.seriesArrivalsOffToast : l.upcomingReleasesServerNotSaved);
      }
      return;
    }
    if (picked.isNotEmpty && context.mounted) showBookDetailSheet(context, picked);
  }

  // No book id on either server starts this way.
  static const _turnOff = '!off';

  /// The book to open, an empty string for the plain button, [_turnOff], or
  /// null when it was closed some other way.
  static Future<String?> _show(BuildContext context, List<SeriesArrival> books) {
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        final l = AppLocalizations.of(ctx)!;
        final cs = Theme.of(ctx).colorScheme;
        final tt = Theme.of(ctx).textTheme;
        return AlertDialog(
          icon: const Icon(Icons.auto_stories_rounded),
          title: Text(l.seriesArrivalsPopupTitle),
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
                          Text(
                            books[i].number.isEmpty
                                ? books[i].seriesName
                                : '${books[i].seriesName}  ·  ${l.bookNumber(books[i].number)}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                          ),
                        ]),
                      ),
                    ]),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                        onPressed: () => Navigator.pop(ctx, books[i].itemId),
                        child: Text(l.recommendationOpen),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actions: [
            TextButton(
              style: TextButton.styleFrom(foregroundColor: cs.onSurfaceVariant),
              onPressed: () => Navigator.pop(ctx, _turnOff),
              child: Text(l.seriesArrivalsTurnOff),
            ),
            FilledButton(onPressed: () => Navigator.pop(ctx, ''), child: Text(l.gotIt)),
          ],
        );
      },
    );
  }
}
