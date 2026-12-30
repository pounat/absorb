import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/api_service.dart';
import '../services/player_settings.dart';
import 'overlay_toast.dart';
import 'reduce_motion.dart';
import 'settings_tiles.dart';

/// The Reading challenge row on BookOrbit: the books-a-year goal kept on the
/// account, the same one BookOrbit's own goal card edits. Nothing on other
/// servers, where the row keeps its goal on the device.
class BookOrbitYearGoalRow extends StatefulWidget {
  const BookOrbitYearGoalRow({super.key});

  /// What the plus button starts from when no goal is set, as BookOrbit's
  /// own editor does.
  static const startingGoal = 12;

  /// How long the stepper waits for more taps before it saves.
  static const saveDelay = Duration(milliseconds: 800);

  @override
  State<BookOrbitYearGoalRow> createState() => _BookOrbitYearGoalRowState();
}

class _BookOrbitYearGoalRowState extends State<BookOrbitYearGoalRow> {
  static final _clear = Object();

  bool _loading = true;
  bool _loadFailed = false;
  bool _saving = false;
  int? _server;
  int? _shown;
  Timer? _pending;
  ApiService? _pendingApi;
  bool _saveAgain = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    // Leaving the page right after a tap still saves it, with nothing left to show the outcome on.
    if (_pending?.isActive == true && _shown != _server) unawaited(_pendingApi?.setYearBookGoal(_shown));
    _pending?.cancel();
    super.dispose();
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
    final res = api == null ? null : await api.yearBookGoal();
    if (!mounted) return;
    setState(() {
      _loading = false;
      _loadFailed = res == null || !res.ok;
      if (res != null && res.ok) _server = _shown = res.books;
    });
  }

  void _step(int? next) {
    setState(() => _shown = next);
    _pendingApi = _api();
    _pending?.cancel();
    _pending = Timer(BookOrbitYearGoalRow.saveDelay, () => _save(_shown));
  }

  Future<void> _save(int? books) async {
    _pending?.cancel();
    if (_saving) {
      _saveAgain = true;
      return;
    }
    if (books == _server) return;
    final l = AppLocalizations.of(context)!;
    final api = _api();
    setState(() => _saving = true);
    final res = api == null
        ? const YearBookGoalResult(YearBookGoalStatus.offline)
        : await api.setYearBookGoal(books);
    if (!mounted) return;
    if (res.ok) {
      setState(() {
        _saving = false;
        _server = res.books;
        if (!_saveAgain) _shown = res.books;
      });
      if (_saveAgain) {
        _saveAgain = false;
        unawaited(_save(_shown));
      }
      return;
    }
    _saveAgain = false;
    _pending?.cancel();
    showOverlayToast(context, _failureText(l, res), icon: Icons.error_outline_rounded);
    // Back to what the server really holds, never the value that failed.
    final now = api == null ? null : await api.yearBookGoal();
    if (!mounted) return;
    setState(() {
      _saving = false;
      if (now != null && now.ok) _server = now.books;
      _shown = _server;
    });
  }

  String _failureText(AppLocalizations l, YearBookGoalResult res) => switch (res.status) {
        YearBookGoalStatus.offline => l.statsServerBookGoalOffline,
        YearBookGoalStatus.timeout => l.statsServerBookGoalTimeout,
        YearBookGoalStatus.serverError => l.statsServerBookGoalServerError,
        YearBookGoalStatus.invalid => l.statsServerBookGoalRange(YearBookGoalResult.max),
        _ => res.message == null ? l.statsServerBookGoalNotSaved : l.statsServerBookGoalRefused(res.message!),
      };

  Future<void> _editTyped() async {
    final l = AppLocalizations.of(context)!;
    final input = await showDialog<Object>(
      context: context,
      builder: (_) => _GoalDialog(current: _shown, clear: _clear),
    );
    if (input == null || !mounted) return;
    if (identical(input, _clear)) {
      _commit(null);
      return;
    }
    final books = int.tryParse('$input'.trim());
    if (books == null || !YearBookGoalResult.isValid(books)) {
      showOverlayToast(context, l.statsServerBookGoalRange(YearBookGoalResult.max), icon: Icons.error_outline_rounded);
      return;
    }
    _commit(books);
  }

  void _commit(int? books) {
    setState(() => _shown = books);
    _save(books);
  }

  @override
  Widget build(BuildContext context) {
    if (!context.watch<AuthProvider>().isBookOrbit) return const SizedBox.shrink();
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
    final ready = !_loading && !_loadFailed;
    final shown = _shown;

    final Widget body;
    if (_loadFailed) {
      body = Row(
        key: const ValueKey('failed'),
        children: [
          Expanded(
            child: Text(l.statsServerBookGoalLoadFailed, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          ),
          TextButton(onPressed: _load, child: Text(l.retry)),
        ],
      );
    } else {
      body = Row(
        key: const ValueKey('stepper'),
        children: [
          Expanded(
            child: Row(children: [
              Flexible(
                child: Text(l.statsBookChallengeDesc, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
              ),
              if (_saving)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: SizedBox.square(
                    dimension: 12,
                    child: CircularProgressIndicator(strokeWidth: 2, color: cs.onSurfaceVariant),
                  ),
                ),
            ]),
          ),
          IconButton(
            onPressed: ready && shown != null ? () => _step(shown > YearBookGoalResult.min ? shown - 1 : null) : null,
            icon: const Icon(Icons.remove_circle_outline_rounded),
            color: cs.primary,
            visualDensity: VisualDensity.compact,
          ),
          InkWell(
            onTap: ready ? _editTyped : null,
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 72,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: _loading
                    ? Center(
                        child: SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2, color: cs.onSurfaceVariant),
                        ),
                      )
                    : FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(shown == null ? l.statsGoalOff : l.statsBooksShort(shown),
                            maxLines: 1,
                            textAlign: TextAlign.center,
                            style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                      ),
              ),
            ),
          ),
          IconButton(
            onPressed: ready && (shown == null || shown < YearBookGoalResult.max)
                ? () => _step(shown == null ? BookOrbitYearGoalRow.startingGoal : shown + 1)
                : null,
            icon: const Icon(Icons.add_circle_outline_rounded),
            color: cs.primary,
            visualDensity: VisualDensity.compact,
          ),
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.statsBookChallengeTitle, style: settingsRowTitleStyle(context)),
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

/// Takes a typed goal. Owns its text controller so the controller outlives
/// the dialog's closing animation.
class _GoalDialog extends StatefulWidget {
  const _GoalDialog({required this.current, required this.clear});

  final int? current;

  /// Popped when the goal is cleared, instead of the typed text.
  final Object clear;

  @override
  State<_GoalDialog> createState() => _GoalDialogState();
}

class _GoalDialogState extends State<_GoalDialog> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    final text = widget.current?.toString() ?? '';
    _ctrl = TextEditingController(text: text)..selection = TextSelection(baseOffset: 0, extentOffset: text.length);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l.statsBookChallengeTitle),
      content: TextField(
        controller: _ctrl,
        autofocus: true,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(hintText: l.statsBookChallengeDesc),
        onSubmitted: (v) => Navigator.pop(context, v),
      ),
      actions: [
        if (widget.current != null)
          TextButton(onPressed: () => Navigator.pop(context, widget.clear), child: Text(l.clear)),
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(onPressed: () => Navigator.pop(context, _ctrl.text), child: Text(l.save)),
      ],
    );
  }
}
