import 'dart:ui_web' as ui_web;

import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

/// In a browser the book sits in a frame that takes every click over it,
/// even where the app draws a bar or a sheet on top. While something covers
/// the book the frame steps aside so the app gets those clicks.
void setReaderFrameTouchable(bool on) {
  final frames = web.document.querySelectorAll('iframe[id^="flutter_inappwebview-"]');
  for (var i = 0; i < frames.length; i++) {
    (frames.item(i) as web.HTMLElement).style.pointerEvents = on ? 'auto' : 'none';
  }
}

const _viewType = 'absorb-click-shield';
bool _registered = false;

/// Lets [child] take clicks while it floats over the book and the book
/// stays usable around it.
class ClickShield extends StatelessWidget {
  const ClickShield({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!_registered) {
      _registered = true;
      ui_web.platformViewRegistry.registerViewFactory(
        _viewType,
        (int id) => web.HTMLDivElement()
          ..style.width = '100%'
          ..style.height = '100%',
      );
    }
    return Stack(children: [
      const Positioned.fill(child: HtmlElementView(viewType: _viewType)),
      child,
    ]);
  }
}
