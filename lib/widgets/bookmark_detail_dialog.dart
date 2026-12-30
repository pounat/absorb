import 'dart:convert';
import 'expressive.dart';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/library_provider.dart';
import '../services/api_service.dart';
import '../services/audio_player_service.dart';
import '../services/bookmark_service.dart';
import '../services/bookmark_preview_player.dart';
import '../services/chapter_lookup.dart';
import '../services/download_service.dart';
import '../utils/app_platform.dart';
import 'adaptive_modal.dart';
import '../services/ebook_cache.dart';
import '../services/media_overlay.dart';
import '../services/narration_service.dart';
import '../services/transcription_service.dart';
import '../utils/episode_key.dart';
import '../utils/passage_match.dart';
import 'clip_editor_sheet.dart';
import 'overlay_toast.dart';
import 'progress_dialog.dart';
import 'quote_share_sheet.dart';
import 'remote_text_field.dart';

/// Result of [BookmarkDetailSheet]. [action] is 'jump' (caller should seek
/// there) or 'saved' (stay put, refresh). [position] is the possibly-nudged
/// bookmark time in seconds. The sheet returns null when closed without saving.
typedef BookmarkDetailResult = ({String action, double position});

/// Bookmark editor shown as a bottom sheet, shared by the standalone Bookmarks
/// screen and the in-player bookmark sheet: roomy title/note, a -5/-1/+1/+5 fine
/// time nudge (synced to the server), inline preview that auditions the spot
/// without moving the user's real position, and an Export clip action that opens
/// the [ClipEditorSheet]. Persists on Save/Jump, then pops a [BookmarkDetailResult].
class BookmarkDetailSheet extends StatefulWidget {
  final String itemId;

  /// Set when the bookmark belongs to a podcast episode: storage, audio and
  /// downloads are keyed 'itemId-episodeId', while anything the server answers
  /// still goes by [itemId].
  final String? episodeId;
  final Bookmark bookmark;
  final ApiService? api;
  const BookmarkDetailSheet({
    super.key,
    required this.itemId,
    this.episodeId,
    required this.bookmark,
    this.api,
  });

  String get _key => episodeKeyFor(itemId, episodeId);

  @override
  State<BookmarkDetailSheet> createState() => _BookmarkDetailSheetState();
}

class _BookmarkDetailSheetState extends State<BookmarkDetailSheet> {
  late final TextEditingController _titleC;
  late final TextEditingController _noteC;
  late double _seconds;
  late final BookmarkPreviewPlayer _preview;
  bool _saving = false;
  bool _transcriptionOn = false;
  // Non-null when the book has an EPUB to cross-reference transcripts against.
  Map<String, dynamic>? _epubForCrossRef;
  // The EPUB's own narration when it is this book's audio, or a read along
  // EPUB laid on the audiobook: the words then come straight from the book,
  // with nothing transcribed.
  MediaOverlay? _narration;
  // Display-only speed division (speed-adjusted-time setting). _seconds stays
  // raw book time throughout - preview, clip export, jump and save all use it.
  double _displaySpeed = 1.0;

  @override
  void initState() {
    super.initState();
    _titleC = TextEditingController(text: widget.bookmark.title);
    _noteC = TextEditingController(text: widget.bookmark.note ?? '');
    // The Share quote button enables/disables with the note's content.
    _noteC.addListener(() {
      if (mounted) setState(() {});
    });
    // Clamp a stray negative position to 0 so it shows 0:00 (not "59:59") and
    // self-heals to 0 if the user saves.
    _seconds = widget.bookmark.positionSeconds < 0 ? 0.0 : widget.bookmark.positionSeconds;
    _preview = BookmarkPreviewPlayer(
        itemId: widget._key, api: widget.api, label: 'bookmark')
      ..clipLength = const Duration(seconds: 60)
      ..addListener(_onPreview);
    _loadDisplaySpeed();
    if (widget.api?.isAudnext == true) return;
    PlayerSettings.getTranscriptionEnabled().then((on) {
      if (mounted && on) setState(() => _transcriptionOn = true);
    });
    _resolveEpubForCrossRef();
    if (widget.episodeId == null) {
      NarrationService.instance.sentenceTimings(widget.api, widget.itemId).then((n) {
        if (mounted && n != null) setState(() => _narration = n);
      });
    }
  }

