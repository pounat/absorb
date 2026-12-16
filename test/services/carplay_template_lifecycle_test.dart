import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_carplay/flutter_carplay.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const methodChannel = MethodChannel('com.oguzhnatly.flutter_carplay');
  const eventChannel = MethodChannel('com.oguzhnatly.flutter_carplay/event');

  test(
    'reports native push failure and forwards the removed template ID',
    () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      final messenger = binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(eventChannel, (_) async => null);
      final carplay = FlutterCarplay();
      addTearDown(() {
        carplay.closeConnection();
        messenger.setMockMethodCallHandler(methodChannel, null);
        messenger.setMockMethodCallHandler(eventChannel, null);
        debugDefaultTargetPlatformOverride = null;
      });

      final removed = <String>[];
      carplay.addListenerOnTemplateRemoved(removed.add);
      final template = CPListTemplate(sections: [], systemIcon: 'list.bullet');

      messenger.setMockMethodCallHandler(methodChannel, (call) async {
        expect(call.method, 'pushTemplate');
        expect(call.arguments['waitForTransition'], isTrue);
        return false;
      });
      expect(
        await FlutterCarplay.push(template: template, waitForTransition: true),
        isFalse,
      );

      Future<void> removeTemplate(String id) async {
        await messenger.handlePlatformMessage(
          eventChannel.name,
          const StandardMethodCodec().encodeSuccessEnvelope({
            'type': 'onScreenBackButtonPressed',
            'data': {'elementId': id},
          }),
          (_) {},
        );
        await Future<void>.delayed(Duration.zero);
      }

      await removeTemplate(template.uniqueId);
      expect(removed, [template.uniqueId]);

      carplay.removeListenerOnTemplateRemoved();
      await removeTemplate('another-template');
      expect(removed, [template.uniqueId]);
    },
  );
  test('requests a guarded pop for only the chosen template', () async {
    final messenger = binding.defaultBinaryMessenger;
    addTearDown(() => messenger.setMockMethodCallHandler(methodChannel, null));

    final requestedIds = <String?>[];
    messenger.setMockMethodCallHandler(methodChannel, (call) async {
      expect(call.method, 'popTemplate');
      expect(call.arguments['count'], 1);
      final templateId = call.arguments['ifTopTemplateId'] as String?;
      requestedIds.add(templateId);
      return templateId == 'current-chapters';
    });

    expect(await FlutterCarplay.pop(ifTopTemplateId: 'old-chapters'), isFalse);
    expect(
      await FlutterCarplay.pop(ifTopTemplateId: 'current-chapters'),
      isTrue,
    );
    expect(requestedIds, ['old-chapters', 'current-chapters']);
  });
}
