import 'package:flutter/material.dart';

import 'reduce_motion.dart';

/// A refresh arrow that turns while [busy], so a press on it shows. A turn
/// that has started always finishes, which makes even an instant refresh
/// visible.
class RefreshSpinIcon extends StatefulWidget {
  final bool busy;
  final double size;
  final Color? color;

  const RefreshSpinIcon({
    super.key,
    required this.busy,
    required this.size,
    this.color,
  });

  @override
  State<RefreshSpinIcon> createState() => _RefreshSpinIconState();
}

class _RefreshSpinIconState extends State<RefreshSpinIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _turn = AnimationController(vsync: this)
    ..addStatusListener(_turnEnded);
  late final Animation<double> _eased =
      CurvedAnimation(parent: _turn, curve: Curves.easeInOutCubic);

  @override
  void initState() {
    super.initState();
    if (widget.busy) _startTurn();
  }

  @override
  void didUpdateWidget(RefreshSpinIcon old) {
    super.didUpdateWidget(old);
    if (widget.busy && !old.busy && !_turn.isAnimating) _startTurn();
  }

  void _startTurn() {
    _turn.duration = paced(const Duration(milliseconds: 800));
    _turn.forward(from: 0);
  }

  void _turnEnded(AnimationStatus status) {
    if (status != AnimationStatus.completed || !mounted) return;
    if (widget.busy) {
      _startTurn();
    } else {
      _turn.value = 0;
    }
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final icon = Icon(Icons.refresh_rounded, size: widget.size, color: widget.color);
    // With animations off the arrow dims for as long as the refresh runs.
    if (MediaQuery.disableAnimationsOf(context)) {
      return Opacity(opacity: widget.busy ? 0.4 : 1, child: icon);
    }
    return RotationTransition(turns: _eased, child: icon);
  }
}