  bool get _fromNarration => _narration != null && _epubForCrossRef != null;

  /// Whether this book has an EPUB the transcript can be corrected against -
  /// the cached copy first, then the item's metadata (fetched lazily at
  /// transcribe time when it isn't cached yet).
  Future<void> _resolveEpubForCrossRef() async {
    if (widget.episodeId != null) return; // podcasts have no ebook to match
    var ef = await cachedEbookFileFor(widget.itemId);
    if (ef == null && widget.api != null) {
      try {
        final item = await widget.api!.getLibraryItem(widget.itemId);
        ef = resolveEbookFile(item);
      } catch (_) {}
    }
    if (ef == null || ebookExtFromFile(ef) != '.epub') return;
    if (mounted) setState(() => _epubForCrossRef = ef);
  }

  Future<void> _loadDisplaySpeed() async {
    if (!await PlayerSettings.getSpeedAdjustedTime()) return;
    final player = AudioPlayerService();
    final speed = player.currentItemId == widget.itemId &&
            (widget.episodeId == null ||
                player.currentEpisodeId == widget.episodeId)
        ? player.speed
        : (await PlayerSettings.getBookSpeed(widget.itemId) ??
            await PlayerSettings.defaultSpeedFor(
                libraryId: context.read<LibraryProvider>().libraryIdOf(
                    widget.itemId, episodeId: widget.episodeId)));
    if (mounted && speed > 0 && speed != _displaySpeed) {
      setState(() => _displaySpeed = speed);
    }
  }

