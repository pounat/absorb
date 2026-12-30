import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../services/companion_announcements.dart';

/// Every announcement the server's admins have up, newest first, so one that
/// was closed too fast can be read again. Opening the page counts as reading
/// them.
class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  List<Announcement>? _notes;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final auth = context.read<AuthProvider>();
    final session = await CompanionAnnouncements.session(auth);
    final notes = session == null ? null : await CompanionAnnouncements.list(session);
    if (!mounted) return;
    setState(() {
      _notes = notes;
      _loading = false;
    });
    final unread = [for (final a in notes ?? const <Announcement>[]) if (!a.seen) a.id];
    if (session != null && unread.isNotEmpty) {
      await CompanionAnnouncements.markSeen(session, unread);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final when = DateFormat.yMMMd(l.localeName);
    final notes = _notes;

    Widget body;
    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (notes == null || notes.isEmpty) {
      body = ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 96, 24, 24),
            child: Text(
              notes == null ? l.announcementsLoadFailed : l.announcementNone,
              textAlign: TextAlign.center,
              style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
            ),
          ),
        ],
      );
    } else {
      body = ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        itemCount: notes.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final note = notes[i];
          return Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SelectableText(note.text, style: tt.bodyLarge),
              const SizedBox(height: 8),
              Row(children: [
                Expanded(
                  child: Text(
                    note.by.isEmpty
                        ? when.format(note.at)
                        : '${l.announcementFrom(note.by)}  ·  ${when.format(note.at)}',
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ),
                if (!note.seen)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: cs.primary.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(l.announcementNew,
                        style: tt.labelSmall?.copyWith(color: cs.primary, fontWeight: FontWeight.w600)),
                  ),
              ]),
            ]),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.announcementsTitle)),
      body: RefreshIndicator(onRefresh: _load, child: body),
    );
  }
}
