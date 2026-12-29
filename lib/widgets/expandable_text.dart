import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

/// Longer text shown as its first few lines, with a way to open the rest. A
/// text that already fits gets no button.
class ExpandableText extends StatefulWidget {
  final String text;
  final int lines;
  final TextStyle? style;

  const ExpandableText(this.text, {super.key, this.lines = 3, this.style});

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final style = widget.style ?? DefaultTextStyle.of(context).style;
    return LayoutBuilder(builder: (context, box) {
      final painter = TextPainter(
        text: TextSpan(text: widget.text, style: style),
        maxLines: widget.lines,
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
      )..layout(maxWidth: box.maxWidth);
      final long = painter.didExceedMaxLines;
      painter.dispose();
      return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Text(
          widget.text,
          style: style,
          maxLines: _open ? null : widget.lines,
          overflow: _open ? TextOverflow.visible : TextOverflow.ellipsis,
        ),
        if (long)
          InkWell(
            onTap: () => setState(() => _open = !_open),
            borderRadius: BorderRadius.circular(6),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                _open ? l.showLess : l.showMore,
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w600),
              ),
            ),
          ),
      ]);
    });
  }
}
