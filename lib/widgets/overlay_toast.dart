import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import '../services/native_tab_bar.dart';
import '../services/player_settings.dart';
import 'expressive.dart';
import 'glass_look.dart';

OverlayEntry? _currentToast;

// remove() is not idempotent, and a toast has two removers: its own exit
// animation and any newer toast taking its place. When both landed in the
// same frame (tap to pause, then hold to stop) the second call threw. Every
// removal goes through here so the second one is a no-op.
final Expando<bool> _removedToasts = Expando<bool>();

void _removeToast(OverlayEntry entry) {
  if (_removedToasts[entry] == true) return;
  _removedToasts[entry] = true;
  entry.remove();
}

final Map<String, Uint8List> _toastIconCache = {};

/// The glass toast is drawn by iOS, which has no Material icons, so the icon
/// goes over as a small picture.
Future<Uint8List?> _toastIconPng(IconData icon, Color color) async {
  final key = '${icon.fontFamily}|${icon.codePoint}|${color.toARGB32()}';
  final cached = _toastIconCache[key];
  if (cached != null) return cached;
  const size = 18.0;
  const scale = 3.0;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)..scale(scale);
  final painter = TextPainter(
    text: TextSpan(
      text: String.fromCharCode(icon.codePoint),
      style: TextStyle(
        fontSize: size,
        height: 1,
        fontFamily: icon.fontFamily,
        package: icon.fontPackage,
        color: color,
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  painter.paint(
    canvas,
    Offset((size - painter.width) / 2, (size - painter.height) / 2),
  );
  painter.dispose();
  final picture = recorder.endRecording();
  final image = await picture.toImage(
    (size * scale).round(),
    (size * scale).round(),
  );
  picture.dispose();
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  if (data == null) return null;
  final bytes = data.buffer.asUint8List();
  _toastIconCache[key] = bytes;
  return bytes;
}

/// Shows the toast as iOS glass. False means it could not be shown and the
/// Flutter toast should be used instead.
Future<bool> _showGlassToast(
  OverlayState overlay,
  int id,
  String message, {
  IconData? icon,
  VoidCallback? onTap,
  double? seconds,
}) async {
  final cs = Theme.of(overlay.context).colorScheme;
  final iconPng = icon == null ? null : await _toastIconPng(icon, cs.onSurfaceVariant);
  return NativeTabBar.showToast(
    id: id,
    message: message,
    iconPng: iconPng,
    onTap: onTap,
    seconds: seconds,
    dark: cs.brightness == Brightness.dark,
  );
}

/// Show a styled toast that renders above modal sheets and overlays.
///
/// Pass [icon] for a leading icon (e.g. Icons.check_circle_rounded). With
/// [onTap] the toast is an offer: it stays up longer and tapping it runs the
/// action.
void showOverlayToast(BuildContext context, String message,
    {IconData? icon, VoidCallback? onTap}) {
  _insertOverlayToast(Overlay.maybeOf(context), message,
      icon: icon, onTap: onTap);
}

/// Show the same toast from provider/service code that owns a navigator but
/// does not have a context beneath its overlay.
void showNavigatorOverlayToast(
  NavigatorState? navigator,
  String message, {
  IconData? icon,
  VoidCallback? onTap,
}) {
  _insertOverlayToast(navigator?.overlay, message, icon: icon, onTap: onTap);
}

/// A pop-up with [action] as a button next to [message], where the others
/// show up.
void showOffer(
  NavigatorState? navigator,
  String message, {
  required String action,
  required VoidCallback onTap,
}) {
  final overlay = navigator?.overlay;
  final previous = _currentToast;
  if (previous != null) _removeToast(previous);
  _currentToast = null;
  if (overlay == null) return;
  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _Offer(
      message: message,
      action: action,
      onTap: onTap,
      onDone: () {
        _removeToast(entry);
        if (_currentToast == entry) _currentToast = null;
      },
    ),
  );
  _currentToast = entry;
  overlay.insert(entry);
}

void _insertOverlayToast(
  OverlayState? overlay,
  String message, {
  IconData? icon,
  VoidCallback? onTap,
}) {
  final previous = _currentToast;
  if (previous != null) _removeToast(previous);
  _currentToast = null;

  // No overlay (startup, account switch, background-triggered callers): drop
  // the toast instead of throwing into whatever async flow asked for it.
  if (overlay == null) return;
  if (NativeTabBar.active.value) {
    unawaited(() async {
      final shown = await _showGlassToast(
        overlay,
        NativeTabBar.newToastId(),
        message,
        icon: icon,
        onTap: onTap,
        seconds: onTap != null ? 6 : 2,
      );
      if (!shown && overlay.mounted) {
        _insertFlutterToast(overlay, message, icon: icon, onTap: onTap);
      }
    }());
    return;
  }
  _insertFlutterToast(overlay, message, icon: icon, onTap: onTap);
}

void _insertFlutterToast(
  OverlayState overlay,
  String message, {
  IconData? icon,
  VoidCallback? onTap,
}) {
  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _AnimatedToast(
      message: message,
      icon: icon,
      onTap: onTap,
      onDone: () {
        _removeToast(entry);
        if (_currentToast == entry) _currentToast = null;
      },
    ),
  );
  _currentToast = entry;
  overlay.insert(entry);
}

