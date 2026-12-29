import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../services/companion_logs.dart';
import '../services/companion_service.dart';
import '../services/server_log_export_service.dart';
import '../widgets/expressive.dart';
import '../widgets/live_log_list.dart';
import '../widgets/overlay_toast.dart';

/// The Absorb companion's own log, for an admin of the server. A companion
/// that can hold an ask sends new lines on its own while this is open.
class CompanionLogsScreen extends StatefulWidget {
  const CompanionLogsScreen({super.key});

  @override
  State<CompanionLogsScreen> createState() => _CompanionLogsScreenState();
}

class _CompanionLogsScreenState extends State<CompanionLogsScreen> with WidgetsBindingObserver {
  static const _wait = 25;
  static const _minGap = Duration(seconds: 1);
  static const _firstBackOff = Duration(seconds: 3);
  static const _maxBackOff = Duration(seconds: 30);

  final _shown = CompanionLogLines();
  CompanionLogs? _logs;
  List<String> _lines = const [];
  bool _loading = true;
  int _epoch = 0;
  int _loadGen = 0;
  int _liveGen = 0;
  bool _inFront = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final state = WidgetsBinding.instance.lifecycleState;
    _inFront = state == null || state == AppLifecycleState.resumed || state == AppLifecycleState.inactive;
    _load();
  }

  @override
  void dispose() {
    _liveGen++;
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        if (_inFront) return;
        _inFront = true;
        _startLive();
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        _inFront = false;
        _liveGen++;
      case AppLifecycleState.inactive:
        break;
    }
  }

  Future<void> _load() async {
    _liveGen++;
    final gen = ++_loadGen;
    setState(() => _loading = true);
    final s = await CompanionService.instance.session(context.read<AuthProvider>());
    if (!mounted || gen != _loadGen) return;
    final logs = s == null ? CompanionLogsService.unreachable : await CompanionLogsService.fetch(s);
    if (!mounted || gen != _loadGen) return;
    setState(() {
      _logs = logs;
      _loading = false;
      if (logs.outcome == CompanionLogsOutcome.ok) {
        _shown.take(logs);
        _lines = List.of(_shown.lines);
        _epoch++;
      }
    });
    _startLive();
  }

  void _startLive() {
    if (!mounted || !_inFront || _loading || !_shown.live) return;
    if (_logs?.outcome != CompanionLogsOutcome.ok) return;
    unawaited(_live(++_liveGen));
  }

  bool _keepGoing(int gen) => mounted && gen == _liveGen && _inFront;

  // Asks again and again while the screen is open and the app is in front.
  // Each ask is held by the companion until there is a new line.
  Future<void> _live(int gen) async {
    var backOff = Duration.zero;
    while (_keepGoing(gen) && _shown.live) {
      final began = DateTime.now();
      final s = await CompanionService.instance.session(context.read<AuthProvider>());
      if (!_keepGoing(gen)) return;
      final answer = s == null
          ? CompanionLogsService.unreachable
          : await CompanionLogsService.fetch(s, since: _shown.stamp, wait: _wait);
      if (!_keepGoing(gen)) return;
      if (answer.outcome == CompanionLogsOutcome.ok) {
        backOff = Duration.zero;
        final hadLines = answer.lines.isNotEmpty || !answer.added;
        _shown.take(answer);
        if (hadLines) setState(() => _lines = List.of(_shown.lines));
        final rest = _minGap - DateTime.now().difference(began);
        if (rest > Duration.zero) await Future.delayed(rest);
        continue;
      }
      // Nothing to wait for: this sign-in may not read it, or the companion
      // went back to one without the log.
      if (answer.outcome == CompanionLogsOutcome.notAdmin || answer.outcome == CompanionLogsOutcome.tooOld) {
        debugPrint('[CompanionLogs] stopped following the log: ${answer.outcome.name}');
        return;
      }
      backOff = backOff == Duration.zero
          ? _firstBackOff
          : (backOff * 2 > _maxBackOff ? _maxBackOff : backOff * 2);
      debugPrint('[CompanionLogs] no new lines (${answer.outcome.name} ${answer.status ?? ''}), next try in ${backOff.inSeconds}s');
      await Future.delayed(backOff);
    }
  }

  Future<void> _save(BuildContext buttonContext) async {
    final lines = _lines;
    if (lines.isEmpty) return;
    final now = DateTime.now();
    String two(int v) => v.toString().padLeft(2, '0');
    final fileName = 'absorb-companion-${now.year}-${two(now.month)}-${two(now.day)}.log';
    final box = buttonContext.findRenderObject();
    final origin = box is RenderBox ? box.localToGlobal(Offset.zero) & box.size : null;
    try {
      await ServerLogExportService.exportText(
        fileName: fileName,
        content: '${lines.join('\n')}\n',
        sharePositionOrigin: origin,
        subject: 'Absorb companion log',
      );
    } catch (e) {
      debugPrint('[CompanionLogs] could not save the log: $e');
      if (!mounted) return;
      showOverlayToast(context, AppLocalizations.of(context)!.failedToShare(e.toString()),
          icon: Icons.error_outline_rounded);
    }
  }

  String _reason(AppLocalizations l, CompanionLogs logs) => switch (logs.outcome) {
        CompanionLogsOutcome.notAdmin => l.companionLogsNotAdmin,
        CompanionLogsOutcome.signIn => l.companionLogsSignIn,
        CompanionLogsOutcome.unreachable => l.companionLogsUnreachable,
        _ => logs.status == null ? l.companionLogsFailed : l.companionLogsAnswered(logs.status!),
      };

  Widget _message(ColorScheme cs, TextTheme tt, IconData icon, String title, {String? detail, bool retry = false}) {
    final l = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 40, color: cs.onSurfaceVariant.withValues(alpha: 0.6)),
          const SizedBox(height: 12),
          Text(title, textAlign: TextAlign.center, style: tt.titleSmall?.copyWith(color: cs.onSurface)),
          if (detail != null) ...[
            const SizedBox(height: 6),
            Text(detail, textAlign: TextAlign.center, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
          ],
          if (retry) ...[
            const SizedBox(height: 12),
            OutlinedButton(onPressed: _load, child: Text(l.retry)),
          ],
        ]),
      ),
    );
  }

  Widget _row(BuildContext context, String line, bool wide) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Text(
        line,
        style: tt.bodySmall?.copyWith(
          color: cs.onSurface.withValues(alpha: 0.88),
          fontFamily: 'monospace',
          height: 1.35,
        ),
      ),
    );
  }

  Widget _body(AppLocalizations l, ColorScheme cs, TextTheme tt) {
    final logs = _logs;
    if (logs == null) return const Center(child: AdaptiveSpinner(strokeWidth: 2));
    if (logs.outcome == CompanionLogsOutcome.tooOld) {
      return _message(cs, tt, Icons.update_rounded, l.companionLogsTooOld);
    }
    if (logs.outcome != CompanionLogsOutcome.ok) {
      return _message(cs, tt, Icons.error_outline_rounded, l.companionLogsFailed, detail: _reason(l, logs), retry: true);
    }
    if (_lines.isEmpty) return _message(cs, tt, Icons.notes_rounded, l.companionLogsEmpty);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: LiveLogList(lines: _lines, epoch: _epoch, rowBuilder: _row),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final hasLines = _logs?.outcome == CompanionLogsOutcome.ok && _lines.isNotEmpty;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.companionLogs),
        actions: [
          if (_loading && _logs != null)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(width: 16, height: 16, child: AdaptiveSpinner(strokeWidth: 2)),
            )
          else
            IconButton(
              tooltip: l.refreshTooltip,
              onPressed: _loading ? null : _load,
              icon: Icon(Icons.refresh_rounded, color: cs.onSurfaceVariant),
            ),
          Builder(
            builder: (buttonContext) => IconButton(
              tooltip: l.companionLogsSave,
              onPressed: hasLines && !_loading ? () => _save(buttonContext) : null,
              icon: Icon(Icons.download_rounded, color: hasLines ? cs.onSurfaceVariant : null),
            ),
          ),
        ],
      ),
      body: _body(l, cs, tt),
    );
  }
}
