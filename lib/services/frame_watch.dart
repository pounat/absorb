import 'dart:ui' show FramePhase;

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

/// Dev builds only: a line in the log for every stretch of motion, saying how
/// many frames came late and the slowest build and draw, so a log from a
/// phone shows where scrolling or a card's motion lost frames.
class FrameWatch {
  FrameWatch._();

  static const _on = bool.fromEnvironment('DEV_BUILD');

  /// The web version has no dev build, so a web build made with FRAME_LOG
  /// writes the same lines.
  static const _onWeb = bool.fromEnvironment('FRAME_LOG');
  static bool get _watching => kIsWeb ? _onWeb : _on;

  /// The tab on screen, named in each line.
  static String place = '';

  /// Frames slower than this to build or to draw count as late. A 120 Hz
  /// screen has a bit over 8 ms for each.
  static const _late = Duration(microseconds: 8300);

  static var _frames = 0;
  static var _lateFrames = 0;
  static var _worstBuild = Duration.zero;
  static var _worstRaster = Duration.zero;
  static DateTime? _from;
  static DateTime _last = DateTime.now();

  static String? _opening;
  static final _openFrames = <(int, String)>[];
  static final _marks = <(int, String)>[];
  static DateTime? _openedAt;

  /// Puts [what] in the opening's list of frames, before the frame being
  /// made now.
  static void mark(String what) {
    if (_opening == null) return;
    _marks.add((SchedulerBinding.instance.currentSystemFrameTimeStamp.inMicroseconds, what));
  }

  /// Writes out every frame of the next second, build and draw, under
  /// [what], to show which part of a page opening is slow.
  static void opening(String what) {
    if (!_watching) return;
    _endOpening();
    _opening = what;
    _openedAt = DateTime.now();
  }

  static void _endOpening() {
    final what = _opening;
    if (what == null) return;
    final all = [..._openFrames, ..._marks]..sort((a, b) => a.$1.compareTo(b.$1));
    debugPrint('[Frames] open $what: ${_openFrames.length} frames (build/draw ms) ${all.map((e) => e.$2).join(' ')}');
    _opening = null;
    _openFrames.clear();
    _marks.clear();
  }

  static String _ms(Duration d) => (d.inMicroseconds / 1000).toStringAsFixed(1);

  static void start() {
    if (!_watching) return;
    SchedulerBinding.instance.addTimingsCallback(_note);
  }

  static void _note(List<FrameTiming> timings) {
    final now = DateTime.now();
    // A pause of more than a second ends one stretch of motion.
    if (_from != null && now.difference(_last) > const Duration(seconds: 1)) _report();
    _from ??= now;
    _last = now;
    for (final t in timings) {
      if (_opening != null) {
        _openFrames.add((t.timestampInMicroseconds(FramePhase.vsyncStart), '${_ms(t.buildDuration)}/${_ms(t.rasterDuration)}'));
      }
      _frames++;
      if (t.buildDuration > _late || t.rasterDuration > _late) _lateFrames++;
      if (t.buildDuration > _worstBuild) _worstBuild = t.buildDuration;
      if (t.rasterDuration > _worstRaster) _worstRaster = t.rasterDuration;
    }
    if (now.difference(_from!) > const Duration(seconds: 3)) _report();
    final openedAt = _openedAt;
    if (openedAt != null && now.difference(openedAt) > const Duration(milliseconds: 1200)) {
      _openedAt = null;
      _endOpening();
    }
  }

  /// The screen's refresh rate, which says how long a frame may take: late
  /// is counted against 120 Hz, so a 60 Hz screen has twice that.
  static String get _screen {
    final views = SchedulerBinding.instance.platformDispatcher.views;
    if (views.isEmpty) return '';
    return ' on a ${views.first.display.refreshRate.round()} Hz screen';
  }

  static void _report() {
    if (_frames > 0) {
      final seconds = _last.difference(_from ?? _last).inMilliseconds / 1000;
      debugPrint('[Frames] $place: $_frames frames in ${seconds.toStringAsFixed(1)} s$_screen, $_lateFrames late, '
          'slowest build ${_worstBuild.inMicroseconds / 1000} ms, '
          'slowest draw ${_worstRaster.inMicroseconds / 1000} ms');
    }
    _frames = 0;
    _lateFrames = 0;
    _worstBuild = Duration.zero;
    _worstRaster = Duration.zero;
    _from = null;
  }
}
