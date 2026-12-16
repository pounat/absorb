import 'dart:convert';
import 'dart:typed_data';

import 'package:absorb/l10n/app_localizations.dart';
import 'package:absorb/widgets/folded_book_cover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpReader(
    WidgetTester tester,
    ImageProvider cover,
    VoidCallback advancePage,
    VoidCallback dismiss,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: advancePage,
                child: const Center(child: Text('EPUB page')),
              ),
              FoldedBookCover(
                cover: cover,
                title: 'Test book',
                onDismiss: dismiss,
              ),
            ],
          ),
        ),
      ),
    );
  }

  testWidgets('decoded cover blocks page turns and can be dismissed', (
    tester,
  ) async {
    final cover = MemoryImage(
      base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAIAAAADCAIAAAA2iEnWAAAAEklEQVR4nGN4WpHw981dBhQKAIt6DYoLf1mVAAAAAElFTkSuQmCC',
      ),
    );
    var taps = 0;
    var dismissed = false;
    await tester.runAsync(() async {
      await pumpReader(tester, cover, () => taps++, () => dismissed = true);
      final imageContext = tester.element(find.byType(FoldedBookCover));
      await precacheImage(cover, imageContext);
    });
    await tester.pumpAndSettle();

    expect(find.text('Continue Reading'), findsOneWidget);
    await tester.tapAt(tester.getCenter(find.text('EPUB page')));
    expect(taps, 0);
    await tester.tap(find.text('Continue Reading'));
    expect(dismissed, isTrue);
  });

  testWidgets('undecodable cover leaves the page visible and tappable', (
    tester,
  ) async {
    final cover = MemoryImage(Uint8List.fromList([1, 2, 3]));
    var taps = 0;
    await tester.runAsync(() async {
      await pumpReader(tester, cover, () => taps++, () => fail('No cover'));
      final imageContext = tester.element(find.byType(FoldedBookCover));
      await precacheImage(cover, imageContext, onError: (_, _) {});
    });
    await tester.pumpAndSettle();

    expect(find.text('Continue Reading'), findsNothing);
    await tester.tap(find.text('EPUB page'));
    expect(taps, 1);
  });
}
