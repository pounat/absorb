import '../utils/after_slide_in.dart';
import '../utils/app_platform.dart';
import '../utils/phone_sideways.dart';
import '../utils/reader_frame_stub.dart' if (dart.library.js_interop) '../utils/reader_frame_web.dart';
import 'expressive.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' show max, min;
import 'dart:ui' as ui;
import 'package:flutter/gestures.dart' show PointerDeviceKind, PointerScrollEvent, PointerSignalEvent;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_epub_viewer/flutter_epub_viewer.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart'
    show CompressFormat, InAppWebViewController, ScreenshotConfiguration;
import 'package:url_launcher/url_launcher.dart';
import 'dictionary_sheet.dart';
import '../services/saved_words.dart';
import 'saved_words_tab.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../screens/app_shell.dart';
import '../services/api_service.dart';
import '../services/audio_locator.dart';
import '../services/audio_player_service.dart';
import '../services/chapter_lookup.dart';
import '../services/chromecast_service.dart';
import '../services/download_service.dart';
import '../services/ebook_annotation_service.dart';
import '../services/ebook_cache.dart';
import '../services/find_in_ebook.dart';
import '../services/highlight_sync.dart';
import '../services/progress_sync_service.dart';
import '../services/reader_font_service.dart';
import '../services/scoped_prefs.dart';
import '../services/lyrics_service.dart';
import '../services/read_along_script.dart';
import '../services/read_along_time.dart';
import '../services/read_listen_sync.dart';
import '../services/ebook_history.dart';
import '../services/local_session_service.dart';
import 'absorbing_shared.dart' show dateLabel, timeOfDay;
import '../services/media_overlay.dart';
import '../services/narration_script.dart';
import '../services/narration_service.dart';
import '../services/screen_wake.dart';
import '../services/translate_service.dart';
import '../services/sync_point_store.dart';
import '../services/transcript_line_store.dart';
import '../services/transcription_service.dart';
import '../services/ink_script.dart';
import '../services/sleep_timer_service.dart';
import '../services/volume_key_service.dart';
import '../utils/chapter_title_match.dart';
import '../utils/percent_escapes.dart';
import '../utils/reader_drag.dart';
import '../utils/desktop_workspace.dart';
import 'absorb_wave_icon.dart';
import 'adaptive_modal.dart';
import 'overlay_toast.dart';
import 'page_curl.dart';
import 'reader_dock.dart';
import 'reader_frame.dart';
import 'reader_tap_zones.dart';
import 'remote_tap.dart';
import 'transcription_download_prompt.dart';
import 'narration_download_dialog.dart';
import 'progress_dialog.dart';
import 'quote_share_sheet.dart';
import 'book_detail_sheet.dart';
import 'card_button_config.dart' show buttonDefById, localizedCardButtonLabel;
import 'card_buttons.dart'
    show CardSpeedSheet, MoreMenuItem, SimpleBookmarkSheet, showInactiveToast;
import 'card_chapters_sheet.dart';
import 'tints.dart';
import 'chromecast_button.dart';
import 'equalizer_sheet.dart';
import 'sleep_timer_sheet.dart';
import 'remote_text_field.dart';
import '../utils/haptics.dart';
import '../services/transcript_chunker.dart';
import 'reduce_motion.dart';

typedef _ReaderAction = ({
  IconData icon,
  String label,
  Color? tint,
  bool enabled,
  VoidCallback onTap,
});

/// Reader background/text presets (e-reader themes). Colors are hex so they
/// feed both the WebView CSS and the Flutter overlays.
class _ReaderPalette {
  final String id;
  final String label;
  final String bg; // '#rrggbb'
  final String fg;
  const _ReaderPalette(this.id, this.label, this.bg, this.fg);
  Color get bgColor => Color(int.parse('FF${bg.substring(1)}', radix: 16));
  Color get fgColor => Color(int.parse('FF${fg.substring(1)}', radix: 16));
}

_ReaderPalette _paletteFor(BuildContext context, String themeId) {
  for (final p in _kReaderPalettes) {
    if (p.id == themeId) return p;
  }
  final dark = Theme.of(context).brightness == Brightness.dark;
  return dark ? _kReaderPalettes[3] : _kReaderPalettes[0];
}

/// The page and text colors the reader will open in.
({Color bg, Color fg}) readerPaper(BuildContext context, String themeId) {
  final p = _paletteFor(context, themeId);
  return (bg: p.bgColor, fg: p.fgColor);
}

const _kReaderPalettes = [
  _ReaderPalette('light', 'Light', '#ffffff', '#121212'),
  _ReaderPalette('sepia', 'Sepia', '#f4ecd8', '#5b4636'),
  _ReaderPalette('gray', 'Gray', '#333537', '#e6e6e6'),
  _ReaderPalette('dark', 'Dark', '#000000', '#ffffff'),
];


class EbookReaderView extends StatefulWidget {
  final String itemId;
  final String title;
  final Map<String, dynamic> ebookFile;
  /// Opens here instead of the saved reading position, for jumping straight
  /// to a highlight from outside the reader.
  final String? openAtCfi;
  /// Find in ebook: a Whisper transcript of the audio just heard. When set,
  /// the reader fuzzy-locates it once loaded and jumps there if confident;
  /// otherwise it stays at the normal position and toasts. [findChapterHint]
  /// is the audio chapter it came from - searched first, and used to accept
  /// borderline matches only when the location agrees.
  final String? findText;
  final String? findChapterHint;
  /// The audio position [findText] was transcribed at, so a not-confident
  /// first pass can transcribe a longer window and retry.
  final double? findPositionSeconds;
  /// Find in ebook on a book whose audio is its EPUB's narration: the book
  /// time to open at, on the sentence read then.
  final double? openAtAudioSeconds;
  /// Turn read along on as soon as the book is displayed, for the card's
  /// Read along button.
  final bool startReadAlong;
  /// Start the narration from [openAtCfi] once the book is displayed, for
  /// Play from here on a highlight outside the reader.
  final bool playFromOpenCfi;

  static const themeKey = 'ereader_theme';

  /// The page color picked, when it is already known.
  final String themeId;

  const EbookReaderView({
    super.key,
    required this.itemId,
    required this.title,
    required this.ebookFile,
    this.openAtCfi,
    this.findText,
    this.findChapterHint,
    this.findPositionSeconds,
    this.openAtAudioSeconds,
    this.startReadAlong = false,
    this.playFromOpenCfi = false,
    this.themeId = '',
  });

  @override
  State<EbookReaderView> createState() => EbookReaderViewState();
}

class EbookReaderViewState extends State<EbookReaderView> with WidgetsBindingObserver {
  EpubController? _epubController;
  bool _loading = true;
  String? _error;
  File? _cachedFile;
  String? _cachedLocations;
  // Swiping to the recents/app-switcher un-hides the system bars. The frozen
  // safe-area padding (see _buildViewerArea) keeps that from resizing the
  // WebView, but if a resize still gets through (some OEMs resize the window
  // itself), epub.js re-paginates and re-anchors a page back, firing a stray
  // relocate that would save that wrong page. Remember the real page while
  // backgrounded, ignore relocations that arrive while away, and restore the
  // page on return if one actually drifted us.
  bool _readerActive = true;
  String? _bgCfi;
  bool _bgDrifted = false;
  String? _initialCfi;
  // Set when the saved spot is another app's format (AudioBooth saves a JSON
  // locator): the reader opens at the start and moves to this percentage once
  // epub.js can map percentages to pages.
  double? _pendingPercentJump;
  String? _firstShownCfi;
  // The place is written back only once the reader has moved from where it
  // opened. The landing can be off from the server's spot (another app's
  // page size, a percent jump, a slow server), and saving it replaced the
  // real place before a single page was turned.
  bool _holdOpenSpot = true;

  // Reading time kept as a session (the Tt switch): counted while the page
  // is on screen and has moved in the last few minutes, and not while this
  // book's audio plays (that listening session already counts it).
  static const _kLogReading = 'ereader_log_reading';
  bool _logReading = false;
  Timer? _readingTimer;
  ApiService? _readingApi;
  String? _readingSessionId;
  DateTime? _readingStartedAt;
  double? _readingStartPct;
  int _readingSeconds = 0;
  int _readingSent = 0;
  DateTime _readingActiveAt = DateTime.now();
  bool _readingAudioWasOn = false;
  double _audioTotal = 0;
  bool _showControls = false;
  // Where the remote's keys land: page turns, and OK for the controls.
  final _keysFocus = FocusNode(debugLabel: 'reader keys');
  // The controls bar: OK on a TV puts the remote straight in it, since from
  // the page, which fills the screen, no control lies in any direction.
  final _controlsScope = FocusScopeNode(debugLabel: 'reader controls');
  // Back and search at the top. Up off the controls goes here and down comes
  // back; left to itself the remote would pick the page, as it fills the screen.
  final _topBarScope = FocusScopeNode(debugLabel: 'reader top bar');
  List<EpubChapter> _chapters = [];
  double _progress = 0;
  // epub.js reports a usable page percentage only after its CFI location index
  // is built/loaded. Until then we don't trust or sync value.progress.
  bool _locationsReady = false;
  int _chapterPage = 0;
  int _chapterPageTotal = 0;
  String? _currentChapterTitle;

  // Annotations
  final _annotationService = EbookAnnotationService();
  List<EbookAnnotation> _annotations = [];
  bool _hasBookmarkAtCurrent = false;
  String? _currentCfi;

  // Search state - persisted across screen opens so the user keeps their results
  String _searchQuery = '';
  List<EpubSearchResult> _searchResults = [];
  List<String?> _resultChapters = []; // parallel to _searchResults
  String _lastSearchedQuery = '';
  // cfi -> which occurrence of the query within its section (for exact re-anchor)
  final Map<String, int> _resultOccByCfi = {};

  // Selection state for highlight menu
  String? _selectionText;
  String? _selectionCfi;
  Rect? _selectionRect;
  // Track touch start position to distinguish taps from swipes
  double? _touchDownX;
  double? _touchDownY;
  DateTime? _touchDownAt;
  double? _ptrDownX;
  double? _ptrDownY;

  // Key to force-rebuild EpubViewer when layout mode changes
  int _viewerKey = 0;
  // onEpubLoaded is wired to epub.js's "displayed" event, which re-fires on
  // every display() - so the load-time rescue re-display must run at most once
  // per mount, or it re-triggers itself into an endless display->displayed loop
  // that freezes page-turn taps. Reset whenever the viewer remounts.
  bool _didLoadRescue = false;
  // Where an outside jump (a highlight from the list) asked to land, re-applied
  // once after the first paint - epub.js repaginates right after load and can
  // round the target away.
  String? _settleJumpCfi;
  // Same event, same reason: the handler/highlight/font wiring must run once
  // per mount, not on every chapter crossing - unguarded it stacked a new JS
  // relocated-listener, re-registered every highlight and re-shipped the
  // ~100KB font payload each time a chapter boundary was crossed.
  bool _didInitViewer = false;
  // Find in ebook runs once per mount, after the first paint has settled.
  bool _didStartFind = false;
  bool _finding = false;
  // Shows the Find-in-audiobook action on the selection toolbar.
  bool _transcriptionOn = false;
  // Read along: follow the audiobook by coloring the words being spoken.
  bool _readAlongOn = false;
  bool _didAutoReadAlong = false;
  bool _didPlayFromOpenCfi = false;
  // Backgrounding stops read along; this brings it back on return.
  bool _readAlongResume = false;
  // Catch up offers: each direction is offered once per visit.
  bool _didScheduleCatchUp = false;
  bool _offeredPageToAudio = false;
  bool _offeredAudioToPage = false;
  // Listening ahead: the runway fills faster with the playhead standing
  // still, and nobody wants to hear words the page can't show yet. Armed at
  // start; the first gated tick pauses a playing book (resumed by itself
  // when ready) or notes a paused one (a toast when ready).
  bool _readAlongGateArmed = false;
  bool _readAlongGatePaused = false;
  bool _readAlongGateWaiting = false;
  // Start-up card in the middle of the page: 'finding' while the audio's
  // spot is located in the book, 'listening' while the runway builds.
  String? _readAlongPrep;
  Timer? _readAlongTimer;
  double? _readAlongLineStart;
  double _readAlongLineLastWord = 0;
  int _readAlongColor = PlayerSettings.defaultReadAlongColor;
  String _readAlongMode = 'word';
  String _readAlongStyle = 'classic';
  bool _readAlongAsReading = false;
  // What Disappearing Ink was last told: whether the page shows whole.
  bool? _inkResting;
  int _inkRestTick = 0;
  // The page says Disappearing Ink is drawing it (it can't in scroll mode).
  bool _inkOn = false;

  /// Disappearing Ink writes the pages in its own time, so the reader can't
  /// turn them. After a jump from the menu the page is theirs again until the
  /// narration is back on screen.
  bool get _inkHoldsPage => _readAlongOn && _inkOn && !_readAlongBrowsing;
  bool _inkHeld = false;

  void _syncInkHold() {
    final held = _inkHoldsPage;
    if (held == _inkHeld) return;
    _inkHeld = held;
    _volumeNav.refresh();
  }
  // Words in the sentence as the page spells it, and as the transcript line
  // does - the two can differ, so word positions are scaled between them.
  int _readAlongPageWords = 0;
  int _readAlongLineWords = 0;
  int _readAlongWordIndex = -1;
  // Where the current sentence sits in the page text, so the next lookup can
  // prefer a match ahead of it rather than an earlier repeat of the phrase.
  int _readAlongAt = -1;
  double _readAlongLastPos = 0;
  DateTime _readAlongLastScan = DateTime.fromMillisecondsSinceEpoch(0);
  // Guards against turning the page twice for the same spot.
  DateTime _readAlongLastTurn = DateTime.fromMillisecondsSinceEpoch(0);
  bool _readAlongStartedPipeline = false;
  bool _readAlongLocating = false;
  bool _readAlongAllowBack = false;
  DateTime? _readAlongTurnPending;
  /// True while the whole sentence is lit rather than word by word.
  bool _readAlongSentenceLit = false;
  int _readAlongHeardIndex = -1;
  DateTime? _readAlongMissSince;
  bool _readAlongStepped = false;
  DateTime? _readAlongSeekAt;
  DateTime? _readAlongLastMatch;
  bool _readAlongLost = false;
  // You moved the page yourself while read along runs. The narration keeps
  // its coloring wherever it is, but the page stops following it until you
  // tap Back to narration or the narration reaches the page you are on.
  bool _readAlongBrowsing = false;
  DateTime _readAlongBrowseAt = DateTime.fromMillisecondsSinceEpoch(0);

  // Sentence mode: the book a sentence (or a few) at a time in a view over
  // the page. The page underneath follows each move, so progress, bookmarks
  // and read along keep working as they do.
  bool _sentenceMode = false;
  int _sentencesAtATime = 1;
  int _sentenceWpm = 250;
  bool _sentenceAuto = false;
  Timer? _sentenceAutoTimer;
  Timer? _sentenceSyncTimer;
  final Map<int, List<_Sentence>> _sentenceCache = {};
  final Map<int, String> _sentenceHrefs = {};
  final Set<int> _sentenceLoads = {};
  int _sentenceSection = -1;
  int _sentenceIndex = 0;
  int _spineCount = 0;
  bool _sentencesLoading = false;
  bool _sentenceAtEnd = false;
  int _sentenceMoveRun = 0;
  int _settingsTab = 0;
  int _settingsTabDir = 1;
  double _settingsSwipe = 0;
  String? _sentencePaintedKey;
  // Which way the last move went, for the slide transition.
  int _sentenceDir = 1;
  String _sentenceTransition = 'none';
  static const _kSentenceTransition = 'ereader_sentence_transition';
  static const _kSentenceMode = 'ereader_sentence_mode';
  static const _kSentencesAtATime = 'ereader_sentences_at_a_time';
  static const _kSentenceWpm = 'ereader_sentence_wpm';
  DateTime? _readAlongSeenSince;
  DateTime _readAlongOffPageLog = DateTime.fromMillisecondsSinceEpoch(0);

  // A narrated EPUB (EPUB 3 media overlays) knows which sentence is read
  // when, so its read along follows those timings instead of transcribing.
  MediaOverlay? _narration;
  bool _narrationReadAlong = false;
  OverlayClip? _narrationWentTo;
  DateTime _narrationTurnAt = DateTime.fromMillisecondsSinceEpoch(0);
  bool _narrationTickBusy = false;
  int _narrationRouteTick = 0;
  double _narrationLastPos = -1;
  // Where the lit sentence was on the last tick: on, low, before, after.
  String? _narrationWhere;

  bool get _narrationOnScreen => _narrationWhere == 'on' || _narrationWhere == 'low';

  bool _narrationFromServer = false;
  bool _audioIsNarration = false;

  /// Read along can follow the narration when the book's audio is that
  /// narration: BookOrbit plays it as the audio, and an Audiobookshelf
  /// ebook-only book has it fetched out of the EPUB. On BookOrbit it also
  /// follows a read along EPUB laid on the audiobook beside it. Any other
  /// book with its own audiobook keeps transcription.
  bool get _useNarration =>
      _narration != null && (_narrationFromServer || !_hasAudio || _audioIsNarration);

  // The narration and audio lookups started on open: read along waits for
  // them, since which kind it is depends on their answers.
  Future<void>? _narrationLookup;
  Future<void>? _audioMetaLookup;

  // Reader settings
  int _fontSize = 16;
  double _lineHeight = 1.4;
  // Justified evens out the book's paragraphs; on a narrow screen that opens
  // wide gaps between words, so the reader can force a ragged right edge.
  bool _alignLeft = false;
  int _marginH = 16; // left + right
  String _volumeNavMode = 'off';
  bool _volumeNavWhilePlaying = false;
  List<Translator> _translators = const [];
  String _translateWith = '';

  // Auto scroll (rolling blind). The pace is words per minute; the page
  // script turns that into how fast the next page paints over this one from
  // the chapter's words per page.
  bool _autoScroll = false;
  // 'blind' rolls the next page down over this one, 'ink' is Disappearing
  // Ink at the reading speed. [_autoScrollInk] is the run in progress.
  String _autoScrollLook = 'blind';
  bool _autoScrollInk = false;
  double _autoScrollWpm = 250;
  Timer? _speedSaveTimer;
  bool _autoScrollPaused = false;
  LiveOverlayToast? _speedToast;
  int _marginV = 16; // top + bottom
  // Page layout: auto shows two pages on wide screens (tablets), single forces
  // one page, two forces a spread. Stored as index 0=auto/1=single/2=two.
  EpubSpread _spread = EpubSpread.auto;
  // Scroll down through the book instead of turning pages.
  bool _scroll = false;
  // How a page turns: 'none', 'slide' or one of the drawn turns.
  String _turnStyle = 'slide';
  // What turns a page under a finger: 'both', 'tap' or 'swipe'.
  String _turnInput = 'both';
  ReaderTapZones _tapZones = const ReaderTapZones();
  bool _editingTapZones = false;
  // Space after each paragraph in em; below zero keeps the book's own.
  double _paragraphSpacing = -1;
  // Seconds before shown controls fade again; 0 keeps them until a tap.
  int _controlsHideAfter = 5;
  Timer? _controlsHideTimer;
  // The curl is drawn here over pictures of the page, taken ahead of time so
  // a turn can start at once.
  final PageCurlController _curl = PageCurlController();
  ui.Image? _curlShot;
  String? _curlShotCfi;
  Timer? _curlShotTimer;
  bool _curling = false;
  // Turns asked for while one plays, each played after it.
  final List<bool> _pendingTurns = [];
  int _curlRun = 0; // a newer turn makes an older one stop where it is
  Completer<bool>? _curlLanded;
  EdgeInsets _curlInset = EdgeInsets.zero;
  // A sideways drag curling the page.
  int? _curlPointer;
  Offset? _curlDownAt;
  DateTime _curlDownTime = DateTime.fromMillisecondsSinceEpoch(0);
  bool? _curlDragForward;
  bool _curlDragReady = false;
  bool? _curlDragDecision;
  Offset _curlDragLast = Offset.zero;
  Offset _curlDragStart = Offset.zero;
  Offset? _lastPointerAt;
  DateTime _lastPointerTime = DateTime.fromMillisecondsSinceEpoch(0);
  final List<(Duration, double)> _curlDragTrack = [];
  // Keep the title and progress bar on screen above the page instead of
  // fading them in over it. The page gets shorter, never covered.
  bool _pinTop = false;

  /// The read along player put away as the wave in the corner.
  bool _pillDown = false;
  static const _kPillDown = 'ereader_pill_down';

  /// Read along is coming back after the app was away, so its room at the
  /// bottom of the page is kept rather than given back for a moment.
  bool _readAlongReturning = false;

  /// Text size being pinched or stepped, put on the page when it settles.
  int? _sizePreview;
  Timer? _sizeTimer;
  final _pinchFingers = <int, Offset>{};
  double? _pinchStart;
  int _pinchFrom = 16;

  Offset? _lastTapUpAt;
  DateTime _lastTapUpTime = DateTime.fromMillisecondsSinceEpoch(0);
  Timer? _tapWait;
  // What the top bar's progress follows: 'book', 'chapter' or 'both'.
  String _topBarProgress = 'book';
  // Hold the screen on for the whole read, not only while auto scroll or
  // read along moves the page (GH #384).
  bool _keepAwake = true;
  // Auto scroll's own sleep timer, set by press-and-hold on its button.
  Timer? _autoScrollSleepTimer;
  DateTime? _autoScrollSleepEnd;
  int _autoScrollSleepMinutes = 0;
  // After that timer fires the screen may go dark even with keep-awake on,
  // until the reader is touched again.
  bool _screenWakeHeldOff = false;
  static const _spreadModes = [EpubSpread.auto, EpubSpread.none, EpubSpread.always];
  // E-reader background theme (empty = follow the app's light/dark) and font.
  late String _themeId = widget.themeId;
  String _fontId = 'original';

  static const _kFontSize = 'ereader_fontSize';
  static const _kLineHeight = 'ereader_lineHeight';
  static const _kAlignLeft = 'ereader_alignLeft';
  static const _kMargin = 'ereader_margin'; // legacy single margin (migrated)
  static const _kMarginH = 'ereader_margin_h';
  static const _kMarginV = 'ereader_margin_v';
  static const _kSpread = 'ereader_spread';
  static const _kTheme = EbookReaderView.themeKey;
  static const _kFont = 'ereader_font';
  static const _kPinTop = 'ereader_pin_top';
  static const _kTopBarProgress = 'ereader_top_bar_progress';
  static const _kKeepAwake = 'ereader_keep_awake';
  // App-wide, not per account: one switch for every server's books.
  static const _kScroll = 'ereader_scroll_mode';
  static const _kTurnStyle = 'ereader_page_turn';
  static const _kTurnInput = 'ereader_page_turn_input';
  static const _kParagraphSpacing = 'ereader_paragraph_spacing';
  static const _kControlsHide = 'ereader_controls_hide';
  static const _kBarAction = 'ereader_bar_action';

  // Gates the WebView mount until the entering route animation completes, so
  // the heavy platform view doesn't stutter the open transition.
  bool _entered = false;
  AfterSlideIn? _arrival;

  // In-reader media controls (immersion reading) drive the shared player.
  int _forwardSkip = 30;
  int _backSkip = 10;
  // This item's audiobook metadata, so the controls can show (and start
  // playback) even before a session is running.
  bool _hasAudio = false;
  // A download made on another account: the server signed in now is not this
  // book's, and the same id there can be a different book. Its place is kept
  // on the phone and nothing about it goes to this server.
  late final bool _otherAccount = DownloadService().isFromOtherAccount(widget.itemId);
  double _audioDuration = 0;
  List<dynamic> _audioChapters = const [];
  String _audioAuthor = '';
  String? _audioCoverUrl;
  bool _startingAudio = false;
  // Which control sits in the player bar's left slot.
  String _barAction = 'speed';
  // Held from initState so dispose can lift the quiet without a context read.
  late final LibraryProvider _quietLib;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    ReadListenSync.instance.readerOpened(widget.itemId);
    unawaited(LyricsService.instance.reloadDisplayPrefs());
    _readingApi = context.read<AuthProvider>().apiService;
    // BookOrbit keeps reading time as reading, the way its own reader logs
    // it, so it's always counted there. Audiobookshelf has only listening
    // time to put it in, so there it waits for the setting.
    final bookOrbit = _readingApi?.isBookOrbit == true;
    ScopedPrefs.getBool(_kLogReading).then((on) {
      if ((bookOrbit || on == true) && mounted) {
        setState(() => _logReading = true);
        _startReadingClock();
      }
    });
    _epubController = EpubController();
    _quietLib = context.read<LibraryProvider>();
    _quietLib.setReaderQuiet(true);
    _loadInitialLocation();
    // A settings read failure must not stop the book from opening - fall back
    // to the field defaults and open anyway.
    _loadSettings()
        .catchError((e) => debugPrint('[EbookReader] settings load failed: $e'))
        .whenComplete(_downloadAndOpen);
    PlayerSettings.settingsChanged.addListener(_loadSkipSettings);
    SleepTimerService.pausedForSleep.addListener(_onPausedForSleep);
    _loadSkipSettings();
    _audioMetaLookup = _loadAudioMeta();
    _volumeNav.attach();
    PlayerSettings.getTranscriptionEnabled().then((on) {
      if (mounted && on) setState(() => _transcriptionOn = true);
    });
  }

  // Volume-key turns are ignored while auto scroll runs: the blind is already
  // showing the next page, and a turn underneath it leaves that page unread.
  late final EreaderVolumeNav _volumeNav = EreaderVolumeNav(
    onPrev: () {
      if (_autoScroll || _inkHoldsPage) return;
      if (_sentenceMode) {
        _sentenceStep(false);
        return;
      }
      _userMoved('volume key');
      _turnPage(false);
    },
    onNext: () {
      if (_autoScroll || _inkHoldsPage) return;
      if (_sentenceMode) {
        _sentenceStep(true);
        return;
      }
      _userMoved('volume key');
      _turnPage(true);
    },
    pagesHeld: () => _inkHoldsPage,
  );

  /// Arrow and page keys on desktop: the same path as a volume key, so read
  /// along knows the reader moved on purpose and doesn't pull the page back.
  void _keyTurn(bool forward) {
    if (_autoScroll || _inkHoldsPage) return;
    if (_sentenceMode) {
      _sentenceStep(forward);
      return;
    }
    _userMoved('keyboard');
    _turnByUser(forward);
  }

  List<_Sentence> get _sentences => _sentenceCache[_sentenceSection] ?? const [];

  /// The sentences on screen together: up to the chosen number, though a
  /// picture always stands alone.
  List<_Sentence> get _shownSentences => _groupFrom(_sentences, _sentenceIndex);

  List<_Sentence> _groupFrom(List<_Sentence> list, int start) {
    if (start < 0 || start >= list.length) return const [];
    if (list[start].image != null) return [list[start]];
    final out = <_Sentence>[];
    for (var i = start; i < list.length && out.length < _sentencesAtATime; i++) {
      if (list[i].image != null) break;
      out.add(list[i]);
    }
    return out;
  }

  /// Where the group shown just before [end] starts.
  int _groupStartBefore(List<_Sentence> list, int end) {
    if (end <= 0) return 0;
    if (list[end - 1].image != null) return end - 1;
    var start = end;
    while (start > 0 && end - start < _sentencesAtATime && list[start - 1].image == null) {
      start--;
    }
    return start;
  }

  _Sentence? get _currentSentence => _shownSentences.firstOrNull;

  Future<void> _updateSentenceMode(bool on) async {
    if (on == _sentenceMode) return;
    if (on && _autoScroll) await _toggleAutoScroll();
    if (!mounted) return;
    setState(() {
      _sentenceMode = on;
      _sentenceAtEnd = false;
    });
    await ScopedPrefs.setBool(_kSentenceMode, on);
    if (on) {
      await _startSentenceMode();
      return;
    }
    _stopSentenceAuto();
    _sentenceSyncTimer?.cancel();
    _sentenceSyncTimer = null;
    unawaited(_epubController?.webViewController?.evaluateJavascript(
        source: 'window.absorbSentenceView && absorbSentenceView.hide()'));
    // Leave the page on the sentence that was showing.
    final s = _currentSentence;
    if (s != null) unawaited(_epubController?.display(cfi: s.cfi));
    _sentenceSection = -1;
    _sentenceCache.clear();
    _sentenceHrefs.clear();
  }

  Future<void> _updateSentencesAtATime(int n) async {
    setState(() => _sentencesAtATime = n.clamp(1, 5));
    await ScopedPrefs.setInt(_kSentencesAtATime, _sentencesAtATime);
    _armSentenceAuto();
  }

  Future<void> _updateSentenceTransition(String style) async {
    setState(() => _sentenceTransition = style);
    await ScopedPrefs.setString(_kSentenceTransition, style);
  }

  void _setSentenceAuto(bool on) {
    if (on == _sentenceAuto) return;
    _toggleSentenceAuto();
  }

  Future<void> _updateSentenceWpm(int wpm) async {
    setState(() => _sentenceWpm = wpm.clamp(100, 600));
    await ScopedPrefs.setInt(_kSentenceWpm, _sentenceWpm);
    _armSentenceAuto();
  }

  /// Picks up at the sentence the page is on. Waits for a first location
  /// when the mode was on as the book opened.
  Future<void> _startSentenceMode() async {
    final cfi = _currentCfi;
    if (cfi == null || _sentencesLoading) return;
    setState(() => _sentencesLoading = true);
    final loaded = await _loadSentences(-1, atCfi: cfi);
    if (!mounted) return;
    setState(() {
      _sentencesLoading = false;
      if (loaded != null && _sentenceMode) {
        _sentenceSection = loaded.section;
        _sentenceIndex = loaded.at;
      }
    });
    if (loaded != null && _sentenceMode) {
      debugPrint('[Sentence] on at section ${loaded.section} sentence ${loaded.at} '
          'of ${_sentences.length} item=${widget.itemId}');
      _prefetchSentences();
    }
  }

  /// Moves sentence mode to the sentence at [cfi].
  Future<void> _showSentenceAt(String cfi) async {
    final loaded = await _loadSentences(-1, atCfi: cfi);
    if (!mounted || !_sentenceMode || loaded == null) return;
    setState(() {
      _sentenceSection = loaded.section;
      _sentenceIndex = loaded.at;
      _sentenceAtEnd = false;
    });
    _afterSentenceMove(byUser: false);
    _prefetchSentences();
  }

  Future<({int section, int at})?> _loadSentences(int section, {String? atCfi}) async {
    final wc = _epubController?.webViewController;
    if (wc == null) return null;
    _sentenceLoads.add(section);
    try {
      final res = await wc
          .callAsyncJavaScript(
            functionBody: 'return await window.absorbSentences(section, atCfi);',
            arguments: {'section': section, 'atCfi': atCfi ?? ''},
          )
          .timeout(const Duration(seconds: 30), onTimeout: () => null);
      final raw = res?.value;
      if (raw is! String || raw.isEmpty) return null;
      final d = jsonDecode(raw) as Map<String, dynamic>;
      final sec = (d['section'] as num?)?.toInt() ?? section;
      _spineCount = (d['count'] as num?)?.toInt() ?? _spineCount;
      final list = <_Sentence>[];
      for (final e in d['sentences'] as List<dynamic>? ?? const []) {
        final m = e as Map<String, dynamic>;
        final cfi = m['cfi'] as String? ?? '';
        final text = (m['text'] as String? ?? '').trim();
        final image = m['image'] as String?;
        final picture = image != null && image.isNotEmpty;
        if (cfi.isEmpty || (text.isEmpty && !picture)) continue;
        list.add(_Sentence(
            cfi: cfi,
            text: text,
            id: m['id'] as String?,
            ids: (m['ids'] as List?)?.whereType<String>().toList() ?? const [],
            image: picture ? image : null));
      }
      _sentenceCache[sec] = list;
      _sentenceHrefs[sec] = d['href'] as String? ?? '';
      return (section: sec, at: ((d['at'] as num?)?.toInt() ?? 0).clamp(0, max(0, list.length - 1)).toInt());
    } catch (e) {
      debugPrint('[Sentence] could not split section $section: $e');
      return null;
    } finally {
      _sentenceLoads.remove(section);
    }
  }

  /// The next section's sentences, ready before they are needed.
  void _prefetchSentences() {
    final next = _sentenceSection + 1;
    if (_sentenceSection < 0 || next >= _spineCount) return;
    if (_sentenceCache.containsKey(next) || _sentenceLoads.contains(next)) return;
    unawaited(_loadSentences(next));
  }

  void _sentenceStep(bool forward) {
    if (!_sentenceMode || _sentenceSection < 0 || _sentencesLoading) return;
    final list = _sentences;
    _sentenceDir = forward ? 1 : -1;
    if (forward) {
      final n = _shownSentences.length;
      if (_sentenceIndex + n >= list.length) {
        unawaited(_sentenceMoveSection(1));
        return;
      }
      setState(() => _sentenceIndex += n);
    } else {
      if (_sentenceIndex <= 0) {
        unawaited(_sentenceMoveSection(-1));
        return;
      }
      setState(() => _sentenceIndex = _groupStartBefore(list, _sentenceIndex));
    }
    _afterSentenceMove();
  }

  /// Carries on into the next (or previous) section that has any text.
  Future<void> _sentenceMoveSection(int dir) async {
    final run = ++_sentenceMoveRun;
    _sentenceDir = dir;
    var sec = _sentenceSection + dir;
    while (sec >= 0 && (_spineCount == 0 || sec < _spineCount)) {
      if (!_sentenceCache.containsKey(sec)) {
        setState(() => _sentencesLoading = true);
        await _loadSentences(sec);
        if (!mounted || run != _sentenceMoveRun) return;
      }
      final list = _sentenceCache[sec] ?? const [];
      if (list.isNotEmpty) {
        setState(() {
          _sentencesLoading = false;
          _sentenceAtEnd = false;
          _sentenceSection = sec;
          _sentenceIndex = dir > 0 ? 0 : _groupStartBefore(list, list.length);
        });
        _afterSentenceMove();
        _prefetchSentences();
        return;
      }
      sec += dir;
    }
    if (!mounted) return;
    setState(() {
      _sentencesLoading = false;
      _sentenceAtEnd = dir > 0;
    });
    _stopSentenceAuto();
  }

  /// After a move: the page below follows a moment later, read along is told
  /// when the reader did it, and auto advance restarts its clock.
  void _afterSentenceMove({bool byUser = true}) {
    if (byUser) _userMoved('sentence');
    _sentenceSyncTimer?.cancel();
    _sentenceSyncTimer = Timer(const Duration(milliseconds: 350), () {
      final s = _currentSentence;
      if (mounted && _sentenceMode && s != null) {
        unawaited(_epubController?.display(cfi: s.cfi));
      }
    });
    _armSentenceAuto();
  }

  void _toggleSentenceAuto() {
    setState(() => _sentenceAuto = !_sentenceAuto);
    if (_sentenceAuto) {
      _sentenceAtEnd = false;
      _armSentenceAuto();
    } else {
      _stopSentenceAuto();
    }
  }

  void _armSentenceAuto() {
    _sentenceAutoTimer?.cancel();
    if (!_sentenceAuto || !_sentenceMode) return;
    final shown = _shownSentences;
    final words = shown.fold<int>(
        0, (n, s) => n + s.text.split(RegExp(r'\s+')).length);
    // A picture gets a few seconds to look at; words go by the chosen pace.
    final ms = shown.any((s) => s.image != null)
        ? 3000
        : max(900, (words / _sentenceWpm * 60000).round());
    _sentenceAutoTimer = Timer(Duration(milliseconds: ms), () {
      if (mounted && _sentenceAuto && _sentenceMode) _sentenceStep(true);
    });
  }

  void _stopSentenceAuto() {
    _sentenceAutoTimer?.cancel();
    _sentenceAutoTimer = null;
    if (_sentenceAuto && mounted) setState(() => _sentenceAuto = false);
  }

  /// Narration drives the sentences: the one being read is the one shown,
  /// unless the reader has moved off on their own, in which case following
  /// resumes once the narration reaches what they are looking at.
  void _sentenceFollowClip(OverlayClip clip) {
    final id = clip.fragment;
    if (id == null || !_sentenceMode) return;
    final sec = clip.section;
    final list = _sentenceCache[sec];
    if (list == null) {
      if (!_sentenceLoads.contains(sec)) {
        unawaited(_loadSentences(sec).then((_) {
          if (mounted) setState(() {});
        }));
      }
      return;
    }
    var i = list.indexWhere((s) => s.id == id);
    if (i < 0) i = list.indexWhere((s) => s.ids.contains(id));
    if (i < 0) return;
    final shown = sec == _sentenceSection &&
        i >= _sentenceIndex &&
        i < _sentenceIndex + _sentencesAtATime;
    if (_readAlongBrowsing) {
      if (shown) setState(() => _readAlongBrowsing = false);
      return;
    }
    if (shown) return;
    _sentenceDir = sec > _sentenceSection || (sec == _sentenceSection && i > _sentenceIndex) ? 1 : -1;
    setState(() {
      _sentenceSection = sec;
      _sentenceIndex = i;
      _sentenceAtEnd = false;
    });
    _afterSentenceMove(byUser: false);
    _prefetchSentences();
  }

  /// Paints the shown sentence inside the page, in the reader's own font.
  /// Called from build so font, theme and transition changes repaint too.
  void _paintSentence(Color fg, Color fgDim) {
    final wc = _epubController?.webViewController;
    if (wc == null || !_sentenceMode) return;
    final l = AppLocalizations.of(context)!;
    final waiting = _sentencesLoading || (_sentenceSection < 0 && !_sentenceAtEnd);
    final shown = _shownSentences;
    final picture = waiting || _sentenceAtEnd ? null : shown.firstOrNull?.image;
    final text = waiting
        ? ''
        : _sentenceAtEnd
            ? l.readerSentenceEnd
            : shown.map((s) => s.text).join('  ');
    final key = waiting ? 'wait' : _sentenceAtEnd ? 'end' : '$_sentenceSection:$_sentenceIndex';
    final palette = _resolvePalette(context);
    final family = _font.family.isEmpty ? 'inherit' : _font.family;
    String css(Color c) => 'rgba(${(c.r * 255).round()},${(c.g * 255).round()},'
        '${(c.b * 255).round()},${c.a.toStringAsFixed(2)})';
    final opts = {
      'bg': palette.bg,
      'color': css(_sentenceAtEnd ? fgDim : fg),
      'family': family,
      'size': (_fontSize * 1.35).round(),
      'lineHeight': _lineHeight + 0.1,
      'align': _alignLeft ? 'left' : 'center',
      'transition': PlayerSettings.einkMode ? 'none' : _sentenceTransition,
      'dim': css(fgDim),
      if (picture != null) 'image': picture,
    };
    unawaited(wc.evaluateJavascript(
        source: 'window.absorbSentenceView && absorbSentenceView.set('
            '${jsonEncode(text)}, ${jsonEncode(key)}, $_sentenceDir, ${jsonEncode(opts)})'));
    if (key != _sentencePaintedKey) {
      _sentencePaintedKey = key;
      unawaited(wc
          .evaluateJavascript(source: 'window.absorbSentenceView ? absorbSentenceView.describe() : "no view"')
          .then((r) => debugPrint('[Sentence] painted $key: $r')));
    }
  }

  Widget _buildSentenceView(Color bg, Color fg, Color fgDim, Color accent) {
    final l = AppLocalizations.of(context)!;
    final list = _sentences;
    final href = _sentenceHrefs[_sentenceSection] ?? '';
    final chapter = (href.isEmpty ? null : _chapterForHref(href)) ?? widget.title;
    final pad = _frozenViewerPadding();
    final waiting = _sentencesLoading || (_sentenceSection < 0 && !_sentenceAtEnd);
    _paintSentence(fg, fgDim);
    return LayoutBuilder(
      builder: (ctx, cons) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapUp: (d) {
          final frac = cons.maxWidth > 0 ? d.localPosition.dx / cons.maxWidth : 0.5;
          final fy = cons.maxHeight > 0 ? d.localPosition.dy / cons.maxHeight : 0.5;
          switch (_tapZones.actionAt(frac, fy)) {
            case 'prev':
              _sentenceStep(false);
            case 'next':
              _sentenceStep(true);
            case 'menu':
              _toggleControls();
          }
        },
        onHorizontalDragEnd: (d) {
          final v = d.primaryVelocity ?? 0;
          if (v < -200) _sentenceStep(true);
          if (v > 200) _sentenceStep(false);
        },
        child: Padding(
          padding: EdgeInsets.only(top: pad.top, bottom: pad.bottom + _pillRoom),
          child: Column(
            children: [
              Container(
                color: bg,
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(28, 18, 28, 6),
                child: Text(chapter,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: fgDim, fontSize: 13)),
              ),
              // The sentence itself is painted by the page underneath.
              Expanded(
                child: waiting
                    ? Center(
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          SizedBox(
                              width: 28,
                              height: 28,
                              child: AdaptiveSpinner(strokeWidth: 2.5, color: accent)),
                          const SizedBox(height: 14),
                          Text(l.readerSentencePreparing, style: TextStyle(color: fgDim)),
                        ]),
                      )
                    : const SizedBox.expand(),
              ),
              Container(
                color: bg,
                padding: const EdgeInsets.fromLTRB(28, 0, 16, 10),
                child: Row(
                  children: [
                    Text(
                      list.isEmpty ? '' : '${min(_sentenceIndex + 1, list.length)} / ${list.length}',
                      style: TextStyle(color: fgDim, fontSize: 12),
                    ),
                    const Spacer(),
                    SizedBox(
                      height: 48,
                      child: ReaderPopIn(
                        child: _readAlongOn
                            ? null
                            : IconButton(
                                tooltip: l.readerSentenceAutoAdvance,
                                onPressed: _toggleSentenceAuto,
                                icon: Icon(
                                  _sentenceAuto ? Icons.pause_circle_rounded : Icons.play_circle_outline_rounded,
                                  color: _sentenceAuto ? accent : fg,
                                  size: 30,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// A turn asked for by tap or key. With no selection toolbar up, any
  /// selection the page still holds is stale (a mouse leaves one behind
  /// where a finger would not) and the viewer would refuse the turn for it.
  void _turnByUser(bool forward) {
    if (_selectionCfi == null) _epubController?.clearSelection();
    _turnPage(forward);
  }

  /// The desktop WebView draws a full-height scrollbar down the page in
  /// scroll mode; phones show a thin one that fades, so it is hidden only
  /// where it would stay.
  void _hideDesktopScrollbar() {
    _epubController?.webViewController?.evaluateJavascript(source: r'''
(function () {
  if (document.getElementById('absorbNoBar')) return;
  var s = document.createElement('style');
  s.id = 'absorbNoBar';
  s.textContent = '.epub-container::-webkit-scrollbar, #viewer::-webkit-scrollbar, body::-webkit-scrollbar { display: none; width: 0; height: 0; } ' +
    '.epub-container, #viewer, body { scrollbar-width: none; }';
  document.head.appendChild(s);
})();''');
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    debugPrint('[EbookReader] lifecycle ${state.name} active=$_readerActive item=${widget.itemId}');
    // A desktop window is "inactive" whenever its focus is elsewhere, which
    // includes the page's own web view after a click, so the reader is only
    // away there once the window is hidden. Treating each click as leaving
    // dropped every relocation and put the page back on the next click.
    if (state == AppLifecycleState.inactive && AppPlatform.isDesktop) return;
    if (state == AppLifecycleState.resumed) {
      _readerActive = true;
      // Restore the page we were on before the recents/background resize drifted
      // it - only if a stray relocation actually fired while away, so the common
      // no-resize round trip doesn't get a redundant re-display. Delay so the
      // window has settled back to full size and epub.js has re-paginated,
      // otherwise the re-display would round against the wrong (still-resizing)
      // layout.
      final cfi = _bgCfi;
      final drifted = _bgDrifted;
      _bgCfi = null;
      _bgDrifted = false;
      final resumeReadAlong = _readAlongResume;
      _readAlongResume = false;
      if (drifted && cfi != null && cfi.isNotEmpty) {
        Future.delayed(const Duration(milliseconds: 350), () async {
          if (!mounted || !_readerActive) return;
          await _epubController?.display(cfi: cfi);
          // The live page moved under the blind; re-seat it on the page after.
          if (_autoScroll) await _autoScrollResyncJs();
          if (resumeReadAlong) await _resumeReadAlong();
        });
      } else if (resumeReadAlong) {
        _readAlongReturning = true;
        unawaited(_resumeReadAlong().whenComplete(() {
          if (mounted) setState(() => _readAlongReturning = false);
        }));
      }
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      // Leaving the foreground: snapshot the real page and stop trusting
      // relocations until we're back (they'll be resize artifacts).
      if (_readerActive) {
        _bgCfi = _currentCfi;
        unawaited(_narrationCarryReadingSpot());
        if (_logReading) unawaited(_sendReadingTime());
      }
      _readerActive = false;
      // Following along costs transcription and a WebView call several times
      // a second, and nobody is reading a page they can't see.
      if (_readAlongOn) {
        debugPrint('[ReadAlong] app backgrounded - stopping');
        _readAlongResume = true;
        _stopReadAlong();
      }
    } else {
      if (_readerActive) _bgCfi = _currentCfi;
      _readerActive = false;
    }
  }

  Future<void> _loadAudioMeta() async {
    final lib = context.read<LibraryProvider>();
    _audioCoverUrl = lib.getCoverUrl(widget.itemId);
    if (_otherAccount) return;
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return;
    try {
      final item = await api.getLibraryItem(widget.itemId);
      if (item == null || !mounted) return;
      final media = item['media'] as Map<String, dynamic>? ?? {};
      final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
      final dur = (media['duration'] as num?)?.toDouble() ?? 0;
      setState(() {
        _audioAuthor = metadata['authorName'] as String? ?? '';
        _audioDuration = dur;
        _audioChapters = media['chapters'] as List<dynamic>? ?? const [];
        _hasAudio = dur > 0;
        _audioTotal = dur;
        _audioIsNarration = media['narration'] != null;
      });
    } catch (_) {}
  }

  Future<void> _startThisBook() async {
    if (_startingAudio || !_hasAudio) return;
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return;
    setState(() => _startingAudio = true);
    final lib = context.read<LibraryProvider>();
    lib.addToAbsorbing(widget.itemId);
    await AudioPlayerService().playItem(
      api: api,
      itemId: widget.itemId,
      title: widget.title,
      author: _audioAuthor,
      coverUrl: _audioCoverUrl,
      totalDuration: _audioDuration,
      chapters: _audioChapters,
      libraryId: lib.selectedLibraryId,
      fromUi: true,
    );
    if (!mounted) return;
    setState(() => _startingAudio = false);
    unawaited(_maybeOfferCatchUp(audioStarting: true));
  }

  void _loadSkipSettings() {
    PlayerSettings.getForwardSkip().then((v) {
      if (mounted && v != _forwardSkip) setState(() => _forwardSkip = v);
    });
    PlayerSettings.getBackSkip().then((v) {
      if (mounted && v != _backSkip) setState(() => _backSkip = v);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_entered || _arrival != null) return;
    _arrival = AfterSlideIn(context, () {
      if (mounted) setState(() => _entered = true);
    });
  }

  Future<void> _loadSettings() async {
    _fontSize = await ScopedPrefs.getInt(_kFontSize) ?? (AppPlatform.isTv ? 26 : 16);
    _lineHeight = await ScopedPrefs.getDouble(_kLineHeight) ?? 1.4;
    _alignLeft = await ScopedPrefs.getBool(_kAlignLeft) ?? false;
    final legacyMargin = await ScopedPrefs.getInt(_kMargin) ?? 16;
    _marginH = await ScopedPrefs.getInt(_kMarginH) ?? legacyMargin;
    _marginV = await ScopedPrefs.getInt(_kMarginV) ?? legacyMargin;
    final si = (await ScopedPrefs.getInt(_kSpread) ?? 0).clamp(0, 2);
    _spread = _spreadModes[si];
    _readAlongAsReading = await PlayerSettings.getReadAlongAsReading();
    final prefs = await SharedPreferences.getInstance();
    // A TV pages, never scrolls (the text blinks as the web view scrolls), and
    // turns with a slide: a drawn turn is too much for its graphics to show.
    _scroll = !AppPlatform.isTv && (prefs.getBool(_kScroll) ?? false);
    final turn = prefs.getString(_kTurnStyle);
    if (turn == 'none' || kDrawnTurnStyles.contains(turn)) _turnStyle = turn!;
    if (!_drawnTurns && kDrawnTurnStyles.contains(_turnStyle)) _turnStyle = 'slide';
    final turnInput = prefs.getString(_kTurnInput);
    if (_turnInputChoice && (turnInput == 'tap' || turnInput == 'swipe')) _turnInput = turnInput!;
    _controlsHideAfter = prefs.getInt(_kControlsHide) ?? 5;
    _tapZones = await ReaderTapZones.load();
    _paragraphSpacing = await ScopedPrefs.getDouble(_kParagraphSpacing) ?? -1;
    _themeId = await ScopedPrefs.getString(_kTheme) ?? '';
    _fontId = await ScopedPrefs.getString(_kFont) ?? 'original';
    // A font from the server only resolves once its saved list is read.
    await ReaderFontService().load();
    _pinTop = await ScopedPrefs.getBool(_kPinTop) ?? false;
    _pillDown = await ScopedPrefs.getBool(_kPillDown) ?? false;
    _sentenceMode = await ScopedPrefs.getBool(_kSentenceMode) ?? false;
    _sentencesAtATime = (await ScopedPrefs.getInt(_kSentencesAtATime) ?? 1).clamp(1, 5);
    _sentenceWpm = (await ScopedPrefs.getInt(_kSentenceWpm) ?? 250).clamp(100, 600);
    final transition = await ScopedPrefs.getString(_kSentenceTransition);
    if (transition == 'fade' || transition == 'slide' || transition == 'burst') {
      _sentenceTransition = transition!;
    }
    final barProgress = await ScopedPrefs.getString(_kTopBarProgress);
    if (barProgress == 'chapter' || barProgress == 'both') _topBarProgress = barProgress!;
    _keepAwake = await ScopedPrefs.getBool(_kKeepAwake) ?? true;
    _barAction = await ScopedPrefs.getString(_kBarAction) ?? 'speed';
    if (mounted) _syncScreenWake();
    _volumeNavMode = await PlayerSettings.getEreaderVolumeNav();
    _volumeNavWhilePlaying = await PlayerSettings.getEreaderVolumeNavWhilePlaying();
    _translateWith = await PlayerSettings.getEreaderTranslateWith();
    _translators = await TranslateService.available();
    _autoScrollLook = await PlayerSettings.getEreaderAutoScrollLook();
    _autoScrollWpm = (await PlayerSettings.getEreaderAutoScrollWpm())
        .clamp(_autoScrollMin, _autoScrollMax)
        .toDouble();
    if (mounted) setState(() {});
  }

  // Resolve the active palette; empty selection follows the app's brightness.
  _ReaderPalette _resolvePalette(BuildContext context) => _paletteFor(context, _themeId);

  ReaderFont get _font => readerFontById(_fontId) ?? kBuiltinReaderFonts.first;

  Future<void> _updateReaderTheme(String id) async {
    if (id == _themeId) return;
    setState(() => _themeId = id);
    _applySettings();
    if (PlayerSettings.einkMode) _redrawHighlights();
    await ScopedPrefs.setString(_kTheme, id);
  }

  Future<void> _updateReaderFont(String id) async {
    if (id == _fontId) return;
    setState(() => _fontId = id);
    _applySettings();
    await _applyFontFace();
    await ScopedPrefs.setString(_kFont, id);
  }

  /// Define the @font-face injector once: a content hook that stamps the
  /// current downloaded font's @font-face into every rendered section's iframe.
  void _setupFontInjector() {
    _epubController?.webViewController?.evaluateJavascript(source: '''
      (function(){
        if (window.__absorbFontInit) return;
        window.__absorbFontInit = true;
        window.__absorbFontFace = '';
        function applyTo(doc){
          if(!doc || !doc.head) return;
          var old = doc.getElementById('absorb-fontface');
          if(old && old.parentNode) old.parentNode.removeChild(old);
          if(!window.__absorbFontFace) return;
          var s = doc.createElement('style');
          s.id = 'absorb-fontface';
          s.textContent = window.__absorbFontFace;
          doc.head.appendChild(s);
        }
        // Exposed so the auto-scroll blind can stamp the same @font-face into
        // its own iframe - a downloadable font is a per-document declaration,
        // so a second rendition without this hook renders in a fallback face.
        window.__absorbApplyFontToDoc = applyTo;
        window.__absorbApplyFont = function(css){
          window.__absorbFontFace = css || '';
          try { rendition.getContents().forEach(function(c){ applyTo(c.document); }); } catch(e){}
          try {
            if (window.__absorbBlindRendition) {
              window.__absorbBlindRendition.getContents().forEach(function(c){ applyTo(c.document); });
            }
          } catch(e){}
        };
        try { rendition.hooks.content.register(function(contents){ applyTo(contents.document); }); } catch(e){}
      })();
    ''');
  }

  /// Inject (or clear) the @font-face for the selected font as a base64 data
  /// URI, so a downloaded woff2 renders inside the WebView on iOS and Android.
  Future<void> _applyFontFace() async {
    final css = await ReaderFontService().fontFaceCss(_font);
    await _epubController?.webViewController?.evaluateJavascript(
        source: "if(window.__absorbApplyFont){window.__absorbApplyFont('$css');}");
  }

  Future<void> _updateSpread(int index) async {
    final mode = _spreadModes[index];
    if (mode == _spread) return;
    setState(() {
      // Re-open at the current page after the layout rebuild.
      _initialCfi = _currentCfi ?? _initialCfi;
      _pendingPercentJump = null;
      _spread = mode;
      _locationsReady = false;
      _viewerKey++; // force the viewer to remount with the new spread
      _didLoadRescue = false; // let the remounted viewer rescue its first paint
      _didInitViewer = false; // fresh JS context needs its wiring again
    });
    await ScopedPrefs.setInt(_kSpread, index);
  }

  Future<void> _updateScroll(bool on) async {
    if (on == _scroll) return;
    // The rolling blind and the gliding page are different machinery, and
    // read along follows the page, so both stop rather than carry over.
    if (_autoScroll) await _toggleAutoScroll();
    if (_readAlongOn) _stopReadAlong();
    if (!mounted) return;
    setState(() {
      // Re-open at the current page after the layout rebuild.
      _initialCfi = _currentCfi ?? _initialCfi;
      _pendingPercentJump = null;
      _scroll = on;
      _locationsReady = false;
      _chapterPage = 0;
      _chapterPageTotal = 0;
      _viewerKey++;
      _didLoadRescue = false;
      _didInitViewer = false;
    });
    await (await SharedPreferences.getInstance()).setBool(_kScroll, on);
  }

  // E-ink screens smear anything that moves, so pages turn at once there.
  String get _turnNow => PlayerSettings.einkMode ? 'none' : _turnStyle;
  // The reader's own motion, apart from the turn and read along styles picked in its settings.
  bool get _stillNow => PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
  // "Curl" in names here covers every turn drawn over pictures of the page.
  bool get _curlOn => kDrawnTurnStyles.contains(_turnNow) && !_scroll && !_autoScroll;

  // A ripple shows the new page coming through either way, so going back
  // needs no picture of the earlier page first; only a curl plays backward.
  bool get _revealsUnder => _turnNow != 'curl';

  // Curl and ripple are drawn over pictures of the page. A TV's graphics
  // are too slow for them and a browser will not hand over the pictures.
  bool get _drawnTurns => !AppPlatform.isTv && !AppPlatform.isWeb;

  // Phones and tablets only: a mouse or a remote turns pages its own way.
  bool get _turnInputChoice => !AppPlatform.isTv && !AppPlatform.lacksPhonePlugins;
  bool get _swipeTurns => _turnInput != 'tap';
  bool get _tapTurns => _turnInput != 'swipe';

  // A browser only: the book's frame gives way while anything covers it.
  void _syncFrameTouch() {
    if (!AppPlatform.isWeb || !mounted) return;
    final covered = !(ModalRoute.of(context)?.isCurrent ?? true) ||
        _showControls ||
        _editingTapZones ||
        _sentenceMode ||
        _readAlongPrep != null;
    setReaderFrameTouchable(!covered);
  }

  // The page itself only knows that the app draws these turns.
  void _applyTurnStyle() {
    _syncFrameTouch();
    unawaited(_epubController?.setTurnStyle(kDrawnTurnStyles.contains(_turnNow) ? 'curl' : _turnNow));
    unawaited(_epubController?.setTurnBySwipe(_swipeTurns));
  }

  String _turnStyleLabel(AppLocalizations l, String style) => switch (style) {
        'none' => l.readerPageTurnNone,
        'slide' => l.readerPageTurnSlide,
        'curl' => l.readerPageTurnCurl,
        _ => l.readerPageTurnRipple,
      };

  /// Where a turn starts: the finger that asked for it, or the side the page
  /// is going to.
  Offset _turnOrigin(bool forward) {
    final at = _lastPointerAt;
    if (at != null && DateTime.now().difference(_lastPointerTime) < const Duration(milliseconds: 800)) {
      return at;
    }
    final size = _curl.size;
    return Offset(size.width * (forward ? 0.85 : 0.15), size.height * 0.55);
  }

  Future<void> _updateParagraphSpacing(double em) async {
    setState(() => _paragraphSpacing = em);
    _applySettings();
    await ScopedPrefs.setDouble(_kParagraphSpacing, em);
  }

  static String _emLabel(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2).replaceAll(RegExp(r'0$'), '');

  Future<void> _updateControlsHideAfter(int seconds) async {
    setState(() => _controlsHideAfter = seconds);
    _armControlsHide();
    await (await SharedPreferences.getInstance()).setInt(_kControlsHide, seconds);
  }

  /// Shown controls fade on their own after a while. A finger on them, a
  /// sheet open over the reader or the tap zone editor keeps them up.
  void _armControlsHide() {
    _controlsHideTimer?.cancel();
    if (!_showControls || _controlsHideAfter <= 0 || AppPlatform.isTv) return;
    _controlsHideTimer = Timer(Duration(seconds: _controlsHideAfter), () {
      if (!mounted || !_showControls) return;
      if (_editingTapZones || !(ModalRoute.of(context)?.isCurrent ?? true)) {
        _armControlsHide();
        return;
      }
      setState(() => _showControls = false);
    });
  }

  Widget _controlsTouchGuard(Widget child) => Listener(
        onPointerDown: (_) => _controlsHideTimer?.cancel(),
        onPointerUp: (_) => _armControlsHide(),
        onPointerCancel: (_) => _armControlsHide(),
        child: child,
      );

  void _editTapZones() {
    setState(() {
      _editingTapZones = true;
      _showControls = false;
    });
  }

  bool _barButtonShown(String id) => switch (id) {
        'readalong' => _transcriptionOn || _useNarration,
        'chapters' => _chapters.isNotEmpty,
        _ => true,
      };

  bool _barButtonLit(String id) => switch (id) {
        'bookmark' => _hasBookmarkAtCurrent,
        'readalong' => _readAlongOn,
        'autoscroll' => _autoScroll,
        _ => false,
      };

  IconData _barButtonIcon(String id) => switch (id) {
        'bookmark' => _hasBookmarkAtCurrent ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
        'readalong' => Icons.graphic_eq_rounded,
        'notes' => Icons.sticky_note_2_outlined,
        'autoscroll' => Icons.swap_vert_rounded,
        'chapters' => Icons.toc_rounded,
        _ => Icons.text_fields_rounded,
      };

  String _barButtonLabel(AppLocalizations l, String id) => switch (id) {
        'bookmark' => l.bookmark,
        'readalong' => l.readAlong,
        'notes' => l.readerBarNotes,
        'autoscroll' => l.readerAutoScroll,
        'chapters' => l.chapters,
        _ => l.readerSettings,
      };

  void _runBarButton(String id) {
    switch (id) {
      case 'chapters':
        _showChapterList();
      case 'bookmark':
        _toggleBookmark();
      case 'readalong':
        _toggleReadAlong();
      case 'notes':
        _showAnnotationsSheet();
      case 'autoscroll':
        _toggleAutoScroll();
      default:
        _showSettingsSheet();
    }
  }

  Widget _barButton(String id, Color fg, Color accent) {
    final button = IconButton(
      icon: Icon(_barButtonIcon(id), color: _barButtonLit(id) ? accent : fg),
      // No tooltip on auto scroll: its long press opens the sleep timer.
      tooltip: id == 'autoscroll' ? null : _barButtonLabel(AppLocalizations.of(context)!, id),
      onPressed: () => _runBarButton(id),
    );
    if (id != 'autoscroll') return button;
    return GestureDetector(onLongPress: _showAutoScrollSleepSheet, child: button);
  }

  Future<void> _updateTurnStyle(String style) async {
    if (style == _turnStyle) return;
    setState(() => _turnStyle = style);
    _applyTurnStyle();
    _refreshCurlShot();
    await (await SharedPreferences.getInstance()).setString(_kTurnStyle, style);
  }

  Future<void> _updateTurnInput(String input) async {
    if (input == _turnInput) return;
    setState(() => _turnInput = input);
    _applyTurnStyle();
    await (await SharedPreferences.getInstance()).setString(_kTurnInput, input);
  }

  EpubTheme _buildTheme(_ReaderPalette p) {
    // No foregroundColor on purpose: all colors live in customCss. The
    // plugin's loadBook ends with updateTheme(background, foreground) WITHOUT
    // the customCss arg - if a foreground color is set, that call re-registers
    // the theme with just a body color and wipes every customCss rule (text
    // color inherit, line height, margins, scroll smoothness). With no colors
    // passed, that wipe call builds zero rules and becomes a no-op, so the
    // full theme from load survives and no post-load re-apply is needed.
    final font = _font;
    final body = <String, String>{
      // !important so a book's own stylesheet can't override the reader theme
      // (some books set their own body colors, which left the page white with
      // black text regardless of the chosen theme).
      'color': '${p.fg} !important',
      'background': '${p.bg} !important',
      'line-height': '$_lineHeight',
      'padding': '${_marginV}px 0 !important',
      'margin': '0px !important',
      'box-sizing': 'border-box !important',
      'max-width': '100vw !important',
      'overflow-x': 'hidden !important',
      '-webkit-overflow-scrolling': 'touch',
      'will-change': 'scroll-position',
    };
    final textRule = <String, String>{'color': 'inherit !important'};
    if (_alignLeft) {
      body['text-align'] = 'left !important';
      textRule['text-align'] = 'left !important';
      textRule['text-align-last'] = 'left !important';
    }
    if (font.family.isNotEmpty) {
      final fam = font.downloadable ? '"${font.family}"' : font.family;
      body['font-family'] = '$fam !important';
      textRule['font-family'] = '$fam !important';
    }
    return EpubTheme.custom(
      backgroundDecoration: BoxDecoration(color: p.bgColor),
      customCss: {
        // Theme the root too: some books put a background on html (or leave body
        // narrower than the page), which would otherwise show through white.
        'html': {'background': '${p.bg} !important'},
        'body': body,
        'p, div, span, h1, h2, h3, h4, h5, h6, li, td, th, a, em, strong, blockquote': textRule,
        // A picture with a fixed width wider than the page spilled past its
        // column and showed on the next page as a strip down the left edge.
        // Contain keeps a narrowed picture's shape without resizing small
        // inline ones.
        'img': {'max-width': '100% !important', 'object-fit': 'contain'},
        // The viewer tags the book's paragraphs "absorb-p", <div>s included:
        // Calibre conversions often set their paragraphs in <div>s.
        if (_paragraphSpacing >= 0)
          'p, div.absorb-p': {'margin-top': '0 !important', 'margin-bottom': '${_paragraphSpacing}em !important'},
        if (!_alignLeft) '.absorb-p': {'text-align': 'justify !important'},
      },
    );
  }

  void _applySettings() {
    _epubController?.setFontSize(fontSize: _fontSize.toDouble());
    _epubController?.updateTheme(theme: _buildTheme(_resolvePalette(context)));
  }

  Future<void> _updateFontSize(int size) async {
    setState(() => _fontSize = size);
    _epubController?.setFontSize(fontSize: size.toDouble());
    await ScopedPrefs.setInt(_kFontSize, size);
  }

  Future<void> _updateLineHeight(double height) async {
    setState(() => _lineHeight = height);
    _applySettings();
    await ScopedPrefs.setDouble(_kLineHeight, height);
  }

  Future<void> _updateAlignLeft(bool left) async {
    setState(() => _alignLeft = left);
    _applySettings();
    await ScopedPrefs.setBool(_kAlignLeft, left);
  }

  Future<void> _updateMarginH(int margin) async {
    // Side margins resize the WebView (handled in _buildViewerArea), so just
    // rebuild - no CSS re-apply needed.
    setState(() => _marginH = margin);
    await ScopedPrefs.setInt(_kMarginH, margin);
  }

  /// The screen stays on while the setting, auto scroll or read along asks
  /// for it. Every path that changes one of those ends here, and dispose
  /// releases it outright since the platform never clears it on its own.
  void _syncScreenWake() {
    if (_screenWakeHeldOff) {
      ScreenWake.hold('reader', false);
      return;
    }
    ScreenWake.hold('reader', _keepAwake || _autoScroll || _readAlongOn);
  }

  /// The sleep timer paused the book, most likely on someone asleep: the
  /// screen may go dark, whatever was keeping it on, until the reader is
  /// touched or the book plays again.
  void _onPausedForSleep() {
    if (!mounted || _screenWakeHeldOff) return;
    debugPrint('[EbookReader] the sleep timer paused the book - letting the screen sleep');
    _screenWakeHeldOff = true;
    _syncScreenWake();
  }

  /// The reader is being used again after a sleep timer let the screen go
  /// dark.
  void _wakeScreenAgain() {
    if (!_screenWakeHeldOff) return;
    _screenWakeHeldOff = false;
    _syncScreenWake();
  }

  Future<void> _updateKeepAwake(bool on) async {
    if (on == _keepAwake) return;
    setState(() => _keepAwake = on);
    _syncScreenWake();
    await ScopedPrefs.setBool(_kKeepAwake, on);
  }

  Future<void> _updateTopBarProgress(String mode) async {
    if (mode == _topBarProgress) return;
    setState(() => _topBarProgress = mode);
    await ScopedPrefs.setString(_kTopBarProgress, mode);
  }

  Future<void> _updatePinTop(bool on) async {
    if (on == _pinTop) return;
    // The WebView gets shorter or taller, so epub.js re-paginates and
    // re-seats the current page on its own, like a side margin change. The
    // blind's live line has to be found again on the new page.
    setState(() => _pinTop = on);
    await ScopedPrefs.setBool(_kPinTop, on);
    if (_autoScroll) {
      Future.delayed(const Duration(milliseconds: 500), () async {
        if (mounted && _autoScroll) await _autoScrollResyncJs();
      });
    }
  }

  Future<void> _updateMarginV(int margin) async {
    setState(() => _marginV = margin);
    _applySettings();
    await ScopedPrefs.setInt(_kMarginV, margin);
  }

  @override
  void dispose() {
    _closing = true;
    _keysFocus.dispose();
    _controlsScope.dispose();
    _topBarScope.dispose();
    _sentenceAutoTimer?.cancel();
    _sentenceSyncTimer?.cancel();
    _narrationSpotTimer?.cancel();
    unawaited(_narrationCarryReadingSpot());
    ReadListenSync.instance.readerClosed(widget.itemId, _currentCfi, moved: !_holdOpenSpot);
    _rememberSpot(EbookSpotReason.closed);
    _readingTimer?.cancel();
    if (_logReading) unawaited(_sendReadingTime(closing: true));
    _stopReadAlong();
    _speedToast?.dismiss();
    _autoScrollSleepTimer?.cancel();
    if (_autoScroll) unawaited(_autoScrollStopJs());
    ScreenWake.hold('reader', false);
    _quietLib.setReaderQuiet(false);
    WidgetsBinding.instance.removeObserver(this);
    _volumeNav.detach();
    _arrival?.cancel();
    PlayerSettings.settingsChanged.removeListener(_loadSkipSettings);
    SleepTimerService.pausedForSleep.removeListener(_onPausedForSleep);
    _pendingTapAction?.cancel();
    _tapWait?.cancel();
    _sizeTimer?.cancel();
    _curlShotTimer?.cancel();
    _controlsHideTimer?.cancel();
    super.dispose();
  }

  /// How much of the bottom of the page the read along player stands in. A
  /// phone takes the room back when the player is tucked into the corner.
  /// A wide window keeps it: resizing the page lays the chapter out again,
  /// and with two columns the line being read lands somewhere else.
  double get _pillRoom =>
      !AppPlatform.isTv &&
              (!_pillDown || isDesktopWorkspace(context)) &&
              (_readAlongOn || _readAlongResume || _readAlongReturning)
          ? ReaderDock.pillRoom
          : 0;

  ReaderDockMode get _dockMode {
    if (_showControls) return ReaderDockMode.full;
    if (!_readAlongOn || _editingTapZones || _selectionRect != null) return ReaderDockMode.hidden;
    return _pillDown ? ReaderDockMode.wave : ReaderDockMode.pill;
  }

  Future<void> _setPillDown(bool down) async {
    if (down == _pillDown) return;
    // The page takes the room back, or makes it, like pinning the top bar.
    setState(() => _pillDown = down);
    _refreshCurlShot();
    await ScopedPrefs.setBool(_kPillDown, down);
  }

  void _resizeDock(bool up) {
    switch (_dockMode) {
      case ReaderDockMode.full:
        if (!up) _toggleControls();
      case ReaderDockMode.pill:
        up ? _toggleControls() : unawaited(_setPillDown(true));
      case ReaderDockMode.wave:
        if (up) unawaited(_setPillDown(false));
      case ReaderDockMode.hidden:
        break;
    }
  }

  void _toggleThisBook() {
    final player = AudioPlayerService();
    if (!player.hasBook || player.currentItemId != widget.itemId) {
      if (!_startingAudio) _startThisBook();
      return;
    }
    final starting = !player.isPlaying;
    player.togglePlayPause(fromUi: true);
    if (starting) _maybeOfferCatchUp(audioStarting: true);
  }

  int _pillSkips = 0;

  void _skipFromPill(bool forward) {
    final player = AudioPlayerService();
    if (!player.hasBook || player.currentItemId != widget.itemId) return;
    setState(() => _pillSkips++);
    forward ? player.skipForward(_forwardSkip) : player.skipBackward(_backSkip);
  }

  void _pinchDown(PointerDownEvent e) {
    if (e.kind != PointerDeviceKind.touch) return;
    _pinchFingers[e.pointer] = e.localPosition;
    if (_pinchFingers.length != 2 || _autoScroll || _editingTapZones || _sentenceMode || _curlDragForward != null) {
      return;
    }
    _tapWait?.cancel();
    _pinchStart = _pinchSpread;
    _pinchFrom = _fontSize;
  }

  double get _pinchSpread {
    final at = _pinchFingers.values.toList();
    return (at[0] - at[1]).distance;
  }

  void _pinchMove(PointerMoveEvent e) {
    if (!_pinchFingers.containsKey(e.pointer)) return;
    _pinchFingers[e.pointer] = e.localPosition;
    final start = _pinchStart;
    if (start == null || start < 20 || _pinchFingers.length != 2) return;
    final size = pinchedTextSize(_pinchFrom, start, _pinchSpread);
    // Two fingers resting on the page are not a pinch yet.
    if (_sizePreview == null && size == _pinchFrom) return;
    if (size != _sizePreview) setState(() => _sizePreview = size);
  }

  void _pinchUp(PointerEvent e) {
    if (_pinchFingers.remove(e.pointer) == null || _pinchStart == null) return;
    _pinchStart = null;
    // Neither finger's lift is a tap on the page.
    _lastReaderTap = DateTime.now();
    _settleTextSize(Duration.zero);
  }

  void _stepTextSize(int by) {
    final size = ((_sizePreview ?? _fontSize) + by).clamp(10, 32);
    setState(() => _sizePreview = size);
    _settleTextSize(const Duration(milliseconds: 450));
  }

  double _wheelRun = 0;

  /// Ctrl and the wheel change the text size, as a pinch does on a phone.
  void _wheelOnPage(PointerSignalEvent e) {
    if (e is! PointerScrollEvent || !HardwareKeyboard.instance.isControlPressed) return;
    _wheelRun += e.scrollDelta.dy;
    if (_wheelRun.abs() < 40) return;
    _stepTextSize(_wheelRun < 0 ? 1 : -1);
    _wheelRun = 0;
  }

  /// Shift and an arrow skip the audio, standing in for a swipe on the small
  /// player. With nothing of this book playing they turn the page as before.
  void _keySkip(bool forward) {
    final player = AudioPlayerService();
    if (player.hasBook && player.currentItemId == widget.itemId) {
      _skipFromPill(forward);
    } else {
      _keyTurn(forward);
    }
  }

  void _settleTextSize(Duration wait) {
    _sizeTimer?.cancel();
    _sizeTimer = Timer(wait, () {
      final size = _sizePreview;
      if (size == null || !mounted) return;
      if (size != _fontSize) unawaited(_updateFontSize(size));
      _sizeTimer = Timer(const Duration(milliseconds: 350), () {
        if (mounted) setState(() => _sizePreview = null);
      });
    });
  }

  /// A double tap plays from the sentence under it. Only with the book's own
  /// narration running: every other tap would have to wait out the second
  /// one, and without timings a spot takes a long search to find. A mouse
  /// double click picks out a word, with play from here in its toolbar.
  bool get _doubleTapPlays =>
      _readAlongOn && _narrationReadAlong && !_sentenceMode && !AppPlatform.isTv && !AppPlatform.lacksPhonePlugins;

  static const _doubleTapTime = Duration(milliseconds: 280);

  /// True when this tap was the second of a double tap and is spoken for.
  bool _tookDoubleTap(Offset at, double frac, double fy) {
    final now = DateTime.now();
    final last = _lastTapUpAt;
    final second = last != null &&
        now.difference(_lastTapUpTime) < _doubleTapTime &&
        (at - last).distance < 48;
    _lastTapUpAt = second ? null : at;
    _lastTapUpTime = now;
    if (!second || !_doubleTapPlays) return false;
    _tapWait?.cancel();
    _pendingTapAction?.cancel();
    _tapRun++;
    _lastReaderTap = now;
    unawaited(_playFromPoint(frac, fy));
    return true;
  }

  Future<void> _playFromPoint(double fx, double fy) async {
    final wc = _epubController?.webViewController;
    if (wc == null) return;
    Object? cfi;
    try {
      cfi = await wc.evaluateJavascript(source: '''
        (function(fx, fy){
          try {
            var x = fx * window.innerWidth, y = fy * window.innerHeight, out = '';
            rendition.views().forEach(function(view){
              if (out || !view || !view.iframe || !view.contents) return;
              var r = view.iframe.getBoundingClientRect();
              if (x < r.left || x > r.right || y < r.top || y > r.bottom) return;
              var doc = view.contents.document;
              var range = doc.caretRangeFromPoint ? doc.caretRangeFromPoint(x - r.left, y - r.top) : null;
              if (range) out = '' + view.contents.cfiFromRange(range);
            });
            return out;
          } catch (e) { return ''; }
        })($fx, $fy)
      ''').timeout(const Duration(milliseconds: 800));
    } catch (e) {
      debugPrint('[ReadAlong] double tap lookup failed: $e');
    }
    if (!mounted || cfi is! String || !cfi.startsWith('epubcfi(')) return;
    debugPrint('[ReadAlong] double tap - playing from $cfi');
    Haptics.light();
    setState(() => _readAlongBrowsing = false);
    _narrationWentTo = null;
    await _playNarrationFromCfi(cfi);
  }

  /// Runs a tap's action, once no second tap can still follow it.
  void _commitTapSoon(String action) {
    if (!_doubleTapPlays) {
      _commitReaderTap(action);
      return;
    }
    _tapWait?.cancel();
    final wait = _doubleTapTime - DateTime.now().difference(_lastReaderTap);
    _tapWait = Timer(wait.isNegative ? Duration.zero : wait, () {
      if (mounted) _commitReaderTap(action);
    });
  }

  void _toggleControls() {
    _wakeScreenAgain();
    setState(() => _showControls = !_showControls);
    _armControlsHide();
    if (AppPlatform.isTv) {
      if (!_showControls) {
        _keysFocus.requestFocus();
      } else {
        // After the bar can take focus again, onto its first button.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || !_showControls) return;
          _controlsScope.requestFocus();
          _controlsScope.nextFocus();
        });
      }
    }
  }

  /// Back into [scope] where the remote last was, or onto its first control.
  void _focusInto(FocusScopeNode scope) {
    final last = scope.focusedChild;
    if (last != null) {
      last.requestFocus();
    } else {
      scope.requestFocus();
      scope.nextFocus();
    }
  }

  KeyEventResult _controlsKey(FocusNode _, KeyEvent event) {
    if (event is KeyUpEvent || event.logicalKey != LogicalKeyboardKey.arrowUp) return KeyEventResult.ignored;
    final at = FocusManager.instance.primaryFocus;
    if (at == null || !at.focusInDirection(TraversalDirection.up)) _focusInto(_topBarScope);
    return KeyEventResult.handled;
  }

  KeyEventResult _topBarKey(FocusNode _, KeyEvent event) {
    if (event is KeyUpEvent || event.logicalKey != LogicalKeyboardKey.arrowDown) return KeyEventResult.ignored;
    if (_showControls) {
      _focusInto(_controlsScope);
    } else {
      _keysFocus.requestFocus();
    }
    return KeyEventResult.handled;
  }

  DateTime _lastReaderTap = DateTime.fromMillisecondsSinceEpoch(0);
  Timer? _pendingTapAction;
  DateTime? _highlightTapAt;
  int _tapRun = 0;
  bool _highlightMenuOpen = false;

  /// Shared tap handler: left quarter = previous page, right quarter = next,
  /// center = toggle controls, or whatever the tap grid says. [frac] and [fy]
  /// are the tap's position 0..1 across and down the page. Debounced so the
  /// touch and injected-click paths can't double-fire.
  /// A tap on a highlight lands here too, so when the book has highlights
  /// the page is asked what is drawn under the tap before the action
  /// commits. The page's own markClicked event gets a short grace window as
  /// well. No highlights, no added latency.
  void _readerTapAt(double frac, double fy, String source) {
    _wakeScreenAgain();
    // While auto scroll runs, the in-WebView pad owns taps: pause, resume and
    // press-and-hold to stop. This Listener sees raw pointers regardless of the
    // platform view, so without this it turned pages under the blind. The tap
    // zone editor covers the page the same way, and a press on its card has
    // turned the page beneath it on e-ink readers.
    if (_autoScroll || _editingTapZones || _pinchStart != null) return;
    final now = DateTime.now();
    final sinceMs = now.difference(_lastReaderTap).inMilliseconds;
    if (sinceMs < 350) {
      debugPrint('[ReaderTap] DEBOUNCED frac=${frac.toStringAsFixed(2)} src=$source since=${sinceMs}ms');
      return;
    }
    _lastReaderTap = now;
    // In scroll mode the finger moves the page, so a tap only shows or hides
    // the controls. Edge taps turn pages during read along too; the page then
    // stops following the narration until you go back to it.
    var action = _scroll ? 'menu' : _tapZones.actionAt(frac, fy);
    if (!_tapTurns && (action == 'prev' || action == 'next')) action = 'none';
    debugPrint('[ReaderTap] frac=${frac.toStringAsFixed(2)},${fy.toStringAsFixed(2)} src=$source -> $action ctrl=${_epubController != null}');
    final hasHighlights =
        _annotations.any((a) => a.type == AnnotationType.highlight);
    if (!hasHighlights) {
      _commitTapSoon(action);
      return;
    }
    unawaited(_tapWithHighlights(frac, fy, action));
  }

  Future<void> _tapWithHighlights(double frac, double fy, String action) async {
    _pendingTapAction?.cancel();
    final run = ++_tapRun;
    final asked = DateTime.now();
    final cfi = await _highlightUnderTap(frac, fy);
    if (!mounted || run != _tapRun) return;
    if (cfi != null) {
      debugPrint('[Highlight] found under the tap cfi=$cfi');
      _onHighlightTapped(cfi);
      return;
    }
    final waited = DateTime.now().difference(asked).inMilliseconds;
    _pendingTapAction = Timer(Duration(milliseconds: max(0, 140 - waited)), () {
      final markAt = _highlightTapAt;
      if (markAt != null &&
          DateTime.now().difference(markAt).inMilliseconds < 600) {
        return;
      }
      _commitTapSoon(action);
    });
  }

  /// The saved highlight drawn under a tap, if any. markClicked never
  /// arrives on iOS (the page can't hear touches inside the book's frame),
  /// so the tap is checked against where the highlights are drawn instead.
  Future<String?> _highlightUnderTap(double fx, double fy) async {
    final web = _epubController?.webViewController;
    if (web == null) return null;
    try {
      final raw = await web.evaluateJavascript(source: '''
        (function(fx, fy){
          try {
            var x = fx * window.innerWidth, y = fy * window.innerHeight, out = [];
            rendition.views().forEach(function(view){
              var marks = view && view.highlights;
              if (!marks) return;
              for (var cfi in marks) {
                var g = marks[cfi] && marks[cfi].element;
                if (!g) continue;
                for (var el = g.firstChild; el; el = el.nextSibling) {
                  var r = el.getBoundingClientRect();
                  if (x >= r.left - 4 && x <= r.right + 4 && y >= r.top - 4 && y <= r.bottom + 4) {
                    out.push(cfi);
                    break;
                  }
                }
              }
            });
            return JSON.stringify(out);
          } catch (e) { return '[]'; }
        })($fx, $fy)
      ''').timeout(const Duration(milliseconds: 400));
      if (raw is! String) return null;
      for (final cfi in (jsonDecode(raw) as List).whereType<String>()) {
        if (_annotations.any((a) => a.type == AnnotationType.highlight && a.cfi == cfi)) return cfi;
      }
    } catch (e) {
      debugPrint('[Highlight] could not check under the tap: $e');
    }
    return null;
  }

  void _commitReaderTap(String action) {
    if (action != 'menu' && _inkHoldsPage) return;
    if (action == 'prev') {
      _userMoved('tap');
      _turnByUser(false);
    } else if (action == 'next') {
      _userMoved('tap');
      _turnByUser(true);
    } else if (action == 'menu') {
      _toggleControls();
    }
  }

  /// Turns the page the way the reader has chosen. The slide plays inside
  /// the page itself; the curl is drawn here, over pictures of the page.
  /// [fresh] pictures the page as it is right now rather than trusting the
  /// one taken when it came up (read along recolors it as it goes).
  Future<void> _turnPage(bool forward, {bool fresh = false}) async {
    final c = _epubController;
    if (c == null) return;
    if (_curlOn && _curling && _curlDragForward == null && !_curlDragReady) {
      // Quick taps each get their own turn: this one hurries along, and the
      // next plays right after it rather than jumping the page.
      if (_pendingTurns.length < 3) _pendingTurns.add(forward);
      _curl.hurry();
      return;
    }
    if (!_curlOn || _curling) {
      // A turn in the middle of a drag stops it and turns at once.
      if (_curling) _stopCurl();
      forward ? c.next() : c.prev();
      return;
    }
    final run = ++_curlRun;
    _curling = true;
    try {
      final shot = (fresh ? null : _readyCurlShot) ?? await _pictureOfPage();
      if (run != _curlRun) return;
      if (shot == null) {
        forward ? c.next() : c.prev();
        return;
      }
      final origin = _turnOrigin(forward);
      if (forward || _revealsUnder) {
        _curl.show(shot, origin: origin, grabY: origin.dy);
        await WidgetsBinding.instance.endOfFrame;
        if (run != _curlRun) return;
        forward ? c.next() : c.prev();
        await _settleCurl(away: true);
      } else {
        final prev = await _turnUnderCurl(c, forward: false, cover: shot, run: run);
        if (prev == null || run != _curlRun) return;
        _curl.show(prev, under: shot, away: 1, origin: origin, grabY: origin.dy);
        await _settleCurl(away: false);
      }
    } finally {
      if (run == _curlRun) _endCurl();
    }
  }

  /// Plays a turn out, quickly when more are waiting behind it.
  Future<void> _settleCurl({required bool away}) {
    final settling = _curl.settle(away: away);
    if (_pendingTurns.isNotEmpty) _curl.hurry();
    return settling;
  }

  void _stopCurl() {
    _curlRun++;
    _pendingTurns.clear();
    _endCurl();
  }

  void _endCurl() {
    _curling = false;
    _curlDragReady = false;
    _curl.hide();
    _queueCurlShot();
    if (_pendingTurns.isNotEmpty) unawaited(_turnPage(_pendingTurns.removeAt(0), fresh: true));
  }

  /// Turns the real page under a picture of this one, then pictures the page
  /// it came to. Null when the page didn't move (the start or end of the
  /// book).
  Future<ui.Image?> _turnUnderCurl(EpubController c,
      {required bool forward, required ui.Image cover, required int run}) async {
    _curl.show(cover);
    await WidgetsBinding.instance.endOfFrame;
    if (run != _curlRun) return null;
    if (!await _turnUnderCover(c, forward, run)) return null;
    return _pictureOfPage();
  }

  /// Turns the real page while a picture covers it, and waits for it to land.
  Future<bool> _turnUnderCover(EpubController c, bool forward, int run) async {
    final landed = _curlLanded = Completer<bool>();
    forward ? c.next() : c.prev();
    final moved = await landed.future.timeout(const Duration(milliseconds: 700), onTimeout: () => false);
    if (identical(_curlLanded, landed)) _curlLanded = null;
    if (!moved || run != _curlRun) return false;
    // Let the page paint before it is pictured.
    await Future.delayed(const Duration(milliseconds: 40));
    return run == _curlRun;
  }

  Future<ui.Image?> _pictureOfPage() async {
    final wc = _epubController?.webViewController;
    if (wc == null) return null;
    final started = DateTime.now();
    try {
      final bytes = await wc.takeScreenshot(
          screenshotConfiguration: ScreenshotConfiguration(compressFormat: CompressFormat.JPEG, quality: 92));
      if (bytes == null || bytes.isEmpty) return null;
      final codec = await ui.instantiateImageCodec(bytes);
      final image = (await codec.getNextFrame()).image;
      debugPrint('[PageCurl] pictured the page in ${DateTime.now().difference(started).inMilliseconds}ms '
          '(${image.width}x${image.height})');
      return image;
    } catch (e) {
      debugPrint('[PageCurl] could not picture the page: $e');
      return null;
    }
  }

  ui.Image? get _readyCurlShot => _curlShotCfi != null && _curlShotCfi == _currentCfi ? _curlShot : null;

  /// Pictures the page once it has settled, so the next curl starts at once.
  void _queueCurlShot() {
    if (!_curlOn) return;
    _curlShotTimer?.cancel();
    _curlShotTimer = Timer(const Duration(milliseconds: 300), () async {
      if (!mounted || _curling || !_curlOn) return;
      final cfi = _currentCfi;
      final shot = await _pictureOfPage();
      if (shot == null || !mounted || _curling || _currentCfi != cfi) return;
      _curlShot = shot;
      _curlShotCfi = cfi;
    });
  }

  /// The page looks different now (a highlight, the theme, the font).
  void _refreshCurlShot() {
    _curlShotCfi = null;
    _curlShot = null;
    _queueCurlShot();
  }

  // On iOS the page can't hear touches inside the book's frame, so drags
  // that slide or plainly turn the page are passed to it from here.
  bool get _pageDragFromApp =>
      AppPlatform.isIOS && !_curlOn && !_scroll && !_autoScroll && !_editingTapZones && !_inkHoldsPage;
  int? _pageDragPointer;
  Offset? _pageDragDownAt;
  double _pageDragDownMs = 0;
  double _pageDragSentMs = 0;
  bool _pageDragSent = false;

  void _pageDragJs(String step, Offset at, double ms) {
    unawaited(_epubController?.webViewController?.evaluateJavascript(
        source: 'window.turnDragByApp && turnDragByApp("$step",${at.dx},${at.dy},$ms)'));
  }

  void _pageDragDown(PointerDownEvent e) {
    if (_pageDragPointer != null) {
      // A second finger: a pinch or a slip, not a turn.
      if (_pageDragSent) _pageDragJs('cancel', e.localPosition, 0);
      _pageDragSent = false;
      _pageDragDownAt = null;
      return;
    }
    _pageDragPointer = e.pointer;
    _pageDragSent = false;
    _pageDragDownAt = _pageDragFromApp && _selectionText == null ? e.localPosition : null;
    _pageDragDownMs = e.timeStamp.inMicroseconds / 1000.0;
  }

  void _pageDragMove(PointerMoveEvent e) {
    final down = _pageDragDownAt;
    if (down == null || e.pointer != _pageDragPointer) return;
    final ms = e.timeStamp.inMicroseconds / 1000.0;
    if (!_pageDragSent) {
      final d = e.localPosition - down;
      if (d.dx.abs() < 12 && d.dy.abs() < 12) return;
      if (_selectionText != null) {
        _pageDragDownAt = null;
        return;
      }
      _pageDragSent = true;
      _pageDragJs('begin', down, _pageDragDownMs);
    } else if (ms - _pageDragSentMs < 8) {
      return;
    }
    _pageDragSentMs = ms;
    _pageDragJs('to', e.localPosition, ms);
  }

  void _pageDragUp(PointerEvent e, {bool cancelled = false}) {
    if (e.pointer != _pageDragPointer) return;
    _pageDragPointer = null;
    _pageDragDownAt = null;
    if (!_pageDragSent) return;
    _pageDragSent = false;
    _pageDragJs(cancelled ? 'cancel' : 'end', e.localPosition, e.timeStamp.inMicroseconds / 1000.0);
  }

  void _curlDragDown(PointerDownEvent e) {
    if (_curlPointer != null) {
      // A second finger: a pinch or a slip, not a turn.
      if (_curlDragForward == null) _curlDownAt = null;
      return;
    }
    _curlPointer = e.pointer;
    _lastPointerAt = e.localPosition + _curlInset.topLeft;
    _lastPointerTime = DateTime.now();
    _curlDownAt =
        _curlOn && _swipeTurns && !_curling && _selectionText == null && !_inkHoldsPage ? e.localPosition : null;
    _curlDownTime = DateTime.now();
    _curlDragForward = null;
    _curlDragDecision = null;
    _curlDragTrack.clear();
  }

  void _curlDragMove(PointerMoveEvent e) {
    final down = _curlDownAt;
    if (down == null || e.pointer != _curlPointer) return;
    final d = e.localPosition - down;
    final at = e.localPosition + _curlInset.topLeft;
    if (_curlDragForward == null) {
      if (d.dx.abs() < 14 || d.dx.abs() < d.dy.abs() * 1.2) {
        if (d.dy.abs() > 14) _curlDownAt = null;
        return;
      }
      // A finger that rested before moving was pressing to select text.
      if (_selectionText != null || DateTime.now().difference(_curlDownTime) > const Duration(milliseconds: 400)) {
        _curlDownAt = null;
        return;
      }
      _curlDragForward = d.dx < 0;
      _curlDragLast = at;
      _curlDragStart = down + _curlInset.topLeft;
      unawaited(_startCurlDrag(_curlDragForward!, down + _curlInset.topLeft));
    }
    _curlDragLast = at;
    _curlDragTrack.add((e.timeStamp, at.dx));
    if (_curlDragTrack.length > 6) _curlDragTrack.removeAt(0);
    if (_curlDragReady) _curl.follow(_curlDragPoint(_curlDragForward!, at));
  }

  /// Pulling back, the fold follows the finger rather than the page's edge,
  /// so the page comes in from the left instead of half of it at once. The
  /// other drawn turns go by how far across the page the finger has come.
  Offset _curlDragPoint(bool forward, Offset at) {
    final w = _curl.size.width;
    if (_turnNow == 'curl') return forward ? at : Offset(2 * at.dx - w, at.dy);
    final away =
        ((forward ? _curlDragStart.dx - at.dx : at.dx - _curlDragStart.dx) / (w * 0.8)).clamp(0.0, 1.0);
    return Offset(w - 2 * w * away, at.dy);
  }

  Future<void> _startCurlDrag(bool forward, Offset start) async {
    final c = _epubController;
    if (c == null) return;
    final run = ++_curlRun;
    _curling = true;
    _curlDragReady = false;
    final shot = _readyCurlShot ?? await _pictureOfPage();
    if (run != _curlRun) return;
    if (shot == null) {
      _endCurl();
      forward ? c.next() : c.prev();
      return;
    }
    if (forward || _revealsUnder) {
      _curl.show(shot, grabY: start.dy, origin: start);
      await WidgetsBinding.instance.endOfFrame;
      if (run != _curlRun) return;
      forward ? c.next() : c.prev();
    } else {
      final prev = await _turnUnderCurl(c, forward: false, cover: shot, run: run);
      if (run != _curlRun) return;
      if (prev == null) {
        _endCurl();
        return;
      }
      _curl.show(prev, under: shot, away: 1, grabY: start.dy, origin: start);
    }
    _curlDragReady = true;
    final decided = _curlDragDecision;
    if (decided != null) {
      unawaited(_endCurlDrag(forward, decided, run));
    } else {
      _curl.follow(_curlDragPoint(forward, _curlDragLast));
    }
  }

  /// True when the finger was curling the page, so it isn't also a tap.
  bool _curlDragUp(PointerEvent e, {bool cancelled = false}) {
    if (e.pointer == _curlPointer) _curlPointer = null;
    final forward = _curlDragForward;
    final down = _curlDownAt;
    _curlDownAt = null;
    if (forward == null || down == null) return false;
    _curlDragForward = null;
    final w = _curl.size.width;
    final moved = _curlDragLast.dx - (down.dx + _curlInset.left);
    var speed = 0.0;
    if (_curlDragTrack.length > 1) {
      final (t0, x0) = _curlDragTrack.first;
      final (t1, x1) = _curlDragTrack.last;
      final ms = (t1 - t0).inMicroseconds / 1000.0;
      if (ms > 0) speed = (x1 - x0) / ms * 1000;
    }
    final complete = !cancelled &&
        (forward ? (moved < -w * 0.18 || speed < -500) : (moved > w * 0.18 || speed > 500));
    _curlDragDecision = complete;
    if (complete) _userMoved('swipe');
    if (_curlDragReady) unawaited(_endCurlDrag(forward, complete, _curlRun));
    return true;
  }

  Future<void> _endCurlDrag(bool forward, bool complete, int run) async {
    final c = _epubController;
    _curlDragReady = false;
    try {
      // The picture is this page with the real page turned under it, except
      // for a curl going back: then it is the page before, and the real page
      // is already on it.
      await _curl.settle(away: forward || _revealsUnder ? complete : !complete);
      if (run != _curlRun || complete || c == null) return;
      await _turnUnderCover(c, !forward, run);
    } finally {
      if (run == _curlRun) _endCurl();
    }
  }

  /// epub.js touch callbacks don't fire on iOS, so inject our own click
  /// listener into each rendered section and route it to a handler we register
  /// (the same callHandler bridge the selection menu uses). Skips taps while
  /// text is selected so highlighting still works.
  void _setupTapHandler() {
    // A mouse wheel moves the page in scroll mode without any touch, so it
    // has to count as the reader moving, or read along pulls the page back.
    _epubController?.webViewController?.addJavaScriptHandler(
      handlerName: 'absorbReaderWheel',
      callback: (args) {
        if (!mounted || !_scroll) return;
        _userMoved('scroll');
        final cfi = _currentCfi;
        if (cfi != null) _syncProgress(cfi, _progress);
      },
    );
    _epubController?.webViewController?.addJavaScriptHandler(
      handlerName: 'absorbUserSwipe',
      callback: (_) {
        if (!_inkHoldsPage) _userMoved('swipe');
      },
    );
    _epubController?.webViewController?.addJavaScriptHandler(
      handlerName: 'absorbReaderTap',
      callback: (args) {
        final frac = args.isNotEmpty ? (args[0] as num?)?.toDouble() : null;
        final src = args.length > 1 ? '${args[1]}' : 'js';
        final fy = args.length > 2 ? (args[2] as num?)?.toDouble() : null;
        if (frac != null) _readerTapAt(frac.clamp(0.0, 1.0), (fy ?? 0.5).clamp(0.0, 1.0), 'js:$src');
      },
    );
    _epubController?.webViewController?.evaluateJavascript(source: '''
      (function(){
        if (window.__absorbTapInit) return;
        window.__absorbTapInit = true;
        function send(frac, kind, fy){
          try { if(window.flutter_inappwebview){ window.flutter_inappwebview.callHandler('absorbReaderTap', frac, kind, fy); return; } } catch(e){}
          try { if(window.parent && window.parent.flutter_inappwebview){ window.parent.flutter_inappwebview.callHandler('absorbReaderTap', frac, kind, fy); } } catch(e){}
        }
        function onTap(e, kind){
          try {
            var win = e.view || window;
            var sel = win.getSelection ? win.getSelection() : null;
            if (sel && String(sel).length > 0) return; // selecting text, not a tap
            // The book's own frame is as wide as every page of the chapter
            // side by side, so a spot in it is placed on the screen through
            // where that frame sits.
            var at = {left: 0, top: 0};
            try { if (win !== window && win.frameElement) at = win.frameElement.getBoundingClientRect(); } catch(err){}
            var w = window.innerWidth;
            if (!w) return;
            var cx = (e.clientX != null) ? e.clientX
              : (e.changedTouches && e.changedTouches[0] ? e.changedTouches[0].clientX : null);
            if (cx == null) return;
            var h = window.innerHeight;
            var cy = (e.clientY != null) ? e.clientY
              : (e.changedTouches && e.changedTouches[0] ? e.changedTouches[0].clientY : null);
            send((at.left + cx) / w, kind, h && cy != null ? (at.top + cy) / h : 0.5);
          } catch(err){}
        }
        function attach(doc){
          try {
            // Track the touch start and whether the gesture became a drag, so a
            // swipe doesn't fall through to a center-tap (menu toggle) on release.
            var _tsx=null,_tsy=null,_dragged=false;
            doc.addEventListener('touchstart',function(e){
              if(e.touches.length===1){_tsx=e.touches[0].clientX;_tsy=e.touches[0].clientY;_dragged=false;}
              else{_tsx=null;}
            },{passive:true});
            // In scroll mode nothing moves sideways, and a listener that can
            // cancel makes every scroll wait on this script.
            var scrolled=document.body.classList.contains('absorb-scrolled');
            doc.addEventListener('touchmove',function(e){
              if(_tsx==null)return;
              var dx=Math.abs(e.touches[0].clientX-_tsx),dy=Math.abs(e.touches[0].clientY-_tsy);
              if(dx>10||dy>10)_dragged=true;
              // Swallow horizontal drags so epub.js can't partially scroll the column.
              if(dx>dy&&!scrolled)e.preventDefault();
            },{passive:scrolled});
            function onTapGuarded(e,kind){
              if(_dragged){ if(kind==='touchend')_dragged=false; return; }
              onTap(e,kind);
            }
            doc.addEventListener('click', function(e){ onTapGuarded(e,'click'); }, true);
            doc.addEventListener('pointerup', function(e){ onTapGuarded(e,'pointerup'); }, true);
            doc.addEventListener('touchend', function(e){ onTapGuarded(e,'touchend'); }, true);
            doc.addEventListener('wheel', function(){
              var now=Date.now();
              if(now-(window.__absorbWheelAt||0)<400)return;
              window.__absorbWheelAt=now;
              try { if(window.flutter_inappwebview){ window.flutter_inappwebview.callHandler('absorbReaderWheel'); return; } } catch(err){}
              try { if(window.parent && window.parent.flutter_inappwebview){ window.parent.flutter_inappwebview.callHandler('absorbReaderWheel'); } } catch(err){}
            }, {passive:true});
          } catch(e){}
        }
        try { rendition.getContents().forEach(function(c){ attach(c.document); }); } catch(e){}
        try { rendition.hooks.content.register(function(contents){ attach(contents.document); }); } catch(e){}
      })();
    ''');
  }

  void _loadInitialLocation() {
    final lib = context.read<LibraryProvider>();
    // A highlight jump wins over the saved reading position; the percent below
    // still comes from saved progress so the bar isn't at 0 until epub.js has
    // indexed locations.
    final target = widget.openAtCfi;
    if (target != null && target.isNotEmpty) {
      _initialCfi = pointCfi(target);
      _settleJumpCfi = _initialCfi;
    }
    if (_otherAccount) return;
    final progressData = lib.getProgressData(widget.itemId);
    final loc = progressData?['ebookLocation'] as String?;
    // Seed the displayed percent from saved progress so the bar shows the
    // resume position until epub.js's location index is ready, and so the
    // pre-index save keeps this value instead of regressing to 0.
    final savedProgress = (progressData?['ebookProgress'] as num?)?.toDouble();
    if (savedProgress != null) _progress = savedProgress.clamp(0.0, 1.0);
    if (_initialCfi == null && loc != null && loc.isNotEmpty) {
      // Only an epub CFI can be opened directly, the same check the ABS web
      // reader makes. Anything else in this field came from another app.
      if (loc.startsWith('epubcfi(')) {
        _initialCfi = loc;
      } else {
        debugPrint('[EbookReader] saved location is not a CFI '
            '(${loc.length} chars, starts "${loc.substring(0, min(10, loc.length))}") '
            'item=${widget.itemId} - opening at saved percent=$savedProgress');
        if (savedProgress != null && savedProgress > 0) {
          _pendingPercentJump = savedProgress.clamp(0.0, 1.0);
        }
      }
    } else if (_initialCfi == null && savedProgress != null && savedProgress > 0 && savedProgress < 1) {
      // A percent with no place to go with it: open there rather than at
      // the start, which would then be saved over the real spot.
      _pendingPercentJump = savedProgress;
    }
  }

  /// The file is on the device now, but the offline lists only know records.
  /// An ebook-only book becomes a download record; a book with audio gets a
  /// kept ebook record, so the copy outlives the audio download.
  Future<void> _rememberForOffline(ApiService api) async {
    final downloads = DownloadService();
    if (!downloads.isDownloaded(widget.itemId)) {
      final registered = await downloads.registerEbookDownload(
        api: api,
        itemId: widget.itemId,
        onlyIfNoAudio: true,
      );
      if (registered) return;
    }
    await downloads.keepEbook(api: api, itemId: widget.itemId);
  }

  /// Takes the server's place in the book when it differs from the phone's:
  /// the web reader or another device may have moved on, and a BookOrbit
  /// library refresh carries no ebook position at all, which left the reader
  /// starting over and then saving the start on top of the real spot. A place
  /// this phone hasn't sent yet wins unless the server's ebook place is newer,
  /// and a slow server keeps the phone's.
  Future<void> _pullServerPosition(ApiService api) async {
    if (widget.openAtCfi != null || !mounted) return;
    final lib = context.read<LibraryProvider>();
    if (lib.isOffline) return;
    try {
      final pending =
          (await ProgressSyncService().getPendingEbookProgress())[widget.itemId];
      final server = await api
          .getEbookPosition(widget.itemId)
          .timeout(const Duration(seconds: 6), onTimeout: () {
        debugPrint('[EbookReader] server position check timed out item=${widget.itemId}');
        return null;
      });
      if (!mounted) return;
      final phone = lib.getProgressData(widget.itemId);
      debugPrint('[EbookReader] server spot item=${widget.itemId}: '
          '${server == null ? 'none' : '${server['ebookLocation']} pct=${server['ebookProgress']} updated=${server['ebookUpdatedAt']}'}'
          ' | phone: ${phone?['ebookLocation']} pct=${phone?['ebookProgress']}'
          '${pending == null ? '' : ' | queued: ${pending['loc']} ts=${pending['ts']}'}');
      if (server == null) return;
      if (pending != null) {
        final serverAt = (server['ebookUpdatedAt'] as num?)?.toInt();
        final pendingAt = (pending['ts'] as num?)?.toInt();
        if (serverAt == null || pendingAt == null || pendingAt >= serverAt) return;
        debugPrint('[EbookReader] dropping the queued place for item=${widget.itemId}: '
            'the server moved on after it');
        await ProgressSyncService().dropPendingEbookProgress(widget.itemId);
        if (!mounted) return;
      }
      final loc = server['ebookLocation'] as String?;
      final serverProgress = (server['ebookProgress'] as num?)?.toDouble();
      final local = lib.getProgressData(widget.itemId);
      if (loc == null || !loc.startsWith('epubcfi(')) {
        // Kobo and KOReader leave a percent with no CFI: open there rather
        // than at the phone's older place or the start.
        if (serverProgress == null || serverProgress <= 0 || serverProgress >= 1) return;
        final localProgress = (local?['ebookProgress'] as num?)?.toDouble();
        if (localProgress != null && (localProgress - serverProgress).abs() < 0.005) return;
        debugPrint('[EbookReader] taking the server percent item=${widget.itemId} '
            'pct=$serverProgress (no CFI)');
        _initialCfi = null;
        _progress = serverProgress;
        _pendingPercentJump = serverProgress;
        return;
      }
      if (local?['ebookLocation'] == loc) return;
      final progress = serverProgress ??
          (local?['ebookProgress'] as num?)?.toDouble() ??
          0;
      debugPrint('[EbookReader] taking the server position item=${widget.itemId} '
          '(phone had ${local?['ebookLocation'] == null ? 'none' : 'another'})');
      lib.applyLocalEbookProgress(widget.itemId, location: loc, progress: progress);
      _initialCfi = null;
      _pendingPercentJump = null;
      _loadInitialLocation();
    } catch (e) {
      debugPrint('[EbookReader] server position check failed: $e');
    }
  }

  Future<void> _downloadAndOpen() async {
    try {
      final auth = context.read<AuthProvider>();
      final api = auth.apiService;
      if (api == null) {
        setState(() { _error = 'Not connected to server'; _loading = false; });
        return;
      }
      // Shared persistent cache - reuses a downloaded/previously-opened copy so
      // the book reads offline.
      final playing = AudioPlayerService().isPlaying;
      debugPrint('[EbookReader] open item=${widget.itemId} ext=${ebookExtFromFile(widget.ebookFile)} '
          'cached=${await isEbookCached(widget.itemId, widget.ebookFile)} playing=$playing');
      // Asked while the file downloads, so a slow answer costs no extra wait.
      final serverSpot = _otherAccount ? null : _pullServerPosition(api);
      final file = await NarrationService.instance
          .readerFile(api, widget.itemId, widget.ebookFile, widget.title);
      _narrationLookup = _loadNarration(api, file);
      unawaited(_narrationLookup);
      if (_otherAccount) {
        await _restoreOtherAccountSpot();
      } else {
        unawaited(_rememberForOffline(api));
        await serverSpot;
        // Read while the book wrongly counted as another account's (its
        // account's address changed before downloads followed it): carry on
        // from the spot kept on the phone, which then goes to the server.
        if (_initialCfi == null && _progress <= 0) {
          final spot = await DownloadService().otherAccountReadingSpot(widget.itemId);
          if (spot != null && mounted) {
            debugPrint('[EbookReader] item=${widget.itemId}: carrying on from the place kept on this phone');
            _usePhoneSpot(spot);
          }
        }
      }
      final len = file.existsSync() ? await file.length() : 0;
      final locations = await loadCachedLocations(file);
      debugPrint('[EbookReader] file ready item=${widget.itemId} bytes=$len '
          'locations=${locations == null ? 'none' : 'cached'} path=${file.path}');
      if (mounted) {
        setState(() {
          _cachedFile = file;
          _cachedLocations = locations;
          _loading = false;
        });
        // A page that never says it is there still gets shown.
        Future.delayed(const Duration(seconds: 12), () {
          if (mounted) ReaderFrame.ready(context);
        });
      }
    } catch (e) {
      debugPrint('[EbookReader] Error: $e');
      if (mounted) {
        setState(() { _error = 'Error loading ebook: $e'; _loading = false; });
      }
    }
  }

  DateTime _ebookPushAt = DateTime.fromMillisecondsSinceEpoch(0);
  (String, double)? _ebookPushPending;
  Timer? _ebookPushTimer;
  ApiService? _ebookPushApi;

  Future<void> _restoreOtherAccountSpot() async {
    debugPrint('[EbookReader] item=${widget.itemId} is another account\'s download - '
        'its place stays on this phone');
    final spot = await DownloadService().otherAccountReadingSpot(widget.itemId);
    if (spot == null || !mounted) return;
    _usePhoneSpot(spot);
  }

  void _usePhoneSpot(({String location, double progress}) spot) {
    _progress = spot.progress.clamp(0.0, 1.0);
    if (_initialCfi != null) return;
    if (spot.location.startsWith('epubcfi(')) {
      _initialCfi = spot.location;
    } else if (spot.progress > 0 && spot.progress < 1) {
      _pendingPercentJump = spot.progress;
    }
  }

  void _syncProgress(String cfi, double progress) {
    _readingActiveAt = DateTime.now();
    // Read along and auto scroll move the page on their own; those count.
    if (_readAlongOn || _autoScroll) _holdOpenSpot = false;
    if (_holdOpenSpot) return;
    if (_useNarration && !_readAlongOn) _noteNarrationSpot();
    if (_otherAccount) {
      unawaited(DownloadService().saveOtherAccountReadingSpot(widget.itemId, cfi, progress));
      return;
    }
    final auth = context.read<AuthProvider>();
    final api = auth.apiService;
    if (api == null) return;
    _ebookPushApi = api;
    context.read<LibraryProvider>().applyLocalEbookProgress(
      widget.itemId, location: cfi, progress: progress);
    // Read along turns the pages itself, several times a minute and in
    // bursts while a page settles. One server write every 15s is plenty for
    // that; the latest position wins and whatever is pending goes out when
    // read along stops.
    if (_readAlongOn) {
      _ebookPushPending = (cfi, progress);
      final since = DateTime.now().difference(_ebookPushAt);
      if (since < const Duration(seconds: 15)) {
        _ebookPushTimer ??=
            Timer(const Duration(seconds: 15) - since, _flushEbookPush);
        return;
      }
      _ebookPushPending = null;
    }
    _ebookPushAt = DateTime.now();
    ProgressSyncService().pushEbookProgress(
      api,
      widget.itemId,
      location: cfi,
      progress: progress,
    );
  }

  void _flushEbookPush() {
    _ebookPushTimer?.cancel();
    _ebookPushTimer = null;
    final pending = _ebookPushPending;
    final api = _ebookPushApi;
    if (pending == null || api == null) return;
    _ebookPushPending = null;
    _ebookPushAt = DateTime.now();
    ProgressSyncService().pushEbookProgress(
      api,
      widget.itemId,
      location: pending.$1,
      progress: pending.$2,
    );
  }

  Future<void> _loadAnnotations() async {
    _annotations = await _annotationService.getAnnotations(widget.itemId);
    if (mounted) setState(() {});
  }

  /// BookOrbit keeps highlights too. Opening the book brings them in step
  /// both ways ([pull]); a change made here only needs sending.
  Future<void> _syncHighlights({bool pull = false}) async {
    if (!mounted) return;
    final api = context.read<AuthProvider>().apiService;
    final fileId = widget.ebookFile['ino'] as String?;
    if (api == null || !api.keepsEbookHighlights || fileId == null) return;
    if (!pull) {
      await HighlightSync.instance.push(api, widget.itemId, fileId);
      return;
    }
    final before = List.of(_annotations);
    final changed = await HighlightSync.instance.sync(api, widget.itemId, fileId);
    if (!changed || !mounted) return;
    final after = await _annotationService.getAnnotations(widget.itemId);
    if (!mounted) return;
    _repaintChangedHighlights(before, after);
    setState(() => _annotations = after);
    _updateBookmarkState();
  }

  void _repaintChangedHighlights(List<EbookAnnotation> before, List<EbookAnnotation> after) {
    Map<String, EbookAnnotation> highlights(List<EbookAnnotation> list) =>
        {for (final a in list) if (a.type == AnnotationType.highlight) a.id: a};
    final was = highlights(before);
    final now = highlights(after);
    for (final a in was.values) {
      final b = now[a.id];
      if (b == null || b.color != a.color) _epubController?.removeHighlight(cfi: a.cfi);
    }
    for (final b in now.values) {
      final a = was[b.id];
      final color = b.color;
      if ((a == null || a.color != color) && color != null) _paintHighlight(b.cfi, color);
    }
  }

  /// Draws a highlight on the page. An e-ink panel turns colors into pale
  /// greys, some next to invisible, so there every highlight is one shade that
  /// stands out from the page: dark on a light one, light on a dark one.
  void _paintHighlight(String cfi, HighlightColor color) {
    if (PlayerSettings.einkMode) {
      final darkPage = _resolvePalette(context).bgColor.computeLuminance() < 0.3;
      _epubController?.addHighlight(
        cfi: cfi,
        color: darkPage ? Colors.white : Colors.black,
        opacity: darkPage ? 0.35 : 0.2,
        blend: darkPage ? 'normal' : 'multiply',
      );
      return;
    }
    _epubController?.addHighlight(
      cfi: cfi,
      color: Color(int.parse('FF${color.hex.substring(1)}', radix: 16)),
      opacity: 0.35,
    );
  }

  /// Draws every highlight again, for an e-ink page whose theme just changed.
  void _redrawHighlights() {
    for (final a in _annotations) {
      if (a.type != AnnotationType.highlight || a.color == null) continue;
      _epubController?.removeHighlight(cfi: a.cfi);
      _paintHighlight(a.cfi, a.color!);
    }
  }

  void _restoreHighlights() {
    _epubController?.webViewController?.addJavaScriptHandler(
      handlerName: 'absorbCfiText',
      callback: (args) {
        final cfi = args.isNotEmpty ? '${args[0]}' : '';
        final resolved = args.length > 1 ? '${args[1]}' : '';
        String? stored;
        for (final x in _annotations) {
          if (x.cfi == cfi) {
            stored = x.selectedText;
            break;
          }
        }
        String cut(String? s) {
          final t = (s ?? '').replaceAll(RegExp(r'\s+'), ' ').trim();
          return t.length <= 60 ? t : '${t.substring(0, 60)}...';
        }
        debugPrint('[Highlight] cfi check stored="${cut(stored)}" '
            'resolves="${cut(resolved)}" cfi=$cfi');
      },
    );
    for (final a in _annotations) {
      if (a.type == AnnotationType.highlight && a.color != null) {
        _paintHighlight(a.cfi, a.color!);
        _probeHighlightCfi(a.cfi);
      }
    }
    // The layout is still settling when these first draw (load-rescue and
    // settle re-displays, font apply), and the boxes don't follow the text
    // when it moves - repaint once things calm down.
    Future.delayed(const Duration(milliseconds: 900),
        () { if (mounted) _repaintHighlightMarks(); });
    Future.delayed(const Duration(milliseconds: 2600),
        () { if (mounted) _repaintHighlightMarks(); });
  }

  /// Highlight boxes are computed once when the mark is drawn; a reflow after
  /// that (font swap, re-display) moves the text out from under them, which
  /// painted synced highlights a few lines away from their own text. The marks
  /// keep live DOM ranges, so re-rendering the panes puts every box back.
  void _repaintHighlightMarks() {
    _refreshCurlShot();
    if (!_annotations.any((a) => a.type == AnnotationType.highlight)) return;
    _epubController?.webViewController?.evaluateJavascript(source: '''
      try {
        requestAnimationFrame(function(){
          try {
            rendition.manager.views.forEach(function(v){
              try { if (v && v.pane) v.pane.render(); } catch(e){}
            });
          } catch(e){}
        });
      } catch(e){}
    ''');
  }

  /// Debug probe: resolve a stored highlight cfi against this device's copy of
  /// the epub (book.getRange works off the archive, no rendering involved) and
  /// log the text it lands on, so cross-device drift shows up in the log.
  void _probeHighlightCfi(String cfi) {
    final esc = jsonEncode(cfi);
    _epubController?.webViewController?.evaluateJavascript(source: '''
      try {
        book.getRange($esc).then(function(r){
          window.flutter_inappwebview.callHandler('absorbCfiText', $esc, r ? r.toString() : '(null range)');
        }).catch(function(e){
          window.flutter_inappwebview.callHandler('absorbCfiText', $esc, '(error: ' + e + ')');
        });
      } catch(e) {
        try { window.flutter_inappwebview.callHandler('absorbCfiText', $esc, '(error: ' + e + ')'); } catch(_){}
      }
    ''');
  }

  void _setupPageInfoHandler() {
    _epubController?.webViewController?.addJavaScriptHandler(
      handlerName: 'pageInfo',
      callback: (args) {
        if (!mounted || args.isEmpty) return;
        final data = args[0] as Map<String, dynamic>?;
        if (data == null) return;
        final page = data['page'] as int? ?? 0;
        final total = data['total'] as int? ?? 0;
        final href = data['href'] as String? ?? '';
        // Resolve the current section to its chapter title; keep the last one
        // if this section isn't in the TOC.
        final chapter = href.isNotEmpty
            ? (_chapterForHref(href) ?? _currentChapterTitle)
            : _currentChapterTitle;
        // Brief total=0 reports happen at chapter handoffs; keep the last
        // valid count visible rather than blanking the indicator.
        if (total == 0 && _chapterPageTotal > 0) return;
        if (page != _chapterPage ||
            total != _chapterPageTotal ||
            chapter != _currentChapterTitle) {
          setState(() {
            _chapterPage = page;
            _chapterPageTotal = total;
            _currentChapterTitle = chapter;
          });
        }
      },
    );
    _epubController?.webViewController?.evaluateJavascript(
      source: '''
        (function() {
          rendition.on('relocated', function(location) {
            var info = (typeof readerPageInfo === 'function') ? readerPageInfo() : null;
            if (!info && location && location.start && location.start.displayed) {
              info = {
                page: location.start.displayed.page,
                total: location.start.displayed.total,
                href: location.start.href || ''
              };
            }
            if (info) window.flutter_inappwebview.callHandler('pageInfo', info);
          });
        })();
      ''',
    );
  }

  Future<void> _addHighlight(HighlightColor color) async {
    if (_selectionCfi == null || _selectionText == null) return;
    final annotation = await _annotationService.addHighlight(
      itemId: widget.itemId,
      cfi: _selectionCfi!,
      selectedText: _selectionText!,
      color: color,
      chapter: _currentChapterTitle,
    );
    _paintHighlight(annotation.cfi, color);
    _annotations.insert(0, annotation);
    if (mounted) _dismissSelection();
    unawaited(_syncHighlights());
  }

  /// [onThisPage] is for a highlight tapped in the book: the reader is sitting
  /// in its chapter, so an older highlight with no recorded chapter can borrow
  /// the current one. From the list it would be a guess, so it stays blank.
  Future<void> _shareHighlight(EbookAnnotation annotation,
      {bool onThisPage = false}) async {
    final text = annotation.selectedText ?? '';
    if (text.isEmpty) return;
    await showQuoteShareSheet(
      context,
      itemId: widget.itemId,
      quote: text,
      bookTitle: widget.title,
      author: _audioAuthor.isEmpty ? null : _audioAuthor,
      chapter: annotation.chapter ?? (onThisPage ? _currentChapterTitle : null),
    );
  }

  Future<void> _removeHighlight(EbookAnnotation annotation) async {
    _epubController?.removeHighlight(cfi: annotation.cfi);
    await _annotationService.delete(
      itemId: widget.itemId,
      annotationId: annotation.id,
    );
    _annotations.removeWhere((a) => a.id == annotation.id);
    if (mounted) setState(() {});
    unawaited(_syncHighlights());
  }

  Future<void> _changeHighlightColor(
      EbookAnnotation annotation, HighlightColor color) async {
    if (annotation.color == color) return;
    await _annotationService.updateColor(
      itemId: widget.itemId,
      annotationId: annotation.id,
      color: color,
    );
    annotation.color = color;
    _epubController?.removeHighlight(cfi: annotation.cfi);
    _paintHighlight(annotation.cfi, color);
    if (mounted) setState(() {});
    unawaited(_syncHighlights());
  }

  /// A highlight tapped on the page: cancel the pending page turn and open
  /// its menu. Transient flash highlights (find/search jumps) have no stored
  /// annotation, so they fall through to the normal tap.
  void _onHighlightTapped(String cfiRange) {
    debugPrint('[Highlight] markClicked cfi=$cfiRange');
    EbookAnnotation? match;
    for (final a in _annotations) {
      if (a.type == AnnotationType.highlight && a.cfi == cfiRange) {
        match = a;
        break;
      }
    }
    if (match == null) {
      final stored = _annotations
          .where((a) => a.type == AnnotationType.highlight)
          .map((a) => a.cfi)
          .toList();
      debugPrint('[Highlight] no stored annotation for tapped cfi '
          '(${stored.length} stored${stored.length <= 8 ? ': ${stored.join(' | ')}' : ''}) '
          '- treating as normal tap');
      return;
    }
    // epub.js dispatches the mark's click emitter on both touchstart and
    // click, so one tap arrives here twice - keep the page turn cancelled
    // but only open the menu once.
    final now = DateTime.now();
    final last = _highlightTapAt;
    _highlightTapAt = now;
    _pendingTapAction?.cancel();
    _tapRun++;
    if (_highlightMenuOpen || (last != null && now.difference(last).inMilliseconds < 600)) {
      debugPrint('[Highlight] duplicate markClicked ignored');
      return;
    }
    debugPrint('[Highlight] opening menu for annotation ${match.id}');
    _highlightMenuOpen = true;
    _showHighlightMenu(match).whenComplete(() => _highlightMenuOpen = false);
  }

  Future<void> _showHighlightMenu(EbookAnnotation annotation) async {
    final l = AppLocalizations.of(context)!;
    await showAppSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) {
        final cs = Theme.of(ctx).colorScheme;
        final tt = Theme.of(ctx).textTheme;
        return SafeArea(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 14),
              child: Text('"${annotation.selectedText ?? ''}"',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: tt.bodyMedium?.copyWith(
                      color: cs.onSurfaceVariant, fontStyle: FontStyle.italic)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final c in HighlightColor.values)
                    RemoteTap(radius: 999, 
                      onTap: () {
                        Navigator.pop(ctx);
                        _changeHighlightColor(annotation, c);
                      },
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: Color(
                              int.parse('FF${c.hex.substring(1)}', radix: 16)),
                          shape: BoxShape.circle,
                          border: annotation.color == c
                              ? Border.all(color: cs.onSurface, width: 2.5)
                              : null,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: Icon(Icons.edit_note_rounded, color: cs.onSurfaceVariant),
              title: Text(
                  annotation.note?.isNotEmpty == true ? l.editNote : l.newNote),
              onTap: () {
                Navigator.pop(ctx);
                _addNoteToAnnotation(annotation);
              },
            ),
            ListTile(
              leading: Icon(Icons.ios_share_rounded, color: cs.onSurfaceVariant),
              title: Text(l.quoteShareAction),
              onTap: () {
                Navigator.pop(ctx);
                _shareHighlight(annotation, onThisPage: true);
              },
            ),
            // A narrated book plays from the highlight outright, the same
            // button the selection toolbar shows; the search is for books
            // whose audio has to be matched to the text first.
            ListTile(
              leading: Icon(
                  _useNarration ? Icons.play_arrow_rounded : Icons.headphones_rounded,
                  color: cs.onSurfaceVariant),
              title: Text(_useNarration ? l.narrationPlayFromHere : l.findInAudiobook),
              onTap: () {
                Navigator.pop(ctx);
                _findInAudiobookFromSelection(
                  cfiOverride: annotation.cfi,
                  textOverride: annotation.selectedText ?? '',
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.delete_outline_rounded, color: cs.error),
              title: Text(l.remove, style: TextStyle(color: cs.error)),
              onTap: () {
                Navigator.pop(ctx);
                _removeHighlight(annotation);
              },
            ),
            const SizedBox(height: 8),
          ]),
        );
      },
    );
  }

  Future<void> _toggleBookmark() async {
    final cfi = _currentCfi;
    if (cfi == null) return;

    if (_hasBookmarkAtCurrent) {
      // Remove existing bookmark at this location
      final existing = _annotations.where(
        (a) => a.type == AnnotationType.bookmark && a.cfi == cfi,
      ).toList();
      for (final bm in existing) {
        await _annotationService.delete(
          itemId: widget.itemId,
          annotationId: bm.id,
        );
        _annotations.removeWhere((a) => a.id == bm.id);
      }
    } else {
      final annotation = await _annotationService.addBookmark(
        itemId: widget.itemId,
        cfi: cfi,
        chapter: _currentChapterTitle,
      );
      _annotations.insert(0, annotation);
    }
    _updateBookmarkState();
    if (mounted) setState(() {});
  }

  void _updateBookmarkState() {
    final cfi = _currentCfi;
    _hasBookmarkAtCurrent = cfi != null &&
        _annotations.any((a) => a.type == AnnotationType.bookmark && a.cfi == cfi);
  }

  void _clearSelection() {
    _selectionText = null;
    _selectionCfi = null;
    _selectionRect = null;
  }

  /// Clears both our toolbar state and the WebView's native selection. The
  /// plugin's JS blocks page-turn taps while a selection is active, so leaving
  /// the native selection behind locks the user on the page.
  void _dismissSelection() {
    _epubController?.clearSelection();
    setState(() => _clearSelection());
  }

  void _copySelection() {
    if (_selectionText == null) return;
    Clipboard.setData(ClipboardData(text: _selectionText!));
    _dismissSelection();
    showOverlayToast(context, AppLocalizations.of(context)!.readerCopied,
        icon: Icons.content_copy_rounded);
  }

  void _searchSelection() {
    if (_selectionText == null) return;
    final query = Uri.encodeComponent(_selectionText!.trim());
    launchUrl(Uri.parse('https://www.google.com/search?q=$query'), mode: LaunchMode.externalApplication);
    _dismissSelection();
  }

  Future<void> _defineSelection() async {
    if (_selectionText == null) return;
    // Strip surrounding punctuation so selecting "dragon," still looks up
    // "dragon"; multi-word selections look up their first word.
    final word = _selectionText!
        .trim()
        .split(RegExp(r'\s+'))
        .first
        .replaceAll(RegExp(r'''^[^\w'-]+|[^\w'-]+$'''), '');
    final cfi = _selectionCfi;
    final sentence = word.isEmpty || cfi == null ? null : await _sentenceAt(cfi);
    if (!mounted) return;
    _dismissSelection();
    if (word.isEmpty) return;
    await defineWord(context, word,
        source: WordSource(sentence: sentence, itemId: widget.itemId, bookTitle: widget.title));
  }

  /// The sentence a selection sits in, or null when the page can't say.
  Future<String?> _sentenceAt(String cfi) async {
    try {
      final raw = await _epubController?.webViewController?.evaluateJavascript(source: '''
        (function(cfi){
          try {
            var r = rendition.getRange(cfi);
            if (!r) return null;
            var n = r.startContainer, el = n.nodeType === 1 ? n : n.parentElement;
            var block = el.closest('p,li,blockquote,dd,dt,td,h1,h2,h3,h4,h5,h6,div') || el;
            var before = r.cloneRange();
            before.selectNodeContents(block);
            before.setEnd(r.startContainer, r.startOffset);
            var at = before.toString().length, from = Math.max(0, at - 800);
            return JSON.stringify({text: block.textContent.slice(from, at + 800), at: at - from});
          } catch (e) { return null; }
        })(${jsonEncode(cfi)})
      ''').timeout(const Duration(milliseconds: 600));
      if (raw is! String) return null;
      final found = jsonDecode(raw) as Map;
      return SavedWords.sentenceAround(found['text'] as String, (found['at'] as num).toInt());
    } catch (e) {
      debugPrint('[Words] no sentence for the selection: $e');
      return null;
    }
  }

  void _translateSelection() {
    final text = _selectionText;
    if (text == null) return;
    _dismissSelection();
    TranslateService.translate(text);
  }

  void _onSelection(String text, String cfi, Rect selRect, Rect vRect) {
    if (text.trim().isEmpty) return;
    setState(() {
      _selectionText = text;
      _selectionCfi = cfi;
      _selectionRect = selRect;
    });
  }

  Future<void> _removeBookmarkAnnotation(EbookAnnotation bm) async {
    await _annotationService.delete(itemId: widget.itemId, annotationId: bm.id);
    _annotations.removeWhere((a) => a.id == bm.id);
    _updateBookmarkState();
    if (mounted) setState(() {});
  }

  /// A TV's stand-ins for the Notes list's long-press (edit the note) and
  /// swipe (delete), which a remote can't do. Deleting asks first, since a
  /// stray OK is easy on a remote.
  Widget _tvNoteActions(BuildContext sheet, EbookAnnotation a, Future<void> Function() remove) {
    final l = AppLocalizations.of(sheet)!;
    final cs = Theme.of(sheet).colorScheme;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      IconButton(
        icon: const Icon(Icons.edit_note_rounded),
        tooltip: l.editNote,
        color: cs.onSurfaceVariant,
        onPressed: () => _addNoteToAnnotation(a),
      ),
      IconButton(
        icon: const Icon(Icons.delete_outline_rounded),
        tooltip: l.delete,
        color: cs.onSurfaceVariant,
        onPressed: () async {
          final yes = await showDialog<bool>(
            context: sheet,
            builder: (ctx) => AlertDialog(
              title: Text(l.delete),
              actions: [
                TextButton(autofocus: true, onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
                TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.delete)),
              ],
            ),
          );
          if (yes != true || !sheet.mounted) return;
          // The list in the sheet doesn't redraw for this; reopening shows it gone.
          Navigator.pop(sheet);
          await remove();
        },
      ),
    ]);
  }

  Future<void> _addNoteToAnnotation(EbookAnnotation annotation) async {
    final controller = TextEditingController(text: annotation.note ?? '');
    final l = AppLocalizations.of(context)!;
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(children: [
          Expanded(child: Text(l.readerNoteTitle)),
          if ((annotation.selectedText ?? '').isNotEmpty && !AppPlatform.isTv)
            IconButton(
              icon: const Icon(Icons.ios_share_rounded),
              tooltip: l.quoteShareTitle,
              onPressed: () {
                Navigator.pop(ctx);
                _shareHighlight(annotation, onThisPage: true);
              },
            ),
        ]),
        content: RemoteTextField(
          controller: controller,
          maxLines: 5,
          autofocus: true,
          decoration: InputDecoration(
            hintText: l.readerNoteHint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text),
            child: Text(l.save),
          ),
        ],
      ),
    );
    if (result != null) {
      await _annotationService.updateNote(
        itemId: widget.itemId,
        annotationId: annotation.id,
        note: result.isEmpty ? null : result,
      );
      annotation.note = result.isEmpty ? null : result;
      if (mounted) setState(() {});
      unawaited(_syncHighlights());
    }
  }

  void _navigateToChapter(String href) {
    _userMoved('chapter');
    final escaped = href.replaceAll("'", "\\'");
    _epubController?.webViewController?.evaluateJavascript(
      source: '''
        (function() {
          rendition.display('$escaped').then(function(section) {
            rendition.resize();
            // RTL books land on the wrong page after a chapter jump: epub.js resets
            // the scroll to 0 and only repositions right-to-left content when the
            // target carries an in-chapter anchor, which a bare chapter href does
            // not. Re-run epub.js's own RTL placement (scroll the target section's
            // view to offset+width, which resolves to its first/rightmost page)
            // against the section we actually navigated to. find(section) is used
            // rather than the last view because the continuous manager appends the
            // next chapter during display. Gated to RTL so left-to-right books are
            // untouched; epub.js's post-display location report picks up the
            // corrected scroll, so we don't fire our own.
            try {
              var mgr = rendition.manager;
              if (section && mgr && rendition.settings
                  && rendition.settings.direction === 'rtl'
                  && mgr.layout && mgr.layout.name !== 'pre-paginated') {
                var view = mgr.views.find(section);
                if (view) {
                  var off = view.offset();
                  mgr.scrollTo(off.left + view.width(), off.top, true);
                }
              }
            } catch (e) {}
          });
        })();
      ''',
    );
  }

  List<EpubChapter> _flattenChapters(List<EpubChapter> chapters) {
    final flat = <EpubChapter>[];
    for (final ch in chapters) {
      flat.add(ch);
      if (ch.subitems.isNotEmpty) {
        flat.addAll(_flattenChapters(ch.subitems));
      }
    }
    return flat;
  }

  void _showChapterList() {
    final cs = Theme.of(context).colorScheme;
    // The list opens with the current chapter second from the top. Rows are
    // held to one height so that spot can be worked out before they exist.
    const rowHeight = 48.0;
    final current = _currentChapterTitle == null
        ? -1
        : _chapters.indexWhere((c) => c.title.trim() == _currentChapterTitle);
    final scroll = ScrollController();
    // Placed once the list has its size, so a short book is not scrolled
    // past its end.
    void place(int triesLeft) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!scroll.hasClients) {
          if (triesLeft > 0) place(triesLeft - 1);
          return;
        }
        final target = max(0, current - 1) * rowHeight;
        scroll.jumpTo(min(target, scroll.position.maxScrollExtent));
      });
    }

    if (current > 1) place(3);
    showAdaptiveActionMenu(
      context: context,
      backgroundColor: cs.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      desktopScrollWrap: false,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(AppLocalizations.of(ctx)!.readerChapters, style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: cs.onSurface)),
            ),
            Flexible(
              child: ListView.builder(
                controller: scroll,
                shrinkWrap: true,
                itemExtent: rowHeight,
                itemCount: _chapters.length,
                itemBuilder: (ctx, i) {
                  final ch = _chapters[i];
                  return ListTile(
                    title: Text(ch.title.trim(), maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: cs.onSurface,
                            fontWeight: i == current ? FontWeight.w600 : null)),
                    dense: true,
                    selected: i == current,
                    selectedTileColor: cs.primary.withValues(alpha: Tints.soft),
                    onTap: () {
                      Navigator.pop(ctx);
                      _navigateToChapter(ch.href);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ).whenComplete(scroll.dispose);
  }

  void _showSettingsSheet() {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    // Live preview for the side-margin slider so the WebView only re-paginates
    // when the drag ends, not on every step.
    int hPreview = _marginH;
    var paraPreview = _paragraphSpacing;
    Widget section(String title) => Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 8),
          child: Text(title, style: tt.labelLarge?.copyWith(color: cs.primary, fontWeight: FontWeight.w600)),
        );
    var sheetRaMode = LyricsService.instance.readAlongMode;
    var sheetRaStyle = LyricsService.instance.readAlongStyle;
    var sheetRaColor = LyricsService.instance.readAlongColor;
    // Half the screen is left to the page, clear of the controls, so a change
    // shows as it is made.
    if (!AppPlatform.isTv) setState(() => _showControls = false);
    showAdaptiveActionMenu(
      context: context,
      barrierColor: Colors.transparent,
      backgroundColor: cs.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      desktopScrollWrap: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final l = AppLocalizations.of(ctx)!;
          // DraggableScrollableSheet wires the inner scroll to the sheet so a
          // downward drag past the minimum dismisses it - a bare
          // SingleChildScrollView swallowed the drag and only the back button
          // could close the sheet.
          return SafeArea(
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: AppPlatform.isTv ? 0.85 : 0.55,
            minChildSize: 0.3,
            maxChildSize: 0.95,
            snap: true,
            snapSizes: const [0.55],
            // A sideways swipe anywhere in the sheet flips to the next tab,
            // like turning a page. Outside the scroll view so the blank
            // space under a short tab counts too.
            builder: (ctx, scrollCtrl) => GestureDetector(
            behavior: HitTestBehavior.translucent,
            onHorizontalDragStart: (_) => _settingsSwipe = 0,
            onHorizontalDragUpdate: (d) => _settingsSwipe += d.delta.dx,
            onHorizontalDragEnd: (d) => _settingsSwiped(d, setSheetState),
            child: SingleChildScrollView(
            controller: scrollCtrl,
            child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 32, height: 4,
                    decoration: BoxDecoration(
                      color: cs.onSurface.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(l.readerSettings, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<int>(
                    segments: [
                      ButtonSegment(value: 0, label: Text(l.readerSectionText)),
                      ButtonSegment(value: 1, label: Text(l.readerSectionPage)),
                      ButtonSegment(value: 2, label: Text(l.readerSectionReading)),
                      ButtonSegment(value: 3, label: Text(l.readerSectionScreen)),
                    ],
                    selected: {_settingsTab},
                    showSelectedIcon: false,
                    onSelectionChanged: (s) => _showSettingsTab(s.first, setSheetState),
                  ),
                ),
                const SizedBox(height: 4),
                _settingsTabSwitcher(
                  Column(
                    key: ValueKey(_settingsTab),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                if (_settingsTab == 0) ...[
                // Font — opens a picker with built-in + downloadable fonts.
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () async {
                    await _showFontSheet();
                    setSheetState(() {});
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(children: [
                      Icon(Icons.font_download_outlined, size: 20, color: cs.onSurfaceVariant),
                      const SizedBox(width: 12),
                      Text(l.readerFont, style: tt.bodyMedium),
                      const Spacer(),
                      Text(_font.label,
                          style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                      const SizedBox(width: 4),
                      Icon(Icons.chevron_right_rounded, size: 20, color: cs.onSurfaceVariant),
                    ]),
                  ),
                ),
                const SizedBox(height: 4),

                // Font size
                Row(children: [
                  Icon(Icons.text_fields_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(l.readerFontSize, style: tt.bodyMedium),
                  const Spacer(),
                  IconButton(
                    icon: Icon(Icons.remove_rounded, size: 20, color: cs.onSurfaceVariant),
                    onPressed: _fontSize > 10 ? () {
                      setSheetState(() {});
                      _updateFontSize(_fontSize - 1);
                    } : null,
                  ),
                  Text('$_fontSize', style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                  IconButton(
                    icon: Icon(Icons.add_rounded, size: 20, color: cs.onSurfaceVariant),
                    onPressed: _fontSize < 32 ? () {
                      setSheetState(() {});
                      _updateFontSize(_fontSize + 1);
                    } : null,
                  ),
                ]),
                const SizedBox(height: 8),

                // Line height
                Row(children: [
                  Icon(Icons.format_line_spacing_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(l.readerLineSpacing, style: tt.bodyMedium),
                  const Spacer(),
                  Text(_lineHeight.toStringAsFixed(1), style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                ]),
                Slider(
                  value: _lineHeight,
                  min: 1.0,
                  max: 2.5,
                  divisions: 15,
                  onChanged: (v) {
                    setSheetState(() {});
                    _updateLineHeight(double.parse(v.toStringAsFixed(1)));
                  },
                ),
                const SizedBox(height: 8),

                // Paragraph spacing; all the way left keeps the book's own.
                Row(children: [
                  Icon(Icons.segment_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(l.readerParagraphSpacing, style: tt.bodyMedium),
                  const Spacer(),
                  Text(paraPreview < 0 ? l.readerParagraphSpacingBook : _emLabel(paraPreview),
                      style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                ]),
                Slider(
                  value: paraPreview < 0 ? -0.25 : paraPreview,
                  min: -0.25,
                  max: 2.0,
                  divisions: 9,
                  onChanged: (v) => setSheetState(() => paraPreview = v < 0 ? -1 : v),
                  onChangeEnd: (v) => _updateParagraphSpacing(v < 0 ? -1 : v),
                ),
                const SizedBox(height: 8),

                // Text alignment
                Row(children: [
                  Icon(Icons.format_align_left_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(l.readerTextAlignment, style: tt.bodyMedium),
                  const Spacer(),
                  SegmentedButton<bool>(
                    showSelectedIcon: false,
                    style: const ButtonStyle(visualDensity: VisualDensity.compact),
                    segments: [
                      ButtonSegment(value: false, label: Text(l.readerAlignJustified)),
                      ButtonSegment(value: true, label: Text(l.readerAlignLeft)),
                    ],
                    selected: {_alignLeft},
                    onSelectionChanged: (sel) {
                      setSheetState(() {});
                      _updateAlignLeft(sel.first);
                    },
                  ),
                ]),
                const SizedBox(height: 8),

                // Theme (background + text colors)
                Row(children: [
                  Icon(Icons.palette_outlined, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(l.readerTheme, style: tt.bodyMedium),
                ]),
                const SizedBox(height: 10),
                Row(
                  children: [
                    for (final p in _kReaderPalettes) ...[
                      _themeSwatch(
                        p,
                        (_themeId.isEmpty ? _resolvePalette(context).id : _themeId) == p.id,
                        () { setSheetState(() {}); _updateReaderTheme(p.id); },
                        cs,
                      ),
                      const SizedBox(width: 12),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                ],

                if (_settingsTab == 1) ...[
                const SizedBox(height: 8),
                // Side margins (left + right)
                Row(children: [
                  Icon(Icons.padding_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(l.readerSideMargins, style: tt.bodyMedium),
                  const Spacer(),
                  Text('${hPreview}px', style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                ]),
                Slider(
                  value: hPreview.toDouble(),
                  min: 0,
                  max: 64,
                  divisions: 16,
                  onChanged: (v) => setSheetState(() => hPreview = v.round()),
                  onChangeEnd: (v) => _updateMarginH(v.round()),
                ),
                const SizedBox(height: 4),

                // Top & bottom margins
                Row(children: [
                  Icon(Icons.vertical_align_center_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(l.readerTopBottom, style: tt.bodyMedium),
                  const Spacer(),
                  Text('${_marginV}px', style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                ]),
                Slider(
                  value: _marginV.toDouble(),
                  min: 0,
                  max: 64,
                  divisions: 16,
                  onChanged: (v) {
                    setSheetState(() {});
                    _updateMarginV(v.round());
                  },
                ),
                const SizedBox(height: 12),

                if (!AppPlatform.isTv)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.readerScrollMode, style: tt.bodyMedium),
                  subtitle: Text(l.readerScrollModeHint,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  value: _scroll,
                  onChanged: (v) {
                    setSheetState(() {});
                    _updateScroll(v);
                  },
                ),
                ],

                if (_settingsTab == 2) ...[
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.readerSentenceMode, style: tt.bodyMedium),
                  subtitle: Text(l.readerSentenceModeHint,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  value: _sentenceMode,
                  onChanged: (v) {
                    setSheetState(() {});
                    _updateSentenceMode(v);
                  },
                ),
                if (_sentenceMode) ...[
                  Row(children: [
                    Icon(Icons.short_text_rounded, size: 20, color: cs.onSurfaceVariant),
                    const SizedBox(width: 12),
                    Text(l.readerSentencesAtATime, style: tt.bodyMedium),
                  ]),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<int>(
                      segments: const [
                        ButtonSegment(value: 1, label: Text('1')),
                        ButtonSegment(value: 2, label: Text('2')),
                        ButtonSegment(value: 3, label: Text('3')),
                        ButtonSegment(value: 5, label: Text('5')),
                      ],
                      selected: {_sentencesAtATime},
                      showSelectedIcon: false,
                      onSelectionChanged: (s) {
                        setSheetState(() {});
                        _updateSentencesAtATime(s.first);
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(children: [
                    Icon(Icons.animation_rounded, size: 20, color: cs.onSurfaceVariant),
                    const SizedBox(width: 12),
                    Text(l.readerSentenceTransition, style: tt.bodyMedium),
                  ]),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final style in const ['none', 'fade', 'slide', 'burst'])
                        ChoiceChip(
                          label: Text(switch (style) {
                            'fade' => l.readerSentenceTransitionFade,
                            'slide' => l.readerPageTurnSlide,
                            'burst' => l.readerSentenceTransitionBurst,
                            _ => l.readerPageTurnNone,
                          }),
                          selected: _sentenceTransition == style,
                          onSelected: (_) {
                            setSheetState(() {});
                            _updateSentenceTransition(style);
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Narration moves the sentences while reading along.
                  if (!_readAlongOn) ...[
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l.readerSentenceAutoAdvance, style: tt.bodyMedium),
                      value: _sentenceAuto,
                      onChanged: (v) {
                        setSheetState(() {});
                        _setSentenceAuto(v);
                      },
                    ),
                    Row(children: [
                      Icon(Icons.speed_rounded, size: 20, color: cs.onSurfaceVariant),
                      const SizedBox(width: 12),
                      Text(l.readerSentenceSpeed, style: tt.bodyMedium),
                      const Spacer(),
                      Text(l.readerSentenceWpmValue(_sentenceWpm),
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    ]),
                    Slider(
                      value: _sentenceWpm.toDouble(),
                      min: 100,
                      max: 600,
                      divisions: 20,
                      onChanged: (v) {
                        setSheetState(() {});
                        _updateSentenceWpm(v.round());
                      },
                    ),
                  ],
                  const SizedBox(height: 12),
                ],
                ],

                if (_settingsTab == 1) ...[
                // Page layout — Auto shows two pages on wide screens (tablets).
                Row(children: [
                  Icon(Icons.auto_stories_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(l.readerPageLayout, style: tt.bodyMedium),
                ]),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<int>(
                    segments: [
                      ButtonSegment(value: 0, label: Text(l.readerLayoutAuto)),
                      ButtonSegment(value: 1, label: Text(l.readerLayoutSingle)),
                      ButtonSegment(value: 2, label: Text(l.readerLayoutTwoPage)),
                    ],
                    selected: {_spreadModes.indexOf(_spread)},
                    showSelectedIcon: false,
                    // Pages side by side don't apply to a scrolling book.
                    onSelectionChanged: _scroll
                        ? null
                        : (s) {
                            setSheetState(() {});
                            _updateSpread(s.first);
                          },
                  ),
                ),
                const SizedBox(height: 12),
                Row(children: [
                  Icon(Icons.swipe_left_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(l.readerPageTurn, style: tt.bodyMedium),
                ]),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final style in _drawnTurns ? const ['none', 'slide', ...kDrawnTurnStyles] : const ['none', 'slide'])
                      ChoiceChip(
                        label: Text(_turnStyleLabel(l, style)),
                        selected: _turnStyle == style,
                        showCheckmark: false,
                        // A scrolling book has no pages to turn.
                        onSelected: _scroll
                            ? null
                            : (_) {
                                setSheetState(() {});
                                _updateTurnStyle(style);
                              },
                      ),
                  ],
                ),
                if (_turnInputChoice) ...[
                  const SizedBox(height: 12),
                  Row(children: [
                    Icon(Icons.touch_app_outlined, size: 20, color: cs.onSurfaceVariant),
                    const SizedBox(width: 12),
                    Text(l.readerTurnInput, style: tt.bodyMedium),
                  ]),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final (input, label) in [
                        ('both', l.readerTurnInputBoth),
                        ('tap', l.readerTurnInputTap),
                        ('swipe', l.readerTurnInputSwipe),
                      ])
                        ChoiceChip(
                          label: Text(label),
                          selected: _turnInput == input,
                          showCheckmark: false,
                          onSelected: _scroll
                              ? null
                              : (_) {
                                  setSheetState(() {});
                                  _updateTurnInput(input);
                                },
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 4),
                // No taps on a TV, so no tap zones.
                if (!AppPlatform.isTv)
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  // A scrolling book shows the controls on any tap.
                  onTap: _scroll
                      ? null
                      : () {
                          Navigator.pop(ctx);
                          _editTapZones();
                        },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(children: [
                      Icon(Icons.touch_app_outlined, size: 20, color: cs.onSurfaceVariant),
                      const SizedBox(width: 12),
                      Text(l.readerTapZones,
                          style: tt.bodyMedium?.copyWith(
                              color: _scroll ? cs.onSurface.withValues(alpha: 0.38) : null)),
                      const Spacer(),
                      Icon(Icons.chevron_right_rounded, size: 20, color: cs.onSurfaceVariant),
                    ]),
                  ),
                ),

                ],

                if (_settingsTab == 3) ...[
                section(l.readerSectionTopBar),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.readerPinTopBar, style: tt.bodyMedium),
                  subtitle: Text(l.readerPinTopBarHint,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  value: _pinTop,
                  onChanged: (v) {
                    setSheetState(() {});
                    _updatePinTop(v);
                  },
                ),
                Row(children: [
                  Icon(Icons.linear_scale_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(l.readerTopBarProgress, style: tt.bodyMedium),
                ]),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<String>(
                    segments: [
                      ButtonSegment(value: 'book', label: Text(l.readerTopBarProgressBook)),
                      ButtonSegment(value: 'chapter', label: Text(l.readerTopBarProgressChapter)),
                      ButtonSegment(value: 'both', label: Text(l.readerTopBarProgressBoth)),
                    ],
                    selected: {_topBarProgress},
                    showSelectedIcon: false,
                    onSelectionChanged: (s) {
                      setSheetState(() {});
                      _updateTopBarProgress(s.first);
                    },
                  ),
                ),
                const SizedBox(height: 4),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.readerKeepAwake, style: tt.bodyMedium),
                  subtitle: Text(l.readerKeepAwakeHint,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  value: _keepAwake,
                  onChanged: (v) {
                    setSheetState(() {});
                    _updateKeepAwake(v);
                  },
                ),
                const SizedBox(height: 8),

                const SizedBox(height: 8),
                Row(children: [
                  Icon(Icons.timer_outlined, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(l.readerHideControls, style: tt.bodyMedium),
                ]),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<int>(
                    segments: [
                      ButtonSegment(value: 0, label: Text(l.readerHideControlsNever)),
                      for (final secs in const [3, 5, 10])
                        ButtonSegment(value: secs, label: Text(l.readerHideControlsAfter(secs))),
                    ],
                    selected: {_controlsHideAfter},
                    showSelectedIcon: false,
                    onSelectionChanged: (sel) {
                      setSheetState(() {});
                      _updateControlsHideAfter(sel.first);
                    },
                  ),
                ),
                const SizedBox(height: 8),

                section(l.readerSectionControls),

                // Volume keys turn pages (normal: up = previous, down = next)
                Row(children: [
                  Icon(Icons.swap_vert_rounded, size: 20, color: cs.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Expanded(child: Text(l.readerVolumeNav, style: tt.bodyMedium)),
                ]),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(value: 'off', label: Text(l.readerVolumeNavOff)),
                      ButtonSegment(value: 'normal', label: Text(l.readerVolumeNavNormal)),
                      ButtonSegment(value: 'mirrored', label: Text(l.readerVolumeNavMirrored)),
                    ],
                    selected: {_volumeNavMode},
                    onSelectionChanged: (sel) {
                      final v = sel.first;
                      setSheetState(() {});
                      setState(() => _volumeNavMode = v);
                      PlayerSettings.setEreaderVolumeNav(v);
                    },
                    style: const ButtonStyle(visualDensity: VisualDensity.compact),
                  ),
                ),
                if (_volumeNavMode != 'off')
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l.readerVolumeNavWhilePlaying, style: tt.bodyMedium),
                    value: _volumeNavWhilePlaying,
                    onChanged: (v) {
                      setSheetState(() {});
                      setState(() => _volumeNavWhilePlaying = v);
                      PlayerSettings.setEreaderVolumeNavWhilePlaying(v);
                    },
                  ),
                if (_translators.isNotEmpty)
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () async {
                      await _showTranslatorSheet();
                      setSheetState(() {});
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(children: [
                        Icon(Icons.translate_rounded, size: 20, color: cs.onSurfaceVariant),
                        const SizedBox(width: 12),
                        Text(l.readerTranslateWith, style: tt.bodyMedium),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(TranslateService.pick(_translators, _translateWith).label,
                              textAlign: TextAlign.end,
                              overflow: TextOverflow.ellipsis,
                              style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                        ),
                        const SizedBox(width: 4),
                        Icon(Icons.chevron_right_rounded, size: 20, color: cs.onSurfaceVariant),
                      ]),
                    ),
                  ),

                ],

                // Read along, mirrored from the transcription settings so the
                // reader can change them without leaving the book.
                if (_settingsTab == 2 && (_transcriptionOn || _useNarration)) ...[
                  section(l.readAlong),
                  // E-ink always follows by sentence, and an EPUB's own
                  // narration is timed by the sentence, so the choice is hidden.
                  if (!PlayerSettings.einkMode && !_useNarration) ...[
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<String>(
                        segments: [
                          ButtonSegment(value: 'word', label: Text(l.readAlongFollowWord)),
                          ButtonSegment(value: 'sentence', label: Text(l.readAlongFollowSentence)),
                        ],
                        selected: {sheetRaMode},
                        showSelectedIcon: false,
                        onSelectionChanged: (sel) async {
                          setSheetState(() => sheetRaMode = sel.first);
                          await PlayerSettings.setReadAlongMode(sel.first);
                          await LyricsService.instance.reloadDisplayPrefs();
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  // E-ink underlines the sentence whatever the look.
                  if (!PlayerSettings.einkMode) ...[
                    Wrap(spacing: 8, runSpacing: 8, children: [
                      for (final (value, label) in [
                        ('classic', l.readAlongStyleClassic),
                        ('ink', l.readAlongStyleInk),
                      ])
                        ChoiceChip(
                          label: Text(label),
                          showCheckmark: false,
                          selected: (sheetRaStyle == 'ink') == (value == 'ink'),
                          onSelected: (_) async {
                            setSheetState(() => sheetRaStyle = value);
                            await PlayerSettings.setReadAlongStyle(value);
                            await LyricsService.instance.reloadDisplayPrefs();
                          },
                        ),
                    ]),
                    const SizedBox(height: 12),
                  ],
                  Wrap(spacing: 10, runSpacing: 10, children: [
                    for (final c in PlayerSettings.readAlongPalette)
                      RemoteTap(radius: 999, 
                        onTap: () async {
                          setSheetState(() => sheetRaColor = c);
                          await PlayerSettings.setReadAlongColor(c);
                          await LyricsService.instance.reloadDisplayPrefs();
                        },
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: Color(c),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: sheetRaColor == c ? cs.onSurface : Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                  ]),
                  if (_readingApi?.isBookOrbit == true) ...[
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l.readAlongAsReading, style: tt.bodyMedium),
                      subtitle: Text(l.readAlongAsReadingHint,
                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                      value: _readAlongAsReading,
                      onChanged: (v) {
                        setSheetState(() => _readAlongAsReading = v);
                        unawaited(PlayerSettings.setReadAlongAsReading(v));
                      },
                    ),
                  ],
                  const SizedBox(height: 16),
                ],

                if (_settingsTab == 3 && _readingApi?.isBookOrbit != true) ...[
                  section(l.readerSectionStats),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l.readerLogReading, style: tt.bodyMedium),
                    subtitle: Text(l.readerLogReadingHint,
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    value: _logReading,
                    onChanged: (v) {
                      _setLogReading(v);
                      setSheetState(() {});
                    },
                  ),
                ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          ),
          ),
          ),
        );
        },
      ),
    ).whenComplete(_refreshCurlShot);
  }

  /// A drag of a few dozen px counts, as does a quick flick that covered
  /// less. Left goes to the next tab, right to the one before.
  void _settingsSwiped(DragEndDetails d, void Function(void Function()) setSheetState) {
    final dx = _settingsSwipe;
    final v = d.primaryVelocity ?? 0;
    final dir = dx.abs() >= 48
        ? (dx < 0 ? 1 : -1)
        : v.abs() >= 150
            ? (v < 0 ? 1 : -1)
            : 0;
    if (dir == 0) return;
    _showSettingsTab((_settingsTab + dir).clamp(0, 3), setSheetState);
  }

  void _showSettingsTab(int tab, void Function(void Function()) setSheetState) {
    if (tab == _settingsTab) return;
    setSheetState(() {
      _settingsTabDir = tab > _settingsTab ? 1 : -1;
      _settingsTab = tab;
    });
  }

  /// The chosen tab's settings sliding in from the side the swipe came from.
  Widget _settingsTabSwitcher(Widget child) {
    if (_stillNow) return child;
    final dir = _settingsTabDir.toDouble();
    final current = child.key;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (currentChild, previousChildren) => Stack(
        alignment: Alignment.topCenter,
        children: [...previousChildren, if (currentChild != null) currentChild],
      ),
      transitionBuilder: (w, animation) {
        final incoming = w.key == current;
        final from = Offset((incoming ? 0.12 : -0.12) * dir, 0);
        return SlideTransition(
          position: Tween(begin: from, end: Offset.zero).animate(animation),
          child: FadeTransition(opacity: animation, child: w),
        );
      },
      child: child,
    );
  }

  static const double _autoScrollMin = 50;
  static const double _autoScrollMax = 800;

  void _setupAutoScrollHandlers() {
    _epubController?.webViewController?.addJavaScriptHandler(
      handlerName: 'absorbAutoScrollSpeed',
      callback: (args) {
        final v = args.isNotEmpty ? (args[0] as num?)?.toDouble() : null;
        if (v == null || !mounted) return;
        setState(() => _autoScrollWpm = v);
        final l = AppLocalizations.of(context)!;
        _speedToast ??= LiveOverlayToast.show(
          context,
          l.readerSentenceWpmValue(_autoScrollWpm.round()),
          icon: Icons.speed_rounded,
        );
        _speedToast?.update(
          l.readerSentenceWpmValue(_autoScrollWpm.round()),
          icon: Icons.speed_rounded,
        );
      },
    );
    _epubController?.webViewController?.addJavaScriptHandler(
      handlerName: 'absorbAutoScrollLog',
      callback: (args) {
        if (args.isNotEmpty) debugPrint('[AutoScroll] ${args[0]}');
      },
    );
    _epubController?.webViewController?.addJavaScriptHandler(
      handlerName: 'absorbAutoScrollDragEnd',
      callback: (args) {
        _speedToast?.dismiss();
        _speedToast = null;
        PlayerSettings.setEreaderAutoScrollWpm(_autoScrollWpm);
      },
    );
    // The blind stopping on its own: the last page of the book, or a page
    // that failed to load.
    _epubController?.webViewController?.addJavaScriptHandler(
      handlerName: 'absorbAutoScrollEnded',
      callback: (args) {
        if (!mounted || !_autoScroll) return;
        _autoScrollInk = false;
        final atEnd = args.isNotEmpty && args[0]?.toString() == 'end';
        _speedToast?.dismiss();
        _speedToast = null;
        setState(() {
          _autoScroll = false;
          _autoScrollPaused = false;
        });
        _cancelAutoScrollSleep();
        _syncScreenWake();
        final l = AppLocalizations.of(context)!;
        showOverlayToast(
          context,
          atEnd ? l.readerAutoScrollEndOfBook : l.readerAutoScrollStopped,
          icon: atEnd ? Icons.menu_book_rounded : Icons.stop_circle_outlined,
        );
      },
    );
    _epubController?.webViewController?.addJavaScriptHandler(
      handlerName: 'absorbAutoScrollLongPress',
      callback: (args) {
        if (!mounted || !_autoScroll) return;
        _speedToast?.dismiss();
        _speedToast = null;
        _toggleAutoScroll();
        showOverlayToast(context, AppLocalizations.of(context)!.readerAutoScrollStopped,
            icon: Icons.stop_circle_outlined);
      },
    );
    _epubController?.webViewController?.addJavaScriptHandler(
      handlerName: 'absorbAutoScrollTap',
      callback: (args) {
        if (!mounted || !_autoScroll) return;
        // With the reader's bars up, a tap dismisses those - otherwise there is
        // no way to clear them without also interrupting the scroll.
        if (_showControls) {
          _toggleControls();
          unawaited(_autoScrollPauseJs(_autoScrollPaused));
          return;
        }
        setState(() => _autoScrollPaused = !_autoScrollPaused);
        unawaited(_autoScrollPauseJs(_autoScrollPaused));
        final l = AppLocalizations.of(context)!;
        showOverlayToast(
          context,
          _autoScrollPaused ? l.readerAutoScrollPaused : l.readerAutoScrollResumed,
          icon: _autoScrollPaused ? Icons.pause_rounded : Icons.play_arrow_rounded,
        );
      },
    );
  }

  /// The remote's way to set auto scroll speed, in place of the drag.
  void _nudgeAutoScroll(double delta) {
    final wpm = (_autoScrollWpm + delta).clamp(_autoScrollMin, _autoScrollMax);
    if (wpm == _autoScrollWpm) return;
    setState(() => _autoScrollWpm = wpm);
    _epubController?.autoScrollSpeed(wpm);
    final l = AppLocalizations.of(context)!;
    final label = l.readerSentenceWpmValue(wpm.round());
    _speedToast ??= LiveOverlayToast.show(context, label, icon: Icons.speed_rounded);
    _speedToast?.update(label, icon: Icons.speed_rounded);
    _speedSaveTimer?.cancel();
    _speedSaveTimer = Timer(const Duration(milliseconds: 1200), () {
      _speedToast?.dismiss();
      _speedToast = null;
      PlayerSettings.setEreaderAutoScrollWpm(_autoScrollWpm);
    });
  }

  void _pauseAutoScroll(bool paused) {
    setState(() => _autoScrollPaused = paused);
    unawaited(_autoScrollPauseJs(paused));
    final l = AppLocalizations.of(context)!;
    showOverlayToast(
      context,
      paused ? l.readerAutoScrollPaused : l.readerAutoScrollResumed,
      icon: paused ? Icons.pause_rounded : Icons.play_arrow_rounded,
    );
  }

  /// Starts auto scroll in the page: Disappearing Ink when that is the look
  /// chosen and the page can show it, the rolling blind (or the glide, in
  /// scroll mode) otherwise.
  Future<bool> _autoScrollStartJs() async {
    final c = _epubController;
    if (c == null) return false;
    _autoScrollInk = false;
    final wc = c.webViewController;
    if (_autoScrollLook == 'ink' && !PlayerSettings.einkMode && !_scroll && wc != null) {
      try {
        await wc.evaluateJavascript(source: inkBootstrap(_resolvePalette(context).bgColor.toARGB32()));
        final on = await wc.evaluateJavascript(
            source: 'window.__absorbInk && __absorbInk.paceStart($_autoScrollWpm) ? "on" : "off"');
        if (on == 'on') {
          _autoScrollInk = true;
          return true;
        }
        debugPrint('[AutoScroll] this page can\'t show Disappearing Ink - using the blind');
      } catch (e) {
        debugPrint('[AutoScroll] Disappearing Ink did not start: $e');
      }
    }
    return c.autoScrollStart(wpm: _autoScrollWpm, eink: PlayerSettings.einkMode);
  }

  Future<void> _autoScrollInkJs(String call) async {
    try {
      await _epubController?.webViewController
          ?.evaluateJavascript(source: 'window.__absorbInk && __absorbInk.$call');
    } catch (e) {
      debugPrint('[AutoScroll] $call not sent: $e');
    }
  }

  Future<void> _autoScrollStopJs() async {
    if (_autoScrollInk) {
      _autoScrollInk = false;
      await _autoScrollInkJs('stop()');
      return;
    }
    await _epubController?.autoScrollStop();
  }

  Future<void> _autoScrollPauseJs(bool paused) async {
    if (_autoScrollInk) {
      await _autoScrollInkJs('pacePause($paused)');
      return;
    }
    await _epubController?.autoScrollPause(paused);
  }

  Future<void> _autoScrollResyncJs() async {
    if (_autoScrollInk) {
      await _autoScrollInkJs('paceResync()');
      return;
    }
    await _epubController?.autoScrollResync();
  }

  Future<void> _setAutoScrollLook(String look) async {
    if (look == _autoScrollLook) return;
    setState(() => _autoScrollLook = look);
    await PlayerSettings.setEreaderAutoScrollLook(look);
    // A run in progress starts over with the new look.
    if (!_autoScroll || !mounted) return;
    await _autoScrollStopJs();
    if (!mounted) return;
    final started = await _autoScrollStartJs();
    if (!mounted || started) return;
    _cancelAutoScrollSleep();
    setState(() {
      _autoScroll = false;
      _autoScrollPaused = false;
    });
    _syncScreenWake();
  }

  Future<void> _toggleAutoScroll() async {
    if (!_autoScroll && _sentenceMode) await _updateSentenceMode(false);
    if (_autoScroll) {
      await _autoScrollStopJs();
      _cancelAutoScrollSleep();
      if (!mounted) return;
      setState(() {
        _autoScroll = false;
        _autoScrollPaused = false;
      });
      _syncScreenWake();
      return;
    }
    // Read along and the blind both move the page; only one runs at a time.
    if (_readAlongOn) _stopReadAlong();
    // The blind can't start before the book is displayed. Flagging auto
    // scroll on regardless left the reader with its taps swallowed and no
    // bars to reach this button again.
    final started = await _autoScrollStartJs();
    if (!mounted || !started) return;
    _screenWakeHeldOff = false;
    ScreenWake.hold('reader', true);
    showOverlayToast(context, AppLocalizations.of(context)!.readerAutoScrollStarted,
        icon: Icons.swap_vert_rounded);
    setState(() {
      _autoScroll = true;
      _autoScrollPaused = false;
      if (_showControls) _showControls = false;
    });
  }

  Widget _themeSwatch(_ReaderPalette p, bool selected, VoidCallback onTap, ColorScheme cs) {
    return RemoteTap(radius: 999, 
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: p.bgColor,
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? cs.primary : cs.onSurface.withValues(alpha: 0.25),
            width: selected ? 3 : 1,
          ),
        ),
        child: Center(
          child: Text('Aa',
              style: TextStyle(color: p.fgColor, fontSize: 13, fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }

  /// Asks the server which reader fonts it hands out, for the font picker.
  /// A list kept from an earlier look stays up while the same server can't
  /// be reached; one from another server, or a server with none, is dropped.
  Future<void> _refreshServerFonts() async {
    final api = _readingApi ?? context.read<AuthProvider>().apiService;
    if (api == null) return;
    final svc = ReaderFontService();
    try {
      final files = await api.readerFontFiles();
      if (files != null) {
        await svc.setServerFonts(api.baseUrl, files);
      } else if (!api.isBookOrbit || svc.serverKey != api.baseUrl) {
        await svc.setServerFonts(api.baseUrl, const []);
      }
    } catch (e) {
      debugPrint('[ReaderFont] server font list failed: $e');
    }
  }

  /// Font picker: built-in fonts plus downloadable ones (downloaded once, then
  /// rendered via injected @font-face). Live download state via the service.
  Future<void> _showFontSheet() async {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final svc = ReaderFontService();
    await svc.load();
    final fontApi = _readingApi ?? context.read<AuthProvider>().apiService;
    unawaited(_refreshServerFonts());
    await showAdaptiveActionMenu(
      context: context,
      backgroundColor: cs.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      desktopScrollWrap: false,
      builder: (ctx) => SafeArea(
        child: ListenableBuilder(
          listenable: svc,
          builder: (ctx, _) {
            Widget tile(ReaderFont f) {
              final selected = f.id == _fontId;
              final installed = !f.downloadable || svc.isInstalled(f.id);
              final downloading = svc.isDownloading(f.id);
              final tooLarge = svc.tooLarge(f);
              final newer = f.replacedBy == null ? null : readerFontById(f.replacedBy!);
              final update = newer != null && installed && !svc.isInstalled(newer.id);
              final updating = newer != null && svc.isDownloading(newer.id);
              return ListTile(
                dense: true,
                enabled: !tooLarge,
                subtitle: tooLarge
                    ? Text(AppLocalizations.of(ctx)!.readerFontTooLarge,
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant))
                    : (update
                        ? Text(AppLocalizations.of(ctx)!.readerFontNewerVersion(newer.label),
                            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant))
                        : null),
                leading: Icon(
                  selected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: selected ? cs.primary : cs.onSurfaceVariant,
                ),
                // Each name in its own face, so the look can be judged here.
                title: Text(f.label,
                    style: TextStyle(
                        color: cs.onSurface,
                        fontSize: 16,
                        fontFamily: switch (f.id) {
                          'serif' => 'serif',
                          _ => svc.previewFamily(f),
                        },
                        fontFamilyFallback: f.id == 'serif' ? const ['Georgia', 'Noto Serif', 'Times New Roman'] : null,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w400)),
                trailing: downloading || updating
                    ? const SizedBox(
                        width: 20, height: 20,
                        child: AdaptiveSpinner(strokeWidth: 2))
                    : update
                        ? Row(mainAxisSize: MainAxisSize.min, children: [
                            IconButton(
                              icon: Icon(Icons.download_rounded, color: cs.primary),
                              tooltip: AppLocalizations.of(context)!.readerFontGetNewer,
                              onPressed: () async {
                                final ok = await svc.download(newer);
                                if (!mounted) return;
                                if (!ok) {
                                  showOverlayToast(context, AppLocalizations.of(context)!.readerFontDownloadFailed(newer.label),
                                      icon: Icons.error_outline_rounded);
                                  return;
                                }
                                // The newer one takes the old one's place.
                                if (_fontId == f.id) _updateReaderFont(newer.id);
                                await svc.remove(f.id);
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.delete_outline_rounded, color: cs.onSurfaceVariant),
                              tooltip: AppLocalizations.of(context)!.readerFontRemove,
                              onPressed: () => svc.remove(f.id),
                            ),
                          ])
                    : (f.downloadable
                        ? (installed
                            ? IconButton(
                                icon: Icon(Icons.delete_outline_rounded,
                                    color: cs.onSurfaceVariant),
                                tooltip: AppLocalizations.of(context)!.readerFontRemove,
                                onPressed: () => svc.remove(f.id),
                              )
                            : Icon(Icons.download_rounded, color: cs.primary))
                        : null),
                onTap: () async {
                  if (installed) {
                    _updateReaderFont(f.id);
                    if (mounted) Navigator.of(ctx).pop();
                    return;
                  }
                  final ok = await svc.download(
                    f,
                    fetch: f.fromServer ? fontApi?.readerFontFile : null,
                  );
                  if (ok) {
                    _updateReaderFont(f.id);
                    if (mounted) Navigator.of(ctx).pop();
                  } else if (mounted) {
                    showOverlayToast(context, AppLocalizations.of(context)!.readerFontDownloadFailed(f.label),
                        icon: Icons.error_outline_rounded);
                  }
                },
              );
            }

            // A font once downloaded sits with the built-in ones; only those
            // still to get stay below.
            bool have(ReaderFont f) => svc.isInstalled(f.id) && !svc.isDownloading(f.id);
            // Skips any already loaded or loading, so it is cheap on each pass.
            unawaited(svc.loadPreviews([...kDownloadableReaderFonts, ...kRetiredReaderFonts, ...svc.serverFonts]));
            final serverToGet = svc.serverFonts.where((f) => !have(f)).toList();
            final moreToGet = kDownloadableReaderFonts.where((f) => !have(f)).toList();
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8),
                Center(
                  child: Container(
                    width: 40, height: 4,
                    decoration: BoxDecoration(
                      color: cs.onSurface.withValues(alpha: 0.24),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(AppLocalizations.of(ctx)!.readerFont,
                        style: tt.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600, color: cs.onSurface)),
                  ),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    // The last font clear of the screen's bottom edge.
                    padding: EdgeInsets.only(bottom: ModalSurface.isDesktopOf(ctx) ? 8 : 28),
                    children: [
                      for (final f in kBuiltinReaderFonts) tile(f),
                      for (final f in svc.serverFonts) if (have(f)) tile(f),
                      for (final f in kDownloadableReaderFonts) if (have(f)) tile(f),
                      for (final f in kRetiredReaderFonts) if (have(f)) tile(f),
                      if (serverToGet.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                          child: Text(AppLocalizations.of(ctx)!.readerServerFonts,
                              style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                        ),
                        for (final f in serverToGet) tile(f),
                      ],
                      if (moreToGet.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                          child: Text(AppLocalizations.of(ctx)!.readerMoreFonts,
                              style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                        ),
                        for (final f in moreToGet) tile(f),
                      ],
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _showTranslatorSheet() async {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;
    _translators = await TranslateService.available();
    if (!mounted) return;
    final current = TranslateService.pick(_translators, _translateWith).id;
    await showAdaptiveActionMenu(
      context: context,
      backgroundColor: cs.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      desktopScrollWrap: false,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!ModalSurface.isDesktopOf(ctx)) ...[
              const SizedBox(height: 8),
              Center(
                child: Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(
                    color: cs.onSurface.withValues(alpha: 0.24),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
            Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(l.readerTranslateWith,
                    style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: cs.onSurface)),
              ),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final t in _translators)
                    ListTile(
                      dense: true,
                      leading: Icon(
                        t.id == current ? Icons.radio_button_checked_rounded : Icons.radio_button_unchecked_rounded,
                        color: t.id == current ? cs.primary : cs.onSurfaceVariant,
                      ),
                      title: Text(t.label,
                          style: TextStyle(
                              color: cs.onSurface,
                              fontWeight: t.id == current ? FontWeight.w700 : FontWeight.w400)),
                      subtitle: Text(
                        switch (t.kind) {
                          TranslatorKind.app => l.readerTranslateApp,
                          TranslatorKind.apple => l.readerTranslateApple,
                          TranslatorKind.web => l.readerTranslateWeb,
                        },
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                      ),
                      onTap: () {
                        setState(() => _translateWith = t.id);
                        PlayerSettings.setEreaderTranslateWith(t.id);
                        Navigator.of(ctx).pop();
                      },
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: Text(l.readerTranslateHint,
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Maps a spine item href to its TOC chapter title. The spine href and the
  /// TOC href often differ by directory prefix or URL-encoding (e.g.
  /// `OEBPS/Text/ch1.xhtml` vs `Text/ch1.xhtml` vs `ch1%20.xhtml`), so match on
  /// the decoded basename first and fall back to a suffix check. Chapters
  /// pointing at sub-fragments of the same spine item all map to the same
  /// label, which is fine for a search result subtitle.
  String? _chapterForHref(String href) {
    if (href.isEmpty || _chapters.isEmpty) return null;
    String basename(String s) => undoPercentEscapes(s.split('#').first.split('/').last).toLowerCase();
    // TOC labels often carry the nav markup's indentation/newlines, so trim.
    String? label(String t) => t.trim().isEmpty ? null : t.trim();
    final base = basename(href);
    if (base.isNotEmpty) {
      for (final ch in _chapters) {
        if (basename(ch.href) == base) return label(ch.title);
      }
    }
    // Fallback: suffix match on the full path.
    final path = href.split('#').first;
    for (final ch in _chapters) {
      final tocPath = ch.href.split('#').first;
      if (tocPath.isEmpty) continue;
      if (path.endsWith(tocPath) || tocPath.endsWith(path)) return label(ch.title);
    }
    return null;
  }

  /// Searches the whole book. Bypasses the plugin's search(): that one runs
  /// Promise.all over the spine with no error handling, so a single chapter
  /// that fails to load means the result handler never fires and the await
  /// hangs forever. This version searches chapter by chapter, skips broken
  /// ones, and tags each hit with the spine href so we can label it with a
  /// chapter title.
  Future<_SearchPayload> _searchBook(String q) async {
    final wc = _epubController?.webViewController;
    if (wc == null) return _SearchPayload(query: q, results: const [], chapters: const []);
    final res = await wc.callAsyncJavaScript(
      functionBody: '''
        // Search a SEPARATE epub.js Book that shares the live book's packaging
        // and loader but owns its own spine sections. The old version loaded and
        // unloaded every section of the LIVE book, tearing state out from under
        // the rendition and wedging its shared next/prev/display queue — which
        // froze page turns after a search-jump. Result CFIs are identical because
        // cfiBase is derived from the same packaging. Cached per webview (one
        // book per reader), so re-searches reuse it.
        var sb = window.__absorbSearchBook;
        if (!sb) {
          sb = ePub();
          sb.spine.unpack(book.packaging, book.resolve.bind(book), book.canonical.bind(book));
          window.__absorbSearchBook = sb;
        }
        var out = [];
        var items = (sb.spine && sb.spine.spineItems) ? sb.spine.spineItems : [];
        for (var i = 0; i < items.length; i++) {
          var item = items[i];
          try {
            await item.load(book.load.bind(book));
            var found = (typeof item.search === 'function') ? item.search(query) : item.find(query);
            found = found || [];
            for (var j = 0; j < found.length; j++) {
              // occ = which occurrence of the query this is WITHIN its section
              // (0-based, document order). Used at jump time to re-find the exact
              // same hit in the live rendered DOM.
              out.push({ cfi: found[j].cfi, excerpt: found[j].excerpt || '', href: item.href || '', occ: j });
            }
          } catch (e) {
          } finally {
            try { item.unload(); } catch (e2) {}
          }
        }
        return JSON.stringify(out);
      ''',
      arguments: {'query': q},
    ).timeout(const Duration(seconds: 60), onTimeout: () => null);
    final raw = res?.value;
    if (raw is! String || raw.isEmpty) {
      return _SearchPayload(query: q, results: const [], chapters: const []);
    }
    List<dynamic> list;
    try {
      list = jsonDecode(raw) as List<dynamic>;
    } catch (_) {
      return _SearchPayload(query: q, results: const [], chapters: const []);
    }
    final results = <EpubSearchResult>[];
    final chapters = <String?>[];
    _resultOccByCfi.clear();
    for (final entry in list) {
      final m = entry as Map<String, dynamic>;
      final cfi = m['cfi'] as String? ?? '';
      if (cfi.isEmpty) continue;
      results.add(EpubSearchResult(cfi: cfi, excerpt: (m['excerpt'] as String? ?? '').trim()));
      chapters.add(_chapterForHref(m['href'] as String? ?? ''));
      _resultOccByCfi[cfi] = (m['occ'] as num?)?.toInt() ?? 0;
    }
    return _SearchPayload(query: q, results: results, chapters: chapters);
  }

  void _jumpToSearchResult(EpubSearchResult result) {
    _rememberSpot(EbookSpotReason.beforeJump);
    _holdOpenSpot = false;
    final wc = _epubController?.webViewController;
    final query = _lastSearchedQuery;
    final occ = _resultOccByCfi[result.cfi] ?? 0;
    debugPrint('[Search] jump query="$query" occ=$occ cfi=${result.cfi}');
    if (wc == null || query.isEmpty) {
      _jumpToRawCfi(result.cfi);
      return;
    }
    // The search-result CFI was generated against the section parsed as XML
    // (book.load), but the reader renders the chapter as HTML in an iframe. The
    // two DOM trees differ structurally, so that CFI can resolve to the wrong
    // spot. Navigate to the section with the rough CFI, then re-find the exact
    // hit in the LIVE rendered document and rebuild the CFI there. Uses the
    // section's whole concatenated text (so a match split across formatting
    // spans still resolves) and the occurrence index (so a repeated word lands
    // on the one the user tapped, not the first).
    wc.callAsyncJavaScript(
      functionBody: '''
        var dbg = { matched: false };
        try {
          await rendition.display(cfi);
          var target = null;
          try { target = book.spine.get(cfi); } catch (e) {}
          var si = target ? target.index : -1;
          dbg.si = si;
          var contents = (typeof rendition.getContents === 'function') ? rendition.getContents() : [];
          dbg.nContents = contents.length;
          dbg.secIdx = contents.map(function(x){ return x.sectionIndex; });
          var c = null;
          for (var i = 0; i < contents.length; i++) {
            if (si < 0 || contents[i].sectionIndex === si) { c = contents[i]; break; }
          }
          if (!c) c = contents[0];
          var doc = c && c.document;
          if (doc) {
            var tw = doc.createTreeWalker(doc.body || doc, NodeFilter.SHOW_TEXT, null, false);
            var nodes = [], text = '', node;
            while (node = tw.nextNode()) {
              nodes.push({ node: node, start: text.length, len: node.textContent.length });
              text += node.textContent;
            }
            dbg.textLen = text.length;
            var hay = text.toLowerCase();
            var needle = (query || '').toLowerCase();
            dbg.total = 0;
            { var t = hay.indexOf(needle); while (needle && t !== -1) { dbg.total++; t = hay.indexOf(needle, t + 1); } }
            if (needle && nodes.length) {
              var pos = hay.indexOf(needle);
              for (var n = 0; n < (occ || 0) && pos !== -1; n++) {
                var np = hay.indexOf(needle, pos + 1);
                if (np === -1) break;
                pos = np;
              }
              dbg.pos = pos;
              if (pos !== -1) {
                var locate = function (off) {
                  for (var k = 0; k < nodes.length; k++) {
                    var e = nodes[k];
                    if (off < e.start + e.len) return { node: e.node, offset: off - e.start };
                  }
                  var last = nodes[nodes.length - 1];
                  return { node: last.node, offset: last.len };
                };
                var s = locate(pos), en = locate(pos + needle.length);
                var r = doc.createRange();
                r.setStart(s.node, s.offset);
                r.setEnd(en.node, en.offset);
                var liveCfi = c.cfiFromRange(r);
                if (liveCfi) { dbg.matched = true; dbg.liveCfi = liveCfi; await rendition.display(liveCfi); }
              }
            }
          }
        } catch (e) { dbg.err = String(e); }
        return JSON.stringify(dbg);
      ''',
      arguments: {'cfi': result.cfi, 'query': query, 'occ': occ},
    ).then((res) {
      if (!mounted) return;
      final raw = res?.value;
      debugPrint('[Search] anchor $raw');
      var liveCfi = result.cfi;
      if (raw is String) {
        try {
          final d = jsonDecode(raw) as Map<String, dynamic>;
          if (d['matched'] == true && d['liveCfi'] is String) {
            liveCfi = d['liveCfi'] as String;
          }
        } catch (_) {}
      }
      _highlightSearchHit(liveCfi);
    });
  }

  void _jumpToRawCfi(String cfi) {
    _epubController?.display(cfi: cfi);
    _highlightSearchHit(cfi);
  }

  // Find in ebook: how sure the fuzzy match must be before the reader jumps.
  // fine = 1 - levenshtein/maxLen over normalized text (1.0 = identical). A
  // correct Whisper transcript of clean narration lands around 0.75-0.95; the
  // hint bonus lets a borderline hit through only when it sits in the chapter
  // the audio says it should. Tuned against device logs - see [FindEbook] lines.
  static const double _findFineFloor = 0.55;
  static const double _findAcceptScore = 0.68;
  static const double _findHintBonus = 0.06;
  static const double _findMargin = 0.05;
  // Retry window when the first transcript is too short or generic to stand
  // out (5s of plain dialogue can tie with passages all over the book).
  static const double _findRetryWindowSeconds = 15.0;

  /// Runs the whole Find in ebook flow: fuzzy-locate the transcript, decide
  /// whether the best hit is trustworthy, then jump + flash or toast and stay.
  Future<void> _runFindInEbook(String transcript, String? chapterHint,
      {double? positionSeconds}) async {
    final l = AppLocalizations.of(context)!;
    if (_finding) return;
    _holdOpenSpot = false;
    setState(() => _finding = true);
    showProgressDialog(context, l.findInEbookSearching);

    Map<String, dynamic>? decision;
    final pos = positionSeconds ?? widget.findPositionSeconds;
    var windowSeconds = findInEbookWindowSeconds;
    try {
      decision = await _decideFindTarget(transcript, chapterHint,
          nearSeconds: pos);
      // A short transcript can be too generic to stand out ("So what I am.
      // Am I?" ties with dialogue all over the book). Before giving up,
      // listen to a longer window ending at the same spot and try once more.
      if (decision == null && pos != null) {
        windowSeconds = _findRetryWindowSeconds;
        debugPrint('[FindEbook] not confident on the short window - '
            'retrying with ${_findRetryWindowSeconds.toStringAsFixed(0)}s');
        try {
          final longer = await TranscriptionService.instance.transcribeAt(
            itemId: widget.itemId,
            positionSeconds: pos,
            windowSeconds: _findRetryWindowSeconds,
            leadSeconds: _findRetryWindowSeconds,
            preferAccuracy: false,
            feature: TranscriptionFeature.readAlong,
          );
          try {
            final f = File(longer.audioPath);
            if (f.existsSync()) await f.delete();
          } catch (_) {}
          decision = await _decideFindTarget(longer.text.trim(), chapterHint,
              nearSeconds: pos);
        } on TranscriptionException catch (e) {
          debugPrint('[FindEbook] retry transcription failed: $e');
        }
      }
    } catch (e) {
      debugPrint('[FindEbook] failed: $e');
    }

    if (!mounted) return;
    Navigator.pop(context); // progress dialog
    setState(() => _finding = false);

    if (decision == null) {
      showOverlayToast(context, l.findInEbookNotFound,
          icon: Icons.search_off_rounded);
      return;
    }
    final jumped = await _jumpToFindHit(
        decision['href'] as String, decision['excerpt'] as String);
    if (!mounted) return;
    if (!jumped) {
      showOverlayToast(context, l.findInEbookNotFound,
          icon: Icons.search_off_rounded);
      return;
    }
    // The transcript window ended at the pause point, so its last words are
    // where the audio was.
    if (pos != null && decision['e'] is num) {
      unawaited(_rememberEbookHit(
          decision, pos, (decision['e'] as num).toDouble(), windowSeconds));
    }
  }

  /// Fuzzy-search the book for the transcript and apply the confidence rules.
  /// Returns {href, excerpt} for a trustworthy hit, null when not confident.
  Future<Map<String, dynamic>?> _decideFindTarget(
      String transcript, String? chapterHint,
      {double? nearSeconds}) async {
    // Whisper sometimes emits bracketed non-speech tags; they'd poison matching.
    final cleaned = transcript
        .replaceAll(RegExp(r'\[[^\]]*\]|\([^)]*\)'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (cleaned.split(' ').length < 3) {
      debugPrint('[FindEbook] transcript too short after cleaning: "$cleaned"');
      return null;
    }

    // Spine sections whose TOC chapter agrees with the audio chapter get
    // searched first (and an early exit on a strong hit there).
    // Sections that earlier finds or read along pinned near this time come
    // before the chapter-title guess: they are known, the title is inferred.
    final hintBases = <String>[];
    if (nearSeconds != null) hintBases.addAll(await _syncHintBases(nearSeconds));
    if (chapterHint != null) {
      for (final ch in _chapters) {
        if (chapterTitlesAgree(chapterHint, ch.title)) {
          final base = ch.href.split('#').first.split('/').last.toLowerCase();
          if (base.isNotEmpty && !hintBases.contains(base)) hintBases.add(base);
        }
      }
    }
    debugPrint('[FindEbook] query="$cleaned" hintBases=$hintBases');

    final raw = await _fuzzyFindPassage(cleaned, hintBases);
    if (raw == null) return null;
    final best = raw['best'] as Map<String, dynamic>?;
    final second = raw['second'] as Map<String, dynamic>?;
    if (best == null) {
      debugPrint('[FindEbook] no candidates');
      return null;
    }

    double scoreOf(Map<String, dynamic> c) {
      final fine = (c['fine'] as num?)?.toDouble() ?? 0;
      final agrees = chapterHint != null &&
          chapterTitlesAgree(chapterHint, _chapterForHref(c['href'] as String? ?? '') ?? '');
      return fine + (agrees ? _findHintBonus : 0);
    }

    final bestFine = (best['fine'] as num?)?.toDouble() ?? 0;
    final bestScore = scoreOf(best);
    double? secondScore;
    var sameSpot = false;
    if (second != null) {
      secondScore = scoreOf(second);
      final bestStart = (best['s'] as num?)?.toDouble() ?? 0;
      final secondStart = (second['s'] as num?)?.toDouble() ?? 0;
      sameSpot =
          second['idx'] == best['idx'] && (secondStart - bestStart).abs() < 200;
    }
    final margin = secondScore == null || sameSpot || bestScore - secondScore >= _findMargin;
    final confident =
        bestFine >= _findFineFloor && bestScore >= _findAcceptScore && margin;
    debugPrint('[FindEbook] best fine=${bestFine.toStringAsFixed(3)} '
        'score=${bestScore.toStringAsFixed(3)} href=${best['href']} '
        'chapter=${_chapterForHref(best['href'] as String? ?? '')} '
        'second=${secondScore?.toStringAsFixed(3)} sameSpot=$sameSpot '
        'confident=$confident excerpt="${best['excerpt']}"');
    if (!confident) return null;
    return {
      'href': best['href'] as String? ?? '',
      'excerpt': best['excerpt'] as String? ?? '',
      'idx': best['idx'],
      's': best['s'],
      'e': best['e'],
    };
  }

  /// Spine sections holding sync points recorded within ten minutes of
  /// [seconds], nearest first - the sections a transcript from around that
  /// time almost certainly lives in.
  Future<List<String>> _syncHintBases(double seconds) async {
    final pts = await SyncPointStore.instance.load(widget.itemId);
    if (pts.isEmpty) return const [];
    final near = pts.where((p) => (p.t - seconds).abs() <= 600).toList()
      ..sort((a, b) => (a.t - seconds).abs().compareTo((b.t - seconds).abs()));
    if (near.isEmpty) return const [];
    final hrefs = await _spineHrefs();
    final out = <String>[];
    for (final p in near) {
      if (p.si < 0 || p.si >= hrefs.length) continue;
      final base = hrefs[p.si].split('#').first.split('/').last.toLowerCase();
      if (base.isNotEmpty && !out.contains(base)) out.add(base);
      if (out.length >= 3) break;
    }
    return out;
  }

  /// A confirmed hit from a transcript taken at [seconds] becomes a sync
  /// point at [off] characters into section [idx]; [err] is how far the
  /// transcript window could put the words from [seconds].
  Future<void> _rememberEbookHit(
      Map<String, dynamic> decision, double seconds, double off, double err) async {
    final idx = decision['idx'];
    if (idx is! num || seconds < 0) return;
    final hrefs = await _spineHrefs();
    await SyncPointStore.instance.add(
      widget.itemId,
      SyncPoint(t: seconds, si: idx.toInt(), off: off, src: 'e', err: err),
      spineLength: hrefs.isEmpty ? null : hrefs.length,
    );
  }

  /// Fuzzy passage search over the separate search Book (same instance the
  /// exact search uses - never the live book, that wedges page turns). Token
  /// bag-of-words narrows candidate windows cheaply, then character-level
  /// Levenshtein on the normalized window ranks them. Returns the two best
  /// candidates across the book, hinted sections first with early exit.
  Future<Map<String, dynamic>?> _fuzzyFindPassage(
      String transcript, List<String> hintBases) async {
    final wc = _epubController?.webViewController;
    if (wc == null) return null;
    final res = await wc.callAsyncJavaScript(
      functionBody: r'''
        var sb = window.__absorbSearchBook;
        if (!sb) {
          sb = ePub();
          sb.spine.unpack(book.packaging, book.resolve.bind(book), book.canonical.bind(book));
          window.__absorbSearchBook = sb;
        }
        function toks(s){ return (s.toLowerCase().match(/[\p{L}\p{N}']+/gu) || []); }
        function base(h){ return (h||'').split('#')[0].split('/').pop().toLowerCase(); }
        function lev(a,b){
          var m=a.length,n=b.length; if(!m)return n; if(!n)return m;
          var prev=new Array(n+1), cur=new Array(n+1), i, j, tmp;
          for(j=0;j<=n;j++)prev[j]=j;
          for(i=1;i<=m;i++){ cur[0]=i; var ca=a.charCodeAt(i-1);
            for(j=1;j<=n;j++){ var cost=(ca===b.charCodeAt(j-1))?0:1;
              cur[j]=Math.min(prev[j]+1, cur[j-1]+1, prev[j-1]+cost); }
            tmp=prev; prev=cur; cur=tmp; }
          return prev[n];
        }
        var T = toks(transcript);
        if (T.length < 3) return JSON.stringify({err:'short'});
        var need = {}; T.forEach(function(t){ need[t]=(need[t]||0)+1; });
        var tNorm = T.join(' ');
        var W = T.length;
        var items = (sb.spine && sb.spine.spineItems) ? sb.spine.spineItems : [];
        var order = [], i;
        for (i=0;i<items.length;i++){ if (hints.indexOf(base(items[i].href))!==-1) order.push(i); }
        for (i=0;i<items.length;i++){ if (order.indexOf(i)===-1) order.push(i); }
        var best=null, second=null;
        function offer(c){
          if (!best || c.fine > best.fine){ second = best; best = c; }
          else if (!second || c.fine > second.fine){ second = c; }
        }
        for (var oi=0; oi<order.length; oi++){
          var idx=order[oi], item=items[idx], text='';
          try {
            await item.load(book.load.bind(book));
            var d=item.document;
            text = d ? ((d.body && d.body.textContent) || (d.documentElement && d.documentElement.textContent) || '') : '';
          } catch(e){ text=''; }
          finally { try { item.unload(); } catch(e2){} }
          if (!text) continue;
          var st=[], re=/[\p{L}\p{N}']+/gu, mm;
          while((mm=re.exec(text))!==null){ st.push({t:mm[0].toLowerCase(), s:mm.index, e:mm.index+mm[0].length}); }
          if (st.length < 3) continue;
          var have={}, matched=0, cands=[], p;
          for (p=0;p<st.length;p++){
            var tk=st[p].t; have[tk]=(have[tk]||0)+1; if (have[tk] <= (need[tk]||0)) matched++;
            if (p>=W){ var old=st[p-W].t; if (have[old] <= (need[old]||0)) matched--; have[old]--; }
            if (matched >= Math.max(2, Math.floor(W*0.4))) cands.push({i:Math.max(0,p-W+1), m:matched});
          }
          cands.sort(function(a,b){ return b.m-a.m; });
          var used=[], picked=[];
          for (var c=0;c<cands.length && picked.length<4;c++){
            var s0=cands[c].i, ok=true;
            for (var u=0;u<used.length;u++){ if (Math.abs(used[u]-s0) < W) { ok=false; break; } }
            if (ok){ picked.push(cands[c]); used.push(s0); }
          }
          for (var pc=0;pc<picked.length;pc++){
            var s1=picked[pc].i, e1=Math.min(st.length-1, s1+W-1);
            var winNorm = st.slice(s1,e1+1).map(function(x){return x.t;}).join(' ');
            var dl = lev(tNorm, winNorm);
            var fine = 1 - dl/Math.max(tNorm.length, winNorm.length);
            offer({ href:item.href||'', idx:idx, s:st[s1].s, e:st[e1].e,
                    fine:fine, coarse:picked[pc].m/W,
                    excerpt:text.substring(st[s1].s, st[e1].e) });
          }
          // A strong hit inside a hinted section is trustworthy enough to stop.
          if (best && best.fine >= 0.85 && hints.indexOf(base(item.href))!==-1) break;
        }
        return JSON.stringify({best:best, second:second, tokens:W});
      ''',
      arguments: {'transcript': transcript, 'hints': hintBases},
    ).timeout(const Duration(seconds: 90), onTimeout: () => null);
    final raw = res?.value;
    if (raw is! String || raw.isEmpty) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  /// Displays the hit's section, re-finds the matched excerpt in the LIVE
  /// rendered DOM (whitespace-normalized - the search doc is parsed as XML and
  /// whitespace differs), rebuilds the range there and lands on its CFI with
  /// the search flash. Restores the previous position when the re-find fails,
  /// so a bad anchor never strands the user at a chapter start.
  Future<bool> _jumpToFindHit(String href, String excerpt,
      {bool flash = true}) async {
    final wc = _epubController?.webViewController;
    if (wc == null || href.isEmpty || excerpt.trim().isEmpty) return false;
    if (!_readAlongOn) _rememberSpot(EbookSpotReason.beforeJump);
    // A hit that runs across several paragraphs gives epub.js a range it
    // displays ten pages short of (seen with a 12s read along window). The
    // first paragraph on its own lands on the right page.
    var anchor = excerpt;
    for (final part in excerpt.split('\n')) {
      final t = part.trim();
      if (t.split(RegExp(r'\s+')).length >= 4) {
        anchor = t;
        break;
      }
    }
    if (anchor != excerpt) {
      debugPrint('[FindEbook] anchoring on the first paragraph of the hit: '
          '"${anchor.length > 60 ? anchor.substring(0, 60) : anchor}..."');
      excerpt = anchor;
    }
    final res = await wc.callAsyncJavaScript(
      functionBody: r'''
        var dbg = { matched: false };
        var backCfi = null;
        try {
          try { var loc = rendition.currentLocation(); backCfi = loc && loc.start ? loc.start.cfi : null; } catch(e0){}
          await rendition.display(href);
          var target=null; try { target = book.spine.get(href); } catch(e1){}
          var si = target ? target.index : -1;
          var contents = (typeof rendition.getContents === 'function') ? rendition.getContents() : [];
          var c=null;
          for (var i=0;i<contents.length;i++){ if (si<0 || contents[i].sectionIndex===si){ c=contents[i]; break; } }
          if (!c) c = contents[0];
          var doc = c && c.document;
          if (doc) {
            var tw = doc.createTreeWalker(doc.body||doc, NodeFilter.SHOW_TEXT, null, false);
            var nodes=[], raw='', node;
            while (node = tw.nextNode()) { nodes.push({node:node, start:raw.length, len:node.textContent.length}); raw += node.textContent; }
            var lower = raw.toLowerCase();
            var normChars=[], map=[], prevSpace=true;
            for (var k=0;k<lower.length;k++){
              var ch=lower[k];
              if (/\s/.test(ch)) { if (!prevSpace){ normChars.push(' '); map.push(k); } prevSpace=true; }
              else { normChars.push(ch); map.push(k); prevSpace=false; }
            }
            var hay = normChars.join('');
            var needle = excerpt.toLowerCase().replace(/\s+/g,' ').trim();
            var pos = hay.indexOf(needle);
            var rawStart = -1, rawEnd = -1;
            if (pos !== -1) { rawStart = map[pos]; rawEnd = map[pos + needle.length - 1] + 1; }
            else {
              var sq = needle.replace(/ /g, ''), sh = [], smap = [];
              for (var z = 0; z < hay.length; z++) { if (hay[z] !== ' ') { sh.push(hay[z]); smap.push(map[z]); } }
              var spos = sq.length >= 8 ? sh.join('').indexOf(sq) : -1;
              if (spos !== -1) { pos = spos; rawStart = smap[spos]; rawEnd = smap[spos + sq.length - 1] + 1; dbg.squeezed = true; }
            }
            dbg.pos = pos; dbg.hayLen = hay.length;
            if (pos !== -1 && nodes.length) {
              var locate = function(off){
                for (var q=0;q<nodes.length;q++){ var e2=nodes[q]; if (off < e2.start + e2.len) return {node:e2.node, offset:off - e2.start}; }
                var last = nodes[nodes.length-1]; return {node:last.node, offset:last.len};
              };
              var sp = locate(rawStart), ep = locate(rawEnd);
              var r = doc.createRange();
              r.setStart(sp.node, sp.offset); r.setEnd(ep.node, ep.offset);
              var liveCfi = c.cfiFromRange(r);
              if (liveCfi) { dbg.matched = true; dbg.cfi = liveCfi; await rendition.display(liveCfi); }
            }
          }
          if (!dbg.matched && backCfi) { try { await rendition.display(backCfi); } catch(e3){} }
        } catch(e){ dbg.err = String(e); if (backCfi) { try { await rendition.display(backCfi); } catch(e4){} } }
        return JSON.stringify(dbg);
      ''',
      arguments: {'href': href, 'excerpt': excerpt},
    ).timeout(const Duration(seconds: 30), onTimeout: () => null);
    final raw = res?.value;
    debugPrint('[FindEbook] anchor $raw');
    if (raw is! String) return false;
    try {
      final d = jsonDecode(raw) as Map<String, dynamic>;
      if (d['matched'] == true && d['cfi'] is String) {
        if (flash) _highlightSearchHit(d['cfi'] as String);
        return true;
      }
    } catch (_) {}
    return false;
  }

  static const double _catchUpMinGapSeconds = 300;

  /// Where the audiobook should be for the page at [cfi] and the range it
  /// could sit in. Nothing is transcribed.
  Future<({double est, double lo, double hi})?> _audioEstimateForPage(
      String cfi) async {
    final api = context.read<AuthProvider>().apiService;
    final info = await _selectionSectionInfo(cfi, '');
    if (info == null) return null;
    return _audioLocator.estimate(info, api);
  }

  /// Offers to close a big gap between the page and the audiobook. Opening
  /// the book only offers going to the audio; starting audio from here
  /// ([audioStarting]) can offer either. Nothing moves until the toast is tapped.
  Future<void> _maybeOfferCatchUp({required bool audioStarting}) async {
    if (!mounted || !_readerActive || !_hasAudio || !_transcriptionOn) return;
    // A narrated book keeps page and audio together by itself.
    if (_useNarration) return;
    if (_readAlongOn || _finding) return;
    // These opens put a page on screen that is not where the reading stopped.
    if (widget.findText != null ||
        widget.openAtCfi != null ||
        widget.startReadAlong) {
      return;
    }
    if (_offeredPageToAudio && (_offeredAudioToPage || !audioStarting)) return;
    final cfi = _currentCfi;
    if (cfi == null || cfi.isEmpty) return;
    final transcription = TranscriptionService.instance;
    if (!transcription.canTranscribeBook(widget.itemId)) return;
    final l = AppLocalizations.of(context)!;
    final lib = context.read<LibraryProvider>();
    if (lib.getProgressData(widget.itemId)?['isFinished'] == true) return;
    var hasModel = false;
    for (final size in TranscriptionModelSize.values) {
      if (await transcription.isModelDownloaded(size)) {
        hasModel = true;
        break;
      }
    }
    if (!hasModel) return;
    final player = AudioPlayerService();
    final live = player.currentItemId == widget.itemId &&
        player.currentEpisodeId == null;
    final audioAt = live
        ? player.position.inMilliseconds / 1000.0
        : await ProgressSyncService().getSavedPosition(widget.itemId);
    if (!mounted) return;
    ({double est, double lo, double hi})? page;
    try {
      page = await _audioEstimateForPage(cfi);
    } catch (e) {
      debugPrint('[CatchUp] estimate failed: $e');
    }
    if (!mounted || page == null || _readAlongOn || _finding) return;
    final gap = page.est - audioAt;
    final apart = gap.abs() >= _catchUpMinGapSeconds &&
        (audioAt < page.lo || audioAt > page.hi);
    debugPrint('[CatchUp] page est=${page.est.toStringAsFixed(0)}s '
        '(${page.lo.toStringAsFixed(0)}-${page.hi.toStringAsFixed(0)}s) '
        'audio=${audioAt.toStringAsFixed(0)}s apart=$apart '
        'audioStarting=$audioStarting');
    if (!apart) return;
    if (gap < 0) {
      if (_offeredPageToAudio) return;
      if (!audioStarting) {
        // Already offered at this audio position.
        final key = 'catchup_offered_at_${widget.itemId}';
        final last = await ScopedPrefs.getDouble(key);
        if (last != null && (last - audioAt).abs() < 120) return;
        await ScopedPrefs.setDouble(key, audioAt);
        if (!mounted) return;
      }
      _offeredPageToAudio = true;
      showOverlayToast(context, l.catchUpAudioAhead,
          icon: Icons.headphones_rounded,
          onTap: () => _catchUpPageToAudio(audioAt));
    } else {
      if (!audioStarting || _offeredAudioToPage) return;
      _offeredAudioToPage = true;
      showOverlayToast(context, l.catchUpPageAhead,
          icon: Icons.menu_book_rounded,
          onTap: () => _findInAudiobookFromSelection(
              cfiOverride: _currentCfi ?? cfi,
              textOverride: '',
              flashPassage: false));
    }
  }

  /// Waits briefly for the audiobook's details and the first page.
  Future<void> _catchUpOnOpen() async {
    for (var i = 0;
        i < 20 && mounted && (!_hasAudio || _currentCfi == null);
        i++) {
      await Future.delayed(const Duration(milliseconds: 500));
    }
    if (!mounted) return;
    if (_hasAudio && !_useNarration && await PlayerSettings.getSyncReadingListening()) {
      // Kept in sync: listening that got ahead moves the page by itself.
      final cfi = await ReadListenSync.instance.ebookSpotForReader(widget.itemId);
      if (cfi == null || !mounted || !_holdOpenSpot || _readAlongOn) return;
      debugPrint('[SyncSpot] opened behind the audio - going to $cfi');
      _rememberSpot(EbookSpotReason.beforeSync);
      await _epubController?.display(cfi: cfi);
      if (mounted) {
        showOverlayToast(context, AppLocalizations.of(context)!.syncEbookMoved,
            icon: Icons.headphones_rounded);
      }
      return;
    }
    await _maybeOfferCatchUp(audioStarting: false);
  }

  /// Find in ebook from inside the reader, at the audiobook's position
  /// ([savedAt] when this book is not the one loaded).
  Future<void> _catchUpPageToAudio(double savedAt) async {
    if (!mounted || _finding || _readAlongOn) return;
    final l = AppLocalizations.of(context)!;
    final api = context.read<AuthProvider>().apiService;
    final player = AudioPlayerService();
    final live = player.currentItemId == widget.itemId &&
        player.currentEpisodeId == null;
    final pos = live ? player.position.inMilliseconds / 1000.0 : savedAt;
    showProgressDialog(context, l.transcribing);
    String? text;
    String? error;
    try {
      final r = await TranscriptionService.instance.transcribeAt(
        itemId: widget.itemId,
        positionSeconds: pos,
        windowSeconds: findInEbookWindowSeconds,
        leadSeconds: findInEbookWindowSeconds,
        preferAccuracy: false,
        feature: TranscriptionFeature.readAlong,
      );
      text = r.text.trim();
      try {
        final f = File(r.audioPath);
        if (f.existsSync()) await f.delete();
      } catch (_) {}
    } on TranscriptionException catch (e) {
      error = switch (e.kind) {
        TranscriptionError.busy => l.transcriptionBusyMsg,
        TranscriptionError.empty => l.transcriptionEmptyMsg,
        TranscriptionError.modelMissing => l.transcriptionNoModelDownloaded,
        TranscriptionError.notDownloaded => l.transcriptionNotDownloadedBook,
        _ => l.transcriptionFailedMsg,
      };
    } catch (_) {
      error = l.transcriptionFailedMsg;
    }
    if (!mounted) return;
    Navigator.pop(context); // progress dialog
    if (error != null || text == null || text.isEmpty) {
      showOverlayToast(context, error ?? l.transcriptionEmptyMsg,
          icon: Icons.error_outline_rounded);
      return;
    }
    final audio = await resolveAudioChapters(widget.itemId, api);
    if (!mounted) return;
    String? chapterHint;
    final chIdx =
        ChapterLookup.indexAtWithGrace(audio.chapters, pos, audio.duration);
    if (chIdx != null) {
      final t = ((audio.chapters[chIdx] as Map<String, dynamic>)['title']
              as String?)
          ?.trim();
      if (t != null && t.isNotEmpty) chapterHint = t;
    }
    await _runFindInEbook(text, chapterHint, positionSeconds: pos);
  }

  /// Reverse of Find in ebook: locate the selected text in the audio and start
  /// listening there. Estimate from the audio chapter and how far through the
  /// section's text the selection sits, then verify by transcribing a probe
  /// window and fuzzy-matching it back into this section - the miss distance
  /// in characters converts to seconds and corrects the estimate.
  /// [cfiOverride]/[textOverride] let an existing highlight reuse this flow
  /// without a live selection.
  Future<void> _findInAudiobookFromSelection(
      {String? cfiOverride,
      String? textOverride,
      bool flashPassage = true}) async {
    final l = AppLocalizations.of(context)!;
    final cfi = cfiOverride ?? _selectionCfi;
    final selText = textOverride ?? _selectionText ?? '';
    _dismissSelection();
    if (cfi == null) return;
    if (_useNarration) {
      await _playNarrationFromCfi(cfi);
      return;
    }
    if (!TranscriptionService.instance.canTranscribeBook(widget.itemId)) {
      showOverlayToast(context, l.transcriptionNotDownloadedBook,
          icon: Icons.download_rounded);
      return;
    }

    // Set expectations (it listens for a while, a bad match moves nothing) and
    // let the user pick where a successful find lands. Choice is remembered.
    var after = await PlayerSettings.getFindInAudiobookAfter();
    if (!mounted) return;
    final go = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          Widget option(String value, String label) => RadioListTile<String>(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(label),
                value: value,
                groupValue: after,
                onChanged: (v) => setDialogState(() => after = v ?? after),
              );
          return AlertDialog(
            icon: const Icon(Icons.headphones_rounded),
            title: Text(l.findInAudiobook),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.findInAudiobookIntroBody),
                const SizedBox(height: 16),
                Text(l.findInAudiobookAfterLabel,
                    style: Theme.of(ctx).textTheme.labelMedium?.copyWith(
                        color: Theme.of(ctx).colorScheme.onSurfaceVariant)),
                const SizedBox(height: 4),
                option('stay', l.findInAudiobookStay),
                option('player', l.findInAudiobookGoPlayer),
                option('readalong', l.readAlong),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l.findInAudiobook),
              ),
            ],
          );
        },
      ),
    );
    if (go != true || !mounted) return;
    await PlayerSettings.setFindInAudiobookAfter(after);
    if (!mounted) return;

    final status = ValueNotifier<String>(l.findInAudiobookSearching);
    showProgressDialogListenable(context, status);
    // A long chapter can take a dozen ten-second probes; say so rather than
    // spin in silence.
    final slowTimer = Timer(const Duration(seconds: 10), () {
      status.value = l.findInAudiobookStillSearching;
    });
    final longTimer = Timer(const Duration(seconds: 35), () {
      status.value = l.findInAudiobookSearchingLong;
    });
    double? targetTime;
    try {
      targetTime = await _locateAudioForSelection(cfi, selText);
    } catch (e) {
      debugPrint('[FindAudio] failed: $e');
    }
    slowTimer.cancel();
    longTimer.cancel();
    if (!mounted) return;
    Navigator.pop(context); // progress dialog
    if (targetTime == null) {
      showOverlayToast(context, l.findInAudiobookNotFound,
          icon: Icons.search_off_rounded);
      return;
    }
    await _startAudioAt(targetTime,
        goToPlayer: after == 'player', passageCfi: flashPassage ? cfi : null);
    // Third landing: stay in the reader and follow along from the spot the
    // user highlighted, now that the audio is playing this book. playItem can
    // resolve a beat before the player state settles - wait for it, or the
    // toggle would reload the book and lose the found position.
    if (after == 'readalong' && mounted && !_readAlongOn) {
      for (var i = 0;
          i < 20 && AudioPlayerService().currentItemId != widget.itemId;
          i++) {
        await Future.delayed(const Duration(milliseconds: 150));
      }
      if (mounted) await _toggleReadAlong();
    }
  }

  AudioLocator get _audioLocator => AudioLocator(widget.itemId, _ReaderBookText(this));

  Future<double?> _locateAudioForSelection(String cfi, String selText) async {
    final api = context.read<AuthProvider>().apiService;
    final info = await _selectionSectionInfo(cfi, selText);
    if (info == null) {
      debugPrint('[FindAudio] selection offset not resolved');
      return null;
    }
    return _audioLocator.locate(info, api);
  }

  /// Spine hrefs by spine index, for mapping neighboring sections to TOC and
  /// audio chapters.
  Future<List<String>> _spineHrefs() async {
    final wc = _epubController?.webViewController;
    if (wc == null) return const [];
    final res = await wc.callAsyncJavaScript(functionBody: r'''
      var out = [];
      try {
        var items = (book.spine && book.spine.spineItems) ? book.spine.spineItems : [];
        for (var i = 0; i < items.length; i++) out.push(items[i].href || '');
      } catch(e){}
      return JSON.stringify(out);
    ''');
    final raw = res?.value;
    if (raw is! String || raw.isEmpty) return const [];
    try {
      return (jsonDecode(raw) as List<dynamic>).cast<String>();
    } catch (_) {
      return const [];
    }
  }

  /// Text length in characters of each spine section from [from] to [to]
  /// inclusive, via the separate search book (never the live one).
  Future<List<double>> _sectionCharCounts(int from, int to) async {
    final wc = _epubController?.webViewController;
    if (wc == null || to < from) return const [];
    final res = await wc.callAsyncJavaScript(functionBody: r'''
      var sb = window.__absorbSearchBook;
      if (!sb) {
        sb = ePub();
        sb.spine.unpack(book.packaging, book.resolve.bind(book), book.canonical.bind(book));
        window.__absorbSearchBook = sb;
      }
      var out = [];
      var items = (sb.spine && sb.spine.spineItems) ? sb.spine.spineItems : [];
      for (var i = from; i <= to && i < items.length; i++) {
        var n = 0;
        try {
          await items[i].load(book.load.bind(book));
          var d = items[i].document;
          var text = d ? ((d.body && d.body.textContent) || (d.documentElement && d.documentElement.textContent) || '') : '';
          n = text.length;
        } catch(e){}
        finally { try { items[i].unload(); } catch(e2){} }
        out.push(n);
      }
      return JSON.stringify(out);
    ''', arguments: {'from': from, 'to': to});
    final raw = res?.value;
    if (raw is! String || raw.isEmpty) return const [];
    try {
      return (jsonDecode(raw) as List<dynamic>)
          .map((n) => (n as num).toDouble())
          .toList();
    } catch (_) {
      return const [];
    }
  }

  /// Section index, character offset of the selection start, and the section's
  /// total character count - resolved in the live DOM. Falls back to locating
  /// the selected text when the CFI-to-range resolution fails.
  Future<Map<String, dynamic>?> _selectionSectionInfo(
      String cfi, String selText) async {
    final wc = _epubController?.webViewController;
    if (wc == null) return null;
    final res = await wc.callAsyncJavaScript(functionBody: r'''
      var out = {};
      try {
        var contents = (typeof rendition.getContents === 'function') ? rendition.getContents() : [];
        // The CFI names its spine section; only that section may resolve it.
        // Chapter documents are structurally identical, so epub.js happily
        // "resolves" a chapter-5 CFI inside a pre-rendered chapter-4 DOM at
        // the same path - which sent Find in audiobook to the wrong chapter.
        var wantSi = -1;
        try {
          var pos = new ePub.CFI(cfi).spinePos;
          if (typeof pos === 'number' && pos >= 0) wantSi = pos;
        } catch(eS){}
        var ordered = [];
        for (var i = 0; i < contents.length; i++) { if (contents[i].sectionIndex === wantSi) ordered.push(contents[i]); }
        for (var i = 0; i < contents.length; i++) { if (contents[i].sectionIndex !== wantSi) ordered.push(contents[i]); }
        for (var i = 0; i < ordered.length; i++) {
          var c = ordered[i], doc = c.document;
          if (!doc) continue;
          var tw = doc.createTreeWalker(doc.body||doc, NodeFilter.SHOW_TEXT, null, false);
          var nodes=[], text='', node;
          while (node = tw.nextNode()) { nodes.push({node:node, start:text.length, len:node.textContent.length}); text += node.textContent; }
          var off = -1, r = null;
          if (wantSi < 0 || c.sectionIndex === wantSi) {
            try { r = c.range(cfi); } catch(e){}
          }
          if (r) {
            for (var k=0;k<nodes.length;k++){ if (nodes[k].node === r.startContainer) { off = nodes[k].start + r.startOffset; break; } }
          }
          if (off < 0 && selText) {
            var p = text.toLowerCase().indexOf(selText.toLowerCase());
            if (p !== -1) off = p;
          }
          if (off >= 0) {
            var href = '';
            try { var sec = book.spine.get(c.sectionIndex); href = sec ? sec.href : ''; } catch(e2){}
            var pct = null;
            try {
              var nLoc = (typeof book.locations.length === 'function')
                  ? book.locations.length() : (book.locations ? book.locations.length : 0);
              if (nLoc) pct = book.locations.percentageFromCfi(cfi);
            } catch(e3){}
            out = { si: c.sectionIndex, offset: off, total: text.length, href: href, pct: pct };
            break;
          }
        }
      } catch(e){ out.err = String(e); }
      return JSON.stringify(out);
    ''', arguments: {'cfi': cfi, 'selText': selText});
    final raw = res?.value;
    debugPrint('[FindAudio] selectionInfo $raw');
    if (raw is! String || raw.isEmpty) return null;
    try {
      final d = jsonDecode(raw) as Map<String, dynamic>;
      if (d['si'] is num && d['offset'] is num && d['total'] is num) return d;
    } catch (_) {}
    return null;
  }

  /// Fuzzy-locates a probe transcript inside one live section's text. Same
  /// token bag + Levenshtein scoring as the ebook-direction search, but scoped
  /// to a single section that is already rendered.
  Future<Map<String, dynamic>?> _locateTranscriptInSection(
      int sectionIndex, String transcript) async {
    final wc = _epubController?.webViewController;
    if (wc == null) return null;
    final res = await wc.callAsyncJavaScript(functionBody: r'''
      var out = null;
      try {
        var contents = (typeof rendition.getContents === 'function') ? rendition.getContents() : [];
        var c = null;
        for (var i=0;i<contents.length;i++){ if (contents[i].sectionIndex === si) { c = contents[i]; break; } }
        if (!c) c = contents[0];
        var doc = c && c.document;
        if (doc) {
          var tw = doc.createTreeWalker(doc.body||doc, NodeFilter.SHOW_TEXT, null, false);
          var text='', node;
          while (node = tw.nextNode()) text += node.textContent;
          function toks(s){ return (s.toLowerCase().match(/[\p{L}\p{N}']+/gu) || []); }
          function lev(a,b){
            var m=a.length,n=b.length; if(!m)return n; if(!n)return m;
            var prev=new Array(n+1), cur=new Array(n+1), x, j, tmp;
            for(j=0;j<=n;j++)prev[j]=j;
            for(x=1;x<=m;x++){ cur[0]=x; var ca=a.charCodeAt(x-1);
              for(j=1;j<=n;j++){ var cost=(ca===b.charCodeAt(j-1))?0:1;
                cur[j]=Math.min(prev[j]+1, cur[j-1]+1, prev[j-1]+cost); }
              tmp=prev; prev=cur; cur=tmp; }
            return prev[n];
          }
          var T = toks(transcript);
          if (T.length >= 3) {
            var need = {}; T.forEach(function(t){ need[t]=(need[t]||0)+1; });
            var tNorm = T.join(' ');
            var W = T.length;
            var st=[], re=/[\p{L}\p{N}']+/gu, mm;
            while((mm=re.exec(text))!==null){ st.push({t:mm[0].toLowerCase(), s:mm.index, e:mm.index+mm[0].length}); }
            if (st.length >= 3) {
              var have={}, matched=0, cands=[], p;
              for (p=0;p<st.length;p++){
                var tk=st[p].t; have[tk]=(have[tk]||0)+1; if (have[tk] <= (need[tk]||0)) matched++;
                if (p>=W){ var old=st[p-W].t; if (have[old] <= (need[old]||0)) matched--; have[old]--; }
                if (matched >= Math.max(2, Math.floor(W*0.4))) cands.push({i:Math.max(0,p-W+1), m:matched});
              }
              cands.sort(function(a,b){ return b.m-a.m; });
              var used=[], picked=[];
              for (var cc=0;cc<cands.length && picked.length<4;cc++){
                var s0=cands[cc].i, ok=true;
                for (var u=0;u<used.length;u++){ if (Math.abs(used[u]-s0) < W) { ok=false; break; } }
                if (ok){ picked.push(cands[cc]); used.push(s0); }
              }
              for (var pc=0;pc<picked.length;pc++){
                var s1=picked[pc].i, e1=Math.min(st.length-1, s1+W-1);
                var winNorm = st.slice(s1,e1+1).map(function(x2){return x2.t;}).join(' ');
                var dl = lev(tNorm, winNorm);
                var fine = 1 - dl/Math.max(tNorm.length, winNorm.length);
                if (!out || fine > out.fine) out = { s: st[s1].s, e: st[e1].e, fine: fine };
              }
            }
          }
        }
      } catch(e){ out = null; }
      return JSON.stringify(out);
    ''', arguments: {'si': sectionIndex, 'transcript': transcript});
    final raw = res?.value;
    if (raw is! String || raw.isEmpty || raw == 'null') return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  /// Seek the audiobook to [seconds] and start playing, loading the book into
  /// the player first when it isn't the current item. Position is decided
  /// before playback starts. [goToPlayer] closes the reader and lands on the
  /// player; otherwise the reader stays open while the audio plays, with
  /// [passageCfi] flashed so the eye lands back on the matched passage.
  Future<void> _startAudioAt(double seconds,
      {required bool goToPlayer, String? passageCfi}) async {
    final l = AppLocalizations.of(context)!;
    final player = AudioPlayerService();

    // For "Open the player", close the reader BEFORE playback starts: the
    // shell's full-screen auto-expand is suppressed while the reader is open
    // (so "Keep reading" can't get yanked into the player), which means it
    // only fires for this path if the reader is already gone when play begins.
    // Everything context-dependent is gathered first; the position was decided
    // long before, so play still starts exactly where the match landed.
    final api = context.read<AuthProvider>().apiService;
    final lib = context.read<LibraryProvider>();
    final needsLoad = player.currentItemId != widget.itemId;
    Map<String, dynamic>? fullItem;
    if (needsLoad) {
      if (api == null) {
        showOverlayToast(context, l.bookmarksNotConnected,
            icon: Icons.cloud_off_rounded);
        return;
      }
      fullItem = await api.getLibraryItem(widget.itemId);
      if (fullItem == null) {
        if (mounted) {
          showOverlayToast(context, l.findInAudiobookNotFound,
              icon: Icons.error_outline_rounded);
        }
        return;
      }
      if (!mounted) return;
    }
    final coverUrl = lib.getCoverUrl(widget.itemId);

    if (goToPlayer && mounted) {
      Navigator.of(context).pop(); // close the reader
      AppShell.goToAbsorbingGlobal();
    }

    if (!needsLoad) {
      await player.seekTo(Duration(milliseconds: (seconds * 1000).round()));
      if (!player.isPlaying) player.play();
    } else {
      final media = fullItem!['media'] as Map<String, dynamic>? ?? {};
      final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
      final error = await player.playItem(
        api: api!,
        itemId: widget.itemId,
        title: metadata['title'] as String? ?? widget.title,
        author: metadata['authorName'] as String? ?? '',
        coverUrl: coverUrl,
        totalDuration:
            (media['duration'] is num) ? (media['duration'] as num).toDouble() : 0.0,
        chapters: (media['chapters'] as List<dynamic>?) ?? [],
        startTime: seconds,
        forceStartTime: true,
        libraryId: fullItem['libraryId'] as String?,
      );
      if (error != null) {
        debugPrint('[FindAudio] playItem failed: $error');
        if (mounted) {
          showOverlayToast(context, error, icon: Icons.error_outline_rounded);
        }
        return;
      }
    }

    if (!goToPlayer && mounted) {
      if (passageCfi != null) {
        _flashHighlight(passageCfi, duration: const Duration(seconds: 8));
      }
      showOverlayToast(context, l.findInAudiobookPlaying,
          icon: Icons.headphones_rounded);
    }
  }

  void _highlightSearchHit(String cfi) {
    // The jump behind this ran display() twice in quick succession, which
    // leaves the page/percent bar stale until the next page turn (the final
    // relocated event never reaches the handlers - reportLocation() alone
    // didn't fix it on device). Read the location directly and push the
    // numbers into state ourselves.
    _refreshLocationAfterJump();
    _flashHighlight(cfi);
  }

  /// Load this book into the player and start it, for read along pressed
  /// while something else (or nothing) is playing - pressing the feature IS
  /// the intent to hear this book. False when it could not start (offline
  /// with no API, or the item failed to load).
  Future<bool> _ensureThisBookPlaying() async {
    final player = AudioPlayerService();
    if (player.currentItemId == widget.itemId &&
        player.currentEpisodeId == null) {
      if (!player.isPlaying) await player.play();
      return true;
    }
    final api = context.read<AuthProvider>().apiService;
    final lib = context.read<LibraryProvider>();
    if (api == null) return false;
    final fullItem = await api.getLibraryItem(widget.itemId);
    if (fullItem == null || !mounted) return false;
    final media = fullItem['media'] as Map<String, dynamic>? ?? {};
    final metadata = media['metadata'] as Map<String, dynamic>? ?? {};
    final error = await player.playItem(
      api: api,
      itemId: widget.itemId,
      title: metadata['title'] as String? ?? widget.title,
      author: metadata['authorName'] as String? ?? '',
      coverUrl: lib.getCoverUrl(widget.itemId),
      totalDuration:
          (media['duration'] is num) ? (media['duration'] as num).toDouble() : 0.0,
      chapters: (media['chapters'] as List<dynamic>?) ?? [],
      libraryId: fullItem['libraryId'] as String?,
    );
    return error == null;
  }

  /// Toggle read along (episodes have no ebook). Reuses the live-transcript
  /// pipeline for lines, so the cache is shared with the player overlay. A
  /// book that isn't playing yet gets loaded and started - nobody presses
  /// read along on a book they don't want to hear.
  Future<void> _loadNarration(ApiService api, File epub) async {
    try {
      final n = await NarrationService.instance.overlayFor(api, widget.itemId, epub: epub);
      if (n == null || !mounted) return;
      _narrationApi = api;
      _narrationLib = context.read<LibraryProvider>();
      setState(() {
        _narration = n.overlay;
        _narrationFromServer = n.fromServer;
      });
      unawaited(_narrationOpenAtAudio());
      debugPrint('[ReadAlong] ${widget.itemId} is narrated (${n.fromServer ? 'server' : 'EPUB'}): '
          '${n.overlay.clips.length} sentences');
    } catch (e) {
      debugPrint('[ReadAlong] narration check failed: $e');
    }
  }

  /// The narrated sentence named by a script answer of {href, ids}: the
  /// first id in it that the narration reads.
  OverlayClip? _narrationClipIn(Object? raw) {
    final n = _narration;
    if (n == null || raw is! String || raw.isEmpty) return null;
    final page = jsonDecode(raw) as Map<String, dynamic>;
    final href = page['href'] as String? ?? '';
    final byId = <String, OverlayClip>{};
    for (final c in n.clips) {
      final f = c.fragment;
      if (f != null && MediaOverlay.sameDoc(c.textHref, href)) byId.putIfAbsent(f, () => c);
    }
    for (final id in (page['ids'] as List<dynamic>? ?? const []).whereType<String>()) {
      final c = byId[id];
      if (c != null) return c;
    }
    return n.clipFor(href, null);
  }

  /// The first narrated sentence on the page in view.
  Future<OverlayClip?> _narrationClipOnPage() async {
    final wc = _epubController?.webViewController;
    if (_narration == null || wc == null) return null;
    try {
      await wc.evaluateJavascript(source: _narrationBootstrapSource());
      return _narrationClipIn(await wc.evaluateJavascript(
          source: 'window.__absorbMO ? __absorbMO.onPage() : ""'));
    } catch (e) {
      debugPrint('[ReadAlong] narration page lookup failed: $e');
      return null;
    }
  }

  /// The book time of the first narrated sentence on the page in view.
  Future<double?> _narrationTimeOnPage() async {
    final clip = await _narrationClipOnPage();
    final n = _narration;
    return clip == null || n == null ? null : n.startOf(clip);
  }

  /// Plays the narration from the sentence [from]: a seek when this book is
  /// already in the player, otherwise a start there. An Audiobookshelf book
  /// streams it, or offline offers the download. Null when the download
  /// question took over and nothing more needs saying.
  Future<bool?> _playNarrationFrom(OverlayClip? from) async {
    final player = AudioPlayerService();
    final n = _narration;
    if (player.currentItemId == widget.itemId && player.currentEpisodeId == null) {
      if (from != null && n != null) {
        await player.seekTo(Duration(milliseconds: (n.startOf(from) * 1000).round()));
      }
      if (!player.isPlaying) await player.play(fromUi: true);
      return true;
    }
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return false;
    final cover = context.read<LibraryProvider>().getCoverUrl(widget.itemId);
    if (!api.isBookOrbit &&
        context.read<LibraryProvider>().isOffline &&
        !NarrationService.instance.hasLocalAudio(widget.itemId)) {
      await showNarrationDownloadDialog(context,
          itemId: widget.itemId,
          title: widget.title,
          coverUrl: cover,
          libraryId: context.read<LibraryProvider>().selectedLibraryId);
      return null;
    }
    final item = await api.getLibraryItem(widget.itemId);
    if (item == null || !mounted) return false;
    var ok = false;
    try {
      ok = await NarrationService.instance.play(api, item, from: from, coverUrl: cover);
    } catch (e) {
      debugPrint('[ReadAlong] starting the narration failed: $e');
    }
    return ok;
  }

  /// "Play from here" on a narrated book: the selected sentence's own timing,
  /// then read along from it.
  Future<void> _playNarrationFromCfi(String cfi) async {
    final l = AppLocalizations.of(context)!;
    final n = _narration;
    final wc = _epubController?.webViewController;
    if (n == null || wc == null) return;
    OverlayClip? clip;
    try {
      await wc.evaluateJavascript(source: _narrationBootstrapSource());
      clip = _narrationClipIn(await wc.evaluateJavascript(
          source: 'window.__absorbMO ? __absorbMO.idsAt(${jsonEncode(cfi)}) : ""'));
    } catch (e) {
      debugPrint('[ReadAlong] selection lookup failed: $e');
    }
    if (!mounted) return;
    if (clip == null) {
      showOverlayToast(context, l.findInAudiobookNotFound, icon: Icons.search_off_rounded);
      return;
    }
    debugPrint('[ReadAlong] play from the selection: ${clip.textHref}#${clip.fragment} '
        'at ${n.startOf(clip).toStringAsFixed(1)}s');
    final ok = await _playNarrationFrom(clip);
    if (ok == null || !mounted) return;
    if (!ok) {
      showOverlayToast(context, l.narrationNone, icon: Icons.headphones_rounded);
      return;
    }
    if (!_readAlongOn) await _startNarrationReadAlong();
  }

  bool _narrationOpenedAtAudio = false;

  /// Opening the reader on a narrated book: go to the sentence the audio is
  /// on. Reading ahead moved the audio along when the reader closed, so this
  /// is where both left off; Read stands in for Find in ebook on these.
  Future<void> _narrationOpenAtAudio() async {
    final n = _narration;
    if (_narrationOpenedAtAudio || n == null || !_useNarration || !_didLoadRescue) return;
    if (widget.openAtCfi != null || widget.findText != null || widget.startReadAlong) return;
    _narrationOpenedAtAudio = true;
    final player = AudioPlayerService();
    // Find in ebook names the spot, whether or not it is ahead of the page.
    double? at = widget.openAtAudioSeconds;
    if (at == null && player.currentItemId == widget.itemId && player.currentEpisodeId == null) {
      at = player.position.inMilliseconds / 1000.0;
    } else if (at == null) {
      final local = await ProgressSyncService().getLocal(widget.itemId);
      final saved = _narrationLib?.getProgressData(widget.itemId);
      final localAt = (local?['timestamp'] as num?)?.toInt() ?? 0;
      final savedAt = (saved?['lastUpdate'] as num?)?.toInt() ?? 0;
      final newer = local == null
          ? saved
          : saved == null
              ? local
              : (localAt >= savedAt ? local : saved);
      final heard = (newer?['currentTime'] as num?)?.toDouble() ?? 0;
      if (heard <= 0) return;
      // Already on the sentence the audio stopped at: nothing moves.
      final readAt = await _narrationTimeOnPage();
      if (readAt != null && (heard - readAt).abs() <= 1) return;
      at = heard;
    }
    if (!mounted) return;
    final clip = n.clipAt(at);
    final id = clip?.fragment;
    final wc = _epubController?.webViewController;
    if (clip == null || id == null || wc == null) return;
    debugPrint('[ReadAlong] opened while the narration is at ${clip.textHref}#$id - going there');
    _rememberSpot(EbookSpotReason.beforeSync);
    await wc.evaluateJavascript(source: _narrationBootstrapSource());
    final go = 'window.__absorbMO && __absorbMO.go(${jsonEncode(clip.textHref)}, ${jsonEncode(id)})';
    await wc.evaluateJavascript(source: go);
    // The font and the first re-displays can still reflow the book after the
    // jump and leave it a page or more off the sentence: look again, and go
    // back to it unless the page has been moved by hand since.
    final openedAt = DateTime.now();
    for (final wait in const [1500, 2000]) {
      await Future.delayed(Duration(milliseconds: wait));
      if (!mounted || _readAlongOn || _userMovedAt.isAfter(openedAt)) return;
      final where = await wc.evaluateJavascript(
          source: 'window.__absorbMO ? __absorbMO.where(${jsonEncode(clip.textHref)}, ${jsonEncode(id)}) : ""');
      if (where == 'on' || where == 'missing' || where == null || where == '') continue;
      debugPrint('[ReadAlong] the page settled $where of the narration - going there again');
      await wc.evaluateJavascript(source: go);
    }
  }

  // Where reading has got to in narration time, noted as pages turn, so
  // leaving by any route can hand it to the narration without the page.
  double? _narrationReadAt;
  Timer? _narrationSpotTimer;
  ApiService? _narrationApi;
  LibraryProvider? _narrationLib;

  void _noteNarrationSpot() {
    _narrationSpotTimer?.cancel();
    _narrationSpotTimer = Timer(const Duration(milliseconds: 1200), () async {
      if (!mounted || _readAlongOn) return;
      final t = await _narrationTimeOnPage();
      if (t != null) _narrationReadAt = t;
    });
  }

  /// Reading ahead of the narration, then leaving the reader: the narration
  /// moves to the page you reached, so play picks up where you were reading.
  /// Uses nothing from the page or the widget tree, so it can run on dispose.
  Future<void> _narrationCarryReadingSpot() async {
    final n = _narration;
    final t = _narrationReadAt;
    if (n == null || t == null || !_useNarration || _readAlongOn) return;
    _narrationReadAt = null;
    final player = AudioPlayerService();
    final inPlayer = player.currentItemId == widget.itemId && player.currentEpisodeId == null;
    if (inPlayer && player.isPlaying) return;
    final local = await ProgressSyncService().getLocal(widget.itemId);
    final heard = inPlayer
        ? player.position.inMilliseconds / 1000.0
        : (local?['currentTime'] as num?)?.toDouble() ??
            (_narrationLib?.getProgressData(widget.itemId)?['currentTime'] as num?)?.toDouble() ??
            0;
    if (t <= heard + 20) return;
    debugPrint('[ReadAlong] read ahead of the narration '
        '(${heard.toStringAsFixed(0)}s -> ${t.toStringAsFixed(0)}s) - moving it to the page');
    if (inPlayer) {
      await player.seekTo(Duration(milliseconds: (t * 1000).round()));
      return;
    }
    final duration = n.duration;
    await ProgressSyncService().saveLocal(
      itemId: widget.itemId,
      currentTime: t,
      duration: duration,
      speed: (local?['speed'] as num?)?.toDouble() ?? 1.0,
    );
    try {
      await _narrationApi?.updateProgress(widget.itemId, currentTime: t, duration: duration);
    } catch (e) {
      debugPrint('[ReadAlong] narration spot not sent: $e');
    }
  }

  // Disappearing Ink starts to show the sentence after the one being read.
  OverlayClip? _inkClip;
  OverlayClip? _inkClipNext;

  OverlayClip? _clipAfter(MediaOverlay n, OverlayClip clip) {
    if (identical(clip, _inkClip)) return _inkClipNext;
    _inkClip = clip;
    _inkClipNext = null;
    final i = n.clips.indexOf(clip);
    for (var k = i + 1; i >= 0 && k < n.clips.length && k <= i + 4; k++) {
      if (n.clips[k].fragment != null) {
        _inkClipNext = n.clips[k];
        break;
      }
    }
    return _inkClipNext;
  }

  /// The read along color as the page can show it: yellow is lost on white.
  int _colorOnPage(int argb) =>
      readableOnPage(Color(argb), _resolvePalette(context).bgColor).toARGB32();

  String _narrationBootstrapSource() => narrationBootstrap(_colorOnPage(LyricsService.instance.readAlongColor),
      eink: PlayerSettings.einkMode,
      style: LyricsService.instance.readAlongStyle,
      bgArgb: _resolvePalette(context).bgColor.toARGB32());

  /// Disappearing Ink hides what hasn't been read yet, so the page shows
  /// whole while the reader is browsing somewhere else in the book. A pause
  /// leaves the page as it is, written as far as the voice got. Said again
  /// a couple of times a second, for a page that was loaded afresh, and to
  /// hear back whether the look is running.
  void _syncInkRest() {
    if (LyricsService.instance.readAlongStyle != 'ink') {
      _inkOn = false;
      _syncInkHold();
      return;
    }
    _syncInkHold();
    final rest = _readAlongBrowsing;
    if (rest == _inkResting && ++_inkRestTick % 5 != 0) return;
    _inkResting = rest;
    try {
      _epubController?.webViewController
          ?.evaluateJavascript(
              source: 'window.__absorbInk ? (__absorbInk.rest($rest), __absorbInk.on ? "on" : "off") : "off"')
          .then((on) {
        if (!mounted) return;
        _inkOn = _readAlongOn && on == 'on';
        _syncInkHold();
      }).catchError((_) => null);
    } catch (_) {}
  }

  /// Read along from the narration's own timings. A book that isn't playing
  /// starts at the first sentence on the page in view.
  Future<void> _startNarrationReadAlong({bool fromResume = false}) async {
    final l = AppLocalizations.of(context)!;
    final player = AudioPlayerService();
    final playingThis =
        player.currentItemId == widget.itemId && player.currentEpisodeId == null;
    if (!playingThis) {
      if (fromResume) return;
      final ok = await _playNarrationFrom(await _narrationClipOnPage());
      if (ok == null || !mounted) return;
      if (!ok) {
        showOverlayToast(context, l.readAlongNeedsPlaying, icon: Icons.headphones_rounded);
        return;
      }
    }
    if (_autoScroll) {
      await _autoScrollStopJs();
      if (mounted) {
        setState(() {
          _autoScroll = false;
          _autoScrollPaused = false;
        });
      }
    }
    // The chosen color lives in the preferences; the narration path has no
    // enable step of its own to read them, so it reads them here.
    await LyricsService.instance.reloadDisplayPrefs();
    await _epubController?.webViewController
        ?.evaluateJavascript(source: _narrationBootstrapSource());
    _narrationWentTo = null;
    _readAlongColor = LyricsService.instance.readAlongColor;
    _readAlongStyle = LyricsService.instance.readAlongStyle;
    if (mounted) {
      _stopSentenceAuto();
      setState(() {
        _readAlongOn = true;
        _narrationReadAlong = true;
        _readAlongBrowsing = false;
      });
      ReadAlongTime.instance.start(widget.itemId);
    }
    ScreenWake.hold('reader', true);
    await LyricsService.instance.refreshRoute();
    _narrationLastPos = -1;
    _readAlongTimer?.cancel();
    _readAlongTimer = Timer.periodic(
        const Duration(milliseconds: 150), (_) => _narrationTick());
    debugPrint('[ReadAlong] following the narration for ${widget.itemId}');
  }

  Future<void> _narrationTick({bool force = false}) async {
    final n = _narration;
    if (!mounted || !_readAlongOn || !_narrationReadAlong || n == null) return;
    if (_narrationTickBusy) return;
    final player = AudioPlayerService();
    if (player.currentItemId != widget.itemId) {
      _stopReadAlong();
      return;
    }
    _syncInkRest();
    if (_screenWakeHeldOff && player.isPlaying) _wakeScreenAgain();
    final svc = LyricsService.instance;
    if (++_narrationRouteTick % 33 == 0) unawaited(svc.refreshRoute());
    // The playhead runs ahead of what headphones are playing, so the clip is
    // picked for the moment being heard, with the same offset the transcript
    // uses. Sentence mode waits a beat more on top, so the last word is heard
    // before the sentence goes, except right after a seek, where the new spot
    // should show at once.
    final pos = player.position.inMilliseconds / 1000.0;
    final seeked = (pos - _narrationLastPos).abs() > 3;
    _narrationLastPos = pos;
    var heard = pos - svc.offsetSeconds;
    if (_sentenceMode && !seeked) heard -= 0.15 * player.speed;
    final clip = n.clipAt(heard);
    final id = clip?.fragment;
    if (clip == null || id == null) return;
    if (_sentenceMode) {
      _sentenceFollowClip(clip);
      return;
    }
    final wc = _epubController?.webViewController;
    if (wc == null) return;
    _narrationTickBusy = true;
    try {
      // After a skip the new place is written in afresh, not joined up with
      // where the writing was.
      if (seeked && _inkOn) {
        await wc.evaluateJavascript(source: 'window.__absorbInk && __absorbInk.jump()');
      }
      if (LyricsService.instance.readAlongColor != _readAlongColor) {
        _readAlongColor = LyricsService.instance.readAlongColor;
        await wc.evaluateJavascript(
            source: 'window.__absorbMO && __absorbMO.setColor("${cssHex(_colorOnPage(_readAlongColor))}")');
      }
      if (LyricsService.instance.readAlongStyle != _readAlongStyle) {
        _readAlongStyle = LyricsService.instance.readAlongStyle;
        await wc.evaluateJavascript(
            source: 'window.__absorbMO && __absorbMO.setStyle(${jsonEncode(_readAlongStyle)})');
      }
      var inkArgs = '';
      if (_readAlongStyle == 'ink') {
        final span = clip.end - clip.begin;
        final frac = span > 0 ? ((heard - n.startOf(clip)) / span).clamp(0.0, 1.0) : 1.0;
        final next = _clipAfter(n, clip);
        inkArgs = ', ${frac.toStringAsFixed(3)}, ${jsonEncode(next?.textHref)}, ${jsonEncode(next?.fragment)}';
      }
      final show = 'window.__absorbMO ? __absorbMO.show(${jsonEncode(clip.textHref)}, ${jsonEncode(id)}$inkArgs) : ""';
      var where = await wc.evaluateJavascript(source: show);
      if (where == '' || where == null) {
        // A layout change remounts the page and its script goes with it.
        await wc.evaluateJavascript(source: _narrationBootstrapSource());
        where = await wc.evaluateJavascript(source: show);
      }
      if (where is String && where != _narrationWhere && mounted) {
        setState(() => _narrationWhere = where as String);
      }
      if (_readAlongBrowsing) {
        // The narration reached the page being browsed: follow it again.
        if (_narrationOnScreen && DateTime.now().difference(_readAlongBrowseAt) > const Duration(seconds: 2)) {
          if (mounted) setState(() => _readAlongBrowsing = false);
        }
        return;
      }
      // A finger on the page is turning it. A swipe moves the page before
      // the finger lifts, and following the voice in that moment pulled the
      // page straight back, so it is the reader's until they let go.
      if (!force && _curlPointer != null) return;
      final now = DateTime.now();
      if (!force && now.difference(_narrationTurnAt) < const Duration(milliseconds: 700)) return;
      if (_scroll && (where == 'after' || where == 'before' || where == 'low')) {
        _narrationTurnAt = now;
        await wc.evaluateJavascript(
            source: 'window.__absorbMO && __absorbMO.reveal(${jsonEncode(clip.textHref)}, ${jsonEncode(id)})');
      } else if (where == 'far-after' || where == 'far-before') {
        // Pages away (the reader opened short of it, or it was left behind):
        // straight there, not a page at a time.
        _narrationTurnAt = now;
        _readAlongTurnPending = now;
        debugPrint('[ReadAlong] narration is pages ${where == 'far-after' ? 'ahead' : 'back'} - '
            'going to ${clip.textHref}#$id');
        await wc.evaluateJavascript(
            source: 'window.__absorbMO && __absorbMO.go(${jsonEncode(clip.textHref)}, ${jsonEncode(id)})');
      } else if (where == 'after' || where == 'before') {
        // A sentence that starts on the page before is no reason to go back
        // while the words being heard are on this page: the turn forward
        // mid-sentence put them here, and going back only flipped the page
        // to and fro until the sentence ended.
        if (where == 'before' &&
            (await _narrationHeardSpot(wc, clip, id, heard))?['visible'] == true) {
          return;
        }
        _narrationTurnAt = now;
        _readAlongTurnPending = now;
        _followTurn(where == 'after');
      } else if (where == 'missing' && !identical(_narrationWentTo, clip)) {
        _narrationWentTo = clip;
        _narrationTurnAt = now;
        _readAlongTurnPending = now;
        debugPrint('[ReadAlong] narration moved to ${clip.textHref}#$id');
        await wc.evaluateJavascript(
            source: 'window.__absorbMO && __absorbMO.go(${jsonEncode(clip.textHref)}, ${jsonEncode(id)})');
      } else if (where == 'on') {
        // The sentence starts on this page but may run onto the next. The
        // voice is placed in its text by time, so the page turns once the
        // part being heard is over there, instead of waiting at the last
        // line until the next sentence begins.
        final d = await _narrationHeardSpot(wc, clip, id, heard);
        if (d != null && d['visible'] == false && d['dir'] == 1) {
          _narrationTurnAt = now;
          _readAlongTurnPending = now;
          debugPrint('[ReadAlong] the voice is on to the next page mid-sentence '
              '(${d['frac']}% into ${clip.textHref}#$id)');
          if (_scroll) {
            await wc.evaluateJavascript(
                source: 'window.__absorbMO && __absorbMO.reveal(${jsonEncode(clip.textHref)}, ${jsonEncode(id)})');
          } else {
            _followTurn(true);
          }
        }
      }
    } catch (e) {
      debugPrint('[ReadAlong] narration tick failed: $e');
    } finally {
      _narrationTickBusy = false;
    }
  }

  /// Where the words being heard sit inside the lit sentence, by time, and
  /// whether that spot is on the page in view. Null for a sentence too short
  /// to place anything in, or when the page script did not answer.
  Future<Map<String, dynamic>?> _narrationHeardSpot(
    InAppWebViewController wc,
    OverlayClip clip,
    String id,
    double heard,
  ) async {
    final n = _narration;
    if (n == null) return null;
    final span = clip.end - clip.begin;
    if (span <= 1.0) return null;
    // A clip's own times count from the start of its audio file, and [heard]
    // from the start of the book, so the clip is placed on the book's
    // timeline first. Without that every sentence past the first file looked
    // finished the moment it began, and the page turned straight away.
    final frac = ((heard - n.startOf(clip)) / span).clamp(0.0, 1.0);
    if (frac <= 0.05) return null;
    final raw = await wc.evaluateJavascript(
        source: 'window.__absorbMO ? __absorbMO.heard(${jsonEncode(clip.textHref)}, '
            '${jsonEncode(id)}, ${frac.toStringAsFixed(3)}) : ""');
    if (raw is! String || raw.isEmpty) return null;
    try {
      final d = jsonDecode(raw) as Map<String, dynamic>;
      if (d['held'] != true) return null;
      d['frac'] = (frac * 100).round();
      return d;
    } catch (_) {
      return null;
    }
  }

  Future<void> _toggleReadAlong() async {
    final l = AppLocalizations.of(context)!;
    if (_readAlongOn) {
      _stopReadAlong();
      return;
    }
    // Following the book's own narration or transcribing depends on what the
    // book is, so a tap in the first moments waits for that answer.
    final lookups = [
      if (_narrationLookup != null) _narrationLookup!,
      if (_audioMetaLookup != null) _audioMetaLookup!,
    ];
    if (lookups.isNotEmpty) {
      await Future.wait(lookups).timeout(const Duration(seconds: 8), onTimeout: () => const []);
      if (!mounted) return;
    }
    if (_useNarration) {
      await _startNarrationReadAlong();
      return;
    }
    debugPrint('[ReadAlong] ${widget.itemId} is not narrated here - transcribing to follow along');
    final player = AudioPlayerService();
    if (player.currentItemId != widget.itemId ||
        player.currentEpisodeId != null) {
      final ok = await _ensureThisBookPlaying();
      if (!ok || !mounted) {
        if (mounted) {
          showOverlayToast(context, l.readAlongNeedsPlaying,
              icon: Icons.headphones_rounded);
        }
        return;
      }
    }
    if (!await PlayerSettings.getTranscriptionEnabled()) {
      if (mounted) {
        showOverlayToast(context, l.transcriptionDisabledHint,
            icon: Icons.record_voice_over_rounded);
      }
      return;
    }
    if (!TranscriptionService.instance.canTranscribeBook(widget.itemId)) {
      if (mounted) {
        await promptDownloadForTranscription(context,
            itemId: widget.itemId, title: widget.title);
      }
      return;
    }
    await _startReadAlong();
  }

  /// Picks read along back up after the app was backgrounded, without
  /// touching playback: coming back must never pause what you are hearing.
  Future<void> _resumeReadAlong() async {
    final player = AudioPlayerService();
    bool stillWanted() =>
        mounted &&
        _readerActive &&
        !_readAlongOn &&
        player.currentItemId == widget.itemId &&
        player.currentEpisodeId == null;
    if (!stillWanted()) return;
    if (_useNarration) {
      debugPrint('[ReadAlong] back in the foreground - following the narration again');
      await _startNarrationReadAlong(fromResume: true);
      return;
    }
    if (!await PlayerSettings.getTranscriptionEnabled()) return;
    if (!stillWanted() ||
        !TranscriptionService.instance.canTranscribeBook(widget.itemId)) {
      return;
    }
    debugPrint('[ReadAlong] back in the foreground - picking up again');
    await _startReadAlong(holdPlayback: false);
  }

  Future<void> _startReadAlong({bool holdPlayback = true}) async {
    final player = AudioPlayerService();
    // Read along turns the pages itself, so the blind can't run at the same
    // time - one of them has to own the page.
    if (_autoScroll) {
      await _autoScrollStopJs();
      if (mounted) setState(() {
        _autoScroll = false;
        _autoScrollPaused = false;
      });
    }
    // Pause first: the runway fills faster against a still playhead, and
    // nobody wants to hear words the page can't show yet. A playing book
    // resumes by itself once ready; a paused one gets a toast.
    final wasPlaying = player.isPlaying;
    final hold = holdPlayback && wasPlaying;
    if (hold) await player.pause();
    _readAlongGateArmed = false;
    _readAlongGatePaused = hold;
    _readAlongGateWaiting = !wasPlaying;
    if (mounted) {
      _stopSentenceAuto();
      setState(() {
        _readAlongOn = true;
        _readAlongPrep = 'finding';
      });
      ReadAlongTime.instance.start(widget.itemId);
    }
    // Go to where the audio is before anything else. Waiting for the first
    // sentence to arrive and then paging forward from the saved spot took a
    // page turn per page between the two.
    await _readAlongJumpToAudio();
    if (!mounted || !_readAlongOn) return;
    setState(() => _readAlongPrep = 'listening');
    // The card's words came from the book's own timings, which this can't use.
    if (LyricsService.instance.followsBook) LyricsService.instance.disable();
    if (!LyricsService.instance.isOn) {
      await LyricsService.instance.enableForCurrent();
      _readAlongStartedPipeline = true;
    }
    if (!mounted || !_readAlongOn) return;
    LyricsService.instance.readerOwns = true;
    _readAlongColor = LyricsService.instance.readAlongColor;
    _readAlongMode = LyricsService.instance.readAlongMode;
    _readAlongStyle = LyricsService.instance.readAlongStyle;
    _readAlongLastPos = player.position.inMilliseconds / 1000.0;
    final wc = _epubController?.webViewController;
    await wc?.evaluateJavascript(source: _readAlongBootstrapSource());
    await wc?.evaluateJavascript(
        source: 'window.__absorbRA && __absorbRA.start()');
    // The first anchor may be behind the page you left the reader on.
    _readAlongAllowBack = true;
    _readAlongLastMatch = DateTime.now();
    _readAlongLost = false;
    _readAlongBrowsing = false;
    _readAlongSeekAt = null;
    ScreenWake.hold('reader', true);
    _readAlongTimer?.cancel();
    // 100ms so a word is never skipped at 2x: the sweep below moves at most
    // one word per tick, ten words a second.
    _readAlongTimer = Timer.periodic(
        const Duration(milliseconds: 100), (_) => _readAlongTick());
    debugPrint('[ReadAlong] enabled for ${widget.itemId}');
  }

  // Word by word repaints the page several times a second; on e-ink every
  // one is a flash, so there read along follows by sentence whatever the
  // setting says.
  bool get _readAlongWordMode =>
      !PlayerSettings.einkMode && LyricsService.instance.readAlongMode == 'word';

  String _readAlongBootstrapSource() {
    final p = _resolvePalette(context);
    return readAlongBootstrap(_colorOnPage(_readAlongColor),
        eink: PlayerSettings.einkMode,
        style: _readAlongStyle,
        fgArgb: p.fgColor.toARGB32(),
        bgArgb: p.bgColor.toARGB32());
  }

  /// Put the page where the audio is. The book's own lines at the playhead
  /// are the best needle when the transcript already has them; otherwise
  /// listen to a short window around the playhead. Not finding it is not
  /// fatal - the whole-book scan still runs once lines arrive.
  Future<void> _readAlongJumpToAudio() async {
    final player = AudioPlayerService();
    final pos = player.position.inMilliseconds / 1000.0;
    String? chapterHint;
    final chapters = player.chapters;
    final chIdx =
        ChapterLookup.indexAtWithGrace(chapters, pos, player.totalDuration);
    if (chIdx != null) {
      final t = ((chapters[chIdx] as Map<String, dynamic>)['title'] as String?)
          ?.trim();
      if (t != null && t.isNotEmpty) chapterHint = t;
    }
    final store = TranscriptLineStore.instance;
    String? text;
    var source = 'transcript';
    final near = store.lineNear(widget.itemId, pos, holdAfter: 4, preShow: 4);
    if (near != null && near.exact && !near.approx) {
      final run = store
          .fromLine(widget.itemId, near.start, 3)
          .where((l) => l.exact && !l.approx)
          .map((l) => l.text.trim())
          .join(' ');
      text = run.isEmpty ? near.text.trim() : run;
      source = 'cached lines';
    }
    Map<String, dynamic>? decision;
    var err = 4.0;
    try {
      if (text != null) {
        decision = await _decideFindTarget(text, chapterHint,
            nearSeconds: pos);
      }
      // Whisper around the playhead: a short window first, a longer one if
      // the words were too ordinary to pin down.
      for (final window in const [12.0, 30.0]) {
        if (decision != null || !mounted || !_readAlongOn) break;
        final r = await _transcribeForJump(pos, window);
        if (r == null) break;
        source = '${window.toStringAsFixed(0)}s window';
        err = window / 2;
        decision = await _decideFindTarget(r, chapterHint, nearSeconds: pos);
      }
    } catch (e) {
      debugPrint('[ReadAlong] find place failed: $e');
    }
    if (!mounted || !_readAlongOn) return;
    if (decision == null) {
      debugPrint('[ReadAlong] could not place the audio in the book '
          '(pos ${pos.toStringAsFixed(1)}s, $source) - following from here');
      return;
    }
    final jumped = await _jumpToFindHit(
        decision['href'] as String, decision['excerpt'] as String);
    debugPrint('[ReadAlong] placed the audio at ${pos.toStringAsFixed(1)}s '
        'via $source -> ${decision['href']} jumped=$jumped');
    // The window sat around the playhead, so its middle is where the audio
    // was. The lines that follow pin it exactly.
    if (jumped && decision['s'] is num && decision['e'] is num) {
      final mid = ((decision['s'] as num) + (decision['e'] as num)) / 2;
      unawaited(_rememberEbookHit(decision, pos, mid, err));
    }
  }

  /// A transcript of [window] seconds around [pos], or null when the engine
  /// can't (busy for too long, nothing downloaded, silence). The lines are
  /// kept with the rest of the book's, so read along starts after them
  /// instead of hearing the same audio again.
  Future<String?> _transcribeForJump(double pos, double window) async {
    final key = LyricsService.playerKey();
    if (key == null) return null;
    final player = AudioPlayerService();
    final chunker = TranscriptChunker(
      key: key,
      epubItemId: player.currentEpisodeId == null ? player.currentItemId : null,
    );
    for (var attempt = 0; attempt < 8; attempt++) {
      try {
        final r = await chunker.transcribeInto(
          start: (pos - window / 2).clamp(0.0, double.infinity),
          windowSeconds: window,
          preferAccuracy: false,
        );
        final t = r.text.trim();
        return t.isEmpty ? null : t;
      } on TranscriptionException catch (e) {
        if (e.kind == TranscriptionError.busy) {
          await Future.delayed(const Duration(milliseconds: 700));
          if (!mounted || !_readAlongOn) return null;
          continue;
        }
        debugPrint('[ReadAlong] find place transcription failed: $e');
        return null;
      }
    }
    return null;
  }

  /// Centre-screen card while read along gets going, like Find in ebook's:
  /// what it is doing and how far along the runway is.
  Widget _readAlongPrepCard(Color bg, Color fg, Color accent) {
    final svc = LyricsService.instance;
    final listening = _readAlongPrep == 'listening';
    return AnimatedBuilder(
      animation: svc,
      builder: (ctx, _) {
        final l = AppLocalizations.of(ctx)!;
        final gate = svc.gateProgress;
        final text = listening
            ? (gate != null && gate > 0
                ? '${l.lyricsListeningAhead} ${(gate * 100).round()}%'
                : l.lyricsListeningAhead)
            : l.findInEbookSearching;
        // An indeterminate bar animates forever, which e-ink hates.
        final value = listening ? gate : (PlayerSettings.einkMode ? 0.0 : null);
        return Container(
          width: 280,
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: fg.withValues(alpha: 0.15)),
            boxShadow: PlayerSettings.einkMode
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(listening ? Icons.hearing_rounded : Icons.manage_search_rounded,
                      size: 18, color: fg.withValues(alpha: 0.7)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      text,
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: fg.withValues(alpha: 0.9)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: value,
                  minHeight: 5,
                  backgroundColor: fg.withValues(alpha: 0.1),
                  valueColor: AlwaysStoppedAnimation(accent),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// The same transcript sync adjuster the player overlay has, for tuning
  /// read along against Bluetooth latency without leaving the reader. Lives
  /// in the bottom chrome, so it is there whenever the controls are.
  Widget _backToNarrationButton(Color accent) {
    return FilledButton.tonalIcon(
      onPressed: _backToNarration,
      icon: const Icon(Icons.my_location_rounded, size: 16),
      label: Text(AppLocalizations.of(context)!.readAlongBackToNarration),
      style: FilledButton.styleFrom(
        visualDensity: VisualDensity.compact,
        backgroundColor: accent.withValues(alpha: 0.18),
        foregroundColor: accent,
      ),
    );
  }

  Widget _readAlongSyncPill(Color fg) {
    final svc = LyricsService.instance;
    // The start-up card already says what the pill would, in the middle of
    // the page; showing both reads as two different things happening.
    if (_readAlongPrep != null) return const SizedBox.shrink();
    return AnimatedBuilder(
      animation: svc,
      builder: (context, _) {
        if (_readAlongLost && !_narrationReadAlong) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: fg.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.hearing_disabled_rounded,
                    size: 13, color: fg.withValues(alpha: 0.6)),
                const SizedBox(width: 8),
                Text(
                  AppLocalizations.of(context)!.readAlongLost,
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: fg.withValues(alpha: 0.75)),
                ),
              ],
            ),
          );
        }
        // After the gate, a seek can still land outside the transcript; the
        // next chunk takes a few seconds and until then nothing lights up.
        final gate = _narrationReadAlong
            ? null
            : (svc.gateProgress ?? (svc.buffering ? 0.0 : null));
        if (gate != null) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: fg.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(
                    value: gate > 0 ? gate : null,
                    strokeWidth: 2,
                    color: fg.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  gate > 0
                      ? '${AppLocalizations.of(context)!.lyricsListeningAhead} '
                          '${(gate * 100).round()}%'
                      : AppLocalizations.of(context)!.lyricsListeningAhead,
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: fg.withValues(alpha: 0.75)),
                ),
              ],
            ),
          );
        }
        final ms = svc.offsetMs;
        final label = ms == 0
            ? '0'
            : '${ms > 0 ? '+' : '-'}${(ms.abs() / 1000).toStringAsFixed(2)}s';
        Widget button(IconData icon, int delta) => RemoteTap(
              behavior: HitTestBehavior.opaque,
              onTap: () => svc.nudgeOffset(delta),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: Icon(icon, size: 16, color: fg.withValues(alpha: 0.75)),
              ),
            );
        return Container(
          decoration: BoxDecoration(
            color: fg.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 2),
                child: Icon(
                    svc.onBluetooth
                        ? Icons.bluetooth_rounded
                        : Icons.volume_up_rounded,
                    size: 13,
                    color: fg.withValues(alpha: 0.5)),
              ),
              button(Icons.remove_rounded, -50),
              // Long press to drop back to no offset.
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onLongPress: svc.clearOffset,
                child: SizedBox(
                  width: 52,
                  child: Text(label,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: fg.withValues(alpha: 0.75))),
                ),
              ),
              button(Icons.add_rounded, 50),
              const SizedBox(width: 4),
            ],
          ),
        );
      },
    );
  }

  void _stopReadAlong() {
    ReadAlongTime.instance.stop();
    _readAlongTimer?.cancel();
    _readAlongTimer = null;
    _flushEbookPush();
    if (_narrationReadAlong) {
      _narrationReadAlong = false;
      _narrationWentTo = null;
      try {
        _epubController?.webViewController
            ?.evaluateJavascript(source: 'window.__absorbMO && __absorbMO.clear()')
            .catchError((_) => null);
      } catch (_) {}
    }
    // Runs from dispose() too, when the WebView may already be on its way out.
    try {
      _epubController?.webViewController
          ?.evaluateJavascript(source: 'window.__absorbRA && __absorbRA.stop()')
          .catchError((_) => null);
      // The narration path has no stop of its own to end Disappearing Ink.
      _epubController?.webViewController
          ?.evaluateJavascript(source: 'window.__absorbInk && __absorbInk.stop()')
          .catchError((_) => null);
    } catch (_) {}
    _inkResting = null;
    _inkOn = false;
    _syncInkHold();
    _readAlongLineStart = null;
    _readAlongPageWords = 0;
    _readAlongLineWords = 0;
    _readAlongWordIndex = -1;
    _readAlongAt = -1;
    _readAlongAllowBack = false;
    _readAlongSeekAt = null;
    _readAlongLastMatch = null;
    _readAlongLost = false;
    _readAlongBrowsing = false;
    _readAlongGateArmed = false;
    _readAlongGateWaiting = false;
    if (_readAlongPrep != null) {
      _readAlongPrep = null;
      if (mounted) setState(() {});
    }
    // Leaving during the wait: put playback back the way it was found, or
    // the book sits paused with nothing on screen to say why.
    if (_readAlongGatePaused) {
      _readAlongGatePaused = false;
      final player = AudioPlayerService();
      if (!player.isPlaying && player.currentItemId == widget.itemId) {
        debugPrint('[ReadAlong] stopped while paused for the runway, resuming');
        unawaited(player.play(logDetail: 'read along stopped', fromUi: true));
      }
    }
    LyricsService.instance.readerOwns = false;
    _syncScreenWake();
    if (_readAlongStartedPipeline) {
      LyricsService.instance.disable();
      _readAlongStartedPipeline = false;
    }
    if (!_readAlongOn) return;
    _readAlongOn = false;
    if (mounted && !_closing) setState(() {});
  }

  /// Being torn down, where the state is still mounted but can't rebuild.
  bool _closing = false;

  Future<void> _readAlongTick() async {
    if (!mounted || !_readAlongOn) return;
    final player = AudioPlayerService();
    if (player.currentItemId != widget.itemId) {
      _stopReadAlong();
      return;
    }
    _syncInkRest();
    if (_screenWakeHeldOff && player.isPlaying) _wakeScreenAgain();
    final svc = LyricsService.instance;
    // Changing the color or word/sentence tracking in settings applies without
    // leaving the reader.
    if (svc.readAlongColor != _readAlongColor) {
      _readAlongColor = svc.readAlongColor;
      _epubController?.webViewController?.evaluateJavascript(
          source: 'window.__absorbRA && '
              '__absorbRA.setColor("${cssHex(_colorOnPage(_readAlongColor))}")');
    }
    if (svc.readAlongMode != _readAlongMode) {
      _readAlongMode = svc.readAlongMode;
      _readAlongLineStart = null;
    }
    if (svc.readAlongStyle != _readAlongStyle) {
      _readAlongStyle = svc.readAlongStyle;
      // The page drops what it has lit, so the sentence is found again.
      _readAlongLineStart = null;
      _epubController?.webViewController?.evaluateJavascript(
          source: 'window.__absorbRA && __absorbRA.setStyle(${jsonEncode(_readAlongStyle)})');
    }
    // Same runway gate as the live transcript: painting before it is banked
    // means the first stall leaves the page stuck on a stale sentence.
    if (svc.gateProgress != null) {
      if (_readAlongGateArmed) {
        _readAlongGateArmed = false;
        if (player.isPlaying) {
          _readAlongGatePaused = true;
          debugPrint('[ReadAlong] pausing while the runway builds');
          await player.pause();
        } else {
          _readAlongGateWaiting = true;
        }
      } else if (_readAlongGatePaused && player.isPlaying) {
        // Pressed play during the wait: their call, don't touch it again.
        _readAlongGatePaused = false;
      }
      return;
    }
    _readAlongGateArmed = false;
    if (_readAlongPrep != null && mounted) {
      setState(() => _readAlongPrep = null);
    }
    if (_readAlongGatePaused) {
      _readAlongGatePaused = false;
      if (!player.isPlaying) {
        debugPrint('[ReadAlong] runway ready, resuming');
        await player.play(logDetail: 'read along ready', fromUi: true);
      }
    } else if (_readAlongGateWaiting) {
      // The card leaving and the first sentence lighting up say it all.
      _readAlongGateWaiting = false;
    }
    final pos = player.position.inMilliseconds / 1000.0;
    // Same sync offset the player uses, so headphones don't run the reader's
    // coloring ahead of the voice either.
    final heard = pos - svc.offsetSeconds;
    // The overlay shows a line a beat early because that reads like
    // subtitles; on the page it cuts the last word of every sentence off. A
    // small lead matched to the word timing, and almost no pre-show, so a
    // sentence gets heard through before the next one takes over.
    final line = TranscriptLineStore.instance.lineNear(
        widget.itemId, heard + 0.15 * player.speed, preShow: 0.15);
    // A seek re-anchors everything; without one, narration only moves
    // forward, so an older line surfacing again (overlapping cached lines,
    // a repeated phrase) must not drag the coloring back up the page.
    final seeked = (pos - _readAlongLastPos).abs() > 3;
    _readAlongLastPos = pos;
    if (seeked) {
      _readAlongAt = -1;
      _readAlongLineStart = null;
      _readAlongPageWords = 0;
      _readAlongAllowBack = true;
      _readAlongSeekAt = DateTime.now();
      _readAlongLastMatch = DateTime.now();
      _epubController?.webViewController
          ?.evaluateJavascript(source: 'window.__absorbRA && __absorbRA.clear()')
          .catchError((_) => null);
      debugPrint('[ReadAlong] seek to ${pos.toStringAsFixed(1)}s, re-anchoring');
    }
    // A scrub is a run of seeks. Wait for the playhead to settle before
    // relocating, so dragging the slider produces one relocate, not one per
    // tick.
    final seekAt = _readAlongSeekAt;
    if (seekAt != null) {
      if (DateTime.now().difference(seekAt) < const Duration(milliseconds: 1500)) {
        return;
      }
      _readAlongSeekAt = null;
    }
    // Narration that doesn't match the page for a long stretch (an intro,
    // an ad read, an abridged edition) leaves the last sentence lit forever
    // otherwise. After 45s of playing with no match, say so and clear it;
    // locating carries on, and the next hit clears the message.
    final lastMatch = _readAlongLastMatch;
    if (!_readAlongLost &&
        !_readAlongBrowsing &&
        lastMatch != null &&
        player.isPlaying &&
        DateTime.now().difference(lastMatch) > const Duration(seconds: 45)) {
      _readAlongLost = true;
      _readAlongLineStart = null;
      _readAlongPageWords = 0;
      _epubController?.webViewController
          ?.evaluateJavascript(source: 'window.__absorbRA && __absorbRA.clear()')
          .catchError((_) => null);
      debugPrint('[ReadAlong] no match for 45s, marking lost');
      if (mounted) setState(() {});
    }
    // Previews carry guessed timing for text the audio hasn't reached. The
    // player overlay can dim them; a highlight in the book can't look
    // tentative, and anchoring on one freezes the never-go-backwards guard
    // when the real line lands - so read along waits for real coverage.
    if (line == null || line.approx || line.text.trim().isEmpty) return;
    if (!seeked &&
        _readAlongLineStart != null &&
        line.start < _readAlongLineStart!) {
      debugPrint('[ReadAlong] skipped a line that goes backwards: '
          '${line.start.toStringAsFixed(1)}s < '
          '${_readAlongLineStart!.toStringAsFixed(1)}s');
      return;
    }
    // A following line must not take over while the current sentence is
    // still being heard - but "heard" means its last word has had its turn,
    // not that the segment's trailing silence has run out, or every switch
    // lands a beat late.
    if (_readAlongLineStart != null &&
        line.start != _readAlongLineStart &&
        line.start > _readAlongLineStart! &&
        heard < _readAlongLineLastWord) {
      return;
    }
    if (line.start != _readAlongLineStart) {
      if (_readAlongLocating) return;
      _readAlongLineStart = line.start;
      _readAlongLineLastWord = line.wordStarts.isNotEmpty
          ? min(line.end, line.wordStarts.last + 0.35)
          : line.end - 0.1;
      _readAlongLineWords = line.words.length;
      var needle = line.text.trim();
      var needleExact = line.exact;
      // A line cached before word timing existed can only be followed whole.
      var wordMode = _readAlongWordMode && line.wordStarts.isNotEmpty;
      // Whisper's own words are never on the page. Anchored, the previous
      // sentence simply stays lit until a book line comes. With no anchor
      // yet (just started, just seeked) that left the reader on the wrong
      // page for as long as the stretch lasted, so find the next book line
      // and go to where it is; the audio gets there in a moment.
      if (!line.exact && _readAlongAt < 0 && _readAlongPageWords == 0) {
        final nxt = TranscriptLineStore.instance
            .nextExactLine(widget.itemId, line.end);
        if (nxt != null) {
          debugPrint('[ReadAlong] no anchor and this line is not the book\'s '
              'words - locating the next book line instead');
          needle = nxt.text.trim();
          needleExact = true;
          wordMode = false;
        }
      }
      _readAlongLocating = true;
      try {
        await _paintReadAlongLine(needle,
            exact: needleExact,
            wordMode: wordMode,
            lineStart: needleExact && needle == line.text.trim() ? line.start : null);
      } finally {
        _readAlongLocating = false;
      }
      return;
    }
    if (_readAlongLocating || _readAlongPageWords == 0) return;
    // Following by sentence, the whole sentence stays lit, but the page still
    // turns once the words being heard have run onto the next one; a long
    // sentence ending a page used to leave you waiting on its last line. A
    // line without word timing (a narrated book's clips) is paced evenly.
    if (_readAlongSentenceLit) {
      final at = heard + 0.15 * player.speed;
      final span = line.end - line.start;
      final idx = line.wordStarts.isNotEmpty
          ? line.wordIndexAt(at)
          : span <= 0
              ? -1
              : ((at - line.start) / span * _readAlongLineWords).floor();
      await _readAlongHeardWord(idx);
      return;
    }
    // Same sentence, later word: a cheap repaint from the cached offsets.
    if (!_readAlongWordMode) return;
    final idx = line.wordIndexAt(heard + 0.15 * player.speed);
    if (idx < 0) return;
    // Whisper's word count and the page's can differ on a corrected line, so
    // scale the index across instead of running off the end.
    final scaled = _readAlongLineWords > 0
        ? (idx * _readAlongPageWords / _readAlongLineWords).floor()
        : idx;
    var wordIndex = scaled.clamp(0, _readAlongPageWords - 1);
    // Sweep rather than jump: at speed a tick can land several words on, and
    // the short ones in between would never light up. One word per tick
    // catches up within a few ticks; a bigger gap snaps.
    if (_readAlongWordIndex >= 0 &&
        wordIndex > _readAlongWordIndex + 1 &&
        wordIndex - _readAlongWordIndex <= 4) {
      wordIndex = _readAlongWordIndex + 1;
    }
    if (wordIndex == _readAlongWordIndex) return;
    _readAlongWordIndex = wordIndex;
    final raw = await _epubController?.webViewController?.evaluateJavascript(
        source: 'window.__absorbRA ? __absorbRA.word($wordIndex) : ""');
    if (!mounted || !_readAlongOn) return;
    Map<String, dynamic>? d;
    if (raw is String && raw.isNotEmpty) {
      try {
        d = jsonDecode(raw) as Map<String, dynamic>;
      } catch (_) {}
    }
    // The page turned into a different section and took the anchor with it:
    // locate the sentence again on the next tick.
    if (d == null || d['held'] != true) {
      _readAlongLineStart = null;
      _readAlongPageWords = 0;
      _readAlongAt = -1;
      return;
    }
    // The narration has run onto the next page mid-sentence. Turn there now
    // rather than leaving you staring at a page the voice has left behind -
    // and, coming the other way, without turning early and stranding the
    // colouring off-screen until the sentence catches up.
    _readAlongLastMatch = DateTime.now();
    if (d['visible'] == false) {
      final since = DateTime.now().difference(_readAlongOffPageLog);
      if (since > const Duration(seconds: 2)) {
        _readAlongOffPageLog = DateTime.now();
        debugPrint('[ReadAlong] word $wordIndex off page: dir=${d['dir']} '
            'x=${d['x']} of ${d['w']}');
      }
      _readAlongTurn(d['cfi'], d['dir'], why: 'word $wordIndex is off the page');
    } else if (d['seen'] == true) {
      _readAlongCaughtUp();
    }
  }

  /// With the sentence lit whole, the word being heard is only placed, never
  /// painted, to tell when the voice has left the page.
  Future<void> _readAlongHeardWord(int lineIndex) async {
    if (lineIndex < 0) return;
    final scaled = _readAlongLineWords > 0
        ? (lineIndex * _readAlongPageWords / _readAlongLineWords).floor()
        : lineIndex;
    final idx = scaled.clamp(0, _readAlongPageWords - 1);
    if (idx == _readAlongHeardIndex) return;
    _readAlongHeardIndex = idx;
    final raw = await _epubController?.webViewController?.evaluateJavascript(
        source: 'window.__absorbRA ? __absorbRA.heard($idx) : ""');
    if (!mounted || !_readAlongOn) return;
    Map<String, dynamic>? d;
    if (raw is String && raw.isNotEmpty) {
      try {
        d = jsonDecode(raw) as Map<String, dynamic>;
      } catch (_) {}
    }
    if (d == null || d['held'] != true) return;
    _readAlongLastMatch = DateTime.now();
    if (d['visible'] == false) {
      _readAlongTurn(d['cfi'], d['dir'],
          why: 'the voice is on to the next page mid-sentence (word $idx)');
    }
  }

  /// A page turn, jump or scroll the reader asked for. From here on the
  /// place is the reader's own and gets saved.
  DateTime _userMovedAt = DateTime.fromMillisecondsSinceEpoch(0);

  void _userMoved(String how) {
    _readingActiveAt = DateTime.now();
    _userMovedAt = DateTime.now();
    if (const {'chapter', 'highlight', 'bookmark', 'history'}.contains(how)) {
      _rememberSpot(EbookSpotReason.beforeJump);
    }
    if (_holdOpenSpot) {
      _holdOpenSpot = false;
      debugPrint('[EbookReader] moved ($how) - saving the place from here item=${widget.itemId}');
    }
    _readAlongUserMoved(how);
  }

  void _readAlongUserMoved(String how) {
    if (!_readAlongOn) return;
    _readAlongBrowseAt = DateTime.now();
    _readAlongSeenSince = null;
    if (_readAlongBrowsing) return;
    debugPrint('[ReadAlong] browsing ($how) - not following the narration');
    if (mounted) setState(() => _readAlongBrowsing = true);
    _syncInkRest();
  }

  /// Following picks back up once the narration has stayed on screen for a
  /// moment with the page at rest. Judged straight after a tap, the old page
  /// is still showing and the turn would be pulled back.
  void _readAlongCaughtUp() {
    if (!_readAlongBrowsing) return;
    final now = DateTime.now();
    final seen = _readAlongSeenSince ??= now;
    if (now.difference(_readAlongBrowseAt) < const Duration(seconds: 2) ||
        now.difference(seen) < const Duration(seconds: 1)) {
      return;
    }
    debugPrint('[ReadAlong] the narration is on this page - following again');
    if (mounted) setState(() => _readAlongBrowsing = false);
  }

  /// Back from browsing: show the sentence being read now. Straight there
  /// when it is still lit in a loaded section; otherwise the same way a seek
  /// finds it again.
  Future<void> _backToNarration() async {
    if (!_readAlongOn) return;
    setState(() {
      _readAlongBrowsing = false;
      _showControls = false;
    });
    if (_narrationReadAlong) {
      _narrationWentTo = null;
      await _narrationTick(force: true);
      return;
    }
    _readAlongAllowBack = true;
    _readAlongTurnPending = null;
    _readAlongStepped = false;
    _readAlongMissSince = null;
    _readAlongLastMatch = DateTime.now();
    final wc = _epubController?.webViewController;
    final raw = await wc?.evaluateJavascript(
        source: 'window.__absorbRA ? __absorbRA.curCfi() : ""');
    if (!mounted || !_readAlongOn) return;
    if (raw is String && raw.startsWith('epubcfi(')) {
      debugPrint('[ReadAlong] back to narration: showing the lit sentence');
      _readAlongLastTurn = DateTime.now();
      if (_sentenceMode) {
        await _showSentenceAt(raw);
      } else {
        _epubController?.display(cfi: raw);
      }
      return;
    }
    debugPrint('[ReadAlong] back to narration: finding the sentence again');
    await wc?.evaluateJavascript(source: 'window.__absorbRA && __absorbRA.clear()');
    _readAlongAt = -1;
    _readAlongLineStart = null;
    _readAlongPageWords = 0;
    _readAlongLastScan = DateTime.fromMillisecondsSinceEpoch(0);
  }

  /// Whether the section the narration was last found in ends on the page on
  /// screen, so the next page starts the next section.
  Future<bool> _readAlongSectionEndsHere() async {
    final raw = await _epubController?.webViewController?.evaluateJavascript(
        source: 'window.__absorbRA ? __absorbRA.atSectionEnd() : true');
    return raw != false;
  }

  /// Every read-along page turn goes through here. Narration only moves
  /// forward, so a turn backwards is refused unless a seek or a fresh start
  /// re-anchored things - otherwise a sentence found earlier on the page and
  /// a word on the next page take turns dragging the spread back and forth.
  /// A page turn read along asks for. Disappearing Ink writes the new page
  /// in itself, so there the page just changes, with no slide or curl.
  void _followTurn(bool forward) {
    final wc = _epubController?.webViewController;
    if (wc == null || LyricsService.instance.readAlongStyle != 'ink') {
      unawaited(_turnPage(forward, fresh: true));
      return;
    }
    // The page itself says whether the look is drawing it, so a turn that
    // comes just after read along restarted can't play the slide by mistake.
    final step = forward ? 'next' : 'prev';
    wc
        .evaluateJavascript(
            source: '(function(){ try { if (window.__absorbInk && __absorbInk.on) '
                '{ rendition.$step(); return "ink"; } } catch (e) {} return "no"; })()')
        .then((r) {
      if (r != 'ink' && mounted) unawaited(_turnPage(forward, fresh: true));
    }).catchError((_) {
      if (mounted) unawaited(_turnPage(forward, fresh: true));
    });
  }

  void _readAlongTurn(Object? cfi, Object? dir, {required String why}) {
    if (dir is! num || dir == 0) return;
    if (_readAlongBrowsing) {
      _readAlongSeenSince = null;
      return;
    }
    if (_curlPointer != null) return;
    // A finger on a scrolling page is moving it; it is yours until you let go.
    final down = _touchDownAt;
    if (_scroll &&
        down != null &&
        DateTime.now().difference(down) < const Duration(seconds: 10)) {
      return;
    }
    final back = dir < 0;
    if (back && !_readAlongAllowBack) {
      debugPrint('[ReadAlong] not turning back: $why');
      return;
    }
    // One turn at a time: judging the next word before the last turn has
    // landed reads it as still off the page and turns again, and the page
    // ends up one ahead of the voice. The relocation callback clears this;
    // a stuck one gives up after 3s.
    final pending = _readAlongTurnPending;
    if (pending != null &&
        DateTime.now().difference(pending) < const Duration(seconds: 3)) {
      return;
    }
    final since = DateTime.now().difference(_readAlongLastTurn);
    if (since < const Duration(milliseconds: 700)) return;
    _readAlongLastTurn = DateTime.now();
    _readAlongTurnPending = DateTime.now();
    // A forward turn that lands with the voice behind the page was our own
    // overshoot; one turn back is allowed to correct it.
    _readAlongAllowBack = !back;
    // Step a page the way a tap does rather than jumping to a position: the
    // position jump silently did nothing on some devices, and a target more
    // than a page away simply takes another step on the next tick.
    debugPrint('[ReadAlong] turning ${back ? 'back' : 'forward'}: $why');
    _followTurn(!back);
  }

  /// Find the line's text in the rendered pages and move the follow-coloring
  /// there, page-turning when the line has moved past the visible page. A
  /// line that isn't in the rendered sections (chapter boundary) is found via
  /// the search book when its text is ebook-exact; Whisper-flavored lines
  /// that don't match are skipped - the next exact line re-anchors.
  /// [lineStart] is the audio time the sentence starts at, when the needle is
  /// a book line heard at a known moment; every such hit is a sync point.
  Future<void> _paintReadAlongLine(String needle,
      {required bool exact, required bool wordMode, double? lineStart}) async {
    final wc = _epubController?.webViewController;
    if (wc == null) return;
    final watch = Stopwatch()..start();
    final res = await wc.callAsyncJavaScript(
      functionBody: 'return window.__absorbRA ? '
          '__absorbRA.locate(needle, wordMode, minOffset) : "";',
      arguments: {
        'needle': needle,
        'wordMode': wordMode,
        'minOffset': _readAlongAt,
      },
    );
    final raw = res?.value;
    if (!mounted || !_readAlongOn) return;
    Map<String, dynamic>? d;
    if (raw is String && raw.isNotEmpty) {
      try {
        d = jsonDecode(raw) as Map<String, dynamic>;
      } catch (_) {}
    }
    final head = needle.length > 50 ? '${needle.substring(0, 50)}...' : needle;
    if (d != null && d['found'] == true) {
      _readAlongMissSince = null;
      _readAlongStepped = false;
      _readAlongLastMatch = DateTime.now();
      if (_readAlongLost) {
        _readAlongLost = false;
        if (mounted) setState(() {});
      }
      _readAlongPageWords = (d['words'] as num?)?.toInt() ?? 0;
      _readAlongWordIndex = wordMode && _readAlongPageWords > 0 ? 0 : -1;
      _readAlongSentenceLit = !wordMode;
      _readAlongHeardIndex = -1;
      _readAlongAt = (d['at'] as num?)?.toInt() ?? -1;
      // Logs the heard line against the page sentence it landed on, so a
      // mis-mapping shows up as two different sentences on one line.
      debugPrint('[ReadAlong] "$head" -> page@$_readAlongAt '
          'words=$_readAlongPageWords visible=${d['visible']} '
          '${watch.elapsedMilliseconds}ms | page: "${d['sentence']}"');
      if (lineStart != null && d['si'] is num && _readAlongAt >= 0) {
        unawaited(SyncPointStore.instance.add(
          widget.itemId,
          SyncPoint(
            t: lineStart,
            si: (d['si'] as num).toInt(),
            off: _readAlongAt.toDouble(),
            src: 'r',
          ),
          audioDuration: AudioPlayerService().currentItemId == widget.itemId
              ? AudioPlayerService().displayDuration
              : null,
        ));
      }
      if (d['visible'] == false) {
        _readAlongTurn(d['cfi'], d['dir'], why: 'sentence is off the page');
      } else if (d['seen'] == true) {
        _readAlongCaughtUp();
      }
      return;
    }
    debugPrint('[ReadAlong] "$head" not on the rendered pages '
        '(${watch.elapsedMilliseconds}ms, exact=$exact)');
    // Not in the rendered pages: an exact line can be found globally (chapter
    // crossings land here); a whisper line just waits for the next one.
    if (!exact) return;
    // While you read elsewhere the narration moving into a section that isn't
    // loaded is expected, and the step or scan below would move your page.
    if (_readAlongBrowsing) return;
    // That scan loads every section of the book, which takes seconds and
    // stalls the page while it runs, and it lands on the section start, not
    // the sentence. One miss is usually a sentence sitting off the current
    // page or a page turn still rendering, so it only runs once a sentence
    // has stayed missing for a couple of seconds, well clear of any turn.
    final now = DateTime.now();
    _readAlongMissSince ??= now;
    // With no anchor at all (just started, just seeked) the audio can be
    // anywhere in the book, and the delays below only left the reader on
    // the wrong page while the book's lines went by. Scan straight away.
    final unanchored = _readAlongAt < 0 && _readAlongPageWords == 0;
    // Narration runs forward, and the next sentence not being in the rendered
    // pages usually means it starts the next section - which is simply the
    // next page. Step once and look again before paying for a scan.
    // Only when the section really ends on this page, though: mid-section
    // the miss is a sentence that didn't match the page text, and stepping
    // turned the page away and straight back again on the next sentence.
    if (!unanchored && !_readAlongStepped) {
      _readAlongStepped = true;
      if (await _readAlongSectionEndsHere()) {
        if (!mounted || !_readAlongOn) return;
        _readAlongTurn(null, 1, why: 'sentence is not on this page, trying the next');
        return;
      }
      debugPrint('[ReadAlong] not turning: the section goes on past this page');
    }
    final missing = now.difference(_readAlongMissSince!);
    final sinceTurn = now.difference(_readAlongLastTurn);
    final since = now.difference(_readAlongLastScan);
    if ((!unanchored &&
            (missing < const Duration(seconds: 2) ||
                sinceTurn < const Duration(seconds: 3))) ||
        since < const Duration(seconds: 10)) {
      debugPrint('[ReadAlong] holding the whole-book scan '
          '(missing ${missing.inMilliseconds}ms, turn ${sinceTurn.inSeconds}s ago, '
          'scan ${since.inSeconds}s ago)');
      return;
    }
    _readAlongLastScan = now;
    final hres = await wc.callAsyncJavaScript(functionBody: r'''
      var sb = window.__absorbSearchBook;
      if (!sb) {
        sb = ePub();
        sb.spine.unpack(book.packaging, book.resolve.bind(book), book.canonical.bind(book));
        window.__absorbSearchBook = sb;
      }
      var q = needle.toLowerCase().replace(/\s+/g,' ').trim();
      var sq = q.replace(/ /g, '');
      var items = (sb.spine && sb.spine.spineItems) ? sb.spine.spineItems : [];
      var found = '';
      for (var i = 0; i < items.length; i++) {
        var item = items[i], text = '';
        try {
          await item.load(book.load.bind(book));
          var d = item.document;
          text = d ? ((d.body && d.body.textContent) || (d.documentElement && d.documentElement.textContent) || '') : '';
        } catch(e){}
        finally { try { item.unload(); } catch(e2){} }
        await new Promise(function(r) { setTimeout(r, 0); });
        if (!text) continue;
        var low = text.toLowerCase();
        if (low.replace(/\s+/g,' ').indexOf(q) !== -1 ||
            (sq.length >= 8 && low.replace(/\s+/g,'').indexOf(sq) !== -1)) { found = item.href || ''; break; }
      }
      return JSON.stringify({href: found});
    ''', arguments: {'needle': needle});
    final hraw = hres?.value;
    if (!mounted || !_readAlongOn || hraw is! String) return;
    String href = '';
    try {
      href = (jsonDecode(hraw) as Map<String, dynamic>)['href'] as String? ?? '';
    } catch (_) {}
    if (href.isEmpty) return;
    // Land on the sentence itself, the way Find in ebook does, and let the
    // next tick paint it. Only if the sentence can't be pinned in the live
    // section does it fall back to the section start, which then costs a
    // page turn per page to reach the narration.
    wc.evaluateJavascript(source: 'window.__absorbRA && __absorbRA.clear()');
    _readAlongPageWords = 0;
    _readAlongAt = -1;
    _readAlongAllowBack = true;
    _readAlongLastTurn = DateTime.now();
    _readAlongMissSince = null;
    _readAlongLineStart = null;
    final landed = await _jumpToFindHit(href, needle, flash: false);
    debugPrint('[ReadAlong] whole-book scan -> $href, on the sentence: $landed');
    if (!landed && mounted && _readAlongOn) {
      _readAlongLastTurn = DateTime.now();
      _epubController?.display(cfi: href);
    }
  }

  /// Brief highlight so the user can spot the passage on the page. Strong
  /// opacity and a vivid amber so it stays visible across light, sepia, and
  /// dark themes (the highlight blends with the page, so a faint tint washes
  /// out on some).
  void _flashHighlight(String cfi,
      {Duration duration = const Duration(seconds: 4)}) {
    _epubController?.addHighlight(
      cfi: cfi,
      color: const Color(0xFFFFC400),
      opacity: 0.9,
    );
    Future.delayed(duration, () {
      if (!mounted) return;
      _epubController?.removeHighlight(cfi: cfi);
    });
  }

  /// Reads epub.js's current location and pushes page/chapter/percent into
  /// state, bypassing the relocated-event plumbing that a scripted jump can
  /// leave stale. Waits out the display's settle first.
  Future<void> _refreshLocationAfterJump() async {
    final wc = _epubController?.webViewController;
    if (wc == null) return;
    final res = await wc.callAsyncJavaScript(functionBody: r'''
      await new Promise(function(r){ setTimeout(r, 450); });
      try { rendition.reportLocation(); } catch(e0){}
      var out = {};
      try {
        var loc = rendition.currentLocation();
        if (loc && loc.start) {
          out.cfi = loc.start.cfi || null;
          out.href = loc.start.href || '';
          if (loc.start.displayed) {
            out.page = loc.start.displayed.page;
            out.total = loc.start.displayed.total;
          }
          var info = (typeof readerPageInfo === 'function') ? readerPageInfo() : null;
          if (info) {
            out.page = info.page;
            out.total = info.total;
            out.href = info.href || out.href;
          }
          out.percentage = (typeof loc.start.percentage === 'number') ? loc.start.percentage : null;
          if ((out.percentage == null || out.percentage === 0) && book.locations && loc.start.cfi) {
            try {
              var nLoc = (typeof book.locations.length === 'function')
                  ? book.locations.length() : book.locations.length;
              if (nLoc) out.percentage = book.locations.percentageFromCfi(loc.start.cfi);
            } catch(e1){}
          }
        }
      } catch(e){ out.err = String(e); }
      return JSON.stringify(out);
    ''');
    final raw = res?.value;
    debugPrint('[Search] refreshLocation $raw');
    if (!mounted || raw is! String || raw.isEmpty) return;
    Map<String, dynamic> d;
    try {
      d = jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return;
    }
    final cfi = d['cfi'] as String?;
    final href = d['href'] as String? ?? '';
    final page = (d['page'] as num?)?.toInt();
    final total = (d['total'] as num?)?.toInt();
    final pct = (d['percentage'] as num?)?.toDouble();
    setState(() {
      if (page != null && total != null && total > 0) {
        _chapterPage = page;
        _chapterPageTotal = total;
      }
      if (href.isNotEmpty) {
        _currentChapterTitle = _chapterForHref(href) ?? _currentChapterTitle;
      }
      if (pct != null && pct > 0 && _locationsReady) {
        _progress = pct.clamp(0.0, 1.0);
      }
    });
    if (cfi != null && cfi.isNotEmpty) {
      _currentCfi = cfi;
      _updateBookmarkState();
      _syncProgress(cfi, _progress);
    }
  }

  Future<void> _openSearchScreen() async {
    // Fullscreen route — opaque so the WebView is fully covered. Bottom-sheet
    // approach had soft-keyboard taps leaking through to the reader's JS
    // swipe-to-turn handlers underneath.
    final selected = await Navigator.of(context, rootNavigator: true).push<EpubSearchResult>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => _EbookSearchScreen(
          initialQuery: _searchQuery,
          initialResults: _searchResults,
          initialChapters: _resultChapters,
          initialLastQuery: _lastSearchedQuery,
          runSearch: (q) async {
            final payload = await _searchBook(q);
            // Persist back on the parent state so reopening the search screen
            // restores the same list.
            if (mounted) {
              setState(() {
                _searchQuery = q;
                _searchResults = payload.results;
                _resultChapters = payload.chapters;
                _lastSearchedQuery = q;
              });
            }
            return payload;
          },
        ),
      ),
    );
    if (selected != null && mounted) {
      _jumpToSearchResult(selected);
    }
  }

  void _rememberSpot(EbookSpotReason reason) {
    final cfi = _currentCfi;
    if (cfi == null || cfi.isEmpty) return;
    unawaited(EbookHistory.instance.record(widget.itemId,
        cfi: cfi, reason: reason, progress: _progress, chapter: _currentChapterTitle));
  }

  Widget _historyTab(BuildContext ctx, ScrollController scrollController) {
    final l = AppLocalizations.of(ctx)!;
    final cs = Theme.of(ctx).colorScheme;
    return FutureBuilder<List<EbookSpot>>(
      future: EbookHistory.instance.spots(widget.itemId),
      builder: (ctx, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Center(child: AdaptiveSpinner(strokeWidth: 2));
        }
        final spots = snap.data ?? const <EbookSpot>[];
        if (spots.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(l.readerHistoryEmpty,
                  textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
            ),
          );
        }
        return ListView.builder(
          controller: scrollController,
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: spots.length,
          itemBuilder: (ctx, i) {
            final s = spots[i];
            final pct = s.progress == null ? null : '${(s.progress! * 100).round()}%';
            final why = switch (s.reason) {
              EbookSpotReason.closed => l.readerHistoryClosed,
              EbookSpotReason.beforeJump => l.readerHistoryBeforeJump,
              EbookSpotReason.beforeSync => l.readerHistoryBeforeSync,
            };
            return ListTile(
              dense: true,
              leading: Icon(
                switch (s.reason) {
                  EbookSpotReason.closed => Icons.menu_book_rounded,
                  EbookSpotReason.beforeJump => Icons.undo_rounded,
                  EbookSpotReason.beforeSync => Icons.headphones_rounded,
                },
                color: cs.onSurfaceVariant,
              ),
              title: Text(s.chapter ?? pct ?? '', maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text('$why · ${dateLabel(s.at, l)} ${timeOfDay(s.at, l)}',
                  style: TextStyle(color: cs.onSurfaceVariant)),
              trailing: s.chapter != null && pct != null
                  ? Text(pct, style: TextStyle(color: cs.onSurfaceVariant))
                  : null,
              onTap: () {
                Navigator.pop(ctx);
                _userMoved('history');
                _epubController?.display(cfi: s.cfi);
              },
            );
          },
        );
      },
    );
  }

  Future<void> _setLogReading(bool on) async {
    debugPrint('[ReadingTime] ${widget.itemId}: counting reading time ${on ? 'on' : 'off'}');
    setState(() => _logReading = on);
    await ScopedPrefs.setBool(_kLogReading, on);
    if (on) {
      _readingActiveAt = DateTime.now();
      _startReadingClock();
    } else {
      _readingTimer?.cancel();
      _readingTimer = null;
      await _sendReadingTime(closing: true);
    }
  }

  void _startReadingClock() {
    _readingTimer ??= Timer.periodic(const Duration(seconds: 15), (_) => _readingTick());
  }

  void _readingTick() {
    if (!_logReading || !_readerActive || _otherAccount) return;
    // This book's audio playing at either end of the tick means the time
    // is listening (read along included), counted by that session alone.
    final player = AudioPlayerService();
    final listening = player.isPlaying && player.currentItemId == widget.itemId;
    final listened = _readingAudioWasOn;
    _readingAudioWasOn = listening;
    if (listening || listened) return;
    if (!_autoScroll && DateTime.now().difference(_readingActiveAt) > const Duration(minutes: 5)) return;
    _readingSessionId ??= LocalSessionService().newSessionId();
    _readingStartedAt ??= DateTime.now().subtract(const Duration(seconds: 15));
    _readingStartPct ??= _progress;
    _readingSeconds += 15;
    if (_readingSeconds - _readingSent >= 60) unawaited(_sendReadingTime());
  }

  /// Sends the reading time so far. A new day starts a new session, as
  /// listening does.
  Future<void> _sendReadingTime({bool closing = false}) async {
    final id = _readingSessionId, started = _readingStartedAt, api = _readingApi;
    if (id == null || started == null || api == null) return;
    final seconds = _readingSeconds;
    if (seconds <= _readingSent && !closing) return;
    final local = await ProgressSyncService().getLocal(widget.itemId);
    final audioAt = (local?['currentTime'] as num?)?.toDouble() ?? 0;
    var ok = false;
    if (seconds >= 10) {
      ok = await api.logReadingTime(widget.itemId,
          sessionId: id,
          startedAt: started,
          seconds: seconds,
          audioAt: audioAt,
          audioDuration: _audioTotal,
          title: widget.title,
          ebookStart: _readingStartPct,
          ebookEnd: _progress);
      if (ok) _readingSent = seconds;
      debugPrint('[ReadingTime] ${widget.itemId}: ${seconds}s ${ok ? 'logged' : 'not sent'}');
      if (!ok && closing && !api.isBookOrbit) {
        await LocalSessionService().queue(ApiService.readingSession(widget.itemId,
            sessionId: id,
            startedAt: started,
            seconds: seconds,
            audioAt: audioAt,
            audioDuration: _audioTotal,
            title: widget.title));
      }
    }
    if (closing || DateUtils.dateOnly(started) != DateUtils.dateOnly(DateTime.now())) {
      debugPrint('[ReadingTime] ${widget.itemId}: session $id ended at ${seconds}s');
      _readingSessionId = null;
      _readingStartedAt = null;
      _readingStartPct = null;
      _readingSeconds = 0;
      _readingSent = 0;
    }
  }

  void _showAnnotationsSheet() {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    showAdaptiveActionMenu(
      context: context,
      backgroundColor: cs.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      desktopScrollWrap: false,
      builder: (ctx) => AdaptiveDraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        minChildSize: 0.3,
        builder: (ctx, scrollController) => BookWordsBuilder(
          itemId: widget.itemId,
          builder: (ctx, words) {
          final highlights = _annotations.where((a) => a.type == AnnotationType.highlight).toList();
          final bookmarks = _annotations.where((a) => a.type == AnnotationType.bookmark).toList();
          return DefaultTabController(
          length: 4,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Row(
                  children: [
                    Text(AppLocalizations.of(ctx)!.readerAnnotations, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    const Spacer(),
                    Text(
                      '${_annotations.length}',
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                    if (ModalSurface.isDesktopOf(ctx)) ...[
                      const SizedBox(width: 4),
                      IconButton(
                        tooltip: MaterialLocalizations.of(
                          ctx,
                        ).closeButtonTooltip,
                        onPressed: () => Navigator.pop(ctx),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ],
                ),
              ),
              TabBar(
                tabs: [
                  Tab(text: AppLocalizations.of(ctx)!.readerHighlights(highlights.length)),
                  Tab(text: AppLocalizations.of(ctx)!.readerBookmarks(bookmarks.length)),
                  Tab(text: AppLocalizations.of(ctx)!.readerWords(words.length)),
                  Tab(text: AppLocalizations.of(ctx)!.readerHistory),
                ],
                isScrollable: true,
                tabAlignment: TabAlignment.center,
                labelPadding: const EdgeInsets.symmetric(horizontal: 10),
                labelColor: cs.primary,
                unselectedLabelColor: cs.onSurfaceVariant,
                indicatorColor: cs.primary,
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    // Highlights tab
                    highlights.isEmpty
                        ? Center(child: Text(AppLocalizations.of(ctx)!.readerNoHighlights, style: TextStyle(color: cs.onSurfaceVariant)))
                        : ListView.builder(
                            controller: scrollController,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            itemCount: highlights.length,
                            itemBuilder: (ctx, i) {
                              final h = highlights[i];
                              return Dismissible(
                                key: ValueKey(h.id),
                                direction: DismissDirection.endToStart,
                                background: Container(
                                  alignment: Alignment.centerRight,
                                  padding: const EdgeInsets.only(right: 16),
                                  color: cs.error,
                                  child: Icon(Icons.delete_rounded, color: cs.onError),
                                ),
                                onDismissed: (_) => _removeHighlight(h),
                                child: ListTile(
                                  leading: Container(
                                    width: 4,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Color(int.parse('FF${h.color!.hex.substring(1)}', radix: 16)),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                  title: Text(
                                    h.selectedText ?? '',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: tt.bodyMedium,
                                  ),
                                  subtitle: h.note != null && h.note!.isNotEmpty
                                      ? Text(h.note!, maxLines: 1, overflow: TextOverflow.ellipsis,
                                          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant))
                                      : null,
                                  // A remote can't swipe or long-press: buttons for those, and no share sheet.
                                  trailing: AppPlatform.isTv
                                      ? _tvNoteActions(ctx, h, () => _removeHighlight(h))
                                      : IconButton(
                                          icon: const Icon(Icons.ios_share_rounded, size: 18),
                                          tooltip: AppLocalizations.of(ctx)!.quoteShareTitle,
                                          color: cs.onSurfaceVariant,
                                          onPressed: () {
                                            Navigator.pop(ctx);
                                            _shareHighlight(h);
                                          },
                                        ),
                                  dense: true,
                                  onTap: () {
                                    Navigator.pop(ctx);
                                    _userMoved('highlight');
                                    _epubController?.display(cfi: pointCfi(h.cfi));
                                  },
                                  onLongPress: () => _addNoteToAnnotation(h),
                                ),
                              );
                            },
                          ),

                    // Bookmarks tab
                    bookmarks.isEmpty
                        ? Center(child: Text(AppLocalizations.of(ctx)!.readerNoBookmarks, style: TextStyle(color: cs.onSurfaceVariant)))
                        : ListView.builder(
                            controller: scrollController,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            itemCount: bookmarks.length,
                            itemBuilder: (ctx, i) {
                              final bm = bookmarks[i];
                              final date = '${bm.createdAt.month}/${bm.createdAt.day}/${bm.createdAt.year}';
                              return Dismissible(
                                key: ValueKey(bm.id),
                                direction: DismissDirection.endToStart,
                                background: Container(
                                  alignment: Alignment.centerRight,
                                  padding: const EdgeInsets.only(right: 16),
                                  color: cs.error,
                                  child: Icon(Icons.delete_rounded, color: cs.onError),
                                ),
                                onDismissed: (_) => _removeBookmarkAnnotation(bm),
                                child: ListTile(
                                  trailing: AppPlatform.isTv
                                      ? _tvNoteActions(ctx, bm, () => _removeBookmarkAnnotation(bm))
                                      : null,
                                  leading: Icon(Icons.bookmark_rounded, color: cs.primary),
                                  title: Text(
                                    bm.note ?? AppLocalizations.of(ctx)!.readerBookmarkDefault,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: tt.bodyMedium,
                                  ),
                                  subtitle: Text(date, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                                  dense: true,
                                  onTap: () {
                                    Navigator.pop(ctx);
                                    _userMoved('bookmark');
                                    _epubController?.display(cfi: pointCfi(bm.cfi));
                                  },
                                  onLongPress: () => _addNoteToAnnotation(bm),
                                ),
                              );
                            },
                          ),
                    SavedWordsTab(
                        words: words, itemId: widget.itemId, scrollController: scrollController),
                    _historyTab(ctx, scrollController),
                  ],
                ),
              ),
            ],
          ),
        );
          },
        ),
      ),
    );
  }

  /// Wraps a body in a Scaffold.
  Widget _wrap(Widget body, Color bg, {PreferredSizeWidget? appBar}) {
    // Don't resize for the keyboard — epub.js reflows when the WebView
    // resizes, which would shift the visible page when the search keyboard
    // pops up. The bottom sheet positions itself above the keyboard via
    // MediaQuery.viewInsets, so it stays visible regardless.
    return Scaffold(
      backgroundColor: bg,
      appBar: appBar,
      body: body,
      resizeToAvoidBottomInset: false,
    );
  }

  // The viewer's safe-area padding, frozen at the smallest value seen for the
  // current window size. Swiping to recents un-hides the system bars, which
  // grows MediaQuery padding for a moment - a live SafeArea would shrink the
  // WebView and epub.js would visibly rescale the page mid-gesture. Once
  // immersive mode settles, the only real padding left is the camera cutout,
  // which only changes when the window size does (rotation, split-screen), so
  // padding growth at a constant size is transient chrome and is ignored.
  EdgeInsets? _viewerPadding;
  Size? _viewerPaddingSize;

  Widget _buildTopBarContent(Color fg, Color fgDim, Color accent) {
    final bookProgress = _progress.clamp(0.0, 1.0);
    final chapterProgress = _chapterPageTotal > 0
        ? (_chapterPage / _chapterPageTotal).clamp(0.0, 1.0)
        : 0.0;
    final both = _topBarProgress == 'both';
    final chapterOnly = _topBarProgress == 'chapter';
    Widget bar(double value, double height) => ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: value,
            minHeight: height,
            backgroundColor: fg.withValues(alpha: 0.1),
            valueColor: AlwaysStoppedAnimation(accent),
          ),
        );
    final percent = chapterOnly
        ? (_chapterPageTotal > 0 ? '${(chapterProgress * 100).round()}%' : '')
        : '${(bookProgress * 100).toStringAsFixed(1)}%';
    // Turned sideways the place in the book goes up beside the title.
    final oneLine = PhoneSideways.of(context);
    final content = Padding(
      padding: EdgeInsets.fromLTRB(8, oneLine ? 2 : 4, 8, oneLine ? 6 : 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              SizedBox(
                width: 40,
                height: 36,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  iconSize: 22,
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  icon: Icon(Icons.arrow_back_rounded, color: fg),
                  onPressed: _handleClose,
                ),
              ),
              if (oneLine) const SizedBox(width: 6),
              Expanded(
                child: Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: oneLine ? TextAlign.start : TextAlign.center,
                  style: TextStyle(
                    color: fg,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
              if (oneLine)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: _topBarDetails(fg.withValues(alpha: 0.87), percent, end: true),
                  ),
                ),
              if (!AppPlatform.isTv)
                SizedBox(
                  width: 40,
                  height: 36,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    iconSize: 22,
                    tooltip: AppLocalizations.of(context)!.bookmark,
                    icon: Icon(_barButtonIcon('bookmark'), color: _hasBookmarkAtCurrent ? accent : fg),
                    onPressed: _toggleBookmark,
                  ),
                ),
              SizedBox(
                width: 40,
                height: 36,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  iconSize: 22,
                  tooltip: AppLocalizations.of(context)!.readerTooltipSearch,
                  icon: Icon(Icons.search_rounded, color: fg),
                  onPressed: _openSearchScreen,
                ),
              ),
            ],
          ),
          // Both bars fit in the height one bar takes, so a pinned page
          // doesn't change size and re-paginate when this is switched.
          SizedBox(height: oneLine ? (both ? 0 : 4) : (both ? 2 : 6)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              children: [
                if (both) ...[
                  bar(chapterProgress, 3),
                  const SizedBox(height: 2),
                  bar(bookProgress, 2),
                ] else
                  bar(chapterOnly ? chapterProgress : bookProgress, 3),
                if (!oneLine) ...[
                  const SizedBox(height: 4),
                  _topBarDetails(fg.withValues(alpha: 0.87), percent),
                ],
              ],
            ),
          ),
        ],
      ),
    );
    if (!AppPlatform.isTv) return content;
    return FocusScope(node: _topBarScope, onKeyEvent: _topBarKey, child: content);
  }

  /// Where you are, under the bar: read at arm's length, so not small print.
  Widget _topBarDetails(Color color, String percent, {bool end = false}) {
    final style = TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.w500);
    final chapter = Padding(
      padding: EdgeInsets.symmetric(horizontal: end ? 14 : 8),
      child: Text(
        _currentChapterTitle ?? '',
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: style,
      ),
    );
    return Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (_chapterPageTotal > 0)
                Text(
                  '$_chapterPage / $_chapterPageTotal',
                  style: style,
                ),
              end ? Flexible(child: chapter) : Expanded(child: chapter),
              Text(
                percent,
                style: style,
              ),
            ],
          );
  }

  /// The page on its own, or under the always-visible bar when pinned. The
  /// bar takes the frozen cutout padding (not a live SafeArea) so the system
  /// bars flashing in during a recents swipe can't resize the WebView.
  Widget _withPinnedTopBar(
      Color bg, Color fg, Color fgDim, Color accent, Widget viewerArea) {
    // Same column in both modes, with an empty slot when the bar is off. If
    // the tree around the viewer changed shape, Flutter would recreate the
    // WebView and the book would reopen at the start with its handlers gone.
    final frozen = _frozenViewerPadding();
    return Column(
      children: [
        if (_pinTop)
          Container(
            color: bg,
            padding: EdgeInsets.only(
                top: frozen.top, left: frozen.left, right: frozen.right),
            child: _buildTopBarContent(fg, fgDim, accent),
          )
        else
          const SizedBox.shrink(),
        Expanded(child: viewerArea),
      ],
    );
  }

  /// Padded with the frozen safe-area padding above so the page never slides
  /// under the camera cutout but also never resizes when the system bars flash
  /// back in. Side margins are applied here (horizontal padding shrinks the
  /// WebView so epub.js paginates into the narrower box) - epub.js's column
  /// layout ignores horizontal body padding, so CSS only handles the vertical
  /// margins.
  EdgeInsets _frozenViewerPadding() {
    final size = MediaQuery.sizeOf(context);
    final pad = MediaQuery.paddingOf(context);
    final prev = _viewerPadding;
    if (prev == null || _viewerPaddingSize != size) {
      _viewerPadding = pad;
      _viewerPaddingSize = size;
    } else {
      _viewerPadding = EdgeInsets.only(
        left: min(prev.left, pad.left),
        top: min(prev.top, pad.top),
        right: min(prev.right, pad.right),
        bottom: min(prev.bottom, pad.bottom),
      );
    }
    return _viewerPadding!;
  }

  Widget _buildViewerArea(Widget viewer) {
    if (AppPlatform.isTv) viewer = ExcludeFocus(child: viewer);
    final frozen = _frozenViewerPadding();
    // With the bar pinned above the page, the bar already clears the cutout.
    final padding = (_pinTop ? frozen.copyWith(top: 0) : frozen) + EdgeInsets.only(bottom: _pillRoom);
    // The curl covers the whole page, margins too; the picture sits where
    // the web view does.
    _curlInset = padding + EdgeInsets.symmetric(horizontal: _marginH.toDouble());
    return Stack(
      children: [
        Padding(
          padding: padding,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: _marginH.toDouble()),
            child: LayoutBuilder(
              builder: (ctx, cons) => Listener(
                behavior: HitTestBehavior.translucent,
                onPointerDown: (e) {
                  _ptrDownX = e.localPosition.dx;
                  _ptrDownY = e.localPosition.dy;
                  _pinchDown(e);
                  _curlDragDown(e);
                  _pageDragDown(e);
                },
                onPointerSignal: _wheelOnPage,
                onPointerMove: (e) {
                  _pinchMove(e);
                  _curlDragMove(e);
                  _pageDragMove(e);
                },
                onPointerCancel: (e) {
                  _pinchUp(e);
                  _curlDragUp(e, cancelled: true);
                  _pageDragUp(e, cancelled: true);
                },
                onPointerUp: (e) {
                  final pinched = _pinchStart != null || _sizePreview != null;
                  _pinchUp(e);
                  _pageDragUp(e);
                  final w = cons.maxWidth;
                  final dx = _ptrDownX != null ? (e.localPosition.dx - _ptrDownX!).abs() : 0.0;
                  final dy = _ptrDownY != null ? (e.localPosition.dy - _ptrDownY!).abs() : 0.0;
                  _ptrDownX = null;
                  _ptrDownY = null;
                  if (_curlDragUp(e) || pinched) return;
                  if (!_scroll &&
                      !_inkHoldsPage &&
                      dragMovesPage(dx: dx, dy: dy, slop: 16, scroll: false, swipeTurns: _swipeTurns)) {
                    _userMoved('swipe');
                  }
                  if (dx > 16 || dy > 16 || w <= 0) return;
                  final h = cons.maxHeight;
                  final fy = h > 0 ? e.localPosition.dy / h : 0.5;
                  if (_tookDoubleTap(e.localPosition, e.localPosition.dx / w, fy)) return;
                  _readerTapAt(e.localPosition.dx / w, fy, 'flutterPtr');
                },
                child: SizedBox.expand(child: viewer),
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: PageCurlLayer(
            controller: _curl,
            pageColor: _resolvePalette(context).bgColor,
            style: kDrawnTurnStyles.contains(_turnNow) ? _turnNow : 'curl',
            inset: _curlInset,
          ),
        ),
        if (_editingTapZones)
          Positioned.fill(
            child: Padding(
              padding: _curlInset,
              child: TapZonesEditor(
                zones: _tapZones,
                onChanged: (z) {
                  setState(() => _tapZones = z);
                  unawaited(z.save());
                },
                onDone: () => setState(() => _editingTapZones = false),
              ),
            ),
          ),
      ],
    );
  }

  void _handleClose() {
    unawaited(_narrationCarryReadingSpot());
    Navigator.pop(context);
  }

  String _speedLabel(double s) {
    var t = s.toStringAsFixed(2);
    if (t.contains('.')) t = t.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
    return '${t}x';
  }

  /// Press-and-hold on the auto scroll button: stop the blind after a while
  /// and let the screen go dark, for reading yourself to sleep. Picking a
  /// time starts auto scroll if it isn't running.
  Future<void> _showAutoScrollSleepSheet() async {
    final l = AppLocalizations.of(context)!;
    Timer? ticker;
    showAppSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        final cs = Theme.of(ctx).colorScheme;
        final tt = Theme.of(ctx).textTheme;
        return StatefulBuilder(builder: (ctx, setSheet) {
          // The minutes-left line keeps up while the sheet is open.
          ticker ??= Timer.periodic(const Duration(seconds: 20), (t) {
            if (ctx.mounted) {
              setSheet(() {});
            } else {
              t.cancel();
            }
          });
          final end = _autoScrollSleepEnd;
          final left = end == null
              ? null
              : (end.difference(DateTime.now()).inSeconds / 60).ceil().clamp(1, 999);
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // E-ink and scroll mode keep the look they have.
                  if (!PlayerSettings.einkMode && !_scroll) ...[
                    Text(l.readerAutoScrollLook,
                        style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(l.readerAutoScrollLookHint,
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    const SizedBox(height: 12),
                    Wrap(spacing: 8, runSpacing: 8, children: [
                      for (final (value, label) in [
                        ('blind', l.readerAutoScrollLookBlind),
                        ('ink', l.readAlongStyleInk),
                      ])
                        ChoiceChip(
                          label: Text(label),
                          showCheckmark: false,
                          selected: (_autoScrollLook == 'ink') == (value == 'ink'),
                          onSelected: (_) async {
                            await _setAutoScrollLook(value);
                            if (ctx.mounted) setSheet(() {});
                          },
                        ),
                    ]),
                    const SizedBox(height: 20),
                  ],
                  Text(l.readerAutoScrollSleep,
                      style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(
                    left != null
                        ? l.readerAutoScrollSleepLeft(left)
                        : l.readerAutoScrollSleepHint,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                  const SizedBox(height: 16),
                  Wrap(spacing: 8, runSpacing: 8, children: [
                    for (final m in const [10, 15, 20, 30, 45, 60])
                      ChoiceChip(
                        label: Text(l.readerAutoScrollSleepMinutes(m)),
                        selected: end != null && _autoScrollSleepMinutes == m,
                        onSelected: (_) {
                          Navigator.pop(ctx);
                          _armAutoScrollSleep(m);
                        },
                      ),
                    if (end != null)
                      ActionChip(
                        label: Text(l.off),
                        onPressed: () {
                          Navigator.pop(ctx);
                          _cancelAutoScrollSleep(toast: true);
                        },
                      ),
                  ]),
                ],
              ),
            ),
          );
        });
      },
    ).whenComplete(() => ticker?.cancel());
  }

  Future<void> _armAutoScrollSleep(int minutes) async {
    await PlayerSettings.setEreaderAutoScrollSleepMinutes(minutes);
    if (!mounted) return;
    if (!_autoScroll) {
      await _toggleAutoScroll();
      if (!mounted || !_autoScroll) return;
    }
    _autoScrollSleepTimer?.cancel();
    _autoScrollSleepMinutes = minutes;
    _autoScrollSleepEnd = DateTime.now().add(Duration(minutes: minutes));
    _autoScrollSleepTimer =
        Timer(Duration(minutes: minutes), _onAutoScrollSleepFired);
    debugPrint('[AutoScroll] sleep timer armed for ${minutes}m');
    showOverlayToast(context, AppLocalizations.of(context)!.readerAutoScrollSleepIn(minutes),
        icon: Icons.nightlight_round_outlined);
  }

  void _cancelAutoScrollSleep({bool toast = false}) {
    if (_autoScrollSleepTimer == null) return;
    _autoScrollSleepTimer?.cancel();
    _autoScrollSleepTimer = null;
    _autoScrollSleepEnd = null;
    _autoScrollSleepMinutes = 0;
    debugPrint('[AutoScroll] sleep timer cancelled');
    if (toast && mounted) {
      showOverlayToast(context, AppLocalizations.of(context)!.readerAutoScrollSleepOff,
          icon: Icons.nightlight_round_outlined);
    }
  }

  Future<void> _onAutoScrollSleepFired() async {
    _autoScrollSleepTimer = null;
    _autoScrollSleepEnd = null;
    _autoScrollSleepMinutes = 0;
    if (!mounted) return;
    debugPrint('[AutoScroll] sleep timer fired - stopping the blind and '
        'letting the screen sleep');
    _speedToast?.dismiss();
    _speedToast = null;
    if (_autoScroll) await _toggleAutoScroll();
    if (!mounted) return;
    _screenWakeHeldOff = true;
    _syncScreenWake();
    showOverlayToast(context, AppLocalizations.of(context)!.readerAutoScrollSleepEnded,
        icon: Icons.nightlight_round_outlined);
  }

  /// The up arrow on the media bar: the audiobook card's controls that make
  /// sense with the book open, on the app surface like the speed sheet.
  void _showReaderControls() {
    final accent = Theme.of(context).colorScheme.primary;
    showAppSheet(
      context: context,
      backgroundColor: Colors.transparent,
      useSafeArea: true,
      builder: (ctx) {
        final cs = Theme.of(ctx).colorScheme;
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(ctx).bottomSheetTheme.backgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(
                top: BorderSide(color: accent.withValues(alpha: 0.2), width: 1)),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: cs.onSurface.withValues(alpha: 0.24),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 12),
                LayoutBuilder(builder: (_, constraints) {
                  const gap = 10.0;
                  final textScale = MediaQuery.textScalerOf(ctx).scale(1.0);
                  final cols =
                      (constraints.maxWidth < 340 || textScale >= 1.3) ? 2 : 3;
                  final cellW = (constraints.maxWidth - gap * (cols - 1)) / cols;
                  final cellH =
                      (cols == 2 ? 72.0 : 80.0) * textScale.clamp(1.0, 1.7) + 8;
                  return Wrap(spacing: gap, runSpacing: gap, children: [
                    for (final tile in _readerControlTiles(ctx, accent))
                      SizedBox(width: cellW, height: cellH, child: tile),
                  ]);
                }),
                const SizedBox(height: 4),
                TextButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    _pickBarAction();
                  },
                  icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                  label: Text(AppLocalizations.of(ctx)!.readerShortcutButton),
                ),
              ]),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _readerControlTiles(BuildContext ctx, Color accent) {
    Widget tile(String id) {
      Widget build() {
        final a = _readerAction(id);
        return MoreMenuItem(
          icon: a.icon,
          label: a.label,
          accent: a.tint ?? accent,
          enabled: a.enabled,
          onTap: () {
            Navigator.pop(ctx);
            a.onTap();
          },
        );
      }

      final listenable = _readerActionListenable(id);
      return listenable == null
          ? build()
          : ListenableBuilder(listenable: listenable, builder: (_, __) => build());
    }

    return [
      for (final id in _readerActionIds)
        if (id != _barActionId) tile(id),
    ];
  }

  // Cast is Android only; iPhones get the AirPlay route picker instead, same
  // split as the card.
  List<String> get _readerActionIds => [
        'chapters',
        'speed',
        'sleep',
        'bookmarks',
        'equalizer',
        if (!AppPlatform.isTv) AppPlatform.isIOS ? 'airplay' : 'cast',
        'details',
        if (!AppPlatform.isTv) 'download',
      ];

  // A choice restored from the other platform may not exist on this one.
  String get _barActionId =>
      _readerActionIds.contains(_barAction) ? _barAction : 'speed';

  Listenable? _readerActionListenable(String id) => switch (id) {
        'cast' => ChromecastService(),
        'download' => DownloadService(),
        _ => null,
      };

  /// One of the reader's audio controls as it stands right now, for a tile in
  /// the controls sheet or the player bar's shortcut.
  _ReaderAction _readerAction(String id) {
    final l = AppLocalizations.of(context)!;
    final accent = Theme.of(context).colorScheme.primary;
    final player = AudioPlayerService();
    switch (id) {
      case 'chapters':
        return (
          icon: Icons.list_rounded,
          label: l.readerAudioChapters,
          tint: null,
          enabled: true,
          onTap: () => _showAudioChapters(accent, Theme.of(context).textTheme),
        );
      case 'speed':
        return (
          icon: Icons.speed_rounded,
          label: l.speed,
          tint: null,
          enabled: true,
          onTap: () => showAdaptiveActionMenu(
                context: context,
                backgroundColor: Theme.of(context).colorScheme.surface,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                // The sheet sits on the app surface, not the page, so it
                // keeps the theme accent.
                builder: (_) => CardSpeedSheet(
                  player: player,
                  accent: accent,
                  itemId: widget.itemId,
                ),
              ),
        );
      case 'sleep':
        return (
          icon: Icons.nightlight_round_outlined,
          label: l.timer,
          tint: null,
          enabled: true,
          onTap: () => showSleepTimerSheet(context, accent),
        );
      case 'bookmarks':
        return (
          icon: Icons.bookmark_outline_rounded,
          label: l.bookmarks,
          tint: null,
          enabled: player.hasBook && player.currentItemId == widget.itemId,
          onTap: () => showAppSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                useSafeArea: true,
                builder: (_) => DraggableScrollableSheet(
                  initialChildSize: 0.6,
                  minChildSize: 0.05,
                  snap: true,
                  maxChildSize: 0.9,
                  expand: false,
                  builder: (_, sc) => SimpleBookmarkSheet(
                    itemId: widget.itemId,
                    player: player,
                    accent: accent,
                    scrollController: sc,
                    onChanged: () {},
                    showHighlights: false,
                  ),
                ),
              ),
        );
      case 'equalizer':
        return (
          icon: Icons.equalizer_rounded,
          label: l.equalizerLabel,
          tint: null,
          enabled: true,
          onTap: () => showEqualizerSheet(context, accent,
              itemId: widget.itemId, itemTitle: widget.title),
        );
      case 'airplay':
        return (
          icon: Icons.airplay_rounded,
          label: 'AirPlay',
          tint: null,
          enabled: true,
          onTap: () => const MethodChannel('com.absorb.audio_output')
              .invokeMethod('showRoutePicker')
              .catchError((_) => null),
        );
      case 'cast':
        final cast = ChromecastService();
        final String label;
        if (cast.isCasting && cast.castingItemId == widget.itemId) {
          label = l.castingToDevice(cast.connectedDeviceName ?? 'device');
        } else if (cast.isConnected) {
          label = l.castToDeviceNamed(cast.connectedDeviceName ?? 'device');
        } else {
          label = l.castToDevice;
        }
        return (
          icon: cast.isConnected
              ? Icons.cast_connected_rounded
              : Icons.cast_rounded,
          label: label,
          tint: null,
          enabled: true,
          onTap: _castFromReader,
        );
      case 'details':
        return (
          icon: Icons.info_outline_rounded,
          label: l.bookDetailsLabel,
          tint: null,
          enabled: true,
          onTap: () => showBookDetailSheet(context, widget.itemId),
        );
      default:
        final dl = DownloadService();
        final downloaded = dl.isDownloaded(widget.itemId);
        final downloading = dl.isDownloading(widget.itemId);
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return (
          icon: downloaded
              ? Icons.download_done_rounded
              : downloading
                  ? Icons.downloading_rounded
                  : Icons.download_outlined,
          label: downloaded
              ? l.saved
              : downloading
                  ? '${(dl.downloadProgress(widget.itemId) * 100).toStringAsFixed(0)}%'
                  : l.download,
          tint: !downloaded
              ? null
              : isDark
                  ? Colors.greenAccent.withValues(alpha: 0.7)
                  : Colors.green.shade700,
          enabled: true,
          onTap: () {
            if (!downloaded && !downloading) _downloadFromReader();
          },
        );
    }
  }

  /// The player bar's left slot. Long press swaps what sits there.
  Widget _barShortcut(Color fg, Color dim) {
    final id = _barActionId;
    Widget build() {
      final a = _readerAction(id);
      return GestureDetector(
        onLongPress: _pickBarAction,
        child: id == 'speed'
            ? TextButton(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  minimumSize: const Size(0, 36),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: a.onTap,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(_speedLabel(AudioPlayerService().speed),
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(color: fg, fontWeight: FontWeight.w700)),
                ),
              )
            : IconButton(
                icon: Icon(a.icon, color: a.enabled ? fg : dim),
                iconSize: 26,
                onPressed:
                    a.enabled ? a.onTap : () => showInactiveToast(context),
              ),
      );
    }

    final listenable = _readerActionListenable(id);
    return listenable == null
        ? build()
        : ListenableBuilder(listenable: listenable, builder: (_, __) => build());
  }

  Future<void> _pickBarAction() async {
    final l = AppLocalizations.of(context)!;
    final current = _barActionId;
    final picked = await showAdaptiveActionMenu<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      desktopScrollWrap: false,
      builder: (ctx) {
        final cs = Theme.of(ctx).colorScheme;
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(l.readerShortcutButton,
                      style: Theme.of(ctx)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
              ),
              for (final id in _readerActionIds)
                ListTile(
                  leading: Icon(
                      buttonDefById(id)?.icon ?? _readerAction(id).icon),
                  title: Text(switch (buttonDefById(id)) {
                    _ when id == 'chapters' => l.readerAudioChapters,
                    final def? => localizedCardButtonLabel(l, def),
                    null => _readerAction(id).label,
                  }),
                  trailing: id == current
                      ? Icon(Icons.check_rounded, color: cs.primary)
                      : null,
                  onTap: () => Navigator.pop(ctx, id),
                ),
              const SizedBox(height: 8),
            ]),
          ),
        );
      },
    );
    if (picked == null || picked == current || !mounted) return;
    setState(() => _barAction = picked);
    await ScopedPrefs.setString(_kBarAction, picked);
  }

  Future<void> _showAudioChapters(Color accent, TextTheme tt) async {
    final l = AppLocalizations.of(context)!;
    final player = AudioPlayerService();
    final cast = ChromecastService();
    final castingThis = cast.isCasting && cast.castingItemId == widget.itemId;
    final isActive = player.hasBook && player.currentItemId == widget.itemId;
    final chapters = castingThis
        ? cast.castingChapters
        : (isActive ? player.chapters : _audioChapters);
    if (chapters.isEmpty) {
      showOverlayToast(context, l.noChaptersBook, icon: Icons.list_rounded);
      return;
    }
    double pos;
    if (castingThis) {
      pos = cast.castPosition.inMilliseconds / 1000.0;
    } else if (isActive) {
      pos = player.position.inMilliseconds / 1000.0;
    } else {
      pos = await ProgressSyncService().getSavedPosition(widget.itemId);
    }
    final speedAdjusted = await PlayerSettings.getSpeedAdjustedTime();
    if (!mounted) return;
    showChaptersSheet(
      context: context,
      accent: accent,
      tt: tt,
      chapters: chapters,
      totalDuration: castingThis
          ? cast.castingDuration
          : (isActive ? player.totalDuration : _audioDuration),
      currentPosition: pos,
      isPlaybackActive: isActive || castingThis,
      isCastingThis: castingThis,
      displaySpeed: speedAdjusted && isActive ? player.speed : 1.0,
      player: player,
      itemId: widget.itemId,
    );
  }

  void _castFromReader() {
    final cast = ChromecastService();
    final api = context.read<AuthProvider>().apiService;
    final coverUrl = api?.getCoverUrl(widget.itemId);
    if (cast.isCasting && cast.castingItemId == widget.itemId) {
      showAppSheet(
        context: context,
        backgroundColor: Theme.of(context).bottomSheetTheme.backgroundColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (_) => CastControlSheet(),
      );
    } else if (cast.isConnected) {
      if (api != null) {
        cast.castItem(
          api: api,
          itemId: widget.itemId,
          title: widget.title,
          author: _audioAuthor,
          coverUrl: coverUrl,
          totalDuration: _audioDuration,
          chapters: _audioChapters,
        );
      }
    } else {
      showCastDevicePicker(
        context,
        api: api,
        itemId: widget.itemId,
        title: widget.title,
        author: _audioAuthor,
        coverUrl: coverUrl,
        totalDuration: _audioDuration,
        chapters: _audioChapters,
      );
    }
  }

  Future<void> _downloadFromReader() async {
    final api = context.read<AuthProvider>().apiService;
    if (api == null) return;
    final error = await DownloadService().downloadItem(
      api: api,
      itemId: widget.itemId,
      title: widget.title,
      author: _audioAuthor,
      coverUrl: api.getCoverUrl(widget.itemId),
      libraryId: context.read<LibraryProvider>().selectedLibraryId,
    );
    if (!mounted) return;
    showOverlayToast(
      context,
      error ?? AppLocalizations.of(context)!.readerDownloadStarted,
      icon: error != null ? Icons.error_outline_rounded : Icons.download_rounded,
    );
  }

  /// Playback controls for immersion reading (listen while you read). Drives the
  /// shared player; only shown while a book is loaded.
  ///
  /// With [beside], everything is on one line and that takes the room between
  /// the playback buttons and More.
  Widget _buildMediaBar(Color fg, Color accent, {Widget? beside}) {
    final player = AudioPlayerService();
    return ListenableBuilder(
      listenable: Listenable.merge([player, expressiveNotifier]),
      builder: (context, _) {
        // This book is the live session?
        final isActive = player.hasBook && player.currentItemId == widget.itemId;
        // Show whenever this book has audio, or it's already the active session.
        if (!isActive && !_hasAudio) return beside ?? const SizedBox.shrink();
        final fwdIcon = _forwardSkip == 5
            ? Icons.forward_5_rounded
            : _forwardSkip == 10 ? Icons.forward_10_rounded : Icons.forward_30_rounded;
        final backIcon = _backSkip == 5
            ? Icons.replay_5_rounded
            : _backSkip == 10 ? Icons.replay_10_rounded : Icons.replay_30_rounded;
        final dim = fg.withValues(alpha: 0.3);
        final expressive = expressiveNotifier.value;
        final playing = isActive && player.isPlaying;
        // The skip buttons' soft shapes are drawn in the page's own ink: the
        // page isn't always in the theme's colors.
        Widget skipShape(Widget button) => expressive
            ? ExpressiveControlBox(
                soft: true,
                width: 46,
                height: 46,
                color: fg.withValues(alpha: 0.08),
                child: Center(child: button),
              )
            : button;
        final playback = FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Skips only act on the live session.
                    skipShape(IconButton(
                      icon: Icon(backIcon, color: isActive ? fg : dim),
                      iconSize: expressive ? 26 : 30,
                      onPressed: isActive ? () => player.skipBackward(_backSkip) : null,
                    )),
                    if (expressive) const SizedBox(width: 6),
                    IconButton(
                      icon: expressive
                          ? ExpressivePlayShape(
                              size: 46,
                              playing: playing,
                              color: accent,
                              child: PlayPauseGlyph(
                                playing: playing,
                                size: 26,
                                color: ThemeData.estimateBrightnessForColor(accent) == Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            )
                          : Icon(
                              playing ? Icons.pause_circle_filled_rounded : Icons.play_circle_filled_rounded,
                              color: accent,
                            ),
                      iconSize: 48,
                      // Active: toggle. Otherwise start this book's audiobook.
                      onPressed: _startingAudio
                          ? null
                          : (isActive
                                ? () {
                                    final starting = !player.isPlaying;
                                    player.togglePlayPause(fromUi: true);
                                    if (starting) {
                                      _maybeOfferCatchUp(audioStarting: true);
                                    }
                                  }
                                : _startThisBook),
                    ),
                    if (expressive) const SizedBox(width: 6),
                    skipShape(IconButton(
                      icon: Icon(fwdIcon, color: isActive ? fg : dim),
                      iconSize: expressive ? 26 : 30,
                      onPressed: isActive ? () => player.skipForward(_forwardSkip) : null,
                    )),
                  ],
                ));
        final more = IconButton(
          icon: Icon(
              AppPlatform.isTv ? Icons.keyboard_arrow_up_rounded : Icons.more_horiz_rounded,
              color: fg),
          tooltip: AppLocalizations.of(context)!.readerMoreControls,
          onPressed: _showReaderControls,
        );
        if (beside != null) {
          return Row(children: [
            SizedBox(width: _lineShortcut, child: Center(child: _barShortcut(fg, dim))),
            playback,
            Expanded(child: beside),
            SizedBox(width: _lineMore, child: more),
          ]);
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            children: [
              SizedBox(
                width: 64,
                child: Align(alignment: Alignment.centerLeft, child: _barShortcut(fg, dim)),
              ),
              Expanded(child: playback),
              SizedBox(width: 64, child: Align(alignment: Alignment.centerRight, child: more)),
            ],
          ),
        );
      },
    );
  }

  /// Away from the narration. Browsing with the lit sentence still in view
  /// leaves nothing to go back to.
  bool get _awayFromNarration =>
      _readAlongBrowsing && (_sentenceMode || !(_narrationReadAlong && _narrationOnScreen));

  static const _lineShortcut = 56.0;
  static const _lineMore = 48.0;

  Widget _buildDock(Color bg, Color fg, Color accent) {
    final sideways = PhoneSideways.of(context);
    final full = _dockMode == ReaderDockMode.full;
    final eink = PlayerSettings.einkMode;
    return Stack(
      children: [
        // Solid behind the panel on a phone, so no half line of text shows
        // around it. A wide window has room to keep the page in view.
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedOpacity(
              key: const ValueKey('reader-controls-backing'),
              opacity: full && !isDesktopWorkspace(context) ? 1 : 0,
              duration: eink ? Duration.zero : paced(const Duration(milliseconds: 200)),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [bg, bg, bg.withValues(alpha: 0)],
                    stops: const [0, 0.88, 1],
                  ),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: full ? (sideways ? 12 : 20) : 0),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.only(bottom: ReaderDock.gap),
              child: _controlsTouchGuard(ReaderDock(
                mode: _dockMode,
                bg: bg,
                fg: fg,
                waveWidth: isDesktopWorkspace(context) ? 88 : 48,
                wave: (_) => _dockWave(fg, accent),
                pill: (_, maxWidth) => _dockPill(fg, accent, maxWidth),
                above: ReaderSwipeHint(
                  wanted: _dockMode == ReaderDockMode.pill &&
                      !_awayFromNarration &&
                      _readAlongPrep == null &&
                      !isDesktopWorkspace(context),
                  skips: _pillSkips,
                  bg: bg,
                  fg: fg,
                ),
                fullWidth: sideways ? _sidewaysPanel : 520,
                full: (_) => sideways ? _dockLine(fg, accent) : _dockControls(fg, accent),
                onWaveTap: _toggleThisBook,
                onResize: _resizeDock,
                onSkip: _skipFromPill,
              )),
            ),
          ),
        ),
      ],
    );
  }

  IconData get _forwardIcon => switch (_forwardSkip) {
        5 => Icons.forward_5_rounded,
        10 => Icons.forward_10_rounded,
        _ => Icons.forward_30_rounded,
      };

  IconData get _backIcon => switch (_backSkip) {
        5 => Icons.replay_5_rounded,
        10 => Icons.replay_10_rounded,
        _ => Icons.replay_30_rounded,
      };

  bool get _thisBookPlaying {
    final player = AudioPlayerService();
    return player.hasBook && player.currentItemId == widget.itemId && player.isPlaying;
  }

  /// A mouse has no swipe up, so on the workspace layout the wave brings its
  /// own arrow.
  Widget _dockWave(Color fg, Color accent) {
    final l = AppLocalizations.of(context)!;
    return ListenableBuilder(
      listenable: AudioPlayerService(),
      builder: (context, _) {
        final playing = _thisBookPlaying;
        final wave = Semantics(
          button: true,
          label: playing ? l.readAlongPause : l.cardChaptersPlay,
          child: AbsorbWaveIcon(size: 28, color: playing ? accent : fg.withValues(alpha: 0.62)),
        );
        if (!isDesktopWorkspace(context)) return wave;
        return Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          wave,
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: l.readerShowPlayer,
            icon: Icon(Icons.keyboard_arrow_up_rounded, color: fg.withValues(alpha: 0.62)),
            onPressed: () => _setPillDown(false),
          ),
        ]);
      },
    );
  }

  Widget _dockPill(Color fg, Color accent, double maxWidth) {
    final l = AppLocalizations.of(context)!;
    final dim = fg.withValues(alpha: 0.62);
    const snug = ButtonStyle(tapTargetSize: MaterialTapTargetSize.shrinkWrap);
    final play = ListenableBuilder(
      listenable: Listenable.merge([AudioPlayerService(), expressiveNotifier]),
      builder: (context, _) {
        final playing = _thisBookPlaying;
        return IconButton(
          style: snug,
          constraints: const BoxConstraints.tightFor(width: 48, height: 48),
          padding: EdgeInsets.zero,
          iconSize: 40,
          tooltip: playing ? l.readAlongPause : l.cardChaptersPlay,
          onPressed: _startingAudio ? null : _toggleThisBook,
          icon: expressiveNotifier.value
              ? ExpressivePlayShape(
                  size: 40,
                  playing: playing,
                  color: accent,
                  child: PlayPauseGlyph(
                      playing: playing,
                      size: 23,
                      color: ThemeData.estimateBrightnessForColor(accent) == Brightness.dark
                          ? Colors.white
                          : Colors.black),
                )
              : Icon(playing ? Icons.pause_circle_filled_rounded : Icons.play_circle_filled_rounded, color: accent),
        );
      },
    );
    Widget small(IconData icon, String tip, VoidCallback onTap, {Color? color, double size = 26}) => IconButton(
          style: snug,
          constraints: const BoxConstraints.tightFor(width: 44, height: 48),
          padding: EdgeInsets.zero,
          iconSize: size,
          tooltip: tip,
          icon: Icon(icon, color: color ?? fg),
          onPressed: onTap,
        );
    final chapter = _topBarProgress == 'chapter' && _chapterPageTotal > 0;
    final progress = (chapter ? _chapterPage / _chapterPageTotal : _progress).clamp(0.0, 1.0);
    // Swipes skip on a phone; a mouse has none, so there the pill keeps
    // every button.
    final buttons = isDesktopWorkspace(context);
    return ReaderPill(
      maxWidth: maxWidth,
      away: _awayFromNarration,
      play: play,
      leftWidth: buttons ? 112 : 64,
      left: buttons
          ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              SizedBox(width: 64, child: Center(child: _barShortcut(fg, fg.withValues(alpha: 0.3)))),
              small(_backIcon, l.skipBack, () => _skipFromPill(false)),
            ])
          : Center(child: _barShortcut(fg, fg.withValues(alpha: 0.3))),
      rightWidth: buttons ? 140 : 64,
      right: buttons
          ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              small(_forwardIcon, l.skipForward, () => _skipFromPill(true)),
              small(Icons.keyboard_arrow_down_rounded, l.readerTuckPlayer, () => _setPillDown(true),
                  color: dim, size: 24),
              small(Icons.keyboard_arrow_up_rounded, l.readerTapMenu, _toggleControls, color: dim, size: 24),
            ])
          : Center(
              child: small(Icons.keyboard_arrow_up_rounded, l.readerTapMenu, _toggleControls, color: dim)),
      wayBack: FilledButton.icon(
        onPressed: _backToNarration,
        icon: const Icon(Icons.my_location_rounded, size: 18),
        label: Text(l.readAlongBackToNarration, maxLines: 1, overflow: TextOverflow.ellipsis),
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 40),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          backgroundColor: accent.withValues(alpha: Tints.strong),
          foregroundColor: fg,
          iconColor: accent,
        ),
      ),
      // Pinned, the bar at the top already says this.
      progress: _pinTop
          ? null
          : LinearProgressIndicator(
              value: progress,
              minHeight: 2,
              backgroundColor: fg.withValues(alpha: 0.1),
              valueColor: AlwaysStoppedAnimation(accent),
            ),
    );
  }

  static const _sidewaysPanel = 860.0;

  /// Every control on one line: turned sideways a phone has width to spare
  /// and no height.
  Widget _dockLine(Color fg, Color accent) {
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
    final tools = [
      for (final id in const ['readalong', 'chapters', 'notes', 'autoscroll', 'settings'])
        if (_barButtonShown(id)) id,
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: LayoutBuilder(builder: (context, box) {
        const playback = 168.0, timing = 144.0;
        final room = box.maxWidth - _lineShortcut - _lineMore - playback;
        // A short phone keeps the timing and gives up the names.
        final named = room - timing >= tools.length * 60;
        final middle = room - tools.length * (named ? 60 : 44);
        final away = _awayFromNarration;
        final extra = !_readAlongOn || _readAlongPrep != null
            ? null
            : !away
                ? _readAlongSyncPill(fg)
                : middle >= 180
                    ? _backToNarrationButton(accent)
                    : IconButton.filledTonal(
                        tooltip: AppLocalizations.of(context)!.readAlongBackToNarration,
                        onPressed: _backToNarration,
                        icon: const Icon(Icons.my_location_rounded, size: 20),
                        style: IconButton.styleFrom(
                            backgroundColor: accent.withValues(alpha: 0.18), foregroundColor: accent),
                      );
        return _buildMediaBar(
          fg,
          accent,
          beside: Row(children: [
            AnimatedSwitcher(
              duration: still ? Duration.zero : paced(const Duration(milliseconds: 320)),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (w, animation) => FadeTransition(
                opacity: animation,
                child: SizeTransition(axis: Axis.horizontal, sizeFactor: animation, child: w),
              ),
              child: extra == null
                  ? const SizedBox.shrink()
                  : ConstrainedBox(
                      key: ValueKey(away),
                      constraints: BoxConstraints(maxWidth: max(0, middle)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: FittedBox(fit: BoxFit.scaleDown, child: extra),
                      ),
                    ),
            ),
            for (final id in tools) Expanded(child: _dockTool(id, fg, accent, named: named)),
          ]),
        );
      }),
    );
  }

  Widget _dockControls(Color fg, Color accent) {
    final away = _awayFromNarration;
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        if (_readAlongOn)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Center(
              child: AnimatedSwitcher(
                duration: still ? Duration.zero : paced(const Duration(milliseconds: 320)),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (w, animation) => FadeTransition(
                  opacity: animation,
                  child: SizeTransition(axis: Axis.horizontal, sizeFactor: animation, child: w),
                ),
                child: KeyedSubtree(
                  key: ValueKey(away),
                  child: away ? _backToNarrationButton(accent) : _readAlongSyncPill(fg),
                ),
              ),
            ),
          ),
        _buildMediaBar(fg, accent),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (final id in const ['readalong', 'chapters', 'notes', 'autoscroll', 'settings'])
            if (_barButtonShown(id)) Expanded(child: _dockTool(id, fg, accent)),
        ]),
      ]),
    );
  }

  Widget _dockTool(String id, Color fg, Color accent, {bool named = true}) {
    final l = AppLocalizations.of(context)!;
    final on = _barButtonLit(id);
    final label = switch (id) {
      'notes' => l.notes,
      'settings' => l.readerSectionText,
      _ => _barButtonLabel(l, id),
    };
    return Semantics(
      button: true,
      selected: on,
      label: _barButtonLabel(l, id),
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _runBarButton(id),
        onLongPress: id == 'autoscroll' ? _showAutoScrollSleepSheet : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: named ? 52 : 42,
              height: named ? 32 : 40,
              decoration: BoxDecoration(
                color: on ? accent.withValues(alpha: Tints.strong) : null,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(_barButtonIcon(id), size: 22, color: on ? accent : fg),
            ),
            if (named) const SizedBox(height: 3),
            if (named) Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.2),
                style: TextStyle(
                    fontSize: 11.5,
                    color: on ? fg : fg.withValues(alpha: 0.62),
                    fontWeight: on ? FontWeight.w700 : FontWeight.w500)),
          ]),
        ),
      ),
    );
  }

  /// The highlight colors and what else can be done with the selected text.
  Widget _selectionToolbar(ColorScheme cs) {
    final l = AppLocalizations.of(context)!;
    final eink = PlayerSettings.einkMode;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: ClickShield(child: Material(
          elevation: eink ? 0 : 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
            side: eink ? BorderSide(color: cs.outline) : BorderSide.none,
          ),
          color: cs.surfaceContainer,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 12, 10, 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    for (final color in HighlightColor.values)
                      Expanded(
                        child: _HighlightColorButton(
                          color: Color(int.parse('FF${color.hex.substring(1)}', radix: 16)),
                          onTap: () => _addHighlight(color),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: Icon(Icons.copy_rounded, color: cs.onSurfaceVariant),
                      onPressed: _copySelection,
                      tooltip: l.readerTooltipCopy,
                    ),
                    IconButton(
                      icon: Icon(Icons.search_rounded, color: cs.onSurfaceVariant),
                      onPressed: _searchSelection,
                      tooltip: l.readerTooltipSearch,
                    ),
                    IconButton(
                      icon: Icon(Icons.menu_book_rounded, color: cs.onSurfaceVariant),
                      onPressed: _defineSelection,
                      tooltip: l.readerTooltipDefine,
                    ),
                    IconButton(
                      icon: Icon(Icons.translate_rounded, color: cs.onSurfaceVariant),
                      onPressed: _translateSelection,
                      tooltip: l.readerTooltipTranslate,
                    ),
                    if (_transcriptionOn || _useNarration)
                      IconButton(
                        icon: Icon(
                            _useNarration ? Icons.play_arrow_rounded : Icons.headphones_rounded,
                            color: cs.onSurfaceVariant),
                        onPressed: _findInAudiobookFromSelection,
                        tooltip: _useNarration
                            ? l.narrationPlayFromHere
                            : l.findInAudiobook,
                      ),
                    IconButton(
                      icon: Icon(Icons.close_rounded, color: cs.onSurfaceVariant),
                      onPressed: _dismissSelection,
                      tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                    ),
                  ],
                ),
              ],
            ),
          ),
        )),
      ),
    );
  }

  /// The accent as drawn on the page. E-ink builds are monochrome, so the
  /// theme accent is black and vanishes on the dark and grey looks; the
  /// page's own text colour stands in whenever the accent would not contrast
  /// with the page behind it.
  Color _accentOn(Color bg, Color fg, Color accent) {
    if (PlayerSettings.einkMode) return fg;
    final la = accent.computeLuminance();
    final lb = bg.computeLuminance();
    final hi = la > lb ? la : lb;
    final lo = la > lb ? lb : la;
    return (hi + 0.05) / (lo + 0.05) < 2.0 ? fg : accent;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final palette = _resolvePalette(context);
    final bg = palette.bgColor;
    final fg = palette.fgColor;
    final fgDim = fg.withValues(alpha: 0.6);
    final accent = _accentOn(bg, fg, cs.primary);
    if (AppPlatform.isWeb) {
      ModalRoute.of(context);
      WidgetsBinding.instance.addPostFrameCallback((_) => _syncFrameTouch());
    }

    // Hold the heavy WebView until the open animation finishes — mounting it
    // mid-transition (e.g. for an already-cached book) stutters the slide-in.
    if (_loading || !_entered) {
      return _wrap(const SizedBox.expand(), bg);
    }

    if (_error != null || _cachedFile == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ReaderFrame.ready(context);
      });
      return _wrap(
        Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Text(_error ?? AppLocalizations.of(context)!.noEbookFileFound, textAlign: TextAlign.center,
                style: TextStyle(color: cs.onSurfaceVariant)),
          ),
        ),
        bg,
        appBar: AppBar(title: Text(widget.title)),
      );
    }

    // EpubViewer + overlays, each wrapped in a SafeArea for camera cutouts.
    final viewerBody = Stack(
      children: [
          // Epub viewer with safe area padding for camera cutouts. With the
          // bar pinned, it is a shorter box under the bar rather than a full
          // page with the bar over it, so nothing the page shows is hidden
          // and read along and auto scroll measure the page they can see.
          _withPinnedTopBar(bg, fg, fgDim, accent, _buildViewerArea(EpubViewer(
              key: ValueKey(_viewerKey),
              epubSource: EpubSource.fromFile(_cachedFile!),
              epubController: _epubController!,
              initialCfi: _initialCfi,
              cachedLocations: _cachedLocations,
              onKeyTurn: _keyTurn,
              onKeySkip: _keySkip,
              onTextSizeStep: _stepTextSize,
              onLocationsGenerated: (json) {
                debugPrint('[EbookReader] locations generated item=${widget.itemId} chars=${json.length}');
                final file = _cachedFile;
                if (file != null) saveCachedLocations(file, json);
              },
              displaySettings: EpubDisplaySettings(
                flow: _scroll ? EpubFlow.scrolled : EpubFlow.paginated,
                spread: _scroll ? EpubSpread.none : _spread,
                // Swipe-to-turn via epub.js's snap manager is janky inside the
                // WebView and never fires on iOS, so it's off. Page turns come
                // from edge taps; horizontal drags are swallowed below.
                snap: false,
                useSnapAnimationAndroid: false,
                // Font size at load time, not applied after: a post-load
                // setFontSize reflows the text after initialCfi has displayed,
                // which would drift the resume position.
                fontSize: _fontSize,
                theme: _buildTheme(palette),
              ),
              onChaptersLoaded: (chapters) {
                debugPrint('[EbookReader] onChaptersLoaded item=${widget.itemId} count=${chapters.length}');
                if (mounted) setState(() => _chapters = _flattenChapters(chapters));
              },
              // Fires once the plugin finishes generating its location index;
              // value.progress is only meaningful (and stable) after this.
              onLocationLoaded: () {
                debugPrint('[EbookReader] onLocationLoaded item=${widget.itemId}');
                if (mounted) setState(() => _locationsReady = true);
                // A find jump right after open lands before this index exists,
                // so its refresh got page/chapter but percentage=0 - and no
                // relocated fires until a page turn. Recompute now it can.
                if (_didStartFind) _refreshLocationAfterJump();
                // Index built after the first paint: make the percent jump now.
                // A cached index lands before the first paint, and the load
                // rescue below makes the jump instead, so its start re-display
                // can't undo it.
                final jump = _pendingPercentJump;
                if (jump != null && _didLoadRescue) {
                  _pendingPercentJump = null;
                  _epubController?.toProgressPercentage(jump);
                }
              },
              onLoadError: (message) {
                if (!mounted) return;
                setState(() => _error = AppLocalizations.of(context)!.readerCouldNotOpen);
              },
              suppressNativeContextMenu: true,
              onSelection: _onSelection,
              onDeselection: () {
                if (mounted) setState(() => _clearSelection());
              },
              onAnnotationClicked: (cfi, rect) => _onHighlightTapped(cfi),
              onEpubLoaded: () {
                // Re-display once to rescue an occasionally-blank first paint.
                // Guarded so it runs at most once per mount: onEpubLoaded fires
                // on every epub.js "displayed" event, so an unguarded re-display
                // would re-trigger itself forever (freezing taps and snapping
                // back to the start). Position-safe: font size and theme are
                // already in displaySettings, so nothing reflows after this.
                if (!_didLoadRescue) {
                  _didLoadRescue = true;
                  final once = _initialCfi;
                  var rescue = 'start';
                  if (once != null && once.isNotEmpty) {
                    rescue = 'cfi';
                    _initialCfi = null;
                    _epubController?.display(cfi: once);
                    // Safe to re-display: _didLoadRescue is already set, so the
                    // "displayed" event this fires can't loop back in here.
                    final settle = _settleJumpCfi;
                    if (settle != null) {
                      _settleJumpCfi = null;
                      Future.delayed(const Duration(milliseconds: 700), () {
                        if (mounted) _epubController?.display(cfi: settle);
                      });
                    }
                  } else if (_pendingPercentJump != null && _locationsReady) {
                    rescue = 'percent';
                    _epubController?.toProgressPercentage(_pendingPercentJump!);
                    _pendingPercentJump = null;
                  } else {
                    // First open (no saved position) - the same blank-first-paint
                    // can happen here, but display(cfi:) needs a target, so force
                    // epub.js to re-display the start directly.
                    _epubController?.webViewController?.evaluateJavascript(
                        source: 'try{rendition.display();}catch(e){}');
                  }
                  debugPrint('[EbookReader] onEpubLoaded item=${widget.itemId} rescue=$rescue');
                  // Faded in once it has been put in its place.
                  Future.delayed(const Duration(milliseconds: 220), () {
                    if (mounted) ReaderFrame.ready(context);
                  });
                }
                if (!_didInitViewer) {
                  _didInitViewer = true;
                  _loadAnnotations().then((_) {
                    _restoreHighlights();
                    unawaited(_syncHighlights(pull: true));
                  });
                  _setupPageInfoHandler();
                  _setupTapHandler();
                  _applyTurnStyle();
                  if (AppPlatform.lacksPhonePlugins) {
                    _hideDesktopScrollbar();
                    // Desktop page moves into the app log while the jump
                    // back after a turn is being chased.
                    _epubController?.webViewController?.evaluateJavascript(
                        source: 'window.__absorbLogMoves = true;');
                  }
                  _queueCurlShot();
                  _setupAutoScrollHandlers();
                  _setupFontInjector();
                  _applyFontFace();
                }
                if (widget.startReadAlong && !_didAutoReadAlong) {
                  _didAutoReadAlong = true;
                  Future.delayed(const Duration(milliseconds: 900), () {
                    if (mounted && !_readAlongOn) _toggleReadAlong();
                  });
                }
                final playAt = widget.openAtCfi;
                if (widget.playFromOpenCfi && playAt != null && !_didPlayFromOpenCfi) {
                  _didPlayFromOpenCfi = true;
                  // Once the load rescue has settled on the highlight and the
                  // narration lookup has answered.
                  Future.delayed(const Duration(milliseconds: 1200), () async {
                    if (!mounted) return;
                    await _narrationLookup;
                    if (!mounted || !_useNarration) return;
                    await _findInAudiobookFromSelection(
                        cfiOverride: playAt, textOverride: '', flashPassage: false);
                  });
                }
                unawaited(_narrationOpenAtAudio());
                if (!_didScheduleCatchUp) {
                  _didScheduleCatchUp = true;
                  // Past the load rescue and settle re-displays.
                  Future.delayed(const Duration(milliseconds: 2500), () {
                    if (mounted) _catchUpOnOpen();
                  });
                }
                final findText = widget.findText;
                if (findText != null && findText.isNotEmpty && !_didStartFind) {
                  _didStartFind = true;
                  // Let the load rescue / settle re-displays finish first, so
                  // the find's own display() calls don't race them.
                  Future.delayed(const Duration(milliseconds: 900), () {
                    if (mounted) _runFindInEbook(findText, widget.findChapterHint);
                  });
                }
              },
              onRelocated: (value) {
                if (!mounted) return;
                final landed = _curlLanded;
                if (landed != null && !landed.isCompleted) landed.complete(true);
                _readAlongTurnPending = null;
                // Ignore relocations while backgrounded: the recents/resize
                // re-paginate fires a stray one that would save the wrong page.
                // Note it so the resume path knows the page needs restoring.
                if (!_readerActive) {
                  _bgDrifted = true;
                  return;
                }
                _currentCfi = value.startCfi;
                _firstShownCfi ??= value.startCfi;
                if (_sentenceMode && _sentenceSection < 0 && !_sentencesLoading) {
                  unawaited(_startSentenceMode());
                }
                _queueCurlShot();
                _updateBookmarkState();
                _repaintHighlightMarks();
                // The start page shown while waiting to jump to another app's
                // saved percentage isn't the reader's spot - don't save it.
                // Turning off it (or a find / read along move) drops the jump.
                if (_pendingPercentJump != null) {
                  if (value.startCfi == _firstShownCfi) return;
                  _pendingPercentJump = null;
                }
                if (_locationsReady) {
                  // Trust the percentage only once epub.js has built its
                  // location index. Before that it reports a bogus spine
                  // estimate that jumps around (e.g. 75% then 25%) — pushing
                  // it would corrupt the server's percent and could even mark
                  // the book finished (isFinished = progress >= 1.0).
                  setState(() => _progress = value.progress);
                  _syncProgress(value.startCfi, value.progress);
                } else {
                  // Still save the fresh position, but keep the last-known-good
                  // percentage so the stored progress never regresses.
                  _syncProgress(value.startCfi, _progress);
                }
              },
              onTouchDown: (x, y) {
                _touchDownX = x;
                _touchDownY = y;
                _touchDownAt = DateTime.now();
              },
              onTouchUp: (x, y) {
                // onTouchDown doesn't fire reliably on iOS; if we never got a
                // down point, treat this as a tap (0 movement) instead of
                // rejecting it, otherwise no taps register at all.
                final dx = _touchDownX != null ? (x - _touchDownX!).abs() : 0.0;
                final dy = _touchDownY != null ? (y - _touchDownY!).abs() : 0.0;
                _touchDownX = null;
                _touchDownY = null;
                _touchDownAt = null;
                if (dx > 0.05 || dy > 0.05) {
                  // Disappearing Ink holds the page: a swipe moved nothing.
                  if (_inkHoldsPage) return;
                  if (dragMovesPage(dx: dx, dy: dy, slop: 0.05, scroll: _scroll, swipeTurns: _swipeTurns)) {
                    _userMoved(_scroll ? 'scroll' : 'swipe');
                    // The page can relocate before the finger lifts, while
                    // the place was still held, so save where it came to.
                    final cfi = _currentCfi;
                    if (cfi != null) _syncProgress(cfi, _progress);
                  }
                  return;
                }
                _readerTapAt(x, y, 'touch');
              },
          ))),

          // The tap zone editor lives in the viewer area, under this layer,
          // so the layer steps aside while the zones are being edited.
          if (_sentenceMode && !_editingTapZones)
            Positioned.fill(child: _buildSentenceView(bg, fg, fgDim, accent)),

          // Top overlay: what you are reading and how far in. Controls live
          // at the bottom now, in thumb reach. Pinned, it sits above the page
          // in the column built below instead of fading in over it.
          if (!_pinTop)
            AnimatedOpacity(
              opacity: _showControls ? 1.0 : 0.0,
              duration: _stillNow ? Duration.zero : paced(const Duration(milliseconds: 200)),
              child: IgnorePointer(
                ignoring: !_showControls,
                child: ExcludeFocus(
                excluding: AppPlatform.isTv && !_showControls,
                // Solid behind the bar on a phone, with the fade into the
                // page after it. A wide window keeps the page in view around
                // the panel, as it does at the bottom.
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _controlsTouchGuard(Container(
                      color: isDesktopWorkspace(context) ? null : bg,
                      child: SafeArea(
                        bottom: false,
                        child: AppPlatform.isTv
                            ? _buildTopBarContent(fg, fgDim, accent)
                            : Padding(
                                padding: const EdgeInsets.fromLTRB(12, 6, 12, 2),
                                child: Center(
                                  heightFactor: 1,
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(maxWidth: PhoneSideways.of(context) ? _sidewaysPanel : 720),
                                    child: ReaderPanel(
                                        bg: bg,
                                        fg: fg,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                          child: _buildTopBarContent(fg, fgDim, accent),
                                        )),
                                  ),
                                ),
                              ),
                      ),
                    )),
                    if (!isDesktopWorkspace(context))
                      IgnorePointer(
                        child: Container(
                          height: 14,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [bg, bg.withValues(alpha: 0.0)],
                            ),
                          ),
                        ),
                      ),
                  ],
                )),
              ),
            ),

          if (!AppPlatform.isTv)
            Positioned(left: 0, right: 0, bottom: 0, child: _buildDock(bg, fg, accent)),

          // On a TV the controls stay one bar along the bottom for the remote.
          if (AppPlatform.isTv)
          Positioned(
            left: 0, right: 0, bottom: 0,
            child: AnimatedOpacity(
              opacity: _showControls ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: IgnorePointer(
                ignoring: !_showControls,
                child: ExcludeFocus(
                excluding: AppPlatform.isTv && !_showControls,
                child: FocusScope(
                node: _controlsScope,
                onKeyEvent: AppPlatform.isTv ? _controlsKey : null,
                child: _controlsTouchGuard(Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        bg.withValues(alpha: 1.0),
                        bg.withValues(alpha: 1.0),
                        bg.withValues(alpha: 0.0),
                      ],
                      stops: const [0.0, 0.86, 1.0],
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(4, 6, 4, 2),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_readAlongOn)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Center(
                                // Browsing with the lit sentence still in
                                // view leaves nothing to go back to.
                                child: _awayFromNarration
                                    ? _backToNarrationButton(accent)
                                    : _readAlongSyncPill(fg),
                              ),
                            ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: _buildMediaBar(fg, accent),
                          ),
                          // Equal cells: on a narrow phone they shrink below
                          // the buttons' 48dp instead of overflowing the row.
                          Row(
                            children: [
                              for (final id in const ['bookmark', 'readalong', 'notes', 'autoscroll', 'settings', 'chapters'])
                                if (_barButtonShown(id)) Expanded(child: _barButton(id, fg, accent)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                )))),
              ),
            ),
          ),

          Positioned.fill(
            child: IgnorePointer(
              child: Center(
                child: ReaderPopIn(
                  child: _sizePreview == null ? null : ReaderTextSizeBadge(size: _sizePreview!, bg: bg, fg: fg),
                ),
              ),
            ),
          ),

          Positioned.fill(
            child: IgnorePointer(
              child: Center(
                child: ReaderPopIn(child: _readAlongPrep == null ? null : _readAlongPrepCard(bg, fg, accent)),
              ),
            ),
          ),

          // Selection toolbar - grows up from the bottom edge when text is
          // selected. It spans the screen so ten colors get room to be a
          // decent size.
          Positioned(
            left: 12,
            right: 12,
            bottom: MediaQuery.of(context).padding.bottom + 16,
            child: ReaderPopIn(
              alignment: Alignment.bottomCenter,
              child: _selectionRect != null && _selectionCfi != null ? _selectionToolbar(cs) : null,
            ),
          ),

        ],
      );
    // Keys land here when the Flutter side of the reader has focus (after a
    // tap on an overlay button, say); the web view handles its own.
    final reader = Focus(
      focusNode: _keysFocus,
      autofocus: AppPlatform.lacksPhonePlugins || AppPlatform.isTv,
      onKeyEvent: (node, event) {
        if (!node.hasPrimaryFocus || event is KeyUpEvent) return KeyEventResult.ignored;
        final key = event.logicalKey;
        // Auto scroll on a TV: up and down set the speed, OK pauses.
        if (AppPlatform.isTv && _autoScroll) {
          if (key == LogicalKeyboardKey.arrowUp || key == LogicalKeyboardKey.arrowDown) {
            _nudgeAutoScroll(key == LogicalKeyboardKey.arrowUp ? 25 : -25);
            return KeyEventResult.handled;
          }
          if (event is KeyDownEvent && (key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter)) {
            _pauseAutoScroll(!_autoScrollPaused);
            return KeyEventResult.handled;
          }
        }
        if (AppPlatform.isTv && event is KeyDownEvent &&
            (key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter)) {
          _toggleControls();
          return KeyEventResult.handled;
        }
        final keys = HardwareKeyboard.instance;
        if (!AppPlatform.isTv && (keys.isControlPressed || keys.isMetaPressed)) {
          final bigger = key == LogicalKeyboardKey.equal || key == LogicalKeyboardKey.add || key == LogicalKeyboardKey.numpadAdd;
          final smaller = key == LogicalKeyboardKey.minus || key == LogicalKeyboardKey.numpadSubtract;
          if (!bigger && !smaller) return KeyEventResult.ignored;
          _stepTextSize(bigger ? 1 : -1);
          return KeyEventResult.handled;
        }
        if (!AppPlatform.isTv &&
            keys.isShiftPressed &&
            (key == LogicalKeyboardKey.arrowRight || key == LogicalKeyboardKey.arrowLeft)) {
          _keySkip(key == LogicalKeyboardKey.arrowRight);
          return KeyEventResult.handled;
        }
        final forward = key == LogicalKeyboardKey.arrowRight ||
            (!_scroll && (key == LogicalKeyboardKey.pageDown || key == LogicalKeyboardKey.space));
        final back = key == LogicalKeyboardKey.arrowLeft ||
            (!_scroll && key == LogicalKeyboardKey.pageUp);
        if (!forward && !back) return KeyEventResult.ignored;
        _keyTurn(forward);
        return KeyEventResult.handled;
      },
      child: _wrap(viewerBody, bg),
    );
    if (!AppPlatform.isTv) return reader;
    // On a TV, Back puts the controls away before it closes the book, and
    // the remote goes back to turning pages.
    return PopScope(
      canPop: !_showControls && !_autoScroll,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_showControls) {
          setState(() => _showControls = false);
          _keysFocus.requestFocus();
        } else if (_autoScroll) {
          _toggleAutoScroll();
          showOverlayToast(context, AppLocalizations.of(context)!.readerAutoScrollStopped,
              icon: Icons.stop_circle_outlined);
        }
      },
      child: reader,
    );
  }
}

/// Payload returned from [_EbookSearchScreen]'s runSearch callback.
/// One sentence of a section: where it starts in the book and what it says.
/// [id] is the nearest element id, which is how a narrated book names the
/// sentence its audio is reading.
class _Sentence {
  final String cfi;
  final String text;
  final String? id;

  /// Every id on or around its words.
  final List<String> ids;

  /// A picture standing among the sentences, with [text] as its caption.
  final String? image;
  const _Sentence({required this.cfi, required this.text, this.id, this.ids = const [], this.image});
}

class _SearchPayload {
  final String query;
  final List<EpubSearchResult> results;
  final List<String?> chapters;
  const _SearchPayload({required this.query, required this.results, required this.chapters});
}

/// Fullscreen search screen. Opaque route — covers the reader entirely so
/// soft-keyboard taps can't reach the underlying WebView's JS swipe/tap
/// handlers. Pop with a result to ask the reader to jump there.
class _EbookSearchScreen extends StatefulWidget {
  final String initialQuery;
  final List<EpubSearchResult> initialResults;
  final List<String?> initialChapters;
  final String initialLastQuery;
  final Future<_SearchPayload> Function(String) runSearch;

  const _EbookSearchScreen({
    required this.initialQuery,
    required this.initialResults,
    required this.initialChapters,
    required this.initialLastQuery,
    required this.runSearch,
  });

  @override
  State<_EbookSearchScreen> createState() => _EbookSearchScreenState();
}

class _EbookSearchScreenState extends State<_EbookSearchScreen> {
  late final TextEditingController _controller;
  late String _lastQuery;
  late List<EpubSearchResult> _results;
  late List<String?> _chapters;
  bool _searching = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialQuery);
    _lastQuery = widget.initialLastQuery;
    _results = widget.initialResults;
    _chapters = widget.initialChapters;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _run() async {
    final q = _controller.text.trim();
    if (q.isEmpty) return;
    setState(() => _searching = true);
    try {
      final payload = await widget.runSearch(q);
      if (!mounted) return;
      setState(() {
        _results = payload.results;
        _chapters = payload.chapters;
        _lastQuery = payload.query;
        _searching = false;
      });
    } catch (e) {
      debugPrint('[Search] runSearch error: $e');
      if (!mounted) return;
      setState(() {
        _results = [];
        _chapters = [];
        _searching = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: cs.surface,
      appBar: AppBar(
        backgroundColor: cs.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        titleSpacing: 0,
        title: RemoteTextField(
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: AppLocalizations.of(context)!.readerSearchHint,
            border: InputBorder.none,
          ),
          onSubmitted: (_) => _run(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: _searching ? null : _run,
          ),
        ],
      ),
      body: Column(
        children: [
          if (_searching)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: AdaptiveSpinner(strokeWidth: 2)),
            )
          else if (_results.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Row(
                children: [
                  Text(
                    AppLocalizations.of(context)!.readerSearchMatches(_results.length, _lastQuery),
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          Expanded(
            child: _searching
                ? const SizedBox.shrink()
                : _results.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            _lastQuery.isEmpty
                                ? AppLocalizations.of(context)!.readerSearchEmpty
                                : AppLocalizations.of(context)!.readerSearchNoResults(_lastQuery),
                            textAlign: TextAlign.center,
                            style: TextStyle(color: cs.onSurfaceVariant),
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        itemCount: _results.length,
                        separatorBuilder: (_, __) => Divider(
                          height: 1,
                          color: cs.onSurface.withValues(alpha: 0.06),
                        ),
                        itemBuilder: (ctx, i) {
                          final r = _results[i];
                          final chapter = i < _chapters.length ? _chapters[i] : null;
                          return ListTile(
                            title: _SearchExcerpt(excerpt: r.excerpt, query: _lastQuery),
                            subtitle: chapter == null
                                ? null
                                : Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Text(
                                      chapter,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: tt.bodySmall?.copyWith(
                                        color: cs.onSurfaceVariant,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                            dense: true,
                            onTap: () => Navigator.of(context).pop(r),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

/// Renders a search excerpt with the matched query bold + tinted so the user
/// can spot which word the hit was on.
class _SearchExcerpt extends StatelessWidget {
  final String excerpt;
  final String query;

  const _SearchExcerpt({required this.excerpt, required this.query});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final base = tt.bodyMedium ?? const TextStyle();
    if (query.isEmpty) {
      return Text(excerpt, maxLines: 3, overflow: TextOverflow.ellipsis, style: base);
    }
    final lower = excerpt.toLowerCase();
    final q = query.toLowerCase();
    final spans = <TextSpan>[];
    var i = 0;
    while (i < excerpt.length) {
      final hit = lower.indexOf(q, i);
      if (hit == -1) {
        spans.add(TextSpan(text: excerpt.substring(i)));
        break;
      }
      if (hit > i) spans.add(TextSpan(text: excerpt.substring(i, hit)));
      spans.add(TextSpan(
        text: excerpt.substring(hit, hit + q.length),
        style: TextStyle(fontWeight: FontWeight.w700, color: cs.primary),
      ));
      i = hit + q.length;
    }
    return Text.rich(
      TextSpan(style: base, children: spans),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _HighlightColorButton extends StatelessWidget {
  final Color color;
  final VoidCallback onTap;

  const _HighlightColorButton({required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: AspectRatio(
          aspectRatio: 1,
          child: Container(
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.black.withValues(alpha: 0.15),
              width: 1,
            ),
          ),
        ),
        ),
      ),
    );
  }
}

/// The reader's open pages as Find in audiobook's view of the book.
class _ReaderBookText implements BookTextSource {
  _ReaderBookText(this._reader);

  final EbookReaderViewState _reader;

  @override
  Future<List<String>> spineHrefs() => _reader._spineHrefs();

  @override
  String? chapterForHref(String href) => _reader._chapterForHref(href);

  @override
  Future<List<double>> sectionCharCounts(int from, int to) => _reader._sectionCharCounts(from, to);

  @override
  Future<Map<String, dynamic>?> locateTranscriptInSection(int si, String transcript) =>
      _reader._locateTranscriptInSection(si, transcript);
}
