import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/library_provider.dart';
import '../screens/app_shell.dart';
import '../services/api_service.dart';
import '../services/audio_player_service.dart';
import '../services/audnext/client.dart';
import '../services/audnext/mapper.dart';
import 'adaptive_modal.dart';
import 'card_buttons.dart' show showErrorToast;
import 'expressive.dart' show AdaptiveSpinner;

/// With a book, list all its audio tracks. Without one, page through the
/// account's favorite tracks, including retired copies that can be removed.
Future<void> showAudnextTracks(
  BuildContext context,
  AudnextApiService api, {
  String? itemId,
}) async {
  final row = await showAppSheet<Json>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _Tracks(api, itemId),
  );
  if (row == null || !context.mounted || api.client.closed) return;
  final l = AppLocalizations.of(context)!;
  final id = row['item']['item_id'] as String;
  final track = row['track'];
  final book = await api.getLibraryItem(id);
  if (!context.mounted || api.client.closed) return;
  if (book == null || book['audnext']['playable'] != true) {
    showErrorToast(context, l.audnextNoPlayback);
    return;
  }
  final media = book['media'];
  final current = rows(
    media['tracks'],
  ).where((t) => t['ino'] == track['track_id']).firstOrNull;
  if (book['audnext']['mediaVersionId'] != row['media_version_id'] ||
      current == null ||
      current['startOffset'] != seconds(track['offset_ms'])) {
    showErrorToast(context, l.audnextOldTrack);
    return;
  }
  final lib = context.read<LibraryProvider>();
  final player = AudioPlayerService();
  final root = Navigator.of(context, rootNavigator: true);
  root.popUntil((route) => route.isFirst);
  AppShell.goToAbsorbingGlobal();
  final active = api.recorder(player.playbackSessionId);
  if (player.currentItemId == id &&
      active?.timeline['media_version_id'] == row['media_version_id']) {
    await player.seekTo(Duration(milliseconds: track['offset_ms']));
    if (!player.isPlaying && !api.client.closed)
      await player.play(fromUi: true);
    return;
  }
  final error = await player.playItem(
    api: api,
    itemId: id,
    libraryId: book['libraryId'],
    title: media['metadata']['title'],
    author: media['metadata']['authorName'],
    totalDuration: media['duration'],
    chapters: media['chapters'],
    coverUrl: lib.getCoverUrl(id),
    startTime: current['startOffset'],
    fromUi: true,
    forceStartTime: true,
  );
  if (api.client.closed) return;
  if (error == null) {
    await lib.rememberStartedInAbsorbing(id, book);
  } else if (root.mounted) {
    showErrorToast(root.context, error);
  }
}

class _Tracks extends StatefulWidget {
  final AudnextApiService api;
  final String? itemId;
  const _Tracks(this.api, this.itemId);
  @override
  State<_Tracks> createState() => _TracksState();
}

class _TracksState extends State<_Tracks> {
  final _items = <Json>[];
  final _busy = <String>{};
  String? _cursor;
  bool _loading = false, _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final data = await widget.api.catalog.tracks(
        itemId: widget.itemId,
        cursor: _cursor,
      );
      if (!mounted) return;
      _items.addAll(rows(data['items']));
      _cursor = data['next_cursor'];
    } catch (_) {
      _failed = true;
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggle(Json row) async {
    final id = row['track']['track_id'] as String;
    if (!_busy.add(id)) return;
    setState(() {});
    try {
      await widget.api.catalog.saveTrack(row, row['favorite'] != true);
    } catch (_) {
      if (mounted)
        showErrorToast(
          context,
          AppLocalizations.of(context)!.failedToUpdateCheckConnection,
        );
    } finally {
      if (mounted) setState(() => _busy.remove(id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final favorites = widget.itemId == null;
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.65,
        child: Column(
          children: [
            Text(
              favorites ? l.audnextFavoriteTracks : l.tracks,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: _items.length + 1,
                itemBuilder: (context, index) {
                  if (index == _items.length) {
                    if (_loading) return const Center(child: AdaptiveSpinner());
                    if (_failed || _cursor != null)
                      return Center(
                        child: TextButton(
                          onPressed: _load,
                          child: Text(_failed ? l.retry : l.showMore),
                        ),
                      );
                    if (_items.isEmpty)
                      return Center(
                        child: Text(favorites ? l.audnextNoTracks : l.noTracks),
                      );
                    return const SizedBox.shrink();
                  }
                  final row = _items[index];
                  final track = row['track'];
                  final book = row['item'];
                  final library = widget.api.catalog.libraryLabel(
                    book['library_id'],
                  );
                  final current =
                      row['media_version_id'] == book['media_version_id'];
                  final saved = row['favorite'] == true;
                  final label = track['label'] as String?;
                  final busy = _busy.contains(track['track_id']);
                  final playable = current && row['playable'] == true;
                  return ListTile(
                    leading: Text('${track['ordinal']}'),
                    title: Text(
                      label?.isNotEmpty == true
                          ? label!
                          : l.chapterNumber(track['ordinal']),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      !current
                          ? l.audnextOldTrack
                          : favorites
                          ? [
                              if (library != null) library,
                              book['title'],
                            ].join(' · ')
                          : Duration(
                              milliseconds: track['duration_ms'],
                            ).toString().split('.').first,
                    ),
                    onTap: playable ? () => Navigator.pop(context, row) : null,
                    trailing: IconButton(
                      tooltip: saved
                          ? l.audnextRemoveTrack
                          : l.audnextSaveTrack,
                      icon: Icon(
                        saved
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                      ),
                      onPressed: busy || (!current && !saved)
                          ? null
                          : () => _toggle(row),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