  void _onPreview() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _preview.removeListener(_onPreview);
    _preview.dispose();
    _titleC.dispose();
    _noteC.dispose();
    super.dispose();
  }

  String _fmt(double s) {
    final h = s ~/ 3600;
    final m = (s % 3600) ~/ 60;
    final sec = s.toInt() % 60;
    if (h > 0) {
      return '$h:${m.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
    }
    return '$m:${sec.toString().padLeft(2, '0')}';
  }

  void _nudge(double delta) {
    setState(() => _seconds = (_seconds + delta).clamp(0.0, double.infinity));
    _preview.stop(); // next Listen uses the new time
  }

  Future<void> _togglePreview() async {
    try {
      await _preview.toggleAt(_seconds);
    } catch (e) {
      debugPrint('[Preview] bookmark ${widget.itemId}: toggle failed: $e');
      // stop() resumes the main book we paused and resets for a retry.
      await _preview.stop();
      if (!mounted) return;
      final l = AppLocalizations.of(context)!;
      showOverlayToast(context, l.bookmarkPreviewFailed,
          icon: Icons.error_outline_rounded);
    }
  }

  Future<void> _openClipEditor() async {
    await _preview.stop();
    if (!mounted) return;
    // iOS can't export from a streaming book, so prompt to download up front
    // rather than letting the user trim a clip and only fail at Save. Android
    // exports streamed clips fine, so it always opens the editor.
    if (AppPlatform.isIOS && !DownloadService().isDownloaded(widget._key)) {
      await _promptDownload();
      return;
    }
    await showAdaptiveActionMenu<void>(
      context: context,
      desktopWidth: 560,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Theme.of(context).bottomSheetTheme.backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ClipEditorSheet(
        itemId: widget._key,
        bookmarkSeconds: _seconds,
        bookmarkTitle:
            _titleC.text.trim().isEmpty ? widget.bookmark.title : _titleC.text.trim(),
        api: widget.api,
      ),
    );
  }

  Future<void> _promptDownload() async {
    final l = AppLocalizations.of(context)!;
    final go = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(l.clipDownloadToExport),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.download),
          ),
        ],
      ),
    );
    if (go == true) await _startDownload();
  }

  Future<void> _startDownload() async {
    final api = widget.api;
    if (api == null) return;
    final libraryId = context.read<LibraryProvider>().selectedLibraryId;
    var title =
        _titleC.text.trim().isEmpty ? widget.bookmark.title : _titleC.text.trim();
    var author = '';
    try {
      final item = await api.getLibraryItem(widget.itemId);
      final media = item?['media'] as Map<String, dynamic>? ?? const {};
      final meta = media['metadata'] as Map<String, dynamic>?;
      title = meta?['title'] as String? ?? title;
      author = meta?['authorName'] as String? ?? '';
      // A podcast bookmark downloads its own episode, under the episode's name.
      if (widget.episodeId != null) {
        final ep = ((media['episodes'] as List<dynamic>?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .where((e) => e['id'] == widget.episodeId)
            .firstOrNull;
        final epTitle = ep?['title'] as String?;
        if (author.isEmpty) author = title;
        if (epTitle != null && epTitle.isNotEmpty) title = epTitle;
      }
    } catch (_) {}
    await DownloadService().downloadItem(
      api: api,
      itemId: widget._key,
      episodeId: widget.episodeId,
      title: title,
      author: author,
      coverUrl: api.coverForEpisode(widget.itemId, widget.episodeId, width: 400),
      libraryId: libraryId,
    );
  }

  /// The book's own words for [transcript], when the EPUB can be fetched and
  /// the passage confidently matched. Null keeps the raw transcript - a
  /// failed fetch or an unconfident match must never block the transcription.
  Future<String?> _ebookExactText(String transcript) async {
    try {
      final path = await _epubPath();
      if (path == null) return null;
      return await compute(correctFromEpub, (epubPath: path, transcript: transcript));
    } catch (e) {
      debugPrint('[Transcribe] ebook cross-reference failed: $e');
      return null;
    }
  }

  /// This book's EPUB on the phone, fetched when it isn't cached yet.
  Future<String?> _epubPath() async {
    final ebookFile = _epubForCrossRef;
    if (ebookFile == null) return null;
    var f = await ebookCacheFileFor(widget.itemId, ebookFile);
    if (!f.existsSync() || await f.length() <= 0) {
      final api = widget.api;
      if (api == null) return null;
      f = await NarrationService.instance.readerFile(api, widget.itemId, ebookFile, '');
    }
    return f.path;
  }

  String _mapTranscriptionError(AppLocalizations l, TranscriptionError kind) {
    switch (kind) {
      case TranscriptionError.disabled:
        return l.transcriptionDisabledHint;
      case TranscriptionError.modelMissing:
        return l.transcriptionNoModelDownloaded;
      case TranscriptionError.notDownloaded:
        return l.transcriptionNotDownloadedBook;
      case TranscriptionError.noMetadata:
        return l.transcriptionNoMetadataMsg;
      case TranscriptionError.busy:
        return l.transcriptionBusyMsg;
      case TranscriptionError.empty:
        return l.transcriptionEmptyMsg;
      case TranscriptionError.extractFailed:
      case TranscriptionError.transcribeFailed:
        return l.transcriptionFailedMsg;
    }
  }

  /// Transcribe the audio around the (possibly nudged) bookmark time, let the
  /// user review the text alongside the clip, then append it to the note and
  /// persist. Downloaded books only - the service guards enforce the rest.
  Future<void> _transcribe() async {
    final l = AppLocalizations.of(context)!;
    await _preview.stop();
    if (!mounted) return;
    final narration = _narration;
    if (narration != null && _epubForCrossRef != null) {
      await _textFromNarration(narration);
      return;
    }
    if (!TranscriptionService.instance.canTranscribeBook(widget._key)) {
      showOverlayToast(context, l.transcriptionNotDownloadedBook,
          icon: Icons.download_rounded);
      return;
    }

    // Set expectations before burning CPU (it takes a while, the text needs a
    // once-over, the result lands in the note) and let the user pick how much
    // audio to transcribe. The choice is remembered for next time.
    final window = await _pickWindow(l.transcriptionIntroBody);
    if (window == null || !mounted) return;

    showProgressDialog(context, l.transcribing);

    String? text;
    String? error;
    try {
      final result = await TranscriptionService.instance.transcribeAt(
        itemId: widget._key,
        positionSeconds: _seconds,
        windowSeconds: window.toDouble(),
        preferAccuracy: _epubForCrossRef == null,
      );
      // No review playback anymore, so the extracted clip is done with.
      try {
        final f = File(result.audioPath);
        if (f.existsSync()) await f.delete();
      } catch (_) {}
      text = result.text.trim();
      // Cross-reference the ebook: a confident match swaps Whisper's
      // approximation for the book's actual words. Still under the progress
      // dialog - fetching an uncached epub plus matching can take a moment.
      if (text.isNotEmpty) {
        final exact = await _ebookExactText(text);
        if (exact != null && exact.isNotEmpty) text = exact;
      }
    } on TranscriptionException catch (e) {
      error = _mapTranscriptionError(l, e.kind);
    } catch (_) {
      error = l.transcriptionFailedMsg;
    }

    if (!mounted) return;
    Navigator.pop(context); // dismiss the progress dialog

    if (error != null) {
      showOverlayToast(context, error, icon: Icons.error_outline_rounded);
      return;
    }

    final trimmed = (text ?? '').trim();
    if (trimmed.isEmpty) return;
    await _saveToNote(trimmed);
  }

  /// A book whose audio is its EPUB's narration knows the words at every
  /// moment: the sentences read from just before the bookmark come straight
  /// from the book and go into the note, with nothing transcribed.
  Future<void> _textFromNarration(MediaOverlay narration) async {
    final l = AppLocalizations.of(context)!;
    final window = await _pickWindow(l.narrationTextBody);
    if (window == null || !mounted) return;
    showProgressDialog(context, l.narrationTextLoading);
    var text = '';
    try {
      final path = await _narrationEpubPath();
      if (path != null) {
        final from = (_seconds - 3).clamp(0.0, double.infinity);
        text = await compute(
            narratedTextIn, (epubPath: path, overlay: narration, from: from, to: from + window));
      }
    } catch (e) {
      debugPrint('[Transcribe] reading the narrated words failed: $e');
    }
    if (!mounted) return;
    Navigator.pop(context); // dismiss the progress dialog
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      showOverlayToast(context, l.transcriptionEmptyMsg, icon: Icons.error_outline_rounded);
      return;
    }
    debugPrint('[Transcribe] ${widget._key}: ${trimmed.length} characters from the narration, nothing transcribed');
    await _saveToNote(trimmed);
  }

  /// The EPUB the timings belong to. A read along kept beside a plain EPUB
  /// is another file than the copy that may already be on the phone.
  Future<String?> _narrationEpubPath() async {
    final api = widget.api;
    if (api != null) {
      try {
        final ebook = resolveEbookFile(await api.getLibraryItem(widget.itemId));
        if (ebook != null && ebookExtFromFile(ebook) == '.epub') {
          return (await NarrationService.instance.readerFile(api, widget.itemId, ebook, '')).path;
        }
      } catch (e) {
        debugPrint('[Transcribe] getting the narrated EPUB failed, using the copy on the phone: $e');
      }
    }
    return _epubPath();
  }

  /// How many seconds from the bookmark to put in the note, with [body]
  /// saying what happens. Remembered for next time; null when cancelled.
  Future<int?> _pickWindow(String body) async {
    final l = AppLocalizations.of(context)!;
    var window = await PlayerSettings.getTranscriptionWindowSeconds();
    if (!mounted) return null;
    final go = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          icon: const Icon(Icons.record_voice_over_rounded),
          title: Text(l.transcribe),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(body),
              const SizedBox(height: 16),
              SegmentedButton<int>(
                segments: [
                  for (final s in const [15, 30, 60, 120])
                    ButtonSegment(
                        value: s,
                        label: Text(s < 60 ? '${s}s' : '${s ~/ 60} min')),
                ],
                selected: {window},
                showSelectedIcon: false,
                onSelectionChanged: (sel) =>
                    setDialogState(() => window = sel.first),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l.transcribe),
            ),
          ],
        ),
      ),
    );
    if (go != true) return null;
    await PlayerSettings.setTranscriptionWindowSeconds(window);
    return window;
  }

  /// Save straight into the note - a Share-then-back must never lose the
  /// text. Fixing mistakes and sharing both happen right here in the sheet.
  Future<void> _saveToNote(String trimmed) async {
    final l = AppLocalizations.of(context)!;
    setState(() {
      _noteC.text =
          _noteC.text.trim().isEmpty ? trimmed : '${_noteC.text.trim()}\n\n$trimmed';
    });
    await _persist();
    if (mounted) {
      setState(() => _saving = false);
      showOverlayToast(context, l.transcriptionSavedToNote,
          icon: Icons.note_add_rounded);
    }
  }

  /// Share whatever is in the note field as a quote card - a saved transcript
  /// or a hand-written note, it makes no difference.
  Future<void> _shareNote() async {
    await _preview.stop();
    final quote = _noteC.text.trim();
    if (quote.isEmpty) return;
    final meta = await _quoteMetadata();
    if (!mounted) return;
    await showQuoteShareSheet(
      context,
      itemId: widget._key,
      quote: quote,
      bookTitle: meta.title,
      author: meta.author,
      chapter: meta.chapter,
    );
  }

  /// Title, author and audio-chapter name for the quote card, from whatever
  /// already knows this book - the live player, the download entry, the cached
  /// offline session - with one server fetch as the last resort. Anything that
  /// stays null just drops off the card.
  Future<({String? title, String? author, String? chapter})> _quoteMetadata() async {
    final player = AudioPlayerService();
    List<dynamic> chapters = const [];
    double duration = 0;
    if (player.currentItemId == widget.itemId &&
        (widget.episodeId == null ||
            player.currentEpisodeId == widget.episodeId)) {
      chapters = player.chapters;
      duration = player.totalDuration;
    }

    final info = DownloadService().getInfo(widget._key);
    String? title = info.title;
    String? author = info.author;

    if (chapters.isEmpty) {
      final raw = DownloadService().getCachedSessionData(widget._key);
      if (raw != null && raw.isNotEmpty) {
        try {
          final session = jsonDecode(raw) as Map<String, dynamic>;
          chapters = session['chapters'] as List<dynamic>? ?? const [];
          if (duration <= 0) {
            duration = (session['duration'] as num?)?.toDouble() ?? 0;
          }
        } catch (_) {}
      }
    }

    if (((title ?? '').isEmpty || chapters.isEmpty) && widget.api != null) {
      try {
        final item = await widget.api!.getLibraryItem(widget.itemId);
        final media = item?['media'] as Map<String, dynamic>? ?? {};
        final meta = media['metadata'] as Map<String, dynamic>? ?? {};
        final ep = widget.episodeId == null
            ? null
            : ((media['episodes'] as List<dynamic>?) ?? const [])
                .whereType<Map<String, dynamic>>()
                .where((e) => e['id'] == widget.episodeId)
                .firstOrNull;
        if ((title ?? '').isEmpty) {
          title = (ep?['title'] as String?) ?? meta['title'] as String?;
        }
        if ((author ?? '').isEmpty) {
          author = (meta['authorName'] as String?) ??
              (ep != null ? meta['title'] as String? : null);
        }
        if (chapters.isEmpty) {
          chapters = (ep?['chapters'] ?? media['chapters']) as List<dynamic>? ??
              const [];
        }
        if (duration <= 0) {
          duration = ((ep?['duration'] ?? media['duration']) as num?)?.toDouble() ?? 0;
        }
      } catch (_) {}
    }

    String? chapterTitle;
    final idx = ChapterLookup.indexAtWithGrace(chapters, _seconds, duration);
    if (idx != null) {
      final t = ((chapters[idx] as Map<String, dynamic>)['title'] as String?)?.trim();
      if (t != null && t.isNotEmpty) chapterTitle = t;
    }
    return (title: title, author: author, chapter: chapterTitle);
  }

  Future<void> _persist() async {
    setState(() => _saving = true);
    await _preview.stop();
    final newTitle =
        _titleC.text.trim().isEmpty ? widget.bookmark.title : _titleC.text.trim();
    // Pass the trimmed text as-is (even empty) so clearing the note actually
    // clears it - updateBookmark treats empty as "clear", null as "leave".
    final newNote = _noteC.text.trim();
    final svc = BookmarkService();
    await svc.updateBookmark(
      itemId: widget._key,
      bookmarkId: widget.bookmark.id,
      title: newTitle,
      note: newNote,
      api: widget.api,
    );
    if ((_seconds - widget.bookmark.positionSeconds).abs() >= 0.05) {
      await svc.moveBookmark(
        itemId: widget._key,
        bookmarkId: widget.bookmark.id,
        newPositionSeconds: _seconds,
        api: widget.api,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final mq = MediaQuery.of(context);
    // Clear the keyboard when it's open, otherwise the system navigation bar
    // (3-button mode) so the buttons aren't hidden behind it.
    final bottomInset = mq.viewInsets.bottom > mq.viewPadding.bottom
        ? mq.viewInsets.bottom
        : mq.viewPadding.bottom;
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 4,
        bottom: 20 + bottomInset,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(l.editBookmark, style: tt.titleLarge),
                const Spacer(),
                Text(
                  _fmt(_seconds / _displaySpeed),
                  style: tt.titleMedium?.copyWith(
                    color: cs.primary,
                    fontWeight: FontWeight.w600,
                    fontFeatures: [const FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            RemoteTextField(
              controller: _titleC,
              decoration: InputDecoration(
                  labelText: l.titleLabel, border: const OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            RemoteTextField(
              controller: _noteC,
              minLines: 3,
              maxLines: 8,
              keyboardType: TextInputType.multiline,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.noteOptionalLabel,
                border: const OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 16),
            Row(children: [
              // Nudges move the DISPLAYED time by the button amount, so the
              // raw delta is scaled up by the display speed.
              _nudgeBtn('-5', _saving ? null : () => _nudge(-5 * _displaySpeed)),
              _nudgeBtn('-1', _saving ? null : () => _nudge(-1 * _displaySpeed)),
              Expanded(
                child: Center(
                  child: Text(
                    _fmt(_seconds / _displaySpeed),
                    style: tt.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontFeatures: [const FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
              _nudgeBtn('+1', _saving ? null : () => _nudge(1 * _displaySpeed)),
              _nudgeBtn('+5', _saving ? null : () => _nudge(5 * _displaySpeed)),
            ]),
            const SizedBox(height: 4),
            if (widget.api?.isAudnext != true) Center(
              child: TextButton.icon(
                icon: _preview.isLoading
                    ? const SizedBox(
                        width: 18, height: 18,
                        child: AdaptiveSpinner(strokeWidth: 2))
                    : Icon(_preview.isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded),
                label: Text(_preview.isPlaying ? l.bookmarkPause : l.bookmarkListen),
                onPressed: _preview.isLoading ? null : _togglePreview,
              ),
            ),
            const SizedBox(height: 8),
            // A clip saves through the system's file screen, which TVs lack.
            if (widget.api?.isAudnext != true && !AppPlatform.lacksPhonePlugins && !AppPlatform.isTv) ...[
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.content_cut_rounded, size: 18),
                  label: Text(l.clipExport),
                  onPressed: _saving ? null : _openClipEditor,
                ),
              ),
            ],
            if (!AppPlatform.isWeb && (_transcriptionOn || _fromNarration)) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.record_voice_over_rounded, size: 18),
                  label: Text(l.transcribe),
                  onPressed: _saving ? null : _transcribe,
                ),
              ),
            ],
            // No share sheet on a TV.
            if (!AppPlatform.isTv) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.ios_share_rounded, size: 18),
                  label: Text(l.quoteShareTitle),
                  onPressed: _saving || _noteC.text.trim().isEmpty ? null : _shareNote,
                ),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: _saving
                      ? null
                      : () async {
                          await _preview.stop();
                          if (mounted) Navigator.pop(context);
                        },
                  child: Text(l.bookmarksScreenClose),
                ),
                const SizedBox(width: 8),
                // Jump is the secondary action; Save is the prominent primary
                // (rightmost, filled) so it's not easy to hit Jump by mistake.
                OutlinedButton(
                  onPressed: _saving
                      ? null
                      : () async {
                          await _persist();
                          if (mounted) {
                            Navigator.pop(context, (action: 'jump', position: _seconds));
                          }
                        },
                  child: Text(l.bookmarksJump),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _saving
                      ? null
                      : () async {
                          await _persist();
                          if (mounted) {
                            Navigator.pop(context, (action: 'saved', position: _seconds));
                          }
                        },
                  child: Text(l.save),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _nudgeBtn(String label, VoidCallback? onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          minimumSize: const Size(44, 38),
        ),
        child: Text(label),
      ),
    );
  }
}
