import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'grow_in.dart';

/// Log lines that keep growing, newest at the bottom. New lines show while
/// the list is at the bottom; once the reader scrolls up, what they see stays
/// put until they come back down or tap to go back to the newest.
class LiveLogList extends StatefulWidget {
  /// Every line, oldest first.
  final List<String> lines;

  /// Only lines holding this text are shown.
  final String query;

  /// Changed by the screen when what it shows starts over, like after a
  /// clear or a full reload, so the list goes back to the newest.
  final int epoch;

  final Widget Function(BuildContext context, String line, bool wide) rowBuilder;
  final bool dividers;

  const LiveLogList({
    super.key,
    required this.lines,
    required this.rowBuilder,
    this.query = '',
    this.epoch = 0,
    this.dividers = false,
  });

  /// The lines of [lines] that hold [query], case ignored.
  static List<String> filter(List<String> lines, String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return lines;
    return [for (final line in lines) if (line.toLowerCase().contains(q)) line];
  }

  @override
  State<LiveLogList> createState() => _LiveLogListState();
}

class _LiveLogListState extends State<LiveLogList> {
  static const _nearBottom = 48.0;

  final _scroll = ScrollController();
  late List<String> _shown;
  bool _following = true;

  // Set while the list is being taken back down, so passing through the
  // middle does not count as the reader scrolling up.
  bool _returning = false;

  @override
  void initState() {
    super.initState();
    _shown = LiveLogList.filter(widget.lines, widget.query);
    _scroll.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(LiveLogList old) {
    super.didUpdateWidget(old);
    final startOver = old.query != widget.query || old.epoch != widget.epoch;
    if (startOver || _following || widget.lines.isEmpty) {
      _shown = LiveLogList.filter(widget.lines, widget.query);
    }
    if (startOver && !_following) {
      _following = true;
      _scrollToNewest(animate: false);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  // The list is built from the bottom up, so the newest line is at offset 0.
  void _onScroll() {
    if (_returning) return;
    final atBottom = _scroll.position.pixels <= _nearBottom;
    if (atBottom == _following) return;
    setState(() {
      _following = atBottom;
      if (atBottom) _shown = LiveLogList.filter(widget.lines, widget.query);
    });
  }

  void _backToNewest() {
    setState(() {
      _following = true;
      _shown = LiveLogList.filter(widget.lines, widget.query);
    });
    _scrollToNewest(animate: true);
  }

  void _scrollToNewest({required bool animate}) {
    _returning = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        if (!mounted || !_scroll.hasClients) return;
        if (animate) {
          await _scroll.animateTo(0, duration: const Duration(milliseconds: 220), curve: Curves.easeOutCubic);
        } else {
          _scroll.jumpTo(0);
        }
      } finally {
        _returning = false;
        if (mounted && _scroll.hasClients) _onScroll();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    final shown = _shown;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.35)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 760;
          return Stack(
            children: [
              if (shown.isEmpty)
                Center(
                  child: Text(
                    l.logsNoMatch,
                    style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant.withValues(alpha: 0.7)),
                  ),
                )
              else
                SelectionArea(
                  child: Scrollbar(
                    controller: _scroll,
                    thumbVisibility: wide,
                    child: ListView.separated(
                      controller: _scroll,
                      reverse: true,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      itemCount: shown.length,
                      separatorBuilder: (_, __) => widget.dividers
                          ? Divider(height: 1, thickness: 1, color: cs.outlineVariant.withValues(alpha: 0.18))
                          : const SizedBox.shrink(),
                      itemBuilder: (context, i) => widget.rowBuilder(context, shown[shown.length - 1 - i], wide),
                    ),
                  ),
                ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 12,
                child: GrowIn(
                  show: !_following && shown.isNotEmpty,
                  child: Center(
                    child: Material(
                      color: cs.surfaceContainerHigh,
                      elevation: 2,
                      shape: const StadiumBorder(),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: _backToNewest,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.arrow_downward_rounded, size: 16, color: cs.onSurfaceVariant),
                              const SizedBox(width: 6),
                              Text(l.logsBackToNewest, style: tt.labelLarge?.copyWith(color: cs.onSurface)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