/// A toast that stays up and can change its text, for something the user is
/// actively adjusting (auto-scroll speed, say). Call [update] as the value
/// changes and [dismiss] when done - it does not time out on its own.
class LiveOverlayToast {
  final ValueNotifier<({String message, IconData? icon})> _value;
  OverlayEntry? _entry;

  // Set when the toast is drawn by iOS as glass instead of in the overlay.
  final OverlayState? _glassOverlay;
  final int _glassId;
  bool _glassOpen = false;

  LiveOverlayToast._(this._value, this._entry)
      : _glassOverlay = null,
        _glassId = -1;

  LiveOverlayToast._glass(this._value, OverlayState overlay)
      : _glassOverlay = overlay,
        _glassId = NativeTabBar.newToastId(),
        _glassOpen = true;

  void _sendGlass() {
    final overlay = _glassOverlay;
    if (overlay == null || !_glassOpen || !overlay.mounted) return;
    final v = _value.value;
    unawaited(_showGlassToast(overlay, _glassId, v.message, icon: v.icon));
  }

  static LiveOverlayToast? show(BuildContext context, String message, {IconData? icon}) {
    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return null;
    final previous = _currentToast;
    if (previous != null) _removeToast(previous);
    _currentToast = null;
    final value = ValueNotifier<({String message, IconData? icon})>(
        (message: message, icon: icon));
    if (NativeTabBar.active.value) {
      return LiveOverlayToast._glass(value, overlay).._sendGlass();
    }
    final entry = OverlayEntry(builder: (_) => _LiveToast(value: value));
    overlay.insert(entry);
    return LiveOverlayToast._(value, entry);
  }

  void update(String message, {IconData? icon}) {
    if (_glassOpen) {
      _value.value = (message: message, icon: icon);
      _sendGlass();
      return;
    }
    if (_entry == null) return;
    _value.value = (message: message, icon: icon);
  }

  void dismiss() {
    if (_glassOpen) {
      _glassOpen = false;
      unawaited(NativeTabBar.dismissToast(_glassId));
      _value.dispose();
      return;
    }
    final entry = _entry;
    if (entry == null) return;
    _entry = null;
    _removeToast(entry);
    _value.dispose();
  }
}

