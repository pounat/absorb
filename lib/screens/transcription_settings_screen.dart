import 'package:flutter/material.dart';
import '../widgets/expressive.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/app_localizations.dart';
import '../services/player_settings.dart';
import '../services/transcription_service.dart';
import '../services/lyrics_service.dart';
import '../services/sync_point_store.dart';
import '../services/transcript_line_store.dart';
import '../widgets/overlay_toast.dart';

/// Colors the spoken words can be painted in. Vivid enough to read on the
/// light, sepia and dark reader pages alike, and over cover art.

/// Advanced > Bookmark transcription settings: opt-in toggle and on-device
/// Whisper model management (download / pick / delete). Everything here runs
/// locally - no audio or text ever leaves the device.
class TranscriptionSettingsScreen extends StatefulWidget {
  const TranscriptionSettingsScreen({super.key});

  @override
  State<TranscriptionSettingsScreen> createState() =>
      _TranscriptionSettingsScreenState();
}

class _TranscriptionSettingsScreenState
    extends State<TranscriptionSettingsScreen> {
  bool _loaded = false;
  bool _enabled = false;
  TranscriptionEngine _engine = TranscriptionEngine.whisper;
  AppleSpeechStatus? _appleStatus;
  bool _preparingApple = false;
  double _lyricsFontSize = 16;
  int _lyricsMaxLines = 3;
  bool _lyricsFullCover = true;
  bool _syncReadingListening = false;
  String _readAlongMode = 'word';
  int _readAlongColor = PlayerSettings.defaultReadAlongColor;
  final Map<TranscriptionModelSize, bool> _downloaded = {};
  TranscriptionModelSize? _downloading;
  double _progress = 0;
  int _transcriptCacheBytes = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    _enabled = await PlayerSettings.getTranscriptionEnabled();
    _engine = await TranscriptionService.instance.activeEngine();
    if (TranscriptionService.instance.isAppleSpeechPlatform) {
      _appleStatus = await TranscriptionService.instance.appleSpeechStatus();
    }
    _lyricsFontSize = await PlayerSettings.getLyricsFontSize();
    _lyricsMaxLines = await PlayerSettings.getLyricsMaxLines();
    _lyricsFullCover = await PlayerSettings.getLyricsFullCover();
    _readAlongMode = await PlayerSettings.getReadAlongMode();
    _syncReadingListening = await PlayerSettings.getSyncReadingListening();
    _readAlongColor = await PlayerSettings.getReadAlongColor();
    for (final s in TranscriptionModelSize.values) {
      _downloaded[s] = await TranscriptionService.instance.isModelDownloaded(s);
    }
    _transcriptCacheBytes = await TranscriptLineStore.instance.cacheBytes();
    if (mounted) setState(() => _loaded = true);
  }

  String _fmtBytes(int b) => b >= 1024 * 1024
      ? '${(b / (1024 * 1024)).toStringAsFixed(1)} MB'
      : '${(b / 1024).ceil()} KB';

  Future<void> _clearTranscriptCache() async {
    final l = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.lyricsClearCache),
        content: Text(l.lyricsClearCacheConfirm),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l.cancel)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l.clearCache)),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await TranscriptLineStore.instance.clearAll();
    await SyncPointStore.instance.clearAll();
    if (!mounted) return;
    setState(() => _transcriptCacheBytes = 0);
    showOverlayToast(context, l.lyricsCacheCleared,
        icon: Icons.delete_outline_rounded);
  }

  Future<void> _setEnabled(bool v) async {
    setState(() => _enabled = v);
    await PlayerSettings.setTranscriptionEnabled(v);
  }

  Future<void> _setEngine(TranscriptionEngine engine) async {
    setState(() => _engine = engine);
    await PlayerSettings.setTranscriptionEngine(
        engine == TranscriptionEngine.apple ? 'apple' : 'whisper');
    if (engine == TranscriptionEngine.apple &&
        TranscriptionService.instance.isAppleSpeechPlatform) {
      final status = await TranscriptionService.instance.appleSpeechStatus();
      if (mounted) setState(() => _appleStatus = status);
    }
  }

  Future<void> _prepareApple() async {
    final l = AppLocalizations.of(context)!;
    setState(() => _preparingApple = true);
    try {
      final status = await TranscriptionService.instance.prepareAppleSpeech();
      if (!mounted) return;
      setState(() {
        _appleStatus = status;
        _preparingApple = false;
      });
      showOverlayToast(context, l.transcriptionApplePrepared,
          icon: Icons.check_circle_outline_rounded);
    } catch (_) {
      if (!mounted) return;
      setState(() => _preparingApple = false);
      showOverlayToast(context, l.transcriptionApplePrepareFailed,
          icon: Icons.error_outline_rounded);
    }
  }

  Future<void> _download(TranscriptionModelSize size) async {
    final l = AppLocalizations.of(context)!;
    setState(() {
      _downloading = size;
      _progress = 0;
    });
    try {
      await TranscriptionService.instance.downloadModel(size, onProgress: (p) {
        if (mounted) setState(() => _progress = p);
      });
      if (mounted) {
        setState(() {
          _downloaded[size] = true;
          _downloading = null;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _downloading = null);
        // Refresh in case a partial file was left behind.
        _downloaded[size] = await TranscriptionService.instance.isModelDownloaded(size);
        if (!mounted) return;
        showOverlayToast(context, l.transcriptionDownloadFailed,
            icon: Icons.error_outline_rounded);
      }
    }
  }

  void _cancelDownload() {
    TranscriptionService.instance.cancelActiveDownload();
  }

  Future<void> _delete(TranscriptionModelSize size) async {
    await TranscriptionService.instance.deleteModel(size);
    if (mounted) setState(() => _downloaded[size] = false);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;

    final anyDownloaded = _downloaded.values.any((d) => d);

    return Scaffold(
      appBar: AppBar(
        title: Text(l.transcriptionTitle),
      ),
      body: !_loaded
          ? const Center(child: AdaptiveSpinner())
          : ListView(
              children: [
                SwitchListTile(
                  title: Text(l.transcriptionEnable),
                  subtitle: Text(l.transcriptionEnableSubtitle,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  value: _enabled,
                  onChanged: _setEnabled,
                ),
                if (TranscriptionService.instance.isAppleSpeechPlatform) ...[
                  ListTile(
                    title: Text(l.transcriptionEngineSection),
                    trailing: SegmentedButton<TranscriptionEngine>(
                      segments: [
                        ButtonSegment(
                          value: TranscriptionEngine.apple,
                          label: Text(l.transcriptionEngineApple),
                        ),
                        ButtonSegment(
                          value: TranscriptionEngine.whisper,
                          label: Text(l.transcriptionEngineWhisper),
                        ),
                      ],
                      selected: {_engine},
                      showSelectedIcon: false,
                      onSelectionChanged: (sel) => _setEngine(sel.first),
                    ),
                  ),
                ],
                if (_engine == TranscriptionEngine.apple) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: cs.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.lock_outline_rounded, size: 18, color: cs.onSurfaceVariant),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  l.transcriptionDisclaimer,
                                  style: tt.bodySmall
                                      ?.copyWith(color: cs.onSurfaceVariant, height: 1.4),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.record_voice_over_rounded, size: 18, color: cs.onSurfaceVariant),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  l.transcriptionAppleInfo,
                                  style: tt.bodySmall
                                      ?.copyWith(color: cs.onSurfaceVariant, height: 1.4),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  _appleStatusTile(cs: cs, tt: tt, l: l),
                ] else ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: cs.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.lock_outline_rounded, size: 18, color: cs.onSurfaceVariant),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  l.transcriptionDisclaimer,
                                  style: tt.bodySmall
                                      ?.copyWith(color: cs.onSurfaceVariant, height: 1.4),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.record_voice_over_rounded, size: 18, color: cs.onSurfaceVariant),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  l.transcriptionWhisperInfo,
                                  style: tt.bodySmall
                                      ?.copyWith(color: cs.onSurfaceVariant, height: 1.4),
                                ),
                              ),
                            ],
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => launchUrl(
                                  Uri.parse('https://openai.com/index/whisper/'),
                                  mode: LaunchMode.externalApplication),
                              child: Text(l.transcriptionWhisperLearnMore),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_enabled && !anyDownloaded)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: Text(
                        l.transcriptionNeedModelHint,
                        style: tt.bodySmall?.copyWith(color: cs.error),
                      ),
                    ),
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                    child: Text(l.transcriptionModelSection,
                        style: tt.titleSmall?.copyWith(color: cs.onSurfaceVariant)),
                  ),
                  _modelTile(
                    size: TranscriptionModelSize.tiny,
                    label: l.transcriptionModelTiny,
                    desc: l.transcriptionModelTinyDesc,
                    cs: cs,
                    tt: tt,
                    l: l,
                  ),
                  _modelTile(
                    size: TranscriptionModelSize.base,
                    label: l.transcriptionModelBase,
                    desc: l.transcriptionModelBaseDesc,
                    cs: cs,
                    tt: tt,
                    l: l,
                  ),
                  _modelTile(
                    size: TranscriptionModelSize.small,
                    label: l.transcriptionModelSmall,
                    desc: l.transcriptionModelSmallDesc,
                    cs: cs,
                    tt: tt,
                    l: l,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    child: Text(
                      l.transcriptionAutoHint,
                      style: tt.bodySmall
                          ?.copyWith(color: cs.onSurfaceVariant, height: 1.35),
                    ),
                  ),
                ],
                const Divider(height: 24),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                  child: Text(l.lyricsDisplaySection,
                      style: tt.titleSmall?.copyWith(color: cs.onSurfaceVariant)),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: cs.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.battery_alert_rounded, size: 18, color: cs.onSurfaceVariant),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l.lyricsBatteryInfo,
                            style: tt.bodySmall
                                ?.copyWith(color: cs.onSurfaceVariant, height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ListTile(
                  title: Text(l.lyricsFontSize),
                  subtitle: Slider(
                    value: _lyricsFontSize,
                    min: 12,
                    max: 24,
                    divisions: 12,
                    label: _lyricsFontSize.toStringAsFixed(0),
                    onChanged: (v) => setState(() => _lyricsFontSize = v),
                    onChangeEnd: (v) async {
                      await PlayerSettings.setLyricsFontSize(v);
                      await LyricsService.instance.reloadDisplayPrefs();
                    },
                  ),
                  trailing: Text(_lyricsFontSize.toStringAsFixed(0),
                      style: tt.titleMedium),
                ),
                SwitchListTile(
                  title: Text(l.lyricsFullCover),
                  subtitle: Text(l.lyricsFullCoverHint,
                      style: tt.bodySmall
                          ?.copyWith(color: cs.onSurfaceVariant, height: 1.35)),
                  value: _lyricsFullCover,
                  onChanged: (v) async {
                    setState(() => _lyricsFullCover = v);
                    await PlayerSettings.setLyricsFullCover(v);
                    await LyricsService.instance.reloadDisplayPrefs();
                  },
                ),
                // Taking the whole cover fits as many lines as the space
                // allows, so the count only applies to the strip.
                if (!_lyricsFullCover)
                ListTile(
                  title: Text(l.lyricsMaxLines),
                  trailing: SegmentedButton<int>(
                    segments: [
                      for (final n in const [2, 3, 4, 5])
                        ButtonSegment(value: n, label: Text('$n')),
                    ],
                    selected: {_lyricsMaxLines},
                    showSelectedIcon: false,
                    onSelectionChanged: (sel) async {
                      setState(() => _lyricsMaxLines = sel.first);
                      await PlayerSettings.setLyricsMaxLines(sel.first);
                      await LyricsService.instance.reloadDisplayPrefs();
                    },
                  ),
                ),
                SwitchListTile(
                  title: Text(l.syncReadingListening),
                  subtitle: Text(l.syncReadingListeningHint,
                      style: tt.bodySmall
                          ?.copyWith(color: cs.onSurfaceVariant, height: 1.35)),
                  value: _syncReadingListening,
                  onChanged: (v) async {
                    setState(() => _syncReadingListening = v);
                    await PlayerSettings.setSyncReadingListening(v);
                  },
                ),
                ListTile(
                  title: Text(l.readAlongFollow),
                  subtitle: Text(l.readAlongFollowHint,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  trailing: SegmentedButton<String>(
                    segments: [
                      ButtonSegment(
                          value: 'word', label: Text(l.readAlongFollowWord)),
                      ButtonSegment(
                          value: 'sentence',
                          label: Text(l.readAlongFollowSentence)),
                    ],
                    selected: {_readAlongMode},
                    showSelectedIcon: false,
                    onSelectionChanged: (sel) async {
                      setState(() => _readAlongMode = sel.first);
                      await PlayerSettings.setReadAlongMode(sel.first);
                      await LyricsService.instance.reloadDisplayPrefs();
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Text(l.readAlongColor, style: tt.bodyLarge),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      for (final c in PlayerSettings.readAlongPalette)
                        _colorSwatch(c, cs),
                    ],
                  ),
                ),
                ListTile(
                  title: Text(l.lyricsClearCache),
                  subtitle: Text(
                      l.lyricsClearCacheHint(_fmtBytes(_transcriptCacheBytes)),
                      style: tt.bodySmall
                          ?.copyWith(color: cs.onSurfaceVariant, height: 1.35)),
                  trailing: TextButton.icon(
                    icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                    label: Text(l.clearCache),
                    onPressed: _transcriptCacheBytes > 0
                        ? _clearTranscriptCache
                        : null,
                  ),
                ),
              ],
            ),
    );
  }


  Widget _colorSwatch(int argb, ColorScheme cs) {
    final selected = _readAlongColor == argb;
    return GestureDetector(
      onTap: () async {
        setState(() => _readAlongColor = argb);
        await PlayerSettings.setReadAlongColor(argb);
        await LyricsService.instance.reloadDisplayPrefs();
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Color(argb),
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? cs.onSurface : cs.outlineVariant,
            width: selected ? 3 : 1,
          ),
        ),
        child: selected
            ? Icon(Icons.check_rounded,
                size: 20,
                color: ThemeData.estimateBrightnessForColor(Color(argb)) ==
                        Brightness.dark
                    ? Colors.white
                    : Colors.black)
            : null,
      ),
    );
  }

  Widget _appleStatusTile({
    required ColorScheme cs,
    required TextTheme tt,
    required AppLocalizations l,
  }) {
    final status = _appleStatus;
    if (status == null) return const SizedBox.shrink();

    if (!status.supported) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: Text(
          l.transcriptionAppleUnsupported,
          style: tt.bodySmall?.copyWith(color: cs.error),
        ),
      );
    }

    final localeLabel = status.locale.isNotEmpty ? status.locale : 'default';
    final isReady = status.modelInstalled && status.authorized;
    final apiLabel = status.api == 'speechAnalyzer' ? 'SpeechAnalyzer' : 'On-Device Speech';

    return ListTile(
      title: Text(apiLabel),
      subtitle: Text(
        isReady
            ? l.transcriptionAppleReady(localeLabel)
            : l.transcriptionAppleNeedsPrepare(localeLabel),
        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.35),
      ),
      trailing: _preparingApple
          ? const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            )
          : isReady
              ? Icon(Icons.check_circle_rounded, color: cs.primary, size: 22)
              : TextButton(
                  onPressed: _prepareApple,
                  child: Text(l.transcriptionApplePrepare),
                ),
    );
  }

  Widget _modelTile({
    required TranscriptionModelSize size,
    required String label,
    required String desc,
    required ColorScheme cs,
    required TextTheme tt,
    required AppLocalizations l,
  }) {
    final isDownloaded = _downloaded[size] ?? false;
    final isDownloading = _downloading == size;

    Widget trailing;
    if (isDownloading) {
      trailing = Row(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
              strokeWidth: 2.5, value: _progress > 0 ? _progress : null),
        ),
        const SizedBox(width: 4),
        IconButton(
          icon: const Icon(Icons.close_rounded),
          tooltip: l.cancel,
          onPressed: _cancelDownload,
        ),
      ]);
    } else if (isDownloaded) {
      trailing = Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.check_circle_rounded, color: cs.primary, size: 20),
        IconButton(
          icon: Icon(Icons.delete_outline_rounded, color: cs.onSurfaceVariant),
          tooltip: l.delete,
          onPressed: () => _delete(size),
        ),
      ]);
    } else {
      trailing = TextButton.icon(
        icon: const Icon(Icons.download_rounded, size: 18),
        label: Text(l.transcriptionDownload),
        onPressed: _downloading == null ? () => _download(size) : null,
      );
    }

    return ListTile(
      title: Text(label),
      subtitle: Text(desc,
          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.35)),
      trailing: trailing,
    );
  }

}
