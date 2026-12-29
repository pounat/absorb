import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../services/companion_recommendations.dart';
import '../widgets/book_detail_sheet.dart';
import '../widgets/expandable_text.dart';
import '../widgets/overlay_toast.dart';
import '../widgets/small_cover.dart';

/// The books people on this server recommended to you, and the ones you
/// recommended to them. Opening the page counts as having seen yours.
class RecommendationsScreen extends StatefulWidget {
  const RecommendationsScreen({super.key});

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends State<RecommendationsScreen> {
  Recommendations? _lists;
  bool _loading = true;
  bool _forMe = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final session = await CompanionRecommendations.session(context.read<AuthProvider>());
    final lists = session == null ? null : await CompanionRecommendations.list(session);
    if (!mounted) return;
    setState(() {
      _lists = lists;
      _loading = false;
    });
    final unseen = [for (final r in lists?.received ?? const <Recommendation>[]) if (!r.seen) r.id];
    if (session != null && unseen.isNotEmpty) {
      await CompanionRecommendations.markSeen(session, unseen);
    }
  }

  Future<void> _remove(Recommendation r) async {
    final l = AppLocalizations.of(context)!;
    final session = await CompanionRecommendations.session(context.read<AuthProvider>());
    final lists = session == null ? null : await CompanionRecommendations.remove(session, r.id);
    if (!mounted) return;
    if (lists == null) {
      showOverlayToast(context, l.recommendationRemoveFailed, icon: Icons.error_outline_rounded);
      return;
    }
    setState(() => _lists = lists);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final when = DateFormat.yMMMd(l.localeName);
    final lists = _lists;
    final shown = lists == null ? const <Recommendation>[] : (_forMe ? lists.received : lists.sent);

    Widget body;
    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (shown.isEmpty) {
      body = ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 96, 24, 24),
            child: Text(
              lists == null
                  ? l.recommendationsLoadFailed
                  : (_forMe ? l.recommendationsNoneForYou : l.recommendationsNoneFromYou),
              textAlign: TextAlign.center,
              style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
            ),
          ),
        ],
      );
    } else {
      body = ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        itemCount: shown.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final r = shown[i];
          final names = r.to.map((n) => n.isEmpty ? l.unknown : n).join(', ');
          final who = _forMe
              ? l.recommendationFrom(r.from.isEmpty ? l.unknown : r.from)
              : l.recommendationTo(names);
          return Material(
            color: cs.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(14),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => showBookDetailSheet(context, r.itemId),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 4, 12),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  SmallCover(itemId: r.itemId, size: 56),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Flexible(
                          child: Text(r.title.isEmpty ? l.unknown : r.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: tt.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                        ),
                        if (!r.seen) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: cs.primary.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(l.announcementNew,
                                style: tt.labelSmall
                                    ?.copyWith(color: cs.primary, fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ]),
                      if (r.author.isNotEmpty)
                        Text(r.author,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                      if (r.note.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        ExpandableText(r.note, style: tt.bodyMedium?.copyWith(height: 1.4)),
                      ],
                      const SizedBox(height: 6),
                      Text('$who  ·  ${when.format(r.at)}',
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    ]),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    color: cs.onSurfaceVariant,
                    tooltip: l.remove,
                    onPressed: () => _remove(r),
                  ),
                ]),
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.recommendationsTitle)),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: true, label: Text(l.recommendationsForYou)),
                ButtonSegment(value: false, label: Text(l.recommendationsFromYou)),
              ],
              selected: {_forMe},
              onSelectionChanged: (s) => setState(() => _forMe = s.first),
            ),
          ),
        ),
        Expanded(child: RefreshIndicator(onRefresh: _load, child: body)),
      ]),
    );
  }
}
