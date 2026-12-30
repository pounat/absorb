import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../services/bookorbit_admin.dart';
import 'dart:async';

import '../services/api_service.dart';
import '../services/companion_announcements.dart';
import '../services/companion_podcasts.dart';
import '../services/companion_series.dart';
import '../services/companion_server_key.dart';
import '../services/companion_service.dart';
import '../services/release_notice_service.dart';
import '../widgets/adaptive_modal.dart';
import '../widgets/audible_series_sheet.dart' show showAudibleRegionPicker;
import '../widgets/grow_in.dart';
import '../widgets/overlay_toast.dart';
import '../widgets/settings_tiles.dart';
import '../widgets/text_entry_dialog.dart';
import 'bookorbit_api_keys_screen.dart' show showBoApiKeyError;
import 'companion_logs_screen.dart';

/// Where an admin of the server picks which services the Absorb companion
/// offers. The companion has no pages of its own; this is its whole setup.
class CompanionAdminScreen extends StatefulWidget {
  const CompanionAdminScreen({super.key});

  @override
  State<CompanionAdminScreen> createState() => _CompanionAdminScreenState();
}

class _CompanionAdminScreenState extends State<CompanionAdminScreen> {
  List<CompanionFeature>? _features;
  bool _loading = true;
  String? _version;
  ReleaseNotice? _update;
  String? _saving;

  List<Announcement>? _announcements;
  final _note = TextEditingController();
  bool _posting = false;
  List<CompanionPerson> _people = const [];
  // Who the note being written is for. Empty means everyone.
  final _to = <String>{};

  // Null when the companion is an older one with no place for a key.
  ServerKeyStatus? _key;
  bool _keyBusy = false;

  PodcastAccess? _podcasts;
  bool _podcastsBusy = false;

  SeriesScanStatus? _series;
  bool _seriesBusy = false;
  Timer? _seriesWatch;

