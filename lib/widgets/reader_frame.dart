import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/player_settings.dart';
import 'expressive.dart';
import 'reduce_motion.dart';

/// Hides the phone's status and navigation bars for a reader and brings them
/// back after it. They go and come while the reader slides, so the app behind
/// is told nothing of it: see [KeepInsets].
class ReaderBars with WidgetsBindingObserver {
  ReaderBars._();
  static final ReaderBars instance = ReaderBars._();

  /// From before the bars go until they are all the way back.
  final ValueNotifier<bool> away = ValueNotifier(false);

  final Set<Route<dynamic>> _readers = {};
  EdgeInsets _before = EdgeInsets.zero;
  bool _hidden = false;
  Timer? _returning;

  EdgeInsets get _insets {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    return EdgeInsets.fromViewPadding(view.viewPadding, view.devicePixelRatio);
  }

  /// [route] has just been pushed.
  void opened(Route<void> route) {
    _readers.add(route);
    if (_returning != null) {
      _returning!.cancel();
      _returning = null;
      WidgetsBinding.instance.removeObserver(this);
    } else if (!away.value) {
      _before = _insets;
    }
    away.value = true;
    final animation = route is ModalRoute<void> ? route.animation : null;
    // Where the app isn't drawn behind the navigation bar, hiding it makes
    // the whole window taller, which waits until the reader covers it.
    if (_before.bottom > 0 || animation == null) return _hide();
    void covered(AnimationStatus status) {
      if (status != AnimationStatus.completed) return;
      animation.removeStatusListener(covered);
      if (_readers.isNotEmpty) _hide();
    }

    // For its first frame a new page says it is already all the way in.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      animation.addStatusListener(covered);
      covered(animation.status);
    });
  }

  /// [route] has been told to close and is about to slide away.
  void closed(Route<void> route) {
    if (!_readers.remove(route) || _readers.isNotEmpty) return;
    if (!_hidden) {
      away.value = false;
      return;
    }
    _hidden = false;
    // Explicitly show top + bottom bars. edgeToEdge alone doesn't reliably
    // undo immersiveSticky on every Android version.
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);
    WidgetsBinding.instance.addObserver(this);
    _returning = Timer(const Duration(milliseconds: 900), _back);
  }

  void _hide() {
    _hidden = true;
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void didChangeMetrics() {
    if (_insets == _before) _back();
  }

  void _back() {
    _returning?.cancel();
    _returning = null;
    WidgetsBinding.instance.removeObserver(this);
    away.value = false;
  }
}

/// Keeps what is behind a reader clear of the phone's bars while they are
/// away, so it doesn't move down as they go or up as they come back.
class KeepInsets extends StatefulWidget {
  final Widget child;
  const KeepInsets({super.key, required this.child});

  @override
  State<KeepInsets> createState() => _KeepInsetsState();
}

class _KeepInsetsState extends State<KeepInsets> {
  MediaQueryData? _kept;

  @override
  Widget build(BuildContext context) {
    final now = MediaQuery.of(context);
    return ValueListenableBuilder<bool>(
      valueListenable: ReaderBars.instance.away,
      child: widget.child,
      builder: (context, away, child) {
        final kept = _kept;
        final keep = away && kept != null && kept.size == now.size;
        if (!keep) _kept = now;
        return MediaQuery(
          data: keep ? now.copyWith(padding: kept.padding, viewPadding: kept.viewPadding) : now,
          child: child!,
        );
      },
    );
  }
}

/// Around a reader. Holds its page still while it slides away, and with
/// [paper] covers it in the page's own color until the page is there to fade
/// in.
class ReaderFrame extends StatefulWidget {
  final String title;
  final ({Color bg, Color fg})? paper;
  final Widget child;

  const ReaderFrame({super.key, required this.title, this.paper, required this.child});

  /// The page is drawn, or never will be and there is something to say.
  static void ready(BuildContext context) => context.findAncestorStateOfType<_ReaderFrameState>()?._ready();

  @override
  State<ReaderFrame> createState() => _ReaderFrameState();
}

class _ReaderFrameState extends State<ReaderFrame> {
  MediaQueryData? _open;
  double? _top;
  bool _shown = false;
  bool _gone = false;

  void _ready() {
    if (mounted && !_shown) setState(() => _shown = true);
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context);
    final open = _open;
    final leaving = ModalRoute.of(context)?.animation?.status == AnimationStatus.reverse;
    if (leaving && open != null && open.size == media.size) {
      media = media.copyWith(padding: open.padding, viewPadding: open.viewPadding);
    } else {
      _open = media;
    }
    final top = _top ??= media.padding.top;
    final paper = widget.paper;
    final still = PlayerSettings.einkMode || media.disableAnimations;
    return MediaQuery(
      data: media,
      child: Stack(
        fit: StackFit.expand,
        children: [
          widget.child,
          if (paper != null && !_gone)
            IgnorePointer(
              ignoring: _shown,
              child: AnimatedOpacity(
                opacity: _shown ? 0 : 1,
                duration: paced(Duration(milliseconds: still ? 0 : 280)),
                curve: Curves.easeOut,
                onEnd: () => setState(() => _gone = true),
                child: _opening(context, paper, top, still),
              ),
            ),
        ],
      ),
    );
  }

  Widget _opening(BuildContext context, ({Color bg, Color fg}) paper, double top, bool still) => Material(
        color: paper.bg,
        child: Stack(children: [
          Positioned(
            left: 4,
            top: top + 4,
            child: BackButton(color: paper.fg.withValues(alpha: 0.7)),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(
                  widget.title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(color: paper.fg.withValues(alpha: 0.85), fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 22),
                // A book that opens right away never shows it is waiting.
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: paced(Duration(milliseconds: still ? 0 : 1500)),
                  curve: const Interval(0.7, 1),
                  builder: (_, v, child) => Opacity(opacity: v, child: child),
                  child: SizedBox(
                    width: 26,
                    height: 26,
                    child: AdaptiveSpinner(strokeWidth: 2, color: paper.fg.withValues(alpha: 0.5)),
                  ),
                ),
              ]),
            ),
          ),
        ]),
      );
}
