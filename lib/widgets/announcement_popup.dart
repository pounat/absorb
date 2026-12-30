import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../services/companion_announcements.dart';
import 'recommendation_popup.dart';
import 'series_arrival_popup.dart';

/// Shows the announcements from the server's admins that this person has not
/// read yet, and records them as read once they press the button. Closed any
/// other way they stay unread, and come up again the next time the app
/// starts. Does nothing on a server with no Absorb companion.
class AnnouncementPopup {
  AnnouncementPopup._();

  static const _every = Duration(minutes: 2);

  // Someone signing in for the first time should not be walked through a
  // month-old pile of notes.
  static const _stillNews = Duration(days: 30);

  static DateTime? _lastLook;
  static String? _lastLookFor;
  static bool _busy = false;
  // Shown in this run of the app, so one closed without the button, or one
  // the companion could not be told about, does not keep coming back. Kept
  // by account: what one person saw says nothing about the next person to
  // sign in on the same phone.
  static final _shownTo = <String, Set<String>>{};

  static Future<void> check(BuildContext context) async {
    final auth = context.read<AuthProvider>();
    if (_busy || auth.isSignedOut) return;
    final account = '${auth.serverUrl}|${auth.username}';
    final now = DateTime.now();
    if (_lastLookFor == account && _lastLook != null && now.difference(_lastLook!) < _every) return;
    _busy = true;
    try {
      _lastLook = now;
      _lastLookFor = account;
      await _announcements(context, auth, account, now);
      // One after the other, so the two never land on top of each other.
      if (context.mounted) await RecommendationPopup.check(context, auth, account);
      if (context.mounted) await SeriesArrivalPopup.check(context, auth, account);
    } finally {
      _busy = false;
    }
  }

  static Future<void> _announcements(BuildContext context, AuthProvider auth, String account, DateTime now) async {
    final session = await CompanionAnnouncements.session(auth);
    if (session == null) return;
    final all = await CompanionAnnouncements.list(session);
    if (all == null) return;
    final shown = _shownTo.putIfAbsent(account, () => <String>{});
    final unread = [for (final a in all) if (!a.seen && !shown.contains(a.id)) a];
    final fresh = [for (final a in unread) if (now.difference(a.at) < _stillNews) a];
    if (unread.isEmpty) return;
    var read = true;
    if (fresh.isNotEmpty) {
      if (!context.mounted) return;
      read = await _show(context, fresh);
    }
    shown.addAll(unread.map((a) => a.id));
    if (!read) return;
    await CompanionAnnouncements.markSeen(session, unread.map((a) => a.id));
  }

  /// True when the person pressed the button, which is the only thing that
  /// counts as having read them.
  static Future<bool> _show(BuildContext context, List<Announcement> notes) async {
    final read = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        final l = AppLocalizations.of(ctx)!;
        final cs = Theme.of(ctx).colorScheme;
        final tt = Theme.of(ctx).textTheme;
        final when = DateFormat.yMMMd(l.localeName);
        return AlertDialog(
          icon: const Icon(Icons.campaign_rounded),
          title: Text(notes.length == 1 ? l.announcementTitle : l.announcementsTitle),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < notes.length; i++) ...[
                    if (i > 0)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Divider(height: 1, color: cs.onSurface.withValues(alpha: 0.1)),
                      ),
                    SelectableText(notes[i].text, style: tt.bodyLarge),
                    const SizedBox(height: 6),
                    Text(
                      notes[i].by.isEmpty
                          ? when.format(notes[i].at)
                          : '${l.announcementFrom(notes[i].by)}  ·  ${when.format(notes[i].at)}',
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.gotIt)),
          ],
        );
      },
    );
    return read == true;
  }
}