  @override
  void dispose() {
    _seriesWatch?.cancel();
    _note.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<CompanionSession?> _session() =>
      CompanionService.instance.session(context.read<AuthProvider>());

  Future<void> _load() async {
    final s = await _session();
    final list = s == null ? null : await CompanionService.instance.adminFeatures(s.serverUrl, s.headers);
    final key = s == null || list == null ? null : await CompanionServerKey.status(s);
    if (!mounted) return;
    setState(() {
      _features = list;
      _key = key;
      _version = s?.info.version;
      _loading = false;
    });
    unawaited(_loadUpdate());
    await _loadSeries();
    await _loadAnnouncements();
    await _loadPodcasts();
  }

  Future<void> _loadUpdate() async {
    final version = _version;
    final auth = context.read<AuthProvider>();
    if (version == null || _features == null || !(auth.isAdmin || auth.bookOrbitAdmin?.any == true)) return;
    final notice = await ReleaseNoticeService.companion(version);
    if (mounted && _version == version) setState(() => _update = notice);
  }

  Future<void> _loadPodcasts() async {
    if (!_on('podcasts')) {
      if (mounted && _podcasts != null) setState(() => _podcasts = null);
      return;
    }
    final s = await CompanionPodcasts.session(context.read<AuthProvider>(), fresh: true);
    final access = s == null ? null : await CompanionPodcasts.access(s);
    if (mounted) setState(() => _podcasts = access);
  }

  Future<void> _pickPodcastPeople() async {
    final access = _podcasts;
    if (access == null) return;
    final picked = {for (final p in access.shared) p.id};
    final done = await showAdaptiveActionMenu<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) {
        final l = AppLocalizations.of(ctx)!;
        final tt = Theme.of(ctx).textTheme;
        final cs = Theme.of(ctx).colorScheme;
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(l.companionPodcastsWho, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            ),
            for (final p in access.people)
              CheckboxListTile(
                value: picked.contains(p.id),
                title: Text(_nameOf(p, l)),
                onChanged: (on) => setSheet(() => on == true ? picked.add(p.id) : picked.remove(p.id)),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(l.companionPodcastsPickHint, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.done)),
              ),
            ),
          ]),
        );
      }),
    );
    if (done != true || !mounted) return;
    setState(() => _podcastsBusy = true);
    final s = await CompanionPodcasts.session(context.read<AuthProvider>());
    final saved = s == null ? null : await CompanionPodcasts.share(s, picked);
    if (!mounted) return;
    setState(() {
      _podcastsBusy = false;
      if (saved != null) _podcasts = saved;
    });
    if (saved == null) {
      showOverlayToast(context, AppLocalizations.of(context)!.companionAdminSaveFailed,
          icon: Icons.error_outline_rounded);
    }
  }


  void _showSeries(SeriesScanStatus? status) {
    if (!mounted) return;
    if (status != null) setState(() => _series = status);
    // While a scan runs, its progress is asked for every few seconds.
    _seriesWatch?.cancel();
    _seriesWatch = (status ?? _series)?.running == true
        ? Timer(const Duration(seconds: 3), () async {
            final s = mounted ? await CompanionSeries.session(context.read<AuthProvider>()) : null;
            _showSeries(s == null ? null : await CompanionSeries.status(s));
          })
        : null;
  }

  Future<void> _loadSeries() async {
    if (!_on('series')) {
      _seriesWatch?.cancel();
      if (mounted && _series != null) setState(() => _series = null);
      return;
    }
    final s = await CompanionSeries.session(context.read<AuthProvider>(), fresh: true);
    _showSeries(s == null ? null : await CompanionSeries.status(s));
  }

  Future<void> _changeSeries(Future<SeriesScanStatus?> Function(CompanionSession s) change) async {
    if (_seriesBusy) return;
    setState(() => _seriesBusy = true);
    final s = await CompanionSeries.session(context.read<AuthProvider>());
    final now = s == null ? null : await change(s);
    if (!mounted) return;
    setState(() => _seriesBusy = false);
    if (now == null) {
      _keyToast(AppLocalizations.of(context)!.companionAdminSaveFailed);
    } else {
      _showSeries(now);
    }
  }

  Future<void> _pickSeriesMonthDay() async {
    final l = AppLocalizations.of(context)!;
    final now = _series?.monthDay ?? 1;
    final chosen = await showDialog<int>(
      context: context,
      builder: (ctx) {
        final cs = Theme.of(ctx).colorScheme;
        return AlertDialog(
          title: Text(l.seriesScanDayOfMonth),
          content: SizedBox(
            width: 300,
            child: Wrap(spacing: 4, runSpacing: 4, children: [
              for (var day = 1; day <= 31; day++)
                SizedBox(
                  width: 38,
                  height: 38,
                  child: day == now
                      ? FilledButton(
                          style: FilledButton.styleFrom(padding: EdgeInsets.zero),
                          onPressed: () => Navigator.pop(ctx, day),
                          child: Text('$day'))
                      : TextButton(
                          style: TextButton.styleFrom(
                              padding: EdgeInsets.zero, foregroundColor: cs.onSurface),
                          onPressed: () => Navigator.pop(ctx, day),
                          child: Text('$day')),
                ),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          ],
        );
      },
    );
    if (chosen == null || chosen == now || !mounted) return;
    await _changeSeries((s) => CompanionSeries.set(s, monthDay: chosen));
  }

  Future<void> _pickSeriesStore() async {
    final chosen = await showAudibleRegionPicker(context, currentRegion: _series?.region ?? 'us');
    if (chosen == null || chosen == _series?.region || !mounted) return;
    await _changeSeries((s) => CompanionSeries.set(s, region: chosen));
  }

  void _keyToast(String text) => showOverlayToast(context, text, icon: Icons.error_outline_rounded);

  // Hands a key to the companion and says why when it will not take it.
  Future<bool> _addKey(String key, {String keyId = ''}) async {
    final l = AppLocalizations.of(context)!;
    final s = await _session();
    final answer = s == null ? null : await CompanionServerKey.add(s, key, keyId: keyId);
    if (!mounted) return false;
    final status = answer?.status;
    if (status != null) {
      setState(() => _key = status);
      return true;
    }
    _keyToast(switch (answer?.refusal) {
      ServerKeyRefusal.notAKey => l.companionKeyNotAKey,
      ServerKeyRefusal.refused => l.companionKeyRefused,
      ServerKeyRefusal.notAdmin => l.companionKeyNotAdmin,
      ServerKeyRefusal.readOnly => l.companionKeyReadOnly,
      ServerKeyRefusal.unconfirmed => l.companionKeyUnconfirmed,
      _ => l.companionKeyAddFailed,
    });
    return false;
  }

  Future<void> _createKey() async {
    final l = AppLocalizations.of(context)!;
    final auth = context.read<AuthProvider>();
    final sure = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.companionKeyCreateConfirmTitle),
        content: Text(l.companionKeyCreateConfirmBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.companionKeyCreate)),
        ],
      ),
    );
    if (sure != true || !mounted || _keyBusy) return;
    setState(() => _keyBusy = true);
    try {
      MadeServerKey? made;
      try {
        made = await CompanionServerKey.create(auth);
      } on BookOrbitAdminError catch (e) {
        if (mounted) showBoApiKeyError(context, e);
        return;
      }
      if (!mounted) return;
      if (made == null) {
        _keyToast(l.companionKeyCreateFailed);
        return;
      }
      if (await _addKey(made.key, keyId: made.keyId)) return;
      // The companion did not take it, so it is not left lying on the server.
      await CompanionServerKey.deleteOnServer(
          auth, ServerKeyStatus(set: true, keyId: made.keyId, ownerId: auth.userId ?? ''));
    } finally {
      if (mounted) setState(() => _keyBusy = false);
    }
  }

  Future<void> _pasteKey() async {
    final l = AppLocalizations.of(context)!;
    final key = await showTextEntryDialog(context,
        title: l.companionKeyPaste, hint: l.companionKeyPasteHint, maxLength: 4096);
    if (key == null || key.trim().isEmpty || !mounted || _keyBusy) return;
    setState(() => _keyBusy = true);
    await _addKey(key.trim());
    if (mounted) setState(() => _keyBusy = false);
  }

  Future<void> _removeKey() async {
    final l = AppLocalizations.of(context)!;
    final auth = context.read<AuthProvider>();
    final had = _key;
    if (had == null || !had.set) return;
    final sure = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.companionKeyRemoveConfirmTitle),
        content: Text(had.keyId.isEmpty ? l.companionKeyRemoveConfirmBody : l.companionKeyRemoveConfirmBodyBoth),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.companionKeyRemove)),
        ],
      ),
    );
    if (sure != true || !mounted || _keyBusy) return;
    setState(() => _keyBusy = true);
    final s = await _session();
    final now = s == null ? null : await CompanionServerKey.remove(s);
    if (now != null && had.keyId.isNotEmpty && !await CompanionServerKey.deleteOnServer(auth, had)) {
      if (mounted) _keyToast(l.companionKeyStillOnServer);
    }
    if (!mounted) return;
    setState(() {
      _keyBusy = false;
      if (now != null) _key = now;
    });
    if (now == null) _keyToast(l.companionKeyRemoveFailed);
  }

  bool _on(String id) => _features?.any((f) => f.id == id && f.on && f.allowed) ?? false;

  Future<void> _loadAnnouncements() async {
    if (!_on('announcements')) {
      if (mounted && _announcements != null) setState(() => _announcements = null);
      return;
    }
    // Asked fresh: the service may have been switched on a moment ago.
    final s = await CompanionService.instance.session(context.read<AuthProvider>(), fresh: true);
    final list = s == null ? null : await CompanionAnnouncements.adminList(s);
    final people = s == null ? null : await CompanionAnnouncements.people(s);
    if (!mounted) return;
    setState(() {
      _announcements = list;
      _people = people ?? const [];
      _to.removeWhere((id) => !_people.any((p) => p.id == id));
    });
  }

  String _nameOf(CompanionPerson p, AppLocalizations l) => p.name.isEmpty ? l.unknown : p.name;

  String _toLabel(AppLocalizations l) {
    if (_to.isEmpty) return l.announcementEveryone;
    final picked = [for (final p in _people) if (_to.contains(p.id)) _nameOf(p, l)];
    return picked.length <= 2 ? picked.join(', ') : l.announcementPeopleCount(picked.length);
  }

  Future<void> _pickPeople() async {
    final picked = {..._to};
    final done = await showAdaptiveActionMenu<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) {
        final l = AppLocalizations.of(ctx)!;
        final tt = Theme.of(ctx).textTheme;
        final cs = Theme.of(ctx).colorScheme;
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(l.announcementPickTitle,
                  style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            ),
            CheckboxListTile(
              value: picked.isEmpty,
              title: Text(l.announcementEveryone),
              onChanged: (_) => setSheet(picked.clear),
            ),
            for (final p in _people)
              CheckboxListTile(
                value: picked.contains(p.id),
                title: Text(_nameOf(p, l)),
                onChanged: (on) => setSheet(() => on == true ? picked.add(p.id) : picked.remove(p.id)),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(l.announcementPickHint, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.done)),
              ),
            ),
          ]),
        );
      }),
    );
    if (done != true || !mounted) return;
    setState(() {
      _to
        ..clear()
        ..addAll(picked);
    });
  }

  Future<void> _post() async {
    final text = _note.text.trim();
    if (text.isEmpty || _posting) return;
    setState(() => _posting = true);
    final s = await _session();
    final list = s == null ? null : await CompanionAnnouncements.post(s, text, to: _to);
    if (!mounted) return;
    setState(() {
      _posting = false;
      if (list != null) {
        _announcements = list;
        _note.clear();
        _to.clear();
      }
    });
    if (list == null) {
      showOverlayToast(context, AppLocalizations.of(context)!.announcementPostFailed,
          icon: Icons.error_outline_rounded);
    }
  }

  Future<void> _delete(Announcement a) async {
    final l = AppLocalizations.of(context)!;
    final sure = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.announcementDeleteConfirm),
        content: Text(a.text, maxLines: 6, overflow: TextOverflow.ellipsis),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.delete)),
        ],
      ),
    );
    if (sure != true) return;
    final s = await _session();
    final list = s == null ? null : await CompanionAnnouncements.remove(s, a.id);
    if (!mounted) return;
    if (list != null) {
      setState(() => _announcements = list);
    } else {
      showOverlayToast(context, l.announcementDeleteFailed, icon: Icons.error_outline_rounded);
    }
  }

  Future<void> _set(CompanionFeature feature, bool on) async {
    setState(() => _saving = feature.id);
    final s = await _session();
    final list = s == null
        ? null
        : await CompanionService.instance.setFeature(s.serverUrl, s.headers, feature.id, on);
    if (!mounted) return;
    setState(() {
      _saving = null;
      if (list != null) _features = list;
    });
    if (list == null) {
      showOverlayToast(context, AppLocalizations.of(context)!.companionAdminSaveFailed,
          icon: Icons.error_outline_rounded);
    } else if (feature.id == 'announcements') {
      await _loadAnnouncements();
    } else if (feature.id == 'series') {
      await _loadSeries();
    } else if (feature.id == 'podcasts') {
      await _loadPodcasts();
    }
  }

  static (String, String)? _wording(AppLocalizations l, String id) => switch (id) {
        'sync' => (l.companionFeatureSync, l.companionFeatureSyncSubtitle),
        'ratings' => (l.companionFeatureRatings, l.companionFeatureRatingsSubtitle),
        'rating-names' => (l.companionFeatureRatingNames, l.companionFeatureRatingNamesSubtitle),
        'announcements' => (l.companionFeatureAnnouncements, l.companionFeatureAnnouncementsSubtitle),
        'recommendations' => (l.companionFeatureRecommendations, l.companionFeatureRecommendationsSubtitle),
        'notes' => (l.companionFeatureNotes, l.companionFeatureNotesSubtitle),
        'reading' => (l.companionFeatureReading, l.companionFeatureReadingSubtitle),
        'series' => (l.companionFeatureSeries, l.companionFeatureSeriesSubtitle),
        'podcasts' => (l.companionFeaturePodcasts, l.companionFeaturePodcastsSubtitle),
        _ => null,
      };

  static const _icons = <String, IconData>{
    'sync': Icons.sync_rounded,
    'notes': Icons.sticky_note_2_rounded,
    'ratings': Icons.star_rounded,
    'rating-names': Icons.badge_rounded,
    'recommendations': Icons.recommend_rounded,
    'reading': Icons.menu_book_rounded,
    'series': Icons.library_books_rounded,
    'podcasts': Icons.podcasts_rounded,
    'announcements': Icons.campaign_rounded,
  };

  Widget _featureTile(AppLocalizations l, CompanionFeature f, {bool enabled = true}) {
    final (title, subtitle) = _wording(l, f.id)!;
    return SettingsSwitchTile(
      key: ValueKey('feature-${f.id}'),
      icon: _icons[f.id],
      title: title,
      subtitle: f.allowed ? subtitle : l.companionFeatureLocked,
      value: f.on && f.allowed,
      onChanged: !f.allowed || _saving != null || !enabled ? null : (v) => _set(f, v),
    );
  }

  // A row under a switch. While hidden its old card is kept by the GrowIn as
  // it shrinks away, so nothing is built from data that may be gone.
  GrowIn _under(String key, bool show, Widget Function() build) =>
      GrowIn(key: ValueKey(key), show: show, child: show ? build() : const SizedBox.shrink());

  Widget _chevron(ColorScheme cs) => Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant.withValues(alpha: 0.6));

  Widget _podcastRow(AppLocalizations l, ColorScheme cs) {
    final access = _podcasts;
    return _under('podcasts-who', _on('podcasts') && access != null, () {
      final names = [for (final p in access!.shared) _nameOf(p, l)];
      final label = names.isEmpty
          ? l.companionPodcastsOnlyAdmins
          : names.length <= 2
              ? names.join(', ')
              : l.announcementPeopleCount(names.length);
      return SettingsTile(
        icon: names.isEmpty ? Icons.admin_panel_settings_rounded : Icons.person_rounded,
        title: l.companionPodcastsWho,
        subtitle: label,
        trailing: _chevron(cs),
        onTap: _podcastsBusy ? null : _pickPodcastPeople,
      );
    });
  }

  List<Widget> _seriesRows(AppLocalizations l, ColorScheme cs, TextTheme tt) {
    final s = _series;
    final open = _on('series') && s != null;
    return [
      _under('series-schedule', open, () => _scheduleCard(s!, l, cs, tt)),
      _under('series-deep', open && s.schedule != 'off', () => SettingsSwitchTile(
            icon: Icons.manage_search_rounded,
            title: l.seriesScanScheduleDeep,
            subtitle: l.seriesScanScheduleDeepDesc,
            value: s!.scheduleDeep,
            onChanged: _seriesBusy
                ? null
                : (on) => _changeSeries((c) => CompanionSeries.set(c, scheduleDeep: on)),
          )),
      _under('series-store', open, () => SettingsTile(
            icon: Icons.storefront_rounded,
            title: l.seriesScanStore,
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 150),
                child: Text(ApiService.audibleRegions[s!.region] ?? s.region.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
              ),
              const SizedBox(width: 4),
              _chevron(cs),
            ]),
            onTap: _seriesBusy || s.running ? null : _pickSeriesStore,
          )),
      _under('series-status', open, () => _seriesStatusCard(s!, l, cs, tt)),
    ];
  }

  Widget _scheduleCard(SeriesScanStatus s, AppLocalizations l, ColorScheme cs, TextTheme tt) {
    final muted = tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.3);
    final label = tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Icon(Icons.event_repeat_rounded, color: cs.onSurfaceVariant, size: 22),
          const SizedBox(width: 16),
          Expanded(child: Text(l.seriesScanSchedule, style: settingsRowTitleStyle(context))),
        ]),
        const SizedBox(height: 12),
        SegmentedButton<String>(
          showSelectedIcon: false,
          style: const ButtonStyle(
              visualDensity: VisualDensity.compact,
              padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 4))),
          segments: [
            ButtonSegment(value: 'off', label: Text(l.seriesScanOff, maxLines: 1)),
            ButtonSegment(value: 'daily', label: Text(l.seriesScanDaily, maxLines: 1)),
            ButtonSegment(value: 'weekly', label: Text(l.seriesScanWeekly, maxLines: 1)),
            ButtonSegment(value: 'monthly', label: Text(l.seriesScanMonthly, maxLines: 1)),
          ],
          selected: {s.schedule},
          onSelectionChanged: _seriesBusy
              ? null
              : (picked) => _changeSeries((c) => CompanionSeries.set(c, schedule: picked.first)),
        ),
        GrowIn(
          show: s.schedule == 'weekly',
          child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Wrap(spacing: 6, runSpacing: 4, children: [
              // The first of January 2024 was a Monday, day 1 to the companion.
              for (var day = 1; day <= 7; day++)
                ChoiceChip(
                  label: Text(DateFormat.E(l.localeName).format(DateTime(2024, 1, day))),
                  selected: s.weekday == day,
                  showCheckmark: false,
                  visualDensity: VisualDensity.compact,
                  onSelected: _seriesBusy
                      ? null
                      : (_) {
                          if (s.weekday != day) _changeSeries((c) => CompanionSeries.set(c, weekday: day));
                        },
                ),
            ]),
          ),
        ),
        GrowIn(
          show: s.schedule == 'monthly',
          child: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                Text(l.seriesScanDayOfMonth, style: label),
                const SizedBox(width: 12),
                ActionChip(
                  label: Text('${s.monthDay}'),
                  onPressed: _seriesBusy ? null : _pickSeriesMonthDay,
                ),
              ]),
              GrowIn(show: s.monthDay > 28, child: Text(l.seriesScanShortMonths, style: muted)),
            ]),
          ),
        ),
        GrowIn(
          show: s.schedule != 'off',
          child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              l.seriesScanStartsAt(DateFormat.j(l.localeName).format(DateTime(2024, 1, 1, 3))),
              style: muted,
            ),
          ),
        ),
      ]),
    );
  }

  Widget _seriesStatusCard(SeriesScanStatus s, AppLocalizations l, ColorScheme cs, TextTheme tt) {
    final line = tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant);
    final hasKey = s.hasKey || _key?.set == true;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        GrowIn(
          show: s.running,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(
              s.total > 0 ? l.seriesScanChecking(s.checking, s.done, s.total) : l.seriesScanStarting,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: line,
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(value: s.total > 0 ? s.done / s.total : null),
            const SizedBox(height: 6),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                  onPressed: _seriesBusy ? null : () => _changeSeries(CompanionSeries.stop),
                  child: Text(l.seriesScanStop)),
            ),
          ]),
        ),
        GrowIn(
          show: !s.running,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(
              !hasKey
                  ? l.seriesScanNeedsKey
                  : s.failed
                      ? l.seriesScanDidNotFinish
                      : s.at == null
                          ? l.seriesScanNever
                          : l.seriesScanLast(
                              DateFormat.yMMMd(l.localeName).add_jm().format(s.at!), s.upcoming, s.recent, s.missing),
              style: s.failed && hasKey ? tt.bodyMedium?.copyWith(color: cs.error) : line,
            ),
            const SizedBox(height: 10),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Wrap(spacing: 8, runSpacing: 4, children: [
                FilledButton.tonal(
                    onPressed: _seriesBusy || !hasKey ? null : () => _changeSeries(CompanionSeries.scanNow),
                    child: Text(l.seriesScanNow)),
                OutlinedButton(
                    onPressed: _seriesBusy || !hasKey
                        ? null
                        : () => _changeSeries((c) => CompanionSeries.scanNow(c, deep: true)),
                    child: Text(l.upcomingReleasesScanDeepOption)),
              ]),
            ),
          ]),
        ),
      ]),
    );
  }

  // Notes last seen, so they can shrink away after the service is switched off.
  List<Announcement> _notesSeen = const [];

  List<Widget> _announcementRows(AppLocalizations l, ColorScheme cs, TextTheme tt) {
    final on = _on('announcements');
    if (_announcements != null) _notesSeen = _announcements!;
    final when = DateFormat.yMMMd(l.localeName).add_jm();
    final muted = tt.bodySmall?.copyWith(color: cs.onSurfaceVariant);
    return [
      GrowIn(key: const ValueKey('note-composer'), show: on, child: _composer(l, cs, tt)),
      for (final a in _notesSeen)
        GrowIn(
          key: ValueKey('note-${a.id}'),
          show: on && _announcements != null,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(a.text, style: tt.bodyMedium),
                  const SizedBox(height: 4),
                  Text(a.by.isEmpty ? when.format(a.at) : '${a.by}  ·  ${when.format(a.at)}', style: muted),
                  if (a.to != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        l.announcementForNames(a.to!.map((n) => n.isEmpty ? l.unknown : n).join(', ')),
                        style: muted,
                      ),
                    ),
                ]),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded),
                color: cs.onSurfaceVariant,
                tooltip: l.delete,
                onPressed: () => _delete(a),
              ),
            ]),
          ),
        ),
      GrowIn(
        key: const ValueKey('note-none'),
        show: on && (_announcements ?? const <Announcement>[]).isEmpty,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Text(l.announcementNone, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
        ),
      ),
    ];
  }

  Widget _composer(AppLocalizations l, ColorScheme cs, TextTheme tt) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          TextField(
            controller: _note,
            enabled: !_posting,
            minLines: 2,
            maxLines: 6,
            maxLength: 1000,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText: l.announcementHint,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onChanged: (_) => setState(() {}),
          ),
          Row(children: [
            Text(l.announcementTo, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            const SizedBox(width: 8),
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: ActionChip(
                  avatar: Icon(_to.isEmpty ? Icons.groups_rounded : Icons.person_rounded, size: 18),
                  label: Text(_toLabel(l), overflow: TextOverflow.ellipsis),
                  onPressed: _posting ? null : _pickPeople,
                ),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: _posting || _note.text.trim().isEmpty ? null : _post,
              child: Text(l.announcementPost),
            ),
          ]),
        ]),
      );

  Widget _keyCard(ServerKeyStatus key, AppLocalizations l, ColorScheme cs, TextTheme tt) {
    final muted = tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.3);
    final at = key.at == null ? '' : DateFormat.yMMMd(l.localeName).format(key.at!);
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16, 14, key.set ? 8 : 16, 14),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.vpn_key_rounded, color: cs.onSurfaceVariant, size: 22),
        const SizedBox(width: 16),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(l.companionKeyTitle, style: settingsRowTitleStyle(context)),
            GrowIn(
              show: !key.set,
              child: Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.companionKeyIntro, style: muted),
                  const SizedBox(height: 12),
                  Wrap(spacing: 8, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
                    FilledButton.tonal(onPressed: _keyBusy ? null : _createKey, child: Text(l.companionKeyCreate)),
                    TextButton(onPressed: _keyBusy ? null : _pasteKey, child: Text(l.companionKeyPaste)),
                  ]),
                ]),
              ),
            ),
            GrowIn(
              show: key.set,
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const SizedBox(height: 2),
                    Text(key.by.isEmpty ? l.companionKeyAddedOn(at) : l.companionKeyAddedBy(key.by, at), style: muted),
                    const SizedBox(height: 2),
                    Text(
                      switch (key.working) {
                        true => l.companionKeyWorking,
                        false => l.companionKeyNotWorking,
                        null => l.companionKeyUnchecked,
                      },
                      style: key.working == false ? muted?.copyWith(color: cs.error) : muted,
                    ),
                  ]),
                ),
                const SizedBox(width: 8),
                TextButton(onPressed: _keyBusy ? null : _removeKey, child: Text(l.companionKeyRemove)),
              ]),
            ),
          ]),
        ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final features = _features;
    if (_loading || features == null) {
      return SettingsPage(
        title: l.companionAdmin,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 48, 24, 0),
          child: Center(
            child: _loading
                ? const CircularProgressIndicator()
                : Text(l.companionAdminLoadFailed,
                    textAlign: TextAlign.center, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          ),
        ),
      );
    }
    final byId = {for (final f in features) f.id: f};
    // A service this version of the app has no words for is one from a newer
    // companion; it is left alone.
    final groups = companionFeatureGroups(byId.keys, (id) => _wording(l, id) != null);
    final key = _key;
    return SettingsPage(
      title: l.companionAdmin,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 0, 28, 16),
          child: Text(l.companionAdminIntro, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.3)),
        ),
        if (groups[0].isNotEmpty)
          SettingsGroup(label: l.announcementsTitle, children: [
            _featureTile(l, byId['announcements']!),
            ..._announcementRows(l, cs, tt),
          ]),
        if (groups[1].isNotEmpty)
          SettingsGroup(label: l.companionGroupPersonal, children: [
            for (final id in groups[1]) _featureTile(l, byId[id]!),
          ]),
        if (groups[2].isNotEmpty)
          SettingsGroup(label: l.companionGroupShared, children: [
            for (final id in groups[2])
              if (id == 'rating-names')
                GrowIn(
                  key: const ValueKey('rating-names'),
                  show: _on('ratings'),
                  child: _featureTile(l, byId[id]!, enabled: _on('ratings')),
                )
              else
                _featureTile(l, byId[id]!),
          ]),
        if (groups[3].isNotEmpty)
          SettingsGroup(label: l.libraryTitle, children: [
            for (final id in groups[3]) ...[
              _featureTile(l, byId[id]!),
              if (id == 'series') ..._seriesRows(l, cs, tt),
              if (id == 'podcasts') _podcastRow(l, cs),
            ],
          ]),
        SettingsGroup(label: l.companionGroupCompanion, children: [
          if (key != null) _keyCard(key, l, cs, tt),
          SettingsTile(
            icon: Icons.receipt_long_rounded,
            title: l.companionLogs,
            subtitle: l.companionLogsSubtitle,
            trailing: _chevron(cs),
            onTap: () => Navigator.of(context)
                .push(MaterialPageRoute<void>(builder: (_) => const CompanionLogsScreen())),
          ),
        ]),
        if (_version != null)
          Text(l.companionVersion(_version!),
              textAlign: TextAlign.center,
              style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant.withValues(alpha: 0.7))),
        GrowIn(
          show: _update != null,
          child: Center(
            child: TextButton.icon(
              onPressed: _update == null
                  ? null
                  : () => unawaited(launchUrl(Uri.parse(_update!.releaseUrl), mode: LaunchMode.externalApplication)),
              icon: const Icon(Icons.system_update_alt_rounded, size: 16),
              label: Text(_update == null ? '' : l.companionUpdateAvailable(_update!.latestVersion)),
            ),
          ),
        ),
      ]),
    );
  }
}

const _groupOrder = [
  ['announcements'],
  ['sync', 'notes'],
  ['ratings', 'rating-names', 'recommendations', 'reading'],
  ['series', 'podcasts'],
];

/// The companion's services in the order the admin page shows them, one list
/// per group: announcements, personal, shared, library. Ids the app has no
/// words for are left out.
@visibleForTesting
List<List<String>> companionFeatureGroups(Iterable<String> listed, bool Function(String id) known) {
  final have = {for (final id in listed) if (known(id)) id};
  // Names on ratings only mean something beside ratings.
  if (!have.contains('ratings')) have.remove('rating-names');
  return [
    for (final group in _groupOrder) [for (final id in group) if (have.contains(id)) id],
  ];
}
