import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

/// Sits over the live EPUB view only after an image is available.
class FoldedBookCover extends StatelessWidget {
  const FoldedBookCover({
    super.key,
    required this.cover,
    required this.title,
    required this.onDismiss,
  });

  final ImageProvider cover;
  final String title;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Image(
      image: cover,
      fit: BoxFit.contain,
      semanticLabel: title,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
      frameBuilder: (context, image, frame, _) {
        if (frame == null) return const SizedBox.shrink();
        return BlockSemantics(
          child: Listener(
            behavior: HitTestBehavior.opaque,
            child: Material(
              color: Colors.black,
              child: SafeArea(
                minimum: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: image),
                    const SizedBox(height: 12),
                    Center(
                      child: FilledButton(
                        onPressed: onDismiss,
                        child: Text(AppLocalizations.of(context)!.continueReading),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
