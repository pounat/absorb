import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';
import 'package:path_provider/path_provider.dart';

import '../main.dart'
    show
        colorSourceNotifier,
        coverSeedNotifier,
        einkModeNotifier,
        flatNotifier,
        manualSeedNotifier,
        themeNotifier,
        tonalNotifier,
        tonalStrengthNotifier,
        trueCoverColorsNotifier,
        useColorEverywhereNotifier;
import '../utils/app_platform.dart';
import '../utils/cover_accent.dart';
import '../utils/widget_look.dart';
import '../widgets/cover_pattern.dart';
import '../widgets/expressive.dart';
import 'audio_player_service.dart';
import 'home_widget_service.dart';

/// Draws the playing card's background for the Android home screen widget
/// and saves it with the card's colors, so the widget looks like the card.
/// Only the background is drawn here; the widget builds the rest itself.
class WidgetLookService with WidgetsBindingObserver {
  WidgetLookService._();
  static final WidgetLookService instance = WidgetLookService._();

  bool _started = false;
  Timer? _wait;
  bool _running = false;
  bool _again = false;
  String? _savedSig;
  bool _savedSigRead = false;

  // The widget's copy of the cover and the book it is for, once the cover
  // update for that book has finished (with a null path when it failed).
  String? _coverFor;
  String? _coverPath;

  late final Listenable _triggers = Listenable.merge([
    PlayerSettings.settingsChanged,
    themeNotifier,
    tonalNotifier,
    flatNotifier,
    tonalStrengthNotifier,
    colorSourceNotifier,
    manualSeedNotifier,
    useColorEverywhereNotifier,
    trueCoverColorsNotifier,
    einkModeNotifier,
    expressiveNotifier,
    coverSeedNotifier,
    CoverAccents.changes,
  ]);

  void start() {
    if (_started || !AppPlatform.isAndroid) return;
    _started = true;
    _triggers.addListener(refresh);
    WidgetsBinding.instance.addObserver(this);
    refresh();
  }

  // Android 12 and up switches the widget between its light and dark look
  // by itself; older versions draw it again.
  @override
  void didChangePlatformBrightness() {
    if (themeNotifier.value == ThemeMode.system) {
      unawaited(HomeWidgetService().updateLookWidgets());
    }
  }

  /// The widget's cover for [itemId] is saved at [path], or could not be had.
  void coverReady(String itemId, String? path) {
    _coverFor = itemId;
    _coverPath = path;
    refresh();
  }

  /// Checks whether the look changed, and draws it again if so. Cheap when
  /// nothing changed; many calls in a row are folded into one.
  void refresh() {
    if (!_started) return;
    _wait?.cancel();
    _wait = Timer(const Duration(milliseconds: 400), () => unawaited(_run()));
  }

  Future<void> _run() async {
    if (_running) {
      _again = true;
      return;
    }
    _running = true;
    try {
      await _update();
    } catch (e) {
      debugPrint('[WidgetLook] update failed: $e');
    } finally {
      _running = false;
      if (_again) {
        _again = false;
        refresh();
      }
    }
  }

  // The theme's own colors as last saved, for books other than the playing one.
  String? _savedPlain;

  /// The card's colors with no cover in them, for widgets showing a book
  /// that is not the playing one.
  Future<void> _savePlainColors() async {
    final picked = pickedColorEverywhere() ? manualSeedNotifier.value : null;
    final eink = PlayerSettings.einkMode || einkModeNotifier.value;
    final style = WidgetLookStyle(
      kind: effectiveWidgetBackground(
        picked: await PlayerSettings.getCardBackground(),
        eink: eink,
        tonal: tonalNotifier.value,
        flat: flatNotifier.value,
      ),
      appColor: colorSourceNotifier.value == 'manual'
          ? manualSeedNotifier.value
          : (coverSeedNotifier.value ?? const Color(0xFF7C6FBF)),
      picked: picked,
      trueColors: trueCoverColorsNotifier.value,
      flat: flatNotifier.value,
      eink: eink,
      tonalStyle: tonalNotifier.value && !flatNotifier.value && !eink,
      tonalStrength: tonalStrengthNotifier.value,
      buttonFill: await PlayerSettings.getCardButtonFill(),
    );
    final dark = encodeWidgetColors(widgetLookColors(style, dark: true));
    final light = encodeWidgetColors(widgetLookColors(style, dark: false));
    final both = '$dark/$light';
    if (both == _savedPlain) return;
    await HomeWidget.saveWidgetData<String>('widget_look_plain_dark', dark);
    await HomeWidget.saveWidgetData<String>('widget_look_plain_light', light);
    _savedPlain = both;
    await HomeWidgetService().updateLookWidgets();
  }

