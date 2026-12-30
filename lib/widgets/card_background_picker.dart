import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../utils/after_slide_in.dart';
import 'card_motion.dart';
import 'cover_pattern.dart';
import 'glass_look.dart';

/// The card background styles as small cards to pick from, each drawn the
/// way that background looks, in the theme's colors.
class CardBackgroundPicker extends StatefulWidget {
  final String value;

  /// Null while the choice can't be changed yet.
  final ValueChanged<String>? onChanged;

  const CardBackgroundPicker({super.key, required this.value, required this.onChanged});

  @override
  State<CardBackgroundPicker> createState() => _CardBackgroundPickerState();
}

class _CardBackgroundPickerState extends State<CardBackgroundPicker> {
  static const _tileWidth = 64.0;
  static const _swatchHeight = 78.0;

  // The patterns take a while to draw, so the last set is kept for the next
  // time the page opens, and a new set waits until the page has slid in.
  static String? _keptFor;
  static Map<String, ui.Image> _kept = {};

  Map<String, ui.Image> _patterns = {};
  String? _drawnFor;
  AfterSlideIn? _wait;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final cs = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final key = '${cs.primary.toARGB32()}|${cs.tertiary.toARGB32()}|${cs.secondary.toARGB32()}|$dark';
    if (key == _drawnFor) return;
    _drawnFor = key;
    if (key == _keptFor) {
      _patterns = _kept;
      return;
    }
    _patterns = {};
    _afterOpening(() => _drawPatterns(key, [cs.primary, cs.tertiary, cs.secondary], dark));
  }

  void _afterOpening(VoidCallback then) {
    _wait?.cancel();
    _wait = AfterSlideIn(context, then);
  }

  Future<void> _drawPatterns(String key, List<Color> colors, bool dark) async {
    final drawn = <String, ui.Image>{};
    for (final kind in coverPatternKinds) {
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted || _drawnFor != key) break;
      try {
        final image = await buildCoverPattern(kind, colors, 7, dark: dark, progress: 0.3);
        if (image != null) drawn[kind] = image;
      } catch (e) {
        debugPrint('[Settings] $kind preview failed: $e');
      }
      // The theme changed while this was drawn, and a newer set is on its way.
      if (!mounted || _drawnFor != key) break;
      setState(() => _patterns = {...drawn});
    }
    if (!mounted || _drawnFor != key) {
      for (final image in drawn.values) {
        image.dispose();
      }
      return;
    }
    final old = _kept;
    _kept = drawn;
    _keptFor = key;
    for (final image in old.values) {
      image.dispose();
    }
  }

  @override
  void dispose() {
    _wait?.cancel();
    super.dispose();
  }

  Widget _swatch(String kind, ColorScheme cs, bool dark) {
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [gradientCoverStart(cs.primary, dark: dark), cs.surface],
    );
    switch (kind) {
      case 'off':
        return ColoredBox(
          color: cs.surface,
          child: Center(child: Icon(Icons.block_rounded, size: 20, color: cs.onSurfaceVariant)),
        );
      case 'solid':
        return ColoredBox(color: solidCoverBackground(cs.primary, dark: dark));
      case 'tonal':
        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: tonalCoverBackground(cs.primary, dark: dark),
            ),
          ),
        );
      case 'gradient':
        return DecoratedBox(decoration: BoxDecoration(gradient: gradient));
      case 'blurred':
        final veil = dark ? Colors.black : Colors.white;
        return Stack(fit: StackFit.expand, children: [
          ColoredBox(color: solidCoverBackground(cs.primary, dark: dark)),
          for (final (color, at) in [
            (cs.primary, const Alignment(-0.7, -0.6)),
            (cs.tertiary, const Alignment(0.8, 0.1)),
            (cs.secondary, const Alignment(-0.3, 0.9)),
          ])
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: at,
                  radius: 0.9,
                  colors: [color.withValues(alpha: 0.75), color.withValues(alpha: 0)],
                ),
              ),
            ),
          ColoredBox(color: veil.withValues(alpha: 0.3)),
        ]);
      default:
        final image = _patterns[kind];
        if (image == null) return DecoratedBox(decoration: BoxDecoration(gradient: gradient));
        return RawImage(image: image, fit: BoxFit.cover, filterQuality: FilterQuality.medium);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final choices = <(String, String)>[
      ('blurred', l.cardBackgroundBlurred),
      ('gradient', l.cardBackgroundGradient),
      ('hydrodip', l.cardBackgroundHydroDip),
      ('soak', l.cardBackgroundSoak),
      ('soakin', l.cardBackgroundSoakIn),
      ('tonal', l.cardBackgroundTonal),
      ('solid', l.cardBackgroundSolid),
      ('off', l.off),
    ];
    final onChanged = widget.onChanged;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final (kind, label) in choices)
          _SwatchTile(
            label: label,
            selected: kind == widget.value,
            onTap: onChanged == null ? null : () => onChanged(kind),
            child: _swatch(kind, cs, dark),
          ),
      ],
    );
  }
}

/// One choice in a row of small cards: a swatch with its name under it.
class _SwatchTile extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Widget child;

  const _SwatchTile({required this.label, required this.selected, required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return SizedBox(
      width: _CardBackgroundPickerState._tileWidth,
      child: Semantics(
        selected: selected,
        button: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: selected ? null : onTap,
          child: Column(children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: selected ? cs.primary : Colors.transparent, width: 2.5),
              ),
              child: Container(
                height: _CardBackgroundPickerState._swatchHeight,
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
                ),
                child: child,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: tt.labelSmall?.copyWith(
                color: selected ? cs.onSurface : cs.onSurfaceVariant,
                fontWeight: selected ? FontWeight.w600 : null,
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

/// What moves on the playing book's card, as small cards to pick from, each
/// showing one moment of it over a calm shade of the theme's color.
class CardMotionPicker extends StatelessWidget {
  final String value;

  /// Null while the choice can't be changed yet.
  final ValueChanged<String>? onChanged;

  const CardMotionPicker({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = AppLocalizations.of(context)!;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final choices = <(String, String)>[
      ('off', l.off),
      ('glow', l.cardMotionGlow),
      ('fireflies', l.cardMotionFireflies),
    ];
    // A saved kind that is no longer offered shows as Off.
    final shown = cardMotionKinds.contains(value) ? value : 'off';
    final onChanged = this.onChanged;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final (kind, label) in choices)
          _SwatchTile(
            label: label,
            selected: kind == shown,
            onTap: onChanged == null ? null : () => onChanged(kind),
            child: kind == 'off'
                ? ColoredBox(
                    color: cs.surface,
                    child: Center(child: Icon(Icons.block_rounded, size: 20, color: cs.onSurfaceVariant)),
                  )
                : ColoredBox(
                    color: solidCoverBackground(cs.primary, dark: dark),
                    child: CardMotionStill(kind: kind, color: cs.primary, dark: dark),
                  ),
          ),
      ],
    );
  }
}
