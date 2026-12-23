import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../main.dart' show rootNavigatorKey;
import '../utils/app_platform.dart';
import '../widgets/overlay_toast.dart';
import 'audio_player_service.dart';
import 'chromecast_service.dart';

/// A place in a book or episode, as the player or the Chromecast reports it.
@immutable
class JumpSpot {
  final String itemId;
  final String? episodeId;
  final double seconds;
  final double duration;

  const JumpSpot({
    required this.itemId,
    this.episodeId,
    required this.seconds,
    this.duration = 0,
  });

  bool sameItem(JumpSpot other) => itemId == other.itemId && episodeId == other.episodeId;
}

/// Remembers where a run of jumps started. Several in a row (three taps on
/// next chapter, a scrub and a correction) count as one, so undo goes back to
/// where the listener was and not to a stop along the way.
class JumpRun {
  static const offerFor = Duration(seconds: 6);

  /// Shorter moves are easy to fix with the skip buttons.
  static const minSeconds = 30.0;

  JumpSpot? _origin;
  DateTime? _until;

  void begin(JumpSpot? from, DateTime now) {
    final origin = _origin;
    final until = _until;
    final running = origin != null &&
        from != null &&
        origin.sameItem(from) &&
        until != null &&
        now.isBefore(until);
    if (!running) _origin = from;
    _until = now.add(offerFor);
  }

  /// The spot to offer going back to, or null when there is nothing worth
  /// offering: the book changed or ended, or the jump landed close by.
  JumpSpot? land(JumpSpot? to, DateTime now) {
    final origin = _origin;
    if (origin == null ||
        to == null ||
        !to.sameItem(origin) ||
        (to.duration > 0 && to.seconds >= to.duration - 1) ||
        (to.seconds - origin.seconds).abs() < minSeconds) {
      clear();
      return null;
    }
    _until = now.add(offerFor);
    return origin;
  }

  void clear() {
    _origin = null;
    _until = null;
  }
}

/// The way back that is on offer right now.
@immutable
class JumpOffer {
  final JumpSpot origin;
  final VoidCallback goBack;
  const JumpOffer(this.origin, this.goBack);
}

/// Somewhere in a player that can show the offer.
abstract interface class JumpUndoPlace {
  bool canShow(JumpSpot spot);
}

/// Offers the way back after a jump the listener made by hand: inside the
/// player when one is on screen, otherwise as a pop-up.
class JumpUndo {
  static final offer = ValueNotifier<JumpOffer?>(null);
  static final _places = <JumpUndoPlace>{};
  static Timer? _expiry;

  static void addPlace(JumpUndoPlace place) => _places.add(place);
  static void removePlace(JumpUndoPlace place) => _places.remove(place);

  static final _run = JumpRun();
  static int _latest = 0;

  static JumpSpot? _spot(bool casting) {
    if (casting) {
      final cast = ChromecastService();
      final id = cast.castingItemId;
      if (id == null) return null;
      return JumpSpot(
        itemId: id,
        episodeId: cast.castingEpisodeId,
        seconds: cast.castPosition.inMilliseconds / 1000.0,
        duration: cast.castingDuration,
      );
    }
    final player = AudioPlayerService();
    final id = player.currentItemId;
    if (id == null) return null;
    return JumpSpot(
      itemId: id,
      episodeId: player.currentEpisodeId,
      seconds: player.position.inMilliseconds / 1000.0,
      duration: player.totalDuration,
    );
  }

  /// Runs [jump], then offers to undo it if it moved far enough.
  static Future<void> around(Future<void> Function() jump, {bool casting = false}) async {
    final mine = ++_latest;
    _run.begin(_spot(casting), DateTime.now());
    await jump();
    if (mine != _latest) return;
    final origin = _run.land(_spot(casting), DateTime.now());
    // A remote has no way to reach the offer.
    if (origin == null || AppPlatform.isTv) {
      withdraw();
      return;
    }
    present(JumpOffer(origin, () => unawaited(_goBack(origin, casting))));
  }

  @visibleForTesting
  static void present(JumpOffer next) {
    if (_places.any((place) => place.canShow(next.origin))) {
      offer.value = next;
      _expiry?.cancel();
      _expiry = Timer(JumpRun.offerFor, withdraw);
      return;
    }
    withdraw();
    final navigator = rootNavigatorKey.currentState;
    if (navigator == null) return;
    final l = AppLocalizations.of(navigator.context);
    if (l == null) return;
    showOffer(
      navigator,
      l.jumpUndoMessage,
      action: l.jumpUndoAction,
      onTap: next.goBack,
    );
  }

  static void withdraw() {
    _expiry?.cancel();
    _expiry = null;
    offer.value = null;
  }

  static Future<void> _goBack(JumpSpot origin, bool casting) async {
    _run.clear();
    withdraw();
    final here = _spot(casting);
    if (here == null || !here.sameItem(origin)) return;
    final to = Duration(milliseconds: (origin.seconds * 1000).round());
    debugPrint('[JumpUndo] ${here.seconds.toStringAsFixed(1)}s back to ${origin.seconds.toStringAsFixed(1)}s');
    if (casting) {
      await ChromecastService().seekTo(to);
    } else {
      await AudioPlayerService().seekTo(to);
    }
  }
}