class _LiveToast extends StatelessWidget {
  final ValueNotifier<({String message, IconData? icon})> value;
  const _LiveToast({required this.value});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Positioned(
      bottom: MediaQuery.of(context).viewInsets.bottom + 100,
      left: 32,
      right: 32,
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: cs.surface.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.25)),
              ),
              child: ValueListenableBuilder<({String message, IconData? icon})>(
                valueListenable: value,
                builder: (context, v, _) => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (v.icon != null) ...[
                      Icon(v.icon, size: 18, color: cs.onSurfaceVariant),
                      const SizedBox(width: 8),
                    ],
                    Flexible(
                      child: Text(
                        v.message,
                        style: TextStyle(
                          color: cs.onSurface,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedToast extends StatefulWidget {
  final String message;
  final IconData? icon;
  final VoidCallback? onTap;
  final VoidCallback onDone;

  const _AnimatedToast(
      {required this.message, this.icon, this.onTap, required this.onDone});

  @override
  State<_AnimatedToast> createState() => _AnimatedToastState();
}

class _AnimatedToastState extends State<_AnimatedToast>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    )..forward();

    Future.delayed(Duration(seconds: widget.onTap != null ? 6 : 2), () {
      if (mounted) _controller.reverse().then((_) => widget.onDone());
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Positioned(
      bottom: MediaQuery.of(context).viewInsets.bottom + 100,
      left: 32,
      right: 32,
      child: FadeTransition(
        opacity: _controller,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.3),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut)),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.onTap == null
                    ? null
                    : () {
                        widget.onDone();
                        widget.onTap!();
                      },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: BackdropFilter(
                    filter: ui.ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: cs.surface.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                            color: cs.outlineVariant.withValues(alpha: 0.25)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.icon != null) ...[
                            Icon(widget.icon, size: 18, color: cs.onSurfaceVariant),
                            const SizedBox(width: 8),
                          ],
                          Flexible(
                            child: Text(
                              widget.message,
                              style: TextStyle(
                                color: cs.onSurface,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The pop-up behind [showOffer]. Springs in for Expressive, just appears on
/// e-ink, and slides up like the other pop-ups otherwise.
class _Offer extends StatefulWidget {
  final String message;
  final String action;
  final VoidCallback onTap;
  final VoidCallback onDone;

  const _Offer({
    required this.message,
    required this.action,
    required this.onTap,
    required this.onDone,
  });

  @override
  State<_Offer> createState() => _OfferState();
}

class _OfferState extends State<_Offer> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: expressiveNotifier.value ? 420 : 250),
    reverseDuration: const Duration(milliseconds: 200),
  );
  late final Animation<double> _fade =
      CurvedAnimation(parent: _controller, curve: const Interval(0, 0.5), reverseCurve: Curves.linear);
  late final Animation<double> _scale = Tween(begin: 0.7, end: 1.0).animate(CurvedAnimation(
      parent: _controller, curve: Curves.easeOutBack, reverseCurve: Curves.easeIn));
  late final Animation<Offset> _slide = Tween(begin: const Offset(0, 0.4), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut, reverseCurve: Curves.easeIn));
  Timer? _timer;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
    if (still) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
    _timer = Timer(const Duration(seconds: 6), () {
      if (still) {
        widget.onDone();
      } else {
        _controller.reverse().then((_) => widget.onDone());
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: MediaQuery.viewInsetsOf(context).bottom + 100,
      left: 24,
      right: 24,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: FadeTransition(
            opacity: _fade,
            child: _motion(
              expressiveNotifier.value,
              OfferPill(
                message: widget.message,
                action: widget.action,
                onTap: () {
                  widget.onDone();
                  widget.onTap();
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _motion(bool expressive, Widget child) => expressive
      ? ScaleTransition(scale: _scale, child: child)
      : SlideTransition(position: _slide, child: child);
}

/// [message] with [action] as a button, drawn to match the look the app is
/// in: solid for Expressive, glass on iOS, outlined on e-ink, and blurred
/// otherwise. [inline] is for one that sits in the page with nothing under it
/// to blur.
class OfferPill extends StatelessWidget {
  final String message;
  final String action;
  final VoidCallback onTap;
  final ColorScheme? colors;
  final bool inline;

  const OfferPill({
    super.key,
    required this.message,
    required this.action,
    required this.onTap,
    this.colors,
    this.inline = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = colors ?? Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final expressive = expressiveNotifier.value;
    final eink = PlayerSettings.einkMode;
    final blurred = !inline && !eink && (glassLook || !expressive);

    final Decoration shell;
    if (eink) {
      shell = ShapeDecoration(
        color: cs.surface,
        shape: StadiumBorder(side: BorderSide(color: cs.onSurface, width: 1.5)),
      );
    } else if (glassLook) {
      shell = glassDecoration(context);
    } else if (inline) {
      shell = ShapeDecoration(
        color: cs.onSurface.withValues(alpha: expressive ? 0.12 : 0.08),
        shape: const StadiumBorder(),
      );
    } else if (expressive) {
      shell = ShapeDecoration(color: cs.surfaceContainerHighest, shape: const StadiumBorder());
    } else {
      shell = ShapeDecoration(
        color: cs.surface.withValues(alpha: 0.7),
        shape: StadiumBorder(side: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.25))),
      );
    }

    Widget pill = DecoratedBox(
      decoration: shell,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(18, 6, 6, 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                message,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: tt.bodyMedium?.copyWith(
                  color: cs.onSurface,
                  fontWeight: FontWeight.w500,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              constraints: const BoxConstraints(minHeight: 36),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: ShapeDecoration(
                color: eink ? cs.onSurface : cs.onSurface.withValues(alpha: 0.1),
                shape: const StadiumBorder(),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.undo_rounded, size: 18, color: eink ? cs.surface : cs.onSurface),
                  const SizedBox(width: 6),
                  Text(
                    action,
                    style: tt.labelLarge?.copyWith(
                      color: eink ? cs.surface : cs.onSurface,
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    if (blurred) {
      pill = ClipPath(
        clipper: const ShapeBorderClipper(shape: StadiumBorder()),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: pill,
        ),
      );
    }

    return Semantics(
      button: true,
      liveRegion: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: pill,
      ),
    );
  }
}
