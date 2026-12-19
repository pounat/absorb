import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/lyrics_service.dart';
import '../services/player_settings.dart';
import '../services/server_backend.dart';
import '../services/transcription_service.dart';
import '../utils/app_platform.dart';
import '../widgets/expressive.dart';
import 'transcription_settings_screen.dart';

/// Advanced > Read along: what it needs, and how the words look, whether they
/// come from a narrated EPUB or from transcribing.
class ReadAlongSettingsScreen extends StatefulWidget {
  const ReadAlongSettingsScreen({super.key});

  @override
  State<ReadAlongSettingsScreen> createState() => _ReadAlongSettingsScreenState();
}

class _ReadAlongSettingsScreenState extends State<ReadAlongSettingsScreen> {
  // TV and the browser can't transcribe, and only have the reader for this.
  static final bool _canTranscribe = !AppPlatform.isTv && !AppPlatform.isWeb;

  bool _loaded = false;
  bool _transcriptionReady = false;
  double _lyricsFontSize = 16;
  bool _readAlongInReader = false;
  String _readAlongMode = 'word';
  String _readAlongStyle = 'classic';
  bool _readAlongAsReading = false;
  int _readAlongColor = PlayerSettings.defaultReadAlongColor;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    _lyricsFontSize = await PlayerSettings.getLyricsFontSize();
    _readAlongInReader = await PlayerSettings.getReadAlongInReader();
    _readAlongMode = await PlayerSettings.getReadAlongMode();
    _readAlongStyle = await PlayerSettings.getReadAlongStyle();
    _readAlongAsReading = await PlayerSettings.getReadAlongAsReading();
    _readAlongColor = await PlayerSettings.getReadAlongColor();
    if (_canTranscribe) _transcriptionReady = await _isTranscriptionReady();
    if (mounted) setState(() => _loaded = true);
  }

  Future<bool> _isTranscriptionReady() async {
    if (!await PlayerSettings.getTranscriptionEnabled()) return false;
    for (final s in TranscriptionModelSize.values) {
      if (await TranscriptionService.instance.isModelDownloaded(s)) return true;
    }
    return false;
  }

  Future<void> _openTranscription() async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => const TranscriptionSettingsScreen()));
    final ready = await _isTranscriptionReady();
    if (mounted) setState(() => _transcriptionReady = ready);
  }

  Widget _need(IconData icon, String title, String hint, {Widget? trailing, VoidCallback? onTap}) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return ListTile(
      leading: Icon(icon, color: cs.onSurfaceVariant),
      title: Text(title),
      subtitle: Text(hint, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.35)),
      trailing: trailing,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l.readAlong)),
      body: !_loaded
          ? const Center(child: AdaptiveSpinner())
          : ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  child: Material(
                    color: cs.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(12),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 14, 16, 2),
                          child: Text(_canTranscribe ? l.readAlongNeedsOne : l.readAlongNeedsThis,
                              style: tt.titleSmall),
                        ),
                        _need(Icons.auto_stories_rounded, l.readAlongNeedsEpub, l.readAlongNeedsEpubHint),
                        if (_canTranscribe)
                          _need(
                            Icons.record_voice_over_rounded,
                            l.readAlongNeedsWhisper,
                            l.readAlongNeedsWhisperHint,
                            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                              Text(_transcriptionReady ? l.readAlongWhisperReady : l.readAlongWhisperSetUp,
                                  style: tt.labelLarge?.copyWith(color: cs.onSurfaceVariant)),
                              Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                            ]),
                            onTap: _openTranscription,
                          ),
                        const SizedBox(height: 6),
                      ],
                    ),
                  ),
                ),
                if (!AppPlatform.isTv)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l.readAlongOpens, style: tt.bodyLarge),
                        const SizedBox(height: 2),
                        Text(l.readAlongOpensHint,
                            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                        const SizedBox(height: 8),
                        Wrap(spacing: 8, runSpacing: 8, children: [
                          for (final (value, label) in [
                            (false, l.readAlongOpensCard),
                            (true, l.readAlongOpensReader),
                          ])
                            ChoiceChip(
                              label: Text(label),
                              showCheckmark: false,
                              selected: _readAlongInReader == value,
                              onSelected: (_) async {
                                setState(() => _readAlongInReader = value);
                                await PlayerSettings.setReadAlongInReader(value);
                              },
                            ),
                        ]),
                      ],
                    ),
                  ),
                if (_canTranscribe)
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
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.readAlongStyle, style: tt.bodyLarge),
                      const SizedBox(height: 2),
                      Text(l.readAlongStyleHint,
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                      const SizedBox(height: 8),
                      Wrap(spacing: 8, runSpacing: 8, children: [
                        for (final (value, label) in [
                          ('classic', l.readAlongStyleClassic),
                          ('ink', l.readAlongStyleInk),
                        ])
                          ChoiceChip(
                            label: Text(label),
                            showCheckmark: false,
                            selected: (_readAlongStyle == 'ink') == (value == 'ink'),
                            onSelected: (_) async {
                              setState(() => _readAlongStyle = value);
                              await PlayerSettings.setReadAlongStyle(value);
                              await LyricsService.instance.reloadDisplayPrefs();
                            },
                          ),
                      ]),
                    ],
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
                if (ServerBackend.active == ServerBackend.bookorbit)
                  SwitchListTile(
                    title: Text(l.readAlongAsReading),
                    subtitle: Text(l.readAlongAsReadingHint,
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.35)),
                    value: _readAlongAsReading,
                    onChanged: (v) async {
                      setState(() => _readAlongAsReading = v);
                      await PlayerSettings.setReadAlongAsReading(v);
                    },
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
}
