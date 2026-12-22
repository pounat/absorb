import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/jump_undo.dart';
import '../services/player_settings.dart';
import 'overlay_toast.dart';

/// Room inside a player for the way back after a jump. Takes no space until
/// there is one to offer, then opens up and pushes its neighbors aside.
class JumpUndoSlot extends StatefulWidget {
  final String itemId;
  final String? episodeId;
  final ColorScheme? colors;
  final EdgeInsetsGeometry padding;

  const JumpUndoSlot({
    super.key,
    required this.itemId,
    this.episodeId,
    this.colors,
    this.padding = EdgeInsets.zero,
  });

  @override
  State<JumpUndoSlot> createState() => _JumpUndoSlotState();
}

class _JumpUndoSlotState extends State<JumpUndoSlot>
    with SingleTickerProviderStateMixin
    implements JumpUndoPlace {
  // Eased at both ends and never past the end: the cover moves with it, and a
  // bounce there jolts the whole player.
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
  late final Animation<double> _open = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  late final Animation<double> _fade =
      CurvedAnimation(parent: _controller, curve: const Interval(0.35, 1, curve: Curves.easeInOut));
  late final Animation<double> _scale = Tween(begin: 0.92, end: 1.0).animate(_fade);
  JumpOffer? _offer;

  @override
  void initState() {
    super.initState();
    _controller.addStatusListener((status) {
      if (status.isDismissed && mounted) setState(() => _offer = null);
    });
    JumpUndo.addPlace(this);
    JumpUndo.offer.addListener(_onOffer);
    final offer = JumpUndo.offer.value;
    if (offer != null && _matches(offer.origin)) {
      _offer = offer;
      _controller.value = 1;
    }
  }

  @override
  void didUpdateWidget(JumpUndoSlot old) {
    super.didUpdateWidget(old);
    final offer = _offer;
    if (offer != null && !_matches(offer.origin)) {
      _offer = null;
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    JumpUndo.offer.removeListener(_onOffer);
    JumpUndo.removePlace(this);
    _controller.dispose();
    super.dispose();
  }

  bool _matches(JumpSpot spot) =>
      spot.itemId == widget.itemId &&
      (widget.episodeId == null || spot.episodeId == null || spot.episodeId == widget.episodeId);

  @override
  bool canShow(JumpSpot spot) {
    if (!mounted || !_matches(spot)) return false;
    if (!Visibility.of(context) || !TickerMode.of(context)) return false;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return false;
    final center = box.localToGlobal(box.size.center(Offset.zero));
    return (Offset.zero & MediaQuery.sizeOf(context)).contains(center);
  }

  void _onOffer() {
    if (!mounted) return;
    final offer = JumpUndo.offer.value;
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
    if (offer != null && _matches(offer.origin)) {
      setState(() => _offer = offer);
      still ? _controller.value = 1 : _controller.forward();
    } else if (_offer != null) {
      still ? _controller.value = 0 : _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final offer = _offer;
    if (offer == null) return const SizedBox(width: double.infinity);
    final l = AppLocalizations.of(context)!;
    return SizeTransition(
      sizeFactor: _open,
      child: Padding(
        padding: widget.padding,
        child: Center(
          heightFactor: 1,
          child: FadeTransition(
            opacity: _fade,
            child: ScaleTransition(
              scale: _scale,
              child: OfferPill(
                message: l.jumpUndoMessage,
                action: l.jumpUndoAction,
                colors: widget.colors,
                inline: true,
                onTap: offer.goBack,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
