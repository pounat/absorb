import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/api_service.dart';
import '../services/player_settings.dart';
import 'overlay_toast.dart';
import 'reduce_motion.dart';
import 'settings_tiles.dart';

/// The Title order row on BookOrbit: whether titles and series sort skipping
/// a leading article or as written, kept on the account. Nothing on other
/// servers or on BookOrbit servers from before it.
class BookOrbitTitleOrderRow extends StatefulWidget {
  const BookOrbitTitleOrderRow({super.key});

  @override
  State<BookOrbitTitleOrderRow> createState() => _BookOrbitTitleOrderRowState();
}

class _BookOrbitTitleOrderRowState extends State<BookOrbitTitleOrderRow> {
  bool _loading = true;
  bool _loadFailed = false;
  bool _unsupported = false;
  bool _saving = false;
  TitleOrderMode? _server;
  TitleOrderMode? _shown;

  @override
  void initState() {
    super.initState();
    _load();
  }

  ApiService? _api() {
    final auth = context.read<AuthProvider>();
    if (!auth.isBookOrbit) return null;
    if (context.read<LibraryProvider>().isOffline) return null;
    return auth.apiService;
  }

  Future<void> _load() async {
    if (!_loading) {
      setState(() {
        _loading = true;
        _loadFailed = false;
      });
    }
    final api = _api();
    final res = api == null ? null : await api.titleOrder();
    if (!mounted) return;
    setState(() {
      _loading = false;
      _unsupported = res?.status == TitleOrderStatus.unsupported;
      _loadFailed = res == null || (!res.ok && !_unsupported);
      if (res != null && res.ok) _server = _shown = res.mode;
    });
  }

  Future<void> _save(TitleOrderMode mode) async {
    if (_saving || mode == _server) return;
    final l = AppLocalizations.of(context)!;
    final api = _api();
    setState(() {
      _saving = true;
      _shown = mode;
    });
    final res = api == null
        ? const TitleOrderResult(TitleOrderStatus.offline)
        : await api.setTitleOrder(mode);
    if (!mounted) return;
    if (res.ok) {
      setState(() {
        _saving = false;
        _server = _shown = res.mode;
      });
      return;
    }
    showOverlayToast(context, _failureText(l, res), icon: Icons.error_outline_rounded);
    // Back to what the server really holds, never the choice that failed.
    final now = api == null ? null : await api.titleOrder();
    if (!mounted) return;
    setState(() {
      _saving = false;
      if (now != null && now.ok) _server = now.mode;
      _shown = _server;
    });
  }

  String _failureText(AppLocalizations l, TitleOrderResult res) => switch (res.status) {
        TitleOrderStatus.offline => l.titleOrderOffline,
        _ => l.titleOrderNotSaved,
      };

  @override
  Widget build(BuildContext context) {
    if (!context.watch<AuthProvider>().isBookOrbit || _unsupported) return const SizedBox.shrink();
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);

    final Widget body;
    if (_loadFailed) {
      body = Row(
        key: const ValueKey('failed'),
        children: [
          Expanded(
            child: Text(l.titleOrderLoadFailed, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          ),
          TextButton(onPressed: _load, child: Text(l.retry)),
        ],
      );
    } else if (_loading) {
      body = Padding(
        key: const ValueKey('loading'),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: SizedBox.square(
          dimension: 16,
          child: CircularProgressIndicator(strokeWidth: 2, color: cs.onSurfaceVariant),
        ),
      );
    } else {
      body = Padding(
        key: const ValueKey('choice'),
        padding: const EdgeInsets.only(top: 12),
        child: SizedBox(
          width: double.infinity,
          child: SegmentedButton<TitleOrderMode>(
            showSelectedIcon: false,
            emptySelectionAllowed: true,
            segments: [
              for (final (mode, text) in [
                (TitleOrderMode.library, l.titleOrderSkipArticles),
                (TitleOrderMode.original, l.titleOrderAsWritten),
              ])
                ButtonSegment(
                  value: mode,
                  label: FittedBox(fit: BoxFit.scaleDown, child: Text(text, maxLines: 1)),
                ),
            ],
            selected: {?_shown},
            onSelectionChanged: _saving ? null : (selected) {
              if (selected.isNotEmpty) _save(selected.first);
            },
            style: const ButtonStyle(visualDensity: VisualDensity.compact),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Flexible(child: Text(l.titleOrderTitle, style: settingsRowTitleStyle(context))),
            if (_saving)
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: SizedBox.square(
                  dimension: 12,
                  child: CircularProgressIndicator(strokeWidth: 2, color: cs.onSurfaceVariant),
                ),
              ),
          ]),
          Text(l.statsBookChallengeOnServer, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
          AnimatedSwitcher(
            duration: still ? Duration.zero : paced(const Duration(milliseconds: 200)),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SizeTransition(sizeFactor: animation, axisAlignment: -1, child: child),
            ),
            child: body,
          ),
        ],
      ),
    );
  }
}