  Future<void> _update() async {
    await _savePlainColors();
    final player = AudioPlayerService();
    final itemId = player.currentItemId;
    // With nothing loaded the widget keeps the last book, and its look.
    if (itemId == null) return;
    // Until this book's cover is in, its colors and picture are unknown.
    if (_coverFor != itemId) return;
    final itemKey = '$itemId|${player.currentEpisodeId ?? ''}';

    File? coverFile;
    final path = _coverPath;
    if (path != null && path.isNotEmpty) {
      final file = File(path);
      if (file.existsSync()) coverFile = file;
    }
    final stamp = coverFile?.lastModifiedSync().millisecondsSinceEpoch;
    final coverUrl = player.currentCoverUrl ?? coverFile?.path;

    final picked = pickedColorEverywhere() ? manualSeedNotifier.value : null;
    Color? accent;
    if (picked == null && coverUrl != null) {
      accent = CoverAccents.known(coverUrl);
      if (accent == null && coverFile != null) {
        try {
          accent = await CoverAccents.seed(coverUrl, FileImage(coverFile));
        } catch (_) {}
      }
    }
    final eink = PlayerSettings.einkMode || einkModeNotifier.value;
    final kind = effectiveWidgetBackground(
      picked: await PlayerSettings.getCardBackground(),
      eink: eink,
      tonal: tonalNotifier.value,
      flat: flatNotifier.value,
    );
    final style = WidgetLookStyle(
      kind: kind,
      cover: accent,
      appColor: colorSourceNotifier.value == 'manual'
          ? manualSeedNotifier.value
          : (coverSeedNotifier.value ?? const Color(0xFF7C6FBF)),
      picked: picked,
      trueColors: trueCoverColorsNotifier.value,
      flat: flatNotifier.value,
      eink: eink,
      tonalStyle: tonalNotifier.value && !flatNotifier.value && !eink,
      tonalStrength: tonalStrengthNotifier.value,
      buttonFill: await PlayerSettings.getCardButtonFill(),
    );
    final themes = widgetLookThemes(themeNotifier.value, eink: eink);
    final total = player.totalDuration;
    final progress = total > 0 ? player.position.inMilliseconds / 1000.0 / total : 0.0;
    final soakStep = kind == coverSoakInKind ? coverSoakStep(progress) : 0;
    final expressive = expressiveNotifier.value;
    final controlShapes = await PlayerSettings.getCardControlShapes();
    final sig = widgetLookSignature(
      style,
      coverKey: '$itemKey|${coverFile?.path ?? ''}|${stamp ?? ''}',
      themes: themes,
      soakStep: soakStep,
      expressive: expressive,
      controlShapes: controlShapes,
    );

    final dir = await _directory();
    final darks = widgetLookDarks(themes);
    if (!_savedSigRead) {
      _savedSigRead = true;
      final before = await HomeWidget.getWidgetData<String>('widget_look_sig');
      final filesThere = darks.every((dark) => File(_bgPath(dir, dark)).existsSync());
      _savedSig ??= filesThere ? before : null;
    }
    if (sig == _savedSig) return;

    ui.Image? cover;
    var palette = const <Color>[];
    try {
      if (coverFile != null && kind == 'blurred') {
        final codec = await ui.instantiateImageCodec(await coverFile.readAsBytes(), targetWidth: 200);
        try {
          cover = (await codec.getNextFrame()).image;
        } finally {
          codec.dispose();
        }
      }
      if (coverFile != null && picked == null && coverPatternKinds.contains(kind)) {
        try {
          palette = await CoverPalettes.dominant(coverUrl!, FileImage(coverFile));
        } catch (_) {}
      }
      final saved = <bool, ({String path, String colors})>{};
      for (final dark in darks) {
        final png = await drawWidgetBackground(
          style,
          dark: dark,
          cover: cover,
          palette: palette,
          patternSeed: coverPatternSeed(itemKey),
          soakStep: soakStep,
        );
        var bgPath = '';
        if (png != null && png.isNotEmpty) {
          bgPath = _bgPath(dir, dark);
          final temp = File('$bgPath.tmp');
          await temp.writeAsBytes(png, flush: true);
          await temp.rename(bgPath);
        }
        saved[dark] = (path: bgPath, colors: encodeWidgetColors(widgetLookColors(style, dark: dark)));
      }
      // The light or dark look not drawn this time is cleared, so the widget
      // never shows one left over from another theme.
      await HomeWidget.saveWidgetData<String>('widget_look_kind', kind);
      await HomeWidget.saveWidgetData<String>('widget_look_theme', themes);
      await HomeWidget.saveWidgetData<String>('widget_look_bg_dark', saved[true]?.path ?? '');
      await HomeWidget.saveWidgetData<String>('widget_look_bg_light', saved[false]?.path ?? '');
      await HomeWidget.saveWidgetData<String>('widget_look_colors_dark', saved[true]?.colors ?? '');
      await HomeWidget.saveWidgetData<String>('widget_look_colors_light', saved[false]?.colors ?? '');
      await HomeWidget.saveWidgetData<bool>('widget_look_expressive', expressive);
      await HomeWidget.saveWidgetData<bool>('widget_look_control_shapes', controlShapes);
      await HomeWidget.saveWidgetData<String>('widget_look_item', itemKey);
      await HomeWidget.saveWidgetData<String>('widget_look_sig', sig);
      _savedSig = sig;
      debugPrint('[WidgetLook] drew $kind ($themes) for $itemKey');
      await HomeWidgetService().updateLookWidgets();
    } finally {
      cover?.dispose();
    }
  }

  static String _bgPath(Directory dir, bool dark) => '${dir.path}/bg_${dark ? 'dark' : 'light'}.png';

  // Kept with the app's own files: the system clears the temp folder.
  Future<Directory> _directory() async {
    final support = await getApplicationSupportDirectory();
    final dir = Directory('${support.path}/widget_look');
    if (!dir.existsSync()) dir.createSync(recursive: true);
    return dir;
  }
}
