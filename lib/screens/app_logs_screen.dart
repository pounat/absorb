import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/api_service.dart';
import '../services/log_service.dart';
import '../services/server_log_export_service.dart';
import '../widgets/absorb_page_header.dart';
import '../widgets/live_log_list.dart';
import '../widgets/overlay_toast.dart';

/// Absorb's own log as it is written, from the newest lines kept in memory.
class AppLogsScreen extends StatefulWidget {
  const AppLogsScreen({super.key});

  @override
  State<AppLogsScreen> createState() => _AppLogsScreenState();
}

class _AppLogsScreenState extends State<AppLogsScreen> {
  static final _stamped = RegExp(r'^\[([^\]]*)\] ');

  final _log = LogService();
  final _searchController = TextEditingController();
  late List<String> _lines;
  String _query = '';
  int _epoch = 0;

  @override
  void initState() {
    super.initState();
    _lines = _log.recentLines;
    _log.changes.addListener(_onLines);
  }

  @override
  void dispose() {
    _log.changes.removeListener(_onLines);
    _searchController.dispose();
    super.dispose();
  }

  void _onLines() {
    if (!mounted) return;
    setState(() => _lines = _log.recentLines);
  }

  Future<void> _save(BuildContext buttonContext) async {
    final lines = LiveLogList.filter(_lines, _query);
    if (lines.isEmpty) return;
    final now = DateTime.now();
    String two(int v) => v.toString().padLeft(2, '0');
    final fileName = 'absorb-app-log-${now.year}-${two(now.month)}-${two(now.day)}.log';
    final content = StringBuffer()
      ..writeln('Absorb app log')
      ..writeln('App Version: ${ApiService.appVersionFull}')
      ..writeln('Exported: ${now.toIso8601String()}');
    if (_query.trim().isNotEmpty) content.writeln('Search: ${_query.trim()}');
    content.writeln();
    for (final line in lines) {
      content.writeln(line);
    }
    final box = buttonContext.findRenderObject();
    final origin = box is RenderBox ? box.localToGlobal(Offset.zero) & box.size : null;
    try {
      await ServerLogExportService.exportText(
        fileName: fileName,
        content: content.toString(),
        sharePositionOrigin: origin,
        subject: 'Absorb app log',
      );
    } catch (e) {
      debugPrint('[AppLogs] could not save the log: $e');
      if (!mounted) return;
      showOverlayToast(context, AppLocalizations.of(context)!.failedToShare(e.toString()),
          icon: Icons.error_outline_rounded);
    }
  }

  Future<void> _clear() async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.clearLogsQuestion),
        content: Text(l.clearLogsContent),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.clear)),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _log.clearLogs();
    if (!mounted) return;
    setState(() {
      _lines = _log.recentLines;
      _epoch++;
    });
    showOverlayToast(context, l.logsCleared, icon: Icons.delete_outline_rounded);
  }

  Widget _row(BuildContext context, String line, bool wide) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final match = _stamped.firstMatch(line);
    final stamp = match?.group(1) ?? '';
    final message = match == null ? line : line.substring(match.end);
    // The date is the same on nearly every line, so only the time shows.
    final t = stamp.indexOf('T');
    final time = t < 0 ? stamp : stamp.substring(t + 1, (t + 13).clamp(t + 1, stamp.length));
    final timeText = Text(
      time,
      style: tt.labelSmall?.copyWith(
        color: cs.onSurfaceVariant.withValues(alpha: 0.65),
        fontFamily: 'monospace',
      ),
    );
    final messageText = Text(
      message,
      style: tt.bodySmall?.copyWith(
        color: cs.onSurface.withValues(alpha: 0.88),
        fontFamily: 'monospace',
        height: 1.35,
      ),
    );
    if (!wide) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (time.isNotEmpty) ...[timeText, const SizedBox(height: 3)],
            messageText,
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 110, child: timeText),
          Expanded(child: messageText),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final hasLines = _lines.isNotEmpty;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 8, 0),
              child: Row(
                children: [
                  Expanded(
                    child: AbsorbPageHeader(title: l.appLogsTitle, padding: EdgeInsets.zero),
                  ),
                  Builder(
                    builder: (buttonContext) => IconButton(
                      tooltip: l.appLogsSave,
                      onPressed: hasLines ? () => _save(buttonContext) : null,
                      icon: Icon(Icons.download_rounded, color: hasLines ? cs.onSurfaceVariant : null),
                    ),
                  ),
                  IconButton(
                    tooltip: l.clearLogs,
                    onPressed: _clear,
                    icon: Icon(Icons.delete_outline_rounded, color: cs.onSurfaceVariant),
                  ),
                  IconButton(
                    icon: Icon(Icons.close_rounded, color: cs.onSurfaceVariant),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            if (!_log.enabled)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    l.appLogsOffNote,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  labelText: l.search,
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: hasLines
                    ? LiveLogList(
                        lines: _lines,
                        query: _query,
                        epoch: _epoch,
                        dividers: true,
                        rowBuilder: _row,
                      )
                    : Center(
                        child: Text(
                          l.appLogsEmpty,
                          style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant.withValues(alpha: 0.7)),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
