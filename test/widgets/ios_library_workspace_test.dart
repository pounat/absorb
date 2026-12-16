import 'package:absorb/widgets/ios_library_workspace.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('expanded workspace fits the available safe area', () {
    const padding = EdgeInsets.fromLTRB(0, 24, 58, 24);
    bool expanded(double width, double height, {bool isIPhoneDuo = true}) =>
        useExpandedIOSWorkspace(
          Size(width, height),
          padding,
          isIPhoneDuo: isIPhoneDuo,
        );
    expect(expanded(750, 760), isTrue);
    expect(expanded(720, 760), isFalse);
    expect(expanded(850, 445), isFalse);
    expect(expanded(1024, 768, isIPhoneDuo: false), isFalse);
  });

  testWidgets('only expanded or covering details inset the workspace sides', (
    tester,
  ) async {
    const browsing = ValueKey('browsing content');
    const details = ValueKey('details content');
    const safeInsets = EdgeInsets.only(left: 30, right: 20);
    await tester.binding.setSurfaceSize(const Size(760, 440));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    Future<void> show({required bool expanded, required bool openBook}) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(context).copyWith(padding: safeInsets),
              child: IOSLibraryWorkspace(
                expanded: expanded,
                showDetails: openBook,
                hasSelectedBook: openBook,
                navigation: const SizedBox(),
                browsing: const SizedBox.expand(key: browsing),
                details: const SizedBox.expand(key: details),
              ),
            ),
          ),
        ),
      );
    }

    await show(expanded: false, openBook: false);
    expect(tester.getRect(find.byKey(browsing)).left, 0);
    expect(tester.getRect(find.byKey(browsing)).right, 760);
    await show(expanded: false, openBook: true);
    expect(tester.getRect(find.byKey(details)).left, 30);
    expect(tester.getRect(find.byKey(details)).right, 740);
    await show(expanded: true, openBook: false);
    expect(tester.getRect(find.byKey(browsing)).left, greaterThan(30));
    expect(tester.getRect(find.byKey(browsing)).right, 740);
  });

  testWidgets('folding keeps the library and the open detail mounted', (
    tester,
  ) async {
    const browsingKey = ValueKey('library');
    const detailsKey = ValueKey('detail');
    const railKey = ValueKey('rail');
    final search = TextEditingController();
    addTearDown(search.dispose);
    var detailTaps = 0;

    Future<void> resize(Size size) async {
      await tester.binding.setSurfaceSize(size);
      await tester.pumpAndSettle();
    }

    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.binding.setSurfaceSize(const Size(760, 720));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LayoutBuilder(
            builder: (context, constraints) {
              const safeInsets = EdgeInsets.only(left: 12, right: 36);
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(padding: safeInsets),
                child: IOSLibraryWorkspace(
                  expanded: useExpandedIOSWorkspace(
                    constraints.constrain(MediaQuery.sizeOf(context)),
                    safeInsets,
                    isIPhoneDuo: true,
                  ),
                  showDetails: true,
                  hasSelectedBook: true,
                  navigation: const SizedBox(key: railKey),
                  browsing: TextField(key: browsingKey, controller: search),
                  details: Center(
                    child: TextButton(
                      key: detailsKey,
                      onPressed: () => detailTaps++,
                      child: const Text('Read'),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );

    final library = find.byKey(browsingKey);
    final detail = find.byKey(detailsKey);
    await tester.enterText(library, 'fixture');
    final libraryState = tester.state(library);
    final detailElement = tester.element(detail);
    expect(find.byKey(railKey), findsOneWidget);
    expect(tester.getTopLeft(library).dx, greaterThan(12));
    expect(
      tester.getTopLeft(detail).dx,
      greaterThan(tester.getTopRight(library).dx),
    );

    await resize(const Size(390, 720));
    expect(find.byKey(railKey), findsNothing);
    expect(tester.state(library), same(libraryState));
    expect(tester.element(detail), same(detailElement));
    expect(tester.getCenter(detail).dx, closeTo(183, 1));
    await tester.tap(detail);
    expect(detailTaps, 1);

    await resize(const Size(760, 720));
    expect(find.byKey(railKey), findsOneWidget);
    expect(tester.state(library), same(libraryState));
    expect(tester.element(detail), same(detailElement));
    expect(search.text, 'fixture');
    expect(tester.takeException(), isNull);
  });
}
