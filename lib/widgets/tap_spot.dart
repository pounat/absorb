import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// The last thing tapped, so a pop-up can grow out of the very button that
/// opened it without every button having to say where it is.
abstract final class TapSpot {
  static Offset? _at;
  static int _view = 0;
  static DateTime _when = DateTime(0);
  static bool _listening = false;

  static void listen() {
    if (_listening) return;
    _listening = true;
    GestureBinding.instance.pointerRouter.addGlobalRoute((event) {
      if (event is! PointerUpEvent) return;
      _at = event.position;
      _view = event.viewId;
      _when = DateTime.now();
    });
  }

  /// What was tapped, or null when that was a while ago or was a whole page.
  static Rect? of(BuildContext context) {
    final at = _at;
    if (at == null || DateTime.now().difference(_when) > const Duration(seconds: 4)) return null;
    final screen = MediaQuery.sizeOf(context);
    final hit = HitTestResult();
    RendererBinding.instance.hitTestInView(hit, at, _view);
    for (final entry in hit.path) {
      final box = entry.target;
      if (box is! RenderPointerListener || box.onPointerDown == null || !box.attached || !box.hasSize) continue;
      final rect = MatrixUtils.transformRect(box.getTransformTo(null), Offset.zero & box.size);
      if (rect.height > screen.height * 0.35) break;
      if (rect.height >= 16 && rect.width >= 16) return rect;
    }
    return Rect.fromCenter(center: at, width: 96, height: 36);
  }
}
