import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/companion_reading.dart';
import '../widgets/book_detail_sheet.dart';
import '../widgets/listen_from_spot.dart';
import '../widgets/overlay_toast.dart';
import '../widgets/small_cover.dart';

/// What the people on this server who chose to share are reading, and the
/// switch for sharing your own.
class ReadingNowScreen extends StatefulWidget {
  const ReadingNowScreen({super.key});

  @override
  State<ReadingNowScreen> createState() => _ReadingNowScreenState();
}

class _ReadingNowScreenState extends State<ReadingNowScreen> {
  List<ReadingPerson>? _people;
  bool _sharing = false;
  bool _loading = true;
  bool _changing = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final session = await CompanionReading.session(context.read<AuthProvider>());
    final all = session == null ? null : await CompanionReading.everyone(session);
    if (!mounted) return;
    setState(() {
      _people = all?.people;
      if (all != null) _sharing = all.sharing;
      _loading = false;
    });
  }

  Future<void> _setSharing(bool on) async {
    if (_changing) return;
    final l = AppLocalizations.of(context)!;
    final auth = context.read<AuthProvider>();
    final lib = context.read<LibraryProvider>();
    setState(() => _changing = true);
    final session = await CompanionReading.session(auth);
    final now = session == null ? null : await CompanionReading.setSharing(session, on);
    // Straight away, so turning it on shows something.
    if (now != null && on) await CompanionReading.sync(auth, lib, force: true);
    if (!mounted) return;
    setState(() => _changing = false);
    if (now == null) {
      showOverlayToast(context, l.readingShareFailed, icon: Icons.error_outline_rounded);
      return;
    }
    setState(() => _sharing = now.sharing);
    await _load();
  }

  Future<void> _pin(ReadingPerson p) async {
    final l = AppLocalizations.of(context)!;
    final session = await CompanionReading.session(context.read<AuthProvider>());
    final all = session == null ? null : await CompanionReading.pin(session, p.id, !p.pinned);
    if (!mounted) return;
    if (all == null) {
      showOverlayToast(context, l.readingShareFailed, icon: Icons.error_outline_rounded);
      return;
    }
    setState(() => _people = all.people);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final people = _people;

    return Scaffold(
      appBar: AppBar(title: Text(l.readingNowTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                children: [
                  if (people != null)
                    Card(
                      elevation: 0,
                      color: cs.surfaceContainerHigh,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      child: SwitchListTile(
                        value: _sharing,
                        onChanged: _changing ? null : _setSharing,
                        title: Text(l.readingShareMine),
                        subtitle: Text(l.readingShareMineSubtitle,
                            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  if (people == null || people.isEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 64, 8, 24),
                      child: Text(
                        people == null ? l.readingLoadFailed : l.readingNobody,
                        textAlign: TextAlign.center,
                        style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                      ),
                    )
                  else
                    for (final p in people) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(4, 12, 0, 0),
                        child: Row(children: [
                          Expanded(
                            child: Text(
                              p.me ? l.ratingsYou : (p.name.isEmpty ? l.unknown : p.name),
                              style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                          if (!p.me && p.id.isNotEmpty)
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: Icon(p.pinned ? Icons.push_pin_rounded : Icons.push_pin_outlined, size: 20),
                              color: p.pinned ? cs.primary : cs.onSurfaceVariant,
                              tooltip: p.pinned ? l.readingUnpin : l.readingPin,
                              onPressed: () => _pin(p),
                            )
                          else
                            const SizedBox(height: 40),
                        ]),
                      ),
                      Material(
                        color: cs.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(14),
                        clipBehavior: Clip.antiAlias,
                        child: Column(children: [
                          for (final b in p.items)
                            InkWell(
                              onTap: () => showBookDetailSheet(context, b.id),
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(12, 10, 6, 10),
                                child: Row(children: [
                                  SmallCover(itemId: b.id, size: 52),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                      Text(b.title.isEmpty ? l.unknown : b.title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: tt.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                                      if (b.author.isNotEmpty)
                                        Text(b.author,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                                      const SizedBox(height: 2),
                                      Text(
                                        b.finished
                                            ? l.finished
                                            : [
                                                if (b.chapter.isNotEmpty) b.chapter,
                                                '${(b.progress * 100).round()}%',
                                              ].join('  ·  '),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                                      ),
                                    ]),
                                  ),
                                  if (!p.me && !b.finished && b.position != null)
                                    IconButton(
                                      icon: const Icon(Icons.headphones_rounded),
                                      color: cs.onSurfaceVariant,
                                      tooltip: l.readingListenFromHere,
                                      onPressed: () => listenFromSpot(
                                        context,
                                        itemId: b.id,
                                        who: p.name.isEmpty ? l.unknown : p.name,
                                        position: b.position!,
                                        chapter: b.chapter,
                                      ),
                                    )
                                  else
                                    const SizedBox(width: 8),
                                ]),
                              ),
                            ),
                        ]),
                      ),
                    ],
                ],
              ),
            ),
    );
  }
}
