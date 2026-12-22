import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../main.dart'
    show
        colorSourceNotifier,
        einkModeNotifier,
        flatNotifier,
        tonalNotifier,
        tonalStrengthNotifier,
        trueCoverColorsNotifier,
        useColorEverywhereNotifier;
import '../utils/cover_accent.dart';
import '../utils/tonal_scheme.dart';
import 'card_backdrop.dart';

/// True while the app's background is Tonal. Flat and e-ink win over it.
bool get tonalLook => tonalNotifier.value && !flatNotifier.value && !einkModeNotifier.value;

/// [theme] with its surfaces in shades of the book cover color [cover], for
/// a sheet that wears its own book's color instead of the playing book's.
ThemeData tonalBookThemeData(ThemeData theme, Color cover) {
  final cs = tonalScheme(
    schemeFromCover(cover, theme.brightness),
    cover,
    soft: !trueCoverColorsNotifier.value,
    amount: tonalStrengthNotifier.value,
  );
  final sheet = theme.bottomSheetTheme;
  return theme.copyWith(
    colorScheme: cs,
    scaffoldBackgroundColor: cs.surface,
    canvasColor: cs.surface,
    cardColor: cs.surfaceContainerHigh,
    dividerColor: cs.outlineVariant,
    cardTheme: theme.cardTheme.copyWith(color: cs.surfaceContainerHigh),
    appBarTheme: theme.appBarTheme.copyWith(backgroundColor: cs.surface),
    searchBarTheme: theme.searchBarTheme.copyWith(
      backgroundColor: WidgetStatePropertyAll(cs.surfaceContainerHigh),
    ),
    // A glass or frosted panel has cleared the sheet color so it shows
    // through, and that is left clear.
    bottomSheetTheme: sheet.backgroundColor?.a == 0
        ? sheet
        : sheet.copyWith(
            backgroundColor: cs.brightness == Brightness.dark ? cs.surfaceContainer : cs.surfaceContainerLow,
          ),
  );
}

/// Puts a book's sheet in that book's own color while the app's background
/// is Tonal. The sheet reports its cover color with [setCover] once it knows
/// it; until then, and with Tonal off, the app's theme passes through
/// untouched. A details [card] wears the player card's Tonal colors when
/// that is the card background.
class TonalBookTheme extends StatefulWidget {
  const TonalBookTheme({super.key, this.card = false, required this.child});

  final bool card;
  final Widget child;

  static void setCover(BuildContext context, Color? cover) =>
      context.findAncestorStateOfType<_TonalBookThemeState>()?._setCover(cover);

  @override
  State<TonalBookTheme> createState() => _TonalBookThemeState();
}

class _TonalBookThemeState extends State<TonalBookTheme> {
  static final _settings = Listenable.merge([
    tonalNotifier,
    tonalStrengthNotifier,
    flatNotifier,
    einkModeNotifier,
    trueCoverColorsNotifier,
    colorSourceNotifier,
    useColorEverywhereNotifier,
  ]);

  Color? _cover;

  void _setCover(Color? cover) {
    if (cover == _cover) return;
    // The sheet can learn its color while the frame is being built, when
    // nothing above it may be marked for rebuild.
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _setCover(cover);
      });
      return;
    }
    setState(() => _cover = cover);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _settings,
      builder: (context, child) {
        final theme = Theme.of(context);
        final cover = _cover;
        final cardColor = widget.card && detailsCardBackground() == 'tonal' ? cardBackdropColor(cover) : null;
        if (cardColor != null) {
          return Theme(data: tonalCardThemeData(theme, cardColor), child: OnCoverCard(child: child!));
        }
        final ownColor = cover != null &&
            tonalLook &&
            !(colorSourceNotifier.value == 'manual' && useColorEverywhereNotifier.value);
        return Theme(
          data: ownColor ? tonalBookThemeData(theme, cover) : theme,
          child: child!,
        );
      },
      child: widget.child,
    );
  }
}

/// Marks what is under it as drawn on a card in its cover's color.
class OnCoverCard extends InheritedWidget {
  const OnCoverCard({super.key, required super.child});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<OnCoverCard>() != null;

  @override
  bool updateShouldNotify(OnCoverCard old) => false;
}

/// The text color faded to [alpha], for words and marks that step back. A
/// see-through gray goes muddy over a cover's color, so on such a card it
/// is a solid shade instead, kept far enough from the card to read: more
/// for words that are meant to be read, less for ones that are done with.
Color fadedInk(BuildContext context, double alpha) {
  final cs = Theme.of(context).colorScheme;
  final faded = cs.onSurface.withValues(alpha: alpha);
  if (!OnCoverCard.of(context)) return faded;
  final least = alpha >= 0.65 ? 6.0 : (alpha >= 0.45 ? 4.5 : 3.2);
  return _inkOnCard(cs, Color.alphaBlend(faded, _hardestOf(cs)), least);
}

