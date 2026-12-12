import 'package:flutter/widgets.dart';

/// Opens a chapter list scrolled to where the reader is: the row given
/// [anchor] as its key goes to the top, once, when the list first shows.
/// Give the key to the row above the current one ([rowAbove]) so the current
/// chapter sits second from the top with the one before it in view.
class OpenAtRow {
  final GlobalKey anchor = GlobalKey();
  bool _placed = false;

  void place() {
    if (_placed) return;
    _placed = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final row = anchor.currentContext;
      if (row != null) Scrollable.ensureVisible(row);
    });
  }

  static int rowAbove(int current) => current > 0 ? current - 1 : current;
}
