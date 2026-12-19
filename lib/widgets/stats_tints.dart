import 'package:flutter/material.dart';
import '../services/player_settings.dart';
import 'tints.dart';
import 'tonal_book_theme.dart';

enum StatTint { listening, reading, streak, best, finished, year, days, pace, saved, episodes }

/// The quiet colors on the Stats page. Listening is the theme's own accent
/// and each kind of number keeps one hue of its own. Under the Tonal look the
/// page is already in the book's color, so there they all come from the
/// theme's three color families instead. On e-ink there are none.
class StatsTints {
  final ColorScheme cs;

  /// For a picture to share, which keeps its colors whatever this screen can
  /// show and whatever look the app has on.
  final bool picture;
  const StatsTints(this.cs, {this.picture = false});

  bool get _none => !picture && PlayerSettings.einkMode;
  bool get _tonal => !picture && tonalLook;

  Color? of(StatTint tint) {
    if (_none) return null;
    if (tint == StatTint.listening) return cs.primary;
    if (_tonal) {
      return switch (tint) {
        StatTint.reading || StatTint.best || StatTint.year || StatTint.saved => cs.tertiary,
        StatTint.streak || StatTint.days || StatTint.episodes => cs.secondary,
        _ => cs.primary,
      };
    }
    return _tone(switch (tint) {
      StatTint.reading => _readingHue,
      StatTint.streak => 18,
      StatTint.best => 43,
      StatTint.finished => 145,
      StatTint.year => 212,
      StatTint.days => 182,
      StatTint.pace => 268,
      StatTint.saved => 332,
      StatTint.episodes => 238,
      StatTint.listening => 0,
    });
  }

  /// Teal, unless the accent is close to it and the two halves of the
  /// listening and reading bar would look alike.
  double get _readingHue {
    final primary = HSLColor.fromColor(cs.primary);
    final apart = (primary.hue - 174).abs();
    return primary.saturation > 0.15 && apart < 45 ? 32 : 174;
  }

  Color _tone(double hue) => cs.brightness == Brightness.dark
      ? HSLColor.fromAHSL(1, hue, 0.55, 0.70).toColor()
      : HSLColor.fromAHSL(1, hue, 0.62, 0.42).toColor();

  /// A card's fill: [gray] with a wash of the color over it.
  Color fill(StatTint? tint, Color gray) {
    final color = tint == null ? null : of(tint);
    if (color == null) return gray;
    if (cs.brightness == Brightness.dark) {
      return Color.alphaBlend(color.withValues(alpha: _tonal ? 0.16 : 0.13), gray);
    }
    return _onLight(color, 0.18);
  }

  /// On a light page the gray and a dark accent only muddy the wash, so it is
  /// a brighter shade of the color on its own.
  Color _onLight(Color color, double alpha) {
    final hsl = HSLColor.fromColor(color);
    return hsl.withLightness(hsl.lightness.clamp(0.5, 1.0)).toColor().withValues(alpha: alpha);
  }

  /// The wash behind the total at the top, from one color into the other.
  Gradient? heroWash(StatTint from, StatTint to, Color gray) {
    final start = of(from);
    final end = of(to);
    if (start == null || end == null) return null;
    final colors = cs.brightness == Brightness.dark
        ? [
            Color.alphaBlend(start.withValues(alpha: 0.30), gray),
            Color.alphaBlend(end.withValues(alpha: 0.16), gray),
          ]
        : [_onLight(start, 0.36), _onLight(end, 0.22)];
    return LinearGradient(
      begin: AlignmentDirectional.topStart,
      end: AlignmentDirectional.bottomEnd,
      colors: colors,
    );
  }

  /// A chart bar that is not the one being pointed out.
  Color get quietBar =>
      _none ? cs.onSurface.withValues(alpha: 0.12) : cs.primary.withValues(alpha: 0.30);

  Color border(StatTint? tint, Color gray) {
    final color = tint == null ? null : of(tint);
    return color == null ? gray : color.withValues(alpha: 0.20);
  }

  Color iconFill(StatTint? tint) {
    final color = tint == null ? null : of(tint);
    return color?.withValues(alpha: Tints.strong) ?? cs.surfaceContainerHighest;
  }

  Color icon(StatTint? tint) => (tint == null ? null : of(tint)) ?? cs.onSurfaceVariant;
}

/// The last days side by side, each one a column of listening with reading
/// stacked on top of it.
class ListenReadDays extends StatelessWidget {
  final List<({double listening, double reading})> days;
  final double height;
  final double grow;
  final StatsTints? tints;

  const ListenReadDays({super.key, required this.days, required this.height, this.grow = 1, this.tints});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tints = this.tints ?? StatsTints(cs);
    final most = days.fold(0.0, (most, d) => d.listening + d.reading > most ? d.listening + d.reading : most);
    Widget part(double seconds, Color color) => Container(
          height: (seconds / most * (height - 2) * grow).clamp(3.0, height).toDouble(),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
        );
    return ExcludeSemantics(
      child: SizedBox(
        height: height + 4,
        child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          for (final day in days)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1.5),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  if (day.reading > 0)
                    part(day.reading, tints.of(StatTint.reading) ?? cs.onSurface.withValues(alpha: 0.35)),
                  if (day.reading > 0 && day.listening > 0) const SizedBox(height: 2),
                  if (day.listening > 0) part(day.listening, tints.of(StatTint.listening) ?? cs.onSurface),
                  if (day.listening + day.reading <= 0)
                    Container(
                      height: 3,
                      decoration: BoxDecoration(
                        color: cs.onSurface.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                ]),
              ),
            ),
        ]),
      ),
    );
  }
}

/// How time splits between listening and reading, as one bar in two colors.
class ListenReadBar extends StatelessWidget {
  final double listening;
  final double reading;
  final double height;
  final double grow;
  final StatsTints? tints;

  const ListenReadBar({
    super.key,
    required this.listening,
    required this.reading,
    this.height = 10,
    this.grow = 1,
    this.tints,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tints = this.tints ?? StatsTints(cs);
    final total = listening + reading;
    final share = total > 0 ? listening / total : 0.0;
    final radius = Radius.circular(height / 2);
    Widget part(Color color) => DecoratedBox(
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.all(radius)),
          child: SizedBox(height: height),
        );
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      const gap = 3.0;
      if (total <= 0) return part(cs.onSurface.withValues(alpha: 0.08));
      final both = listening > 0 && reading > 0;
      final room = width - (both ? gap : 0);
      // Never so short that the smaller side disappears.
      final least = both ? height : 0.0;
      final left = (room * share).clamp(least, room - least).toDouble();
      return Row(children: [
        if (listening > 0) SizedBox(width: left * grow, child: part(tints.of(StatTint.listening) ?? cs.onSurface)),
        if (both) const SizedBox(width: gap),
        if (reading > 0)
          SizedBox(
            width: (room - left) * grow,
            child: part(tints.of(StatTint.reading) ?? cs.onSurface.withValues(alpha: 0.35)),
          ),
      ]);
    });
  }
}