/// [color] as it is, or on a card in its cover's color moved until it
/// reads there: a fixed green, say, that the card's color would swallow.
Color inkOnCard(BuildContext context, Color color) =>
    OnCoverCard.of(context) ? _inkOnCard(Theme.of(context).colorScheme, color, 4.5) : color;

Color _hardestOf(ColorScheme cs) => cs.brightness == Brightness.dark ? cs.surfaceBright : cs.surface;

Color _inkOnCard(ColorScheme cs, Color color, double least) => readableColor(
      color.withValues(alpha: 1),
      _hardestOf(cs),
      lighten: cs.brightness == Brightness.dark,
      least: least,
    );

/// A widget state that knows which cover color the pop-ups it opens should
/// wear. The player card is one: its chapters, sleep timer and the rest match
/// the card's book, which is not always the playing one.
abstract interface class PopupCoverSource {
  Color? get popupCover;
}

/// Carries a book's cover color down to whatever opens a pop-up, and puts a
/// pop-up opened from under it in that book's Tonal colors.
class PopupCover extends InheritedWidget {
  const PopupCover({super.key, required this.cover, required super.child});

  final Color? cover;

  /// The cover color for a pop-up opened from [context]: from a [PopupCover]
  /// above it, or from the state that owns it when that is a
  /// [PopupCoverSource]. Null when there is none, or when the app's theme
  /// should be used as it is.
  static Color? of(BuildContext context) {
    if (!tonalLook) return null;
    if (colorSourceNotifier.value == 'manual' && useColorEverywhereNotifier.value) return null;
    final scope = context.getInheritedWidgetOfExactType<PopupCover>();
    if (scope != null) return scope.cover;
    if (context is StatefulElement) {
      final state = context.state;
      if (state is PopupCoverSource) return (state as PopupCoverSource).popupCover;
    }
    return null;
  }

  /// The theme a pop-up opened from [context] is drawn in, for what is
  /// worked out before the pop-up is built.
  static ThemeData themeFor(BuildContext context) {
    final theme = Theme.of(context);
    final cover = of(context);
    return cover == null ? theme : tonalBookThemeData(theme, cover);
  }

  /// [child] in the Tonal colors of [cover], and passing [cover] on to the
  /// pop-ups opened from inside it. With no cover, [child] as it is.
  static Widget wrap(Color? cover, Widget child) =>
      cover == null ? child : PopupCover(cover: cover, child: _PopupCoverTheme(cover: cover, child: child));

  @override
  bool updateShouldNotify(PopupCover old) => old.cover != cover;
}

class _PopupCoverTheme extends StatelessWidget {
  const _PopupCoverTheme({required this.cover, required this.child});

  final Color cover;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(data: tonalLook ? tonalBookThemeData(theme, cover) : theme, child: child);
  }
}

/// The accent inside a pop-up. Under the Tonal background that is the
/// theme's own, which is made to read on the pop-up's color; otherwise the
/// [accent] the pop-up was opened with.
Color popupAccent(BuildContext context, Color accent) =>
    tonalLook ? Theme.of(context).colorScheme.primary : accent;

/// What a chip, tab or round button in a pop-up is drawn with. [fill] and
/// [outline] are its usual look. Under the Tonal background it is a solid
/// shade of the pop-up's own color with no outline instead: a step off the
/// sheet, and a step further when [on]. [keepFill] leaves the fill alone,
/// for a control that is already a solid block of the accent.
BoxDecoration popupControl(
  BuildContext context, {
  required Color fill,
  Color? outline,
  double outlineWidth = 1,
  bool on = false,
  bool keepFill = false,
  BorderRadiusGeometry? borderRadius,
  BoxShape shape = BoxShape.rectangle,
}) {
  if (!tonalLook) {
    return BoxDecoration(
      color: fill,
      shape: shape,
      borderRadius: borderRadius,
      border: outline == null ? null : Border.all(color: outline, width: outlineWidth),
    );
  }
  final cs = Theme.of(context).colorScheme;
  return BoxDecoration(
    color: keepFill || (fill.a == 0 && !on)
        ? fill
        : (on ? cs.secondaryContainer : cs.surfaceContainerHighest),
    shape: shape,
    borderRadius: borderRadius,
  );
}
