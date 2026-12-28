import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../services/companion_recommendations.dart';
import 'adaptive_modal.dart';
import 'overlay_toast.dart';
import 'small_cover.dart';

/// Picks who on the server to recommend a book to, with a line to go along.
Future<void> showRecommendSheet(
  BuildContext context, {
  required String itemId,
  required String title,
  required String author,
}) {
  return showAdaptiveActionMenu<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (ctx) => _RecommendSheet(itemId: itemId, title: title, author: author),
  );
}

class _RecommendSheet extends StatefulWidget {
  final String itemId;
  final String title;
  final String author;

  const _RecommendSheet({required this.itemId, required this.title, required this.author});

  @override
  State<_RecommendSheet> createState() => _RecommendSheetState();
}

class _RecommendSheetState extends State<_RecommendSheet> {
  final _note = TextEditingController();
  final _picked = <String>{};
  List<ServerPerson>? _people;
  bool _loading = true;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final session = await CompanionRecommendations.session(context.read<AuthProvider>());
    final people = session == null ? null : await CompanionRecommendations.people(session);
    if (!mounted) return;
    setState(() {
      _people = people;
      _loading = false;
    });
  }

  Future<void> _send() async {
    if (_picked.isEmpty || _sending) return;
    final l = AppLocalizations.of(context)!;
    setState(() => _sending = true);
    final session = await CompanionRecommendations.session(context.read<AuthProvider>());
    final sent = session != null &&
        await CompanionRecommendations.send(
          session,
          itemId: widget.itemId,
          title: widget.title,
          author: widget.author,
          to: _picked,
          note: _note.text,
        );
    if (!mounted) return;
    if (!sent) {
      setState(() => _sending = false);
      showOverlayToast(context, l.recommendFailed, icon: Icons.error_outline_rounded);
      return;
    }
    Navigator.pop(context);
    showOverlayToast(context, l.recommendSent, icon: Icons.recommend_rounded);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final people = _people ?? const <ServerPerson>[];
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(8, 0, 8, 16 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
          child: Row(children: [
            SmallCover(itemId: widget.itemId, size: 48),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.recommendTo, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                Text(widget.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ]),
            ),
          ]),
        ),
        if (_loading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (people.isEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Text(_people == null ? l.recommendFailed : l.recommendNoPeople,
                style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          )
        else ...[
          for (final p in people)
            CheckboxListTile(
              value: _picked.contains(p.id),
              title: Text(p.name.isEmpty ? l.unknown : p.name),
              onChanged: _sending
                  ? null
                  : (on) => setState(() => on == true ? _picked.add(p.id) : _picked.remove(p.id)),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              controller: _note,
              enabled: !_sending,
              minLines: 1,
              maxLines: 4,
              maxLength: 500,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: l.recommendNoteHint,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: FilledButton(
                onPressed: _picked.isEmpty || _sending ? null : _send,
                child: Text(l.recommendSend),
              ),
            ),
          ),
        ],
      ]),
    );
  }
}
