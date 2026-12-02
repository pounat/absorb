// Browser-only trusted host. The iframe has no scripts and no media owner.
import 'dart:async';
import 'dart:html' as html;
import 'dart:js_util' as js;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../services/api_service.dart';
import '../services/audio_player_service.dart';
import '../services/media_overlay.dart';
import '../services/readalong_appearance.dart';
import 'card_buttons.dart' show CardSpeedSheet;
import 'package:shared_preferences/shared_preferences.dart';

class BookOrbitReadAlongView extends StatefulWidget {
  final String itemId, title;
  const BookOrbitReadAlongView({super.key, required this.itemId, required this.title});
  @override
  State<BookOrbitReadAlongView> createState() => _BookOrbitReadAlongViewState();
}
class _BookOrbitReadAlongViewState extends State<BookOrbitReadAlongView> {
  final player = AudioPlayerService();
  BookOrbitApiService? api;
  String? owner;
  MediaOverlay? overlay;
  Map<String, dynamic>? item;
  Object? host;
  html.IFrameElement? frame;
  Timer? timer;
  String? error;
  bool follow = true, busy = false, retired = false;
  List<Map<String, dynamic>> chapters = [];
  int chapter = -1, navigation = 0;
  Future<void> _browseChapter(int index) async {
    final h = host;
    if (!mounted || !active || h == null || index < 0 || index >= chapters.length) return;
    final mine = ++navigation;
    setState(() { follow = false; chapter = index; });
    try {
      await js.promiseToFuture(js.callMethod(h, 'browse', [index]));
      if (mounted && active && mine == navigation) setState(() {});
    } catch (_) {
      if (mounted && active && mine == navigation) setState(() => error = 'Chapter text could not be loaded. Choose a chapter to retry.');
    }
  }
  void _followNarration(bool value) {
    final h = host;
    if (!active || h == null) return;
    navigation++;
    setState(() => follow = value);
    js.callMethod(h, value ? 'resume' : 'suspend', []);
    if (value) {
      final clip = playingThisBook ? overlay?.clipAt(player.position.inMilliseconds / 1000) : null;
      if (clip != null) unawaited(_show(clip));
    }
  }
  Future<void> _chapterMenu() async {
    if (!mounted || !active || readerModalOpen || chapters.isEmpty) return;
    final mine = generation;
    _setReaderModalOpen(true);
    int? selected;
    try {
      selected = await showModalBottomSheet<int>(context: context, isScrollControlled: true, useSafeArea: true,
        builder: (sheetContext) => Focus(autofocus: true, onKeyEvent: (_, event) {
          if (event.logicalKey != LogicalKeyboardKey.escape) return KeyEventResult.ignored;
          if (event is KeyDownEvent && ModalRoute.of(sheetContext)?.isCurrent == true) Navigator.pop(sheetContext);
          return KeyEventResult.handled;
        }, child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheetContext).height * .8),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(children: [const Expanded(child: Padding(padding: EdgeInsets.all(16), child: Text('Choose chapter — text only'))),
              IconButton(tooltip: 'Close chapters', onPressed: () => Navigator.pop(sheetContext), icon: const Icon(Icons.close))]),
            Flexible(child: ListView.builder(shrinkWrap: true, itemCount: chapters.length, itemBuilder: (context, index) => ListTile(
              selected: index == chapter, title: Text('${index + 1}. ${chapters[index]['label']}'),
              onTap: () => Navigator.pop(sheetContext, index)))),
          ]))));
    } finally { _setReaderModalOpen(false); }
    if (selected != null && mounted && active && mine == generation) await _browseChapter(selected);
  }
  int generation = 0;
  ReadAlongAppearance appearance = const ReadAlongAppearance();
  late final Future<void> preferencesReady;
  SharedPreferences? preferences;
  bool saveFailed = false;
  bool readerModalOpen = false;
  String? savedFramePointerEvents;
  void _setReaderModalOpen(bool open) {
    readerModalOpen = open;
    final element = frame;
    if (element == null) return;
    if (open) {
      savedFramePointerEvents ??= element.style.pointerEvents;
      // HTML platform views receive browser input above the painted Flutter
      // modal unless their own DOM hit target is suspended for its lifetime.
      element.style.pointerEvents = 'none';
    } else if (savedFramePointerEvents != null) {
      element.style.pointerEvents = savedFramePointerEvents!;
      savedFramePointerEvents = null;
    }
  }
  Future<void> saveQueue = Future.value();
  Future<void> _readAppearance() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted || retired) return;
    preferences = prefs;
    try {
      final raw = prefs.get(ReadAlongAppearance.storageKey);
      appearance = ReadAlongAppearance.decode(raw is String ? raw : null);
    } catch (_) {appearance = const ReadAlongAppearance();}
    setState(() {});
  }
  void _applyAppearance(ReadAlongAppearance value) {
    appearance = ReadAlongAppearance.fromMap(value.toMap());
    final h = host;
    if (h != null && active) js.callMethod(h, 'setAppearance', [js.jsify(appearance.toMap())]);
    final encoded = appearance.encode();
    saveQueue = saveQueue.then((_) async {
      try {
        final ok = await preferences?.setString(ReadAlongAppearance.storageKey, encoded) ?? false;
        if (mounted) setState(() => saveFailed = !ok);
      } catch (_) {if (mounted) setState(() => saveFailed = true);}
    });
    setState(() {});
  }
  Future<void> _appearanceMenu() async {
    await preferencesReady;
    if (!mounted || retired || readerModalOpen) return;
    _setReaderModalOpen(true);
    try {
      await showModalBottomSheet<void>(context: context, isScrollControlled: true, useSafeArea: true,
      builder: (sheetContext) => StatefulBuilder(builder: (context, refresh) {
        void change({double? size, double? spacing, String? family, String? theme}) {
          _applyAppearance(ReadAlongAppearance(size: size ?? appearance.size, spacing: spacing ?? appearance.spacing,
            family: family ?? appearance.family, theme: theme ?? appearance.theme));
          refresh(() {});
        }
        return ConstrainedBox(constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .85),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Padding(padding: const EdgeInsets.fromLTRB(20,8,8,0), child: Row(children: [
              const Expanded(child: Text('Text appearance', style: TextStyle(fontSize:20))),
              IconButton(tooltip:'Close appearance', onPressed: () => Navigator.pop(sheetContext), icon: const Icon(Icons.close)),
            ])),
            Flexible(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(20,0,20,20), child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                const Text('Applies immediately · saved on this browser only'),
                if (saveFailed) const Text('Could not save on this browser. Changes apply until you close the reader.'),
                Text('Text size: ${appearance.size.toStringAsFixed(0)} px'),
                Slider(semanticFormatterCallback:(v) => '${v.round()} pixels', value:appearance.size,min:14,max:36,divisions:22,onChanged:(v) => change(size:v)),
                const Text('Font'),
                Wrap(spacing:8, children:[for(final entry in const {'serif':'Serif','sans':'Sans-serif','system':'System'}.entries)
                  ChoiceChip(visualDensity:VisualDensity.standard, materialTapTargetSize:MaterialTapTargetSize.padded, label:Text(entry.value), selected:appearance.family==entry.key,onSelected:(_) => change(family:entry.key))]),
                const SizedBox(height:12),
                Text('Line spacing: ${appearance.spacing.toStringAsFixed(2)}'),
                Slider(semanticFormatterCallback:(v) => v.toStringAsFixed(2),value:appearance.spacing,min:1.2,max:2.2,divisions:20,onChanged:(v) => change(spacing:v)),
                const Text('Theme'),
                Wrap(spacing:8, children:[for(final entry in const {'dark':'Dark','sepia':'Sepia','light':'Light'}.entries)
                  ChoiceChip(visualDensity:VisualDensity.standard, materialTapTargetSize:MaterialTapTargetSize.padded, label:Text(entry.value),selected:appearance.theme==entry.key,onSelected:(_) => change(theme:entry.key))]),
                const SizedBox(height:12),
                TextButton(onPressed:() {_applyAppearance(const ReadAlongAppearance());refresh(() {});},child:const Text('Reset to defaults')),
              ]))),
          ]));
      }));
    } finally {
      _setReaderModalOpen(false);
    }
  }
  Future<void> _speedMenu() async {
    if (!mounted || !playingThisBook || readerModalOpen) return;
    final auth = context.read<AuthProvider>();
    final speedOwner = owner;
    final speedItemId = widget.itemId;
    bool canChangeSpeed() => mounted && player.hasBook && owner == speedOwner && widget.itemId == speedItemId && playingThisBook;
    _setReaderModalOpen(true);
    try {
      await showModalBottomSheet<void>(context: context, isScrollControlled: true, useSafeArea: true,
        builder: (sheetContext) => ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheetContext).height * .85),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Align(alignment: Alignment.centerRight, child: IconButton(
              tooltip: 'Close playback speed', onPressed: () => Navigator.pop(sheetContext), icon: const Icon(Icons.close))),
            Flexible(child: SingleChildScrollView(child: AnimatedBuilder(
              animation: Listenable.merge([player, auth]),
              builder: (context, _) => canChangeSpeed()
                ? CardSpeedSheet(player: player, accent: Theme.of(context).colorScheme.primary,
                    itemId: widget.itemId, libraryId: item?['libraryId'] as String?, canChangeSpeed: canChangeSpeed)
                : const Padding(padding: EdgeInsets.all(24), child: Text('Start this book to change its speed.')),
            ))),
          ])),
      );
    } finally {
      _setReaderModalOpen(false);
    }
  }
  bool get active {
    final selected = context.read<AuthProvider>().apiService;
    return !retired && api?.readAlongOwnerActive == true && selected is BookOrbitApiService && selected.readAlongOwnerKey == owner;
  }
  bool get playingThisBook {
    final current = player.currentApi;
    return active && player.currentItemId == widget.itemId && current is BookOrbitApiService && current.readAlongOwnerKey == owner;
  }
  @override
  void initState() {super.initState();preferencesReady = _readAppearance();timer = Timer.periodic(const Duration(milliseconds: 200), (_) => _tick());}
  Future<void> _load(html.IFrameElement element) async {
    frame = element;
    element.setAttribute('sandbox', 'allow-same-origin');
    element.setAttribute('title', 'Book text — Read Along');
    element.style.cssText = 'width:100%;height:100%;border:0;background:#101114';
    if (readerModalOpen) _setReaderModalOpen(true);
    final selected = context.read<AuthProvider>().apiService;
    if (selected is! BookOrbitApiService) return;
    api = selected;owner = selected.readAlongOwnerKey;
    final mine = ++generation;
    try {
      await preferencesReady;
      if (!mounted || mine != generation || !active) return;
      final data = await selected.webReadAlong(widget.itemId);
      if (!mounted || mine != generation || !active) return;
      if (data == null) {
        setState(() => error = 'Read Along needs a synchronized EPUB matching this audiobook, or an EPUB with native narration.');
        return;
      }
      overlay = data.overlay;item = data.item;
      host = js.callMethod(js.getProperty(html.window, 'AbsorbReadAlong'), 'create', [element, data.base, js.jsify(data.info)]);
      js.callMethod(host!, 'setAppearance', [js.jsify(appearance.toMap())]);
      final entries = js.dartify(js.callMethod(host!, 'getChapters', [])) as List;
      chapters = entries.map((e) => Map<String, dynamic>.from(e as Map)).toList();
      final first = playingThisBook ? (overlay!.clipAt(player.position.inMilliseconds / 1000) ?? data.initial ?? overlay!.clips.first) : (data.initial ?? overlay!.clips.first);
      await _show(first);
      if (mounted && active) setState(() {});
    } catch (e) {if (mounted && mine == generation && active) setState(() => error = selected.webReadAlongFailure(e));}
  }
  Future<void> _show(OverlayClip clip) async {
    final h = host;if (h == null || !active || !follow) return;
    final mine = navigation;
    // Display-only estimate inside oversized native sentences; never writes progress.
    final position = playingThisBook ? player.position.inMilliseconds / 1000 : overlay!.startOf(clip);
    final duration = clip.end - clip.begin;
    final fraction = duration > 0 && position.isFinite
        ? ((position - overlay!.startOf(clip)) / duration).clamp(0.0, 1.0) : 0.0;
    try {
      await js.promiseToFuture(js.callMethod(h, 'show', [clip.textHref, clip.fragment, follow, fraction]));
      if (mounted && active && follow && mine == navigation) chapter = js.callMethod(h, 'chapterIndex', []) as int;
    }
    catch (_) {if (mounted && active && follow && mine == navigation) setState(() => error = 'Chapter text could not be loaded. Close and reopen Read Along to retry.');}
  }
  void _tick() {
    if (!mounted || api == null || retired) return;
    if (!active) {
      retired = true;generation++;final h = host;host = null;
      if (h != null) js.callMethod(h, 'dispose', []);
      setState(() => error = 'Account changed. Reopen this book from the selected account.');return;
    }
    if (follow && playingThisBook && !player.isLoadingNewItem && error == null) {
      final clip = overlay?.clipAt(player.position.inMilliseconds / 1000);
      if (clip != null) unawaited(_show(clip));
    }
    setState(() {});
  }
  void _seek(double delta) {
    if (!mounted || !playingThisBook || busy || player.isLoadingNewItem || overlay == null) return;
    unawaited(player.seekTo(Duration(milliseconds: ((player.position.inMilliseconds / 1000 + delta).clamp(0, overlay!.duration) * 1000).round())));
  }
  Future<void> _play() async {
    if (!active || busy || item == null) return;
    setState(() => busy = true);
    try {
      if (playingThisBook) {
        if (player.isPlaying) {await player.pause();} else {await player.play(fromUi: true);}
      } else {
        final media = item!['media'] as Map? ?? {};
        final metadata = media['metadata'] as Map? ?? {};
        if (!active) return;
        final message = await player.playItem(api: api!, itemId: widget.itemId, title: widget.title,
          author: '${metadata['authorName'] ?? ''}', coverUrl: null,
          totalDuration: overlay!.duration, chapters: media['chapters'] as List? ?? [], fromUi: true);
        if (message != null && mounted && active) setState(() => error = message);
      }
    } finally {if (mounted) setState(() => busy = false);}
  }
  @override
  void dispose() {_setReaderModalOpen(false);generation++;timer?.cancel();final h = host;if (h != null) js.callMethod(h, 'dispose', []);host = null;super.dispose();}
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xff101114),
    appBar: AppBar(title: Text(widget.title, maxLines: 1, overflow: TextOverflow.ellipsis), actions: [
      Tooltip(message: playingThisBook ? 'Playback speed' : 'Start this book to change its speed',
        child: TextButton(onPressed: playingThisBook && !busy ? _speedMenu : null,
          child: Text(playingThisBook ? '${player.speed.toStringAsFixed(2)}×' : 'Speed'))),
      IconButton(tooltip:'Text appearance',onPressed:retired ? null : _appearanceMenu,icon:const Text('Aa',style:TextStyle(fontSize:22))),
    ]),
    body: Column(children: [
      if (error != null) Padding(padding: const EdgeInsets.all(12), child: Text(error!, semanticsLabel: error)),
      if (chapters.isNotEmpty) Row(children: [
        IconButton(tooltip: 'Previous chapter', onPressed: !retired && chapter > 0 ? () => _browseChapter(chapter - 1) : null,
          icon: const Icon(Icons.chevron_left)),
        Expanded(child: TextButton(onPressed: retired ? null : _chapterMenu,
          child: Text(chapter >= 0 && chapter < chapters.length ? '${chapter + 1}/${chapters.length} · ${chapters[chapter]['label']}' : 'Choose chapter',
            maxLines: 1, overflow: TextOverflow.ellipsis))),
        IconButton(tooltip: 'Choose chapter', onPressed: retired ? null : _chapterMenu, icon: const Icon(Icons.list)),
        IconButton(tooltip: 'Next chapter', onPressed: !retired && chapter >= 0 && chapter < chapters.length - 1 ? () => _browseChapter(chapter + 1) : null,
          icon: const Icon(Icons.chevron_right)),
      ]),
      Expanded(child: HtmlElementView.fromTagName(tagName: 'iframe', onElementCreated: (e) => _load(e as html.IFrameElement))),
      SafeArea(top: false, child: Padding(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), child: Wrap(
        alignment: WrapAlignment.center, crossAxisAlignment: WrapCrossAlignment.center, spacing: 12, children: [
          IconButton(tooltip: 'Back 10 seconds', onPressed: playingThisBook && !busy ? () => _seek(-10) : null, icon: const Icon(Icons.replay_10)),
          FilledButton.icon(onPressed: overlay != null && !busy && !retired ? _play : null,
            icon: Icon(playingThisBook && player.isPlaying ? Icons.pause : Icons.play_arrow), label: Text(playingThisBook && player.isPlaying ? 'Pause' : 'Play')),
          IconButton(tooltip: 'Forward 10 seconds', onPressed: playingThisBook && !busy ? () => _seek(10) : null, icon: const Icon(Icons.forward_10)),
          FilterChip(label: const Text('Follow narration'), selected: follow, onSelected: retired || host == null ? null : _followNarration),
          Semantics(liveRegion: true, child: Text(playingThisBook && player.webPlaybackSyncNoticeActive
              ? player.webPlaybackRecoveryMessage! : 'Native passage timing')),
        ]))),
    ]),
  );
}
