import 'package:flutter/widgets.dart';

/// Runs a callback once the page a widget is on has finished coming in.
///
/// A new page's first frame is built off screen with a stand-in animation
/// that already reads as finished, so asking the route's animation on that
/// first look says it is done before it has started.
class AfterSlideIn {
  AfterSlideIn(BuildContext context, VoidCallback then) : _then = then {
    final route = ModalRoute.of(context);
    _route = route;
    final animation = route?.animation;
    if (route == null || animation == null) {
      _fire();
      return;
    }
    _animation = animation..addStatusListener(_onStatus);
    _checkAfterFrame();
  }

  ModalRoute<dynamic>? _route;
  Animation<double>? _animation;
  VoidCallback? _then;

  bool get waiting => _then != null;

  void _onStatus(AnimationStatus _) => _check();

  void _checkAfterFrame() => WidgetsBinding.instance.addPostFrameCallback((_) => _check());

  void _check() {
    final route = _route;
    if (_then == null || route == null) return;
    if (route.offstage) {
      _checkAfterFrame();
      return;
    }
    if (_animation?.isCompleted ?? true) _fire();
  }

  void _fire() {
    final then = _then;
    cancel();
    then?.call();
  }

  void cancel() {
    _animation?.removeStatusListener(_onStatus);
    _animation = null;
    _route = null;
    _then = null;
  }
}
