import '../utils/app_platform.dart';
import '../utils/wallpaper_color.dart';
import '../widgets/expressive.dart';
import '../widgets/reduce_motion.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../main.dart';
import '../services/player_settings.dart';
import '../providers/library_provider.dart';
import '../services/backup_service.dart';
import '../services/settings_sync_service.dart';
import '../widgets/overlay_toast.dart';
import 'sync_connection_screen.dart';

/// Backup and sync in one place. They were separate screens, but a backup taken
/// with login info is what sets sync up on a second phone - a relationship
/// neither screen could explain while they sat apart.
class BackupSyncScreen extends StatefulWidget {
  const BackupSyncScreen({super.key});

  @override
  State<BackupSyncScreen> createState() => _BackupSyncScreenState();
}

class _BackupSyncScreenState extends State<BackupSyncScreen> {
  final _sync = SettingsSyncService();

  bool _enabled = false;
  bool _loading = true;
  bool _busy = false;
  bool _syncRmab = false;
  bool _companion = false;
  String _target = 'webdav';
  bool _syncLook = true;
  DateTime? _lastSynced;
  String _connectionSummary = '';
  List<SyncSnapshot> _history = const [];
  int _historyKeep = 3;

  /// Set when the last sync attempt from this screen failed, so the status
  /// banner can say so instead of showing a stale success time.
  String? _lastProblem;

  Timer? _ageTick;

