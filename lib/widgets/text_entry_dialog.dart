import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

/// Asks for a longer piece of text. The text as written, or null when the
/// person backed out.
Future<String?> showTextEntryDialog(
  BuildContext context, {
  required String title,
  String initial = '',
  String? hint,
  int maxLength = 5000,
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _TextEntryDialog(title: title, initial: initial, hint: hint, maxLength: maxLength),
  );
}

// Owns its controller so it is let go with the dialog, after the closing
// animation has finished with it.
class _TextEntryDialog extends StatefulWidget {
  final String title;
  final String initial;
  final String? hint;
  final int maxLength;

  const _TextEntryDialog({required this.title, required this.initial, this.hint, required this.maxLength});

  @override
  State<_TextEntryDialog> createState() => _TextEntryDialogState();
}

class _TextEntryDialogState extends State<_TextEntryDialog> {
  late final TextEditingController _ctrl = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 460,
        child: TextField(
          controller: _ctrl,
          autofocus: true,
          minLines: 4,
          maxLines: 12,
          maxLength: widget.maxLength,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(hintText: widget.hint),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(onPressed: () => Navigator.pop(context, _ctrl.text), child: Text(l.save)),
      ],
    );
  }
}
