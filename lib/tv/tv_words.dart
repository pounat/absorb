import 'package:flutter/material.dart';

import '../services/audio_player_service.dart';
import '../services/lyrics_service.dart';
import '../services/screen_wake.dart';
import '../widgets/card_words.dart';
import 'tv_pip.dart';

/// The cover in the open player, making way for the book's words while Read
/// along is on, the way the phone's player card does it. The words wait for
/// [opening] to finish, and are gone before the cover flies back to the row.
class TvCoverOrWords extends StatefulWidget {
  final String forKey;
  final Animation<double> opening;

  /// What the words sit on, to keep their highlight readable.
  final Color surface;
  final Widget cover;

  const TvCoverOrWords({
    super.key,
    required this.forKey,
    required this.opening,
    required this.surface,
    required this.cover,
  });

  @override
  State<TvCoverOrWords> createState() => _TvCoverOrWordsState();
}

class _TvCoverOrWordsState extends State<TvCoverOrWords> with SingleTickerProviderStateMixin {
  static const _away = Duration(milliseconds: 560);
  static const _awayClosing = Duration(milliseconds: 160);

  final _player = AudioPlayerService();
  final _svc = LyricsService.instance;
  late final AnimationController _turn =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 640), reverseDuration: _away);
  late final CurvedAnimation _words = CurvedAnimation(parent: _turn, curve: Curves.easeInOutCubic);
  bool _up = false;

  @override
  void initState() {
    super.initState();
    _turn.addStatusListener((s) => _svc.setCardMoving(_turn, s.isAnimating));
    widget.opening.addStatusListener(_onOpening);
    _svc.addListener(_sync);
    _player.addListener(_holdScreen);
    TvPip.inPip.addListener(_holdScreen);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Asked for so a page opening over this one is heard about.
    ModalRoute.isCurrentOf(context);
    _holdScreen();
  }

  @override
  void dispose() {
    widget.opening.removeStatusListener(_onOpening);
    _svc.removeListener(_sync);
    _player.removeListener(_holdScreen);
    TvPip.inPip.removeListener(_holdScreen);
    _svc.setCardMoving(_turn, false);
    ScreenWake.hold('tv-words', false);
    PlayerScreenWake.onScreen.value = false;
    _words.dispose();
    _turn.dispose();
    super.dispose();
  }

  void _onOpening(AnimationStatus _) => _sync();

  void _sync() {
    if (!mounted) return;
    final open = widget.opening.isCompleted;
    final up = open && _svc.coversArtFor(widget.forKey) && !_svc.readerOwns;
    if (up != _up) {
      setState(() => _up = up);
      if (PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context)) {
        _turn.value = up ? 1 : 0;
      } else if (up) {
        // Put together first, so the motion has nothing left to wait for.
        _svc.setCardMoving(_turn, true);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _up) _turn.forward();
        });
      } else {
        _turn
          ..reverseDuration = open ? _away : _awayClosing
          ..reverse();
        _svc.setCardMoving(_turn, _turn.isAnimating);
      }
    }
    _holdScreen();
  }

  /// Reading needs no presses, so the TV's screensaver is kept off while the
  /// words are moving.
  void _holdScreen() {
    if (!mounted) return;
    final seen = _up && !TvPip.inPip.value;
    ScreenWake.hold('tv-words', seen && _player.isPlaying);
    // Time under the reader or night mode isn't counted here. Coming back,
    // it waits until the reader is gone, as that stops its own count last.
    final route = ModalRoute.of(context);
    final front = route == null || (route.isCurrent && (route.secondaryAnimation?.isDismissed ?? true));
    PlayerScreenWake.onScreen.value = seen && front;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _words,
      child: widget.cover,
      builder: (context, cover) {
        final v = _words.value.clamp(0.0, 1.0);
        final art = (1 - v / 0.45).clamp(0.0, 1.0);
        final words = ((v - 0.45) / 0.55).clamp(0.0, 1.0);
        return Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            Offstage(
              offstage: art == 0,
              child: Opacity(
                opacity: art,
                child: Transform.scale(scale: 0.72 + 0.28 * art, child: cover),
              ),
            ),
            if (v > 0 || _up)
              Opacity(
                opacity: words,
                child: Transform.translate(
                  offset: Offset(0, 28 * (1 - words)),
                  child: CardWords(
                    forKey: widget.forKey,
                    ink: Theme.of(context).colorScheme.onSurface,
                    surface: widget.surface,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