  @override
  void initState() {
    super.initState();
    _load();
    SettingsSyncService.lastSyncChanged.addListener(_onSynced);
    SettingsSyncService.historyChanged.addListener(_loadHistory);
    // "2m ago" has to keep counting while the page sits open.
    _ageTick = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted && _lastSynced != null) setState(() {});
    });
  }

  @override
  void dispose() {
    SettingsSyncService.lastSyncChanged.removeListener(_onSynced);
    SettingsSyncService.historyChanged.removeListener(_loadHistory);
    _ageTick?.cancel();
    super.dispose();
  }

  Future<void> _onSynced() async {
    final last = await _sync.getLastSyncTime();
    if (!mounted || _busy) return;
    setState(() {
      _lastSynced = last;
      _lastProblem = null;
    });
  }

  Future<void> _load() async {
    final enabled = await _sync.getEnabled();
    final url = await _sync.getUrl();
    final user = await _sync.getUsername();
    final rmab = await _sync.getSyncRmab();
    final look = await _sync.getSyncLook();
    final last = await _sync.getLastSyncTime();
    final history = await _sync.history();
    final keep = await _sync.getHistoryKeep();
    final target = await _sync.getTarget();
    final companion = await _sync.findCompanion() != null;
    if (!mounted) return;
    setState(() {
      _history = history;
      _historyKeep = keep;
      _enabled = enabled;
      _target = target;
      _companion = companion;
      _syncRmab = rmab;
      _syncLook = look;
      _lastSynced = last;
      _connectionSummary = _summarise(url, user);
      _loading = false;
    });
  }

  Future<void> _loadHistory() async {
    final history = await _sync.history();
    if (!mounted) return;
    setState(() => _history = history);
  }

  Future<void> _setHistoryKeep(int count) async {
    setState(() => _historyKeep = count);
    await _sync.setHistoryKeep(count);
  }

  /// Turning sync on, or pointing it somewhere new, on a device that has
  /// never synced: when a copy is already there the user picks which one
  /// stays. Says nothing when there was no question to ask.
  Future<void> _firstSync() async {
    if (_busy) return;
    setState(() => _busy = true);
    final result = await _sync.resolveFirstSync(byUser: true);
    if (!mounted) return;
    setState(() => _busy = false);
    const quiet = {'not needed', 'waiting', 'busy'};
    if (result.status == SyncStatus.notConfigured || quiet.contains(result.message)) return;
    await _run(() async => result);
  }

  String _historyWhen(SyncSnapshot snapshot) {
    final at = DateTime.fromMillisecondsSinceEpoch(snapshot.at);
    final loc = MaterialLocalizations.of(context);
    return '${loc.formatMediumDate(at)}, ${loc.formatTimeOfDay(TimeOfDay.fromDateTime(at))}';
  }

  Future<void> _goBack(SyncSnapshot snapshot) async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.history_rounded),
        title: Text(l.syncHistoryGoBackTitle),
        content: Text(l.syncHistoryGoBackBody(_historyWhen(snapshot))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.syncHistoryGoBack),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _run(() => _sync.restoreFromHistory(snapshot));
  }

  List<Widget> _historySection(AppLocalizations l, ColorScheme cs, TextTheme tt) {
    String why(SyncSnapshot s) => switch (s.why) {
          SyncSnapshot.beforeDownload => l.syncHistoryBeforeDownload,
          SyncSnapshot.beforeGoingBack => l.syncHistoryBeforeGoBack,
          _ => l.syncHistoryBeforeSync,
        };
    return [
      Text(l.syncHistoryTitle, style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
      const SizedBox(height: 4),
      Text(l.syncHistoryBody, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(child: Text(l.syncHistoryKeep, style: tt.bodyMedium)),
        SegmentedButton<int>(
          showSelectedIcon: false,
          segments: [
            for (final count in const [2, 3, 4, 5]) ButtonSegment(value: count, label: Text('$count')),
          ],
          selected: {_historyKeep},
          onSelectionChanged: _busy ? null : (picked) => _setHistoryKeep(picked.first),
          style: const ButtonStyle(visualDensity: VisualDensity.compact),
        ),
      ]),
      const SizedBox(height: 4),
      AnimatedSize(
        duration: paced(const Duration(milliseconds: 220)),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: Column(children: [
          if (_history.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(l.syncHistoryEmpty, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ),
            ),
          for (final snapshot in _history)
            ListTile(
              key: ValueKey(snapshot.at),
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.history_rounded, color: cs.onSurfaceVariant),
              title: Text(_historyWhen(snapshot)),
              subtitle: Text(why(snapshot), style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              trailing: TextButton(
                onPressed: _busy ? null : () => _goBack(snapshot),
                child: Text(l.syncHistoryGoBack),
              ),
            ),
        ]),
      ),
    ];
  }

  static String _summarise(String? url, String? user) {
    if (url == null || url.trim().isEmpty) return '';
    final host = Uri.tryParse(url.trim())?.host ?? url.trim();
    return (user == null || user.isEmpty) ? host : '$host  ·  $user';
  }

  String _timeAgo(AppLocalizations l, DateTime dt) {
    final d = DateTime.now().difference(dt);
    if (d.inSeconds < 60) return l.justNow.toLowerCase();
    if (d.inMinutes < 60) return l.minutesAgo(d.inMinutes);
    if (d.inHours < 24) return l.hoursAgo(d.inHours);
    return l.daysAgo(d.inDays);
  }

  String _describe(AppLocalizations l, SyncResult r) {
    switch (r.status) {
      case SyncStatus.ok:
        if (r.message == 'restored') return l.syncHistoryRestored;
        return r.message == 'applied'
            ? l.syncSettingsApplied
            : r.message == 'up to date'
                ? l.syncSettingsUpToDate
                : l.syncSettingsOk;
      case SyncStatus.noRemote:
        return l.syncSettingsNoRemote;
      case SyncStatus.authFailed:
        return r.viaCompanion ? l.syncSettingsCompanionAuthFailed : l.syncSettingsAuthFailed;
      case SyncStatus.notConfigured:
        return r.viaCompanion ? l.syncSettingsNoCompanion : l.syncSettingsNotConfigured;
      case SyncStatus.tooLarge:
        return l.syncSettingsTooLarge;
      case SyncStatus.network:
        return l.syncSettingsNetworkError;
    }
  }

  Future<void> _run(Future<SyncResult> Function() action) async {
    final l = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    final result = await action();
    final last = await _sync.getLastSyncTime();
    if (!mounted) return;
    final good = result.ok || result.status == SyncStatus.noRemote;
    setState(() {
      _busy = false;
      _lastSynced = last;
      _lastProblem = good ? null : _describe(l, result);
    });
    // A failure with diagnostics gets a dialog rather than a toast: the useful
    // part is the status line and the exception, which a toast truncates and
    // nobody can copy out of.
    if (!good && result.detail != null) {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: const Icon(Icons.error_outline_rounded),
          title: Text(_describe(l, result)),
          content: SingleChildScrollView(
            child: SelectableText(
              result.detail!,
              style: Theme.of(ctx)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontFamily: 'monospace'),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l.ok),
            ),
          ],
        ),
      );
      return;
    }
    showOverlayToast(
      context,
      _describe(l, result),
      icon: good
          ? Icons.check_circle_outline_rounded
          : Icons.error_outline_rounded,
    );
  }

  /// A first switch-on picks the companion when the server has one and no
  /// WebDAV folder was ever filled in, so sync works with nothing to type.
  Future<void> _setEnabled(bool v) async {
    if (v && _companion && !await _sync.hasTarget()) {
      final url = await _sync.getUrl();
      if (url == null || url.trim().isEmpty) {
        await _sync.setTarget('companion');
        _target = 'companion';
      }
    }
    await _sync.setEnabled(v);
    if (!mounted) return;
    setState(() => _enabled = v);
    if (v) await _firstSync();
  }

  Future<void> _setTarget(String v) async {
    await _sync.setTarget(v);
    if (!mounted) return;
    setState(() {
      _target = v;
      _lastProblem = null;
    });
    await _firstSync();
  }

  Future<void> _downloadNow() async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.download_rounded),
        title: Text(l.syncSettingsDownloadWarnTitle),
        content: Text(l.syncSettingsDownloadWarnBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.syncSettingsDownloadWarnConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _run(() => _sync.pull(force: true));
  }

  void _backupSettings(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.shield_rounded),
        title: Text(l.includeLoginInfoTitle),
        content: Text(l.includeLoginInfoContent),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _performBackup(context, includeAccounts: false);
            },
            child: Text(l.noSettingsOnly),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              _performBackup(context, includeAccounts: true);
            },
            child: Text(l.yesIncludeAccounts),
          ),
        ],
      ),
    );
  }

  Future<void> _performBackup(BuildContext context, {required bool includeAccounts}) async {
    final l = AppLocalizations.of(context)!;
    try {
      final data = await BackupService.exportSettings(includeAccounts: includeAccounts);
      final jsonStr = const JsonEncoder.withIndent('  ').convert(data);
      final now = DateTime.now();
      final datePart = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
      final fileName = 'absorb_backup_$datePart.absorb';

      final bytes = Uint8List.fromList(utf8.encode(jsonStr));

      final result = await FilePicker.platform.saveFile(
        dialogTitle: l.saveAbsorbBackup,
        fileName: fileName,
        type: FileType.any,
        bytes: bytes,
      );

      if (result != null) {
        // Desktop platforms need manual file write; mobile writes via bytes param
        if (AppPlatform.isWindows || AppPlatform.isLinux || AppPlatform.isMacOS) {
          await File(result).writeAsString(jsonStr);
        }
        if (mounted) {
          showOverlayToast(
            context,
            includeAccounts
                ? l.backupSavedWithAccounts
                : l.backupSavedSettingsOnly,
            icon: Icons.check_circle_outline_rounded,
          );
        }
      }
    } catch (e) {
      if (mounted) {
        showOverlayToast(context, l.backupFailed(e.toString()),
            icon: Icons.error_outline_rounded);
      }
    }
  }

  Future<void> _restoreSettings(BuildContext context) async {
    final l = AppLocalizations.of(context)!;
    try {
      // A browser hands over the file's contents, never a path.
      final result = await FilePicker.platform.pickFiles(type: FileType.any, withData: AppPlatform.isWeb);
      if (result == null) return;
      final picked = result.files.single;
      final String jsonStr;
      if (AppPlatform.isWeb) {
        final bytes = picked.bytes;
        if (bytes == null) return;
        jsonStr = utf8.decode(bytes);
      } else {
        final path = picked.path;
        if (path == null) return;
        jsonStr = await File(path).readAsString();
      }
      final data = jsonDecode(jsonStr) as Map<String, dynamic>;

      if (data['version'] == null) {
        if (mounted) {
          showOverlayToast(context, l.invalidBackupFile,
              icon: Icons.error_outline_rounded);
        }
        return;
      }

      if (!mounted) return;

      final accounts = data['accounts'] as List<dynamic>?;
      final hasAccounts = accounts != null && accounts.isNotEmpty;
      final hasCustomHeaders = data['customHeaders'] != null;
      final createdAt = data['createdAt'] as String?;
      final appVersion = data['appVersion'] as String?;

      String details = '';
      if (appVersion != null) details += l.fromAbsorbVersion(appVersion);
      if (createdAt != null) {
        final dt = DateTime.tryParse(createdAt);
        if (dt != null) {
          details += details.isEmpty ? '' : l.backupDetailsSeparator;
          details += l.backupDateFormat(dt.month, dt.day, dt.year);
        }
      }

      final cs = Theme.of(context).colorScheme;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: const Icon(Icons.restore_rounded),
          title: Text(l.restoreBackupTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.restoreBackupContent),
              if (details.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(details, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
              ],
              if (hasAccounts || hasCustomHeaders) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (hasAccounts)
                      _restoreChip(Icons.people_rounded, l.restoreAccountsChip(accounts.length), cs),
                    if (hasCustomHeaders)
                      _restoreChip(Icons.vpn_key_rounded, l.restoreCustomHeadersChip, cs),
                  ],
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l.restore),
            ),
          ],
        ),
      );

      if (confirmed != true || !mounted) return;

      await BackupService.importSettings(data);

      // Apply theme immediately
      final settings = data['settings'] as Map<String, dynamic>?;
      final theme = settings?['themeMode'] as String?;
      if (theme != null) {
        applyThemeMode(theme);
      }
      if (settings?['flatBackground'] is bool) applyFlatBackground(settings!['flatBackground'] as bool);
      if (settings?['tonalBackground'] is bool) applyTonalBackground(settings!['tonalBackground'] as bool);
      if (settings?['tonalStrength'] is num) applyTonalStrength((settings!['tonalStrength'] as num).toDouble());
      if (settings?['colorSource'] is String) applyColorSource(settings!['colorSource'] as String);
      if (settings?['manualSeedColor'] is int) applyManualSeed(settings!['manualSeedColor'] as int);
      if (settings?['manualSeedWallpaper'] == true) {
        final wallpaper = await WallpaperColor.read();
        if (wallpaper != null) applyManualSeed(wallpaper.toARGB32());
      }
      if (settings?['gradientIntensity'] is num) applyGradientIntensity((settings!['gradientIntensity'] as num).toDouble());
      if (settings?['useColorEverywhere'] is bool) applyUseColorEverywhere(settings!['useColorEverywhere'] as bool);
      if (settings?['trueCoverColors'] is bool) applyTrueCoverColors(settings!['trueCoverColors'] as bool);
      if (settings?['materialExpressive'] is bool) {
        setExpressiveLook(AppPlatform.isTv || settings!['materialExpressive'] as bool);
      }
      motionLevelNotifier.value = await PlayerSettings.getMotionLevel();
      await applyOrientationLock();

      // The provider caches these lists in memory at account load, so without
      // a reload it keeps serving the pre-restore copy - and the next absorbing
      // change writes that stale copy back over what was just restored.
      if (mounted) {
        await context.read<LibraryProvider>().reloadPrefsBackedState();
      }

      // Refresh UI
      await _load();

      if (mounted) {
        showOverlayToast(context, l.settingsRestoredSuccessfully,
            icon: Icons.check_circle_outline_rounded);
      }

      await _sync.resolveSourceAfterRestore();
      await _load();
    } catch (e) {
      if (mounted) {
        showOverlayToast(context, l.restoreFailed(e.toString()),
            icon: Icons.error_outline_rounded);
      }
    }
  }

  Widget _restoreChip(IconData icon, String label, ColorScheme cs) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: cs.primaryContainer.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 16, color: cs.primary),
        const SizedBox(width: 8),
        Text(label, style: TextStyle(fontSize: 12, color: cs.primary)),
      ]),
    );
  }

  Widget _statusBanner(AppLocalizations l, ColorScheme cs, TextTheme tt) {
    final problem = _lastProblem;
    final Color bg;
    final Color fg;
    final IconData icon;
    final String title;
    String? detail;

    if (!_enabled) {
      bg = cs.surfaceContainerHighest;
      fg = cs.onSurfaceVariant;
      icon = Icons.cloud_off_rounded;
      title = l.syncSettingsStatusOff;
    } else if (problem != null) {
      bg = cs.errorContainer;
      fg = cs.onErrorContainer;
      icon = Icons.cloud_off_rounded;
      title = l.syncSettingsStatusProblem;
      detail = problem;
    } else {
      bg = cs.secondaryContainer;
      fg = cs.onSecondaryContainer;
      icon = Icons.cloud_done_rounded;
      final at = _lastSynced;
      title = at == null
          ? l.syncSettingsNever
          : l.syncSettingsLastSynced(_timeAgo(l, at));
      detail = _connectionSummary.isEmpty ? null : _connectionSummary;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(icon, size: 20, color: fg),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: tt.bodyMedium
                    ?.copyWith(color: fg, fontWeight: FontWeight.w600),
              ),
            ),
          ]),
          if (detail != null) ...[
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Text(
                detail,
                style: tt.bodySmall?.copyWith(color: fg.withValues(alpha: 0.8)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(l.backupAndSync)),
      body: _loading
          ? const Center(child: AdaptiveSpinner())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              children: [
                _statusBanner(l, cs, tt),
                const SizedBox(height: 22),

                Text(l.syncSettingsBackupFile,
                    style: tt.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(
                  // The "sets sync up on the other phone" half is only true
                  // when sync is actually on, and reads as a puzzle otherwise.
                  _enabled
                      ? l.syncSettingsBackupFileWithSync
                      : l.syncSettingsBackupFilePlain,
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      icon: const Icon(Icons.upload_rounded, size: 18),
                      label: Text(l.backUp),
                      onPressed: () => _backupSettings(context),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.download_rounded, size: 18),
                      label: Text(l.restore),
                      onPressed: () => _restoreSettings(context),
                    ),
                  ),
                ]),

                const SizedBox(height: 26),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.syncSettings,
                      style: tt.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  subtitle: Text(
                    _companion ? l.syncSettingsSubtitleCompanion : l.syncSettingsSubtitle,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                  value: _enabled,
                  onChanged: _busy ? null : _setEnabled,
                ),

                if (_enabled && (_companion || _target == 'companion')) ...[
                  const SizedBox(height: 12),
                  Text(l.syncSettingsKeptOn, style: tt.titleSmall),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<String>(
                      showSelectedIcon: false,
                      segments: [
                        ButtonSegment(value: 'companion', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.syncSettingsOnCompanion, maxLines: 1))),
                        ButtonSegment(value: 'webdav', label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.syncSettingsOnWebdav, maxLines: 1))),
                      ],
                      selected: {_target},
                      onSelectionChanged: _busy ? null : (picked) => _setTarget(picked.first),
                      style: const ButtonStyle(visualDensity: VisualDensity.compact),
                    ),
                  ),
                  if (_target == 'companion') ...[
                    const SizedBox(height: 6),
                    Text(
                      _companion ? l.syncSettingsCompanionDescription : l.syncSettingsNoCompanion,
                      style: tt.bodySmall?.copyWith(color: _companion ? cs.onSurfaceVariant : cs.error),
                    ),
                  ],
                ],

                if (_enabled) ...[
                  const SizedBox(height: 12),
                  if (_target != 'companion')
                  Card(
                    elevation: 0,
                    color: cs.surfaceContainerHigh,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    child: ListTile(
                      leading: Icon(Icons.dns_rounded, color: cs.primary),
                      title: Text(l.syncSettingsConnection),
                      subtitle: Text(
                        _connectionSummary.isEmpty
                            ? l.syncSettingsConnectionNotSet
                            : _connectionSummary,
                        style:
                            tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                      ),
                      trailing: Icon(Icons.chevron_right_rounded,
                          color: cs.onSurfaceVariant),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SyncConnectionScreen()),
                        );
                        await _load();
                        await _firstSync();
                      },
                    ),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l.syncSettingsIncludeLook),
                    subtitle: Text(
                      l.syncSettingsIncludeLookSub,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                    value: _syncLook,
                    onChanged: _busy
                        ? null
                        : (v) async {
                            setState(() => _syncLook = v);
                            await _sync.setSyncLook(v);
                          },
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l.syncSettingsIncludeRmab),
                    subtitle: Text(
                      l.syncSettingsIncludeRmabSub,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                    value: _syncRmab,
                    onChanged: _busy
                        ? null
                        : (v) async {
                            await _sync.setSyncRmab(v);
                            if (!mounted) return;
                            setState(() => _syncRmab = v);
                          },
                  ),
                  const SizedBox(height: 8),
                  Row(children: [
                    Expanded(
                      child: FilledButton.tonalIcon(
                        icon: const Icon(Icons.cloud_upload_rounded, size: 18),
                        label: Text(l.syncSettingsUploadNow),
                        onPressed: _busy ? null : () => _run(_sync.push),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        icon:
                            const Icon(Icons.cloud_download_rounded, size: 18),
                        label: Text(l.syncSettingsDownloadNow),
                        onPressed: _busy ? null : _downloadNow,
                      ),
                    ),
                  ]),
                  const SizedBox(height: 26),
                  ..._historySection(l, cs, tt),
                  const SizedBox(height: 20),
                  Text(
                    l.syncSettingsWhatTravels,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ],
              ],
            ),
    );
  }
}
