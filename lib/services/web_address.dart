import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../utils/app_platform.dart';
import '../utils/web_history_stub.dart'
    if (dart.library.js_interop) '../utils/web_history_web.dart';

/// A place in the app that has an address in the browser: a tab, a settings
/// section on it, and the pop-up on top, if any.
@immutable
class WebLocation {
  const WebLocation(this.tab, {this.section, this.popup});

  static const tabs = ['home', 'library', 'absorbing', 'stats', 'settings'];
  static const _popupKinds = ['book', 'read', 'admin'];

  final String tab;
  final String? section;

  /// `book/<id>` or `admin`.
  final String? popup;

  String get base => section == null ? '/$tab' : '/$tab/$section';
  String get path => popup == null ? base : '$base/$popup';

  static String bookPopup(String itemId) => 'book/${Uri.encodeComponent(itemId)}';
  static const adminPopup = 'admin';
  static String readerPopup(String itemId) => 'read/${Uri.encodeComponent(itemId)}';

  /// The book id of a `book/<id>` pop-up.
  static String? bookIdOf(String popup) =>
      popup.startsWith('book/') ? Uri.decodeComponent(popup.substring(5)) : null;

  static String? readerIdOf(String popup) =>
      popup.startsWith('read/') ? Uri.decodeComponent(popup.substring(5)) : null;

  /// `Downloads & Storage` as `downloads-storage`.
  static String slug(String name) => name
      .toLowerCase()
      .replaceAll(RegExp('[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-+|-+$'), '');

  /// Null for anything that does not start with a tab. Parts after the tab
  /// that make no sense are dropped, so a mistyped address still lands on
  /// its tab.
  static WebLocation? parse(String raw) {
    final parts = raw.split('?').first.split('/').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty || !tabs.contains(parts.first)) return null;
    final tab = parts.removeAt(0);
    String? section;
    if (tab == 'settings' && parts.isNotEmpty && !_popupKinds.contains(parts.first)) {
      section = slug(parts.removeAt(0));
      // General is what the settings tab opens on, so it has no part of
      // its own.
      if (section.isEmpty || section == 'general') section = null;
    }
    String? popup;
    if (parts.length == 2 && (parts.first == 'book' || parts.first == 'read')) {
      popup = '${parts.first}/${parts[1]}';
    } else if (parts.length == 1 && parts.first == 'admin') {
      popup = adminPopup;
    }
    return WebLocation(tab, section: section, popup: popup);
  }
}

/// What the app does to get to an address.
abstract class WebAddressHost {
  /// Completes once [tab] is the one showing.
  Future<void> showTab(String tab, {String? section});

  /// Opens the pop-up; it reports itself through [WebAddress.opened].
  void openPopup(String popup);
}

class _Popup {
  _Popup(this.route, this.path);
  final Route<dynamic> route;
  final String path;
}

/// Keeps the browser's address in step with where the app is, so Back and
/// Forward move between the places visited and an address can be bookmarked.
/// Addresses look like `#/library`, `#/settings/appearance` and
/// `#/library/book/<id>`. Does nothing outside a browser.
///
/// The app says where it is ([tabShown], [opened], [closed]) and each change
/// becomes an entry in the browser's history. When the browser moves through
/// that history, the app is taken to the address it lands on.
class WebAddress with WidgetsBindingObserver {
  WebAddress({
    bool? enabled,
    void Function(String path, bool replace)? report,
    void Function()? back,
  })  : enabled = enabled ?? AppPlatform.isWeb,
        _reportTo = report ?? _reportToBrowser,
        _goBackInBrowser = back ?? historyBack;

  static final WebAddress instance = WebAddress();

  final bool enabled;
  final void Function(String path, bool replace) _reportTo;
  final void Function() _goBackInBrowser;

  WebAddressHost? _host;
  String? _tab;
  String? _section;
  final List<_Popup> _popups = [];

  /// The address the browser shows, as far as this knows.
  String? _reported;

  /// An address that arrived before the app was ready for it: the one the
  /// page was opened with, or one reached while signed out.
  String? _pending;

  /// The addresses put in the browser's history here, and which one it is on.
  /// Lets a pop-up closed in the app step the browser back only when the
  /// entry before it is known to be the place underneath.
  final List<String> _trail = [];
  int _at = 0;

  Future<void> _queue = Future.value();
  int _queued = 0;
  Completer<String>? _backArrived;

  static void _reportToBrowser(String path, bool replace) {
    SystemNavigator.selectMultiEntryHistory();
    SystemNavigator.routeInformationUpdated(uri: Uri.parse(path), replace: replace);
  }

  String? get _current {
    final tab = _tab;
    if (tab == null) return null;
    return WebLocation(tab, section: _section, popup: _popups.isEmpty ? null : _popups.last.path).path;
  }

  /// Call before the app starts, so this hears the browser's Back and
  /// Forward ahead of the app's own handling.
  void start({String? openedWith}) {
    if (!enabled) return;
    WidgetsBinding.instance.addObserver(this);
    _pending = WebLocation.parse(openedWith ?? Uri.base.fragment)?.path;
  }

  /// The shell is up and can be taken to addresses.
  void attach(WebAddressHost host) {
    if (!enabled) return;
    _host = host;
    final pending = _pending == null ? null : WebLocation.parse(_pending!);
    _pending = null;
    if (pending == null) {
      _sync();
      return;
    }
    _enqueue(() async {
      await _apply(pending);
      final now = _current;
      if (now != null) _send(now, replace: true);
    });
  }

  void detach(WebAddressHost host) {
    if (!identical(_host, host)) return;
    _host = null;
    _tab = null;
    _section = null;
    _popups.clear();
    _reported = null;
  }

  /// The tab now showing, and the settings section on it when the sections
  /// sit beside their settings.
  void tabShown(String tab, {String? section}) {
    if (!enabled) return;
    _tab = tab;
    _section = section;
    _sync();
  }

  /// A pop-up with an address opened.
  void opened(Route<dynamic> route, String popup) {
    if (!enabled) return;
    _popups.add(_Popup(route, popup));
    _sync();
  }

  /// A pop-up closed. Safe to call for one that was never [opened].
  void closed(Route<dynamic> route) {
    if (!enabled) return;
    final index = _popups.indexWhere((p) => identical(p.route, route));
    if (index < 0) return;
    final wasTop = index == _popups.length - 1;
    _popups.removeAt(index);
    if (!wasTop || _host == null || _queued > 0) return;
    _enqueue(_stepBack);
  }

  void _sync() {
    if (_host == null || _queued > 0) return;
    final now = _current;
    if (now == null || now == _reported) return;
    _send(now, replace: _reported == null);
  }

  void _send(String path, {required bool replace}) {
    _reported = path;
    if (_trail.isEmpty) {
      _trail.add(path);
      _at = 0;
      replace = true;
    } else if (replace) {
      _trail[_at] = path;
    } else {
      _trail.removeRange(_at + 1, _trail.length);
      _trail.add(path);
      _at = _trail.length - 1;
    }
    _reportTo(path, replace);
  }

  void _enqueue(Future<void> Function() work) {
    _queued++;
    _queue = _queue.then((_) => work()).catchError((Object e) {
      debugPrint('[WebAddress] $e');
    }).whenComplete(() {
      _queued--;
      if (_queued > 0 || _host == null) return;
      final now = _current;
      if (now != null && now != _reported) _send(now, replace: true);
    });
  }

  /// After the top pop-up was closed in the app: step the browser back when
  /// the entry before this one is the place now showing, so Forward brings
  /// the pop-up back. Otherwise the place showing becomes a new entry.
  Future<void> _stepBack() async {
    final now = _current;
    if (now == null || now == _reported) return;
    if (_at == 0 || _trail[_at - 1] != now) {
      _send(now, replace: false);
      return;
    }
    final arrived = Completer<String>();
    _backArrived = arrived;
    _goBackInBrowser();
    try {
      final at = await arrived.future.timeout(const Duration(seconds: 1));
      _at--;
      _reported = at;
    } on TimeoutException {
      // The browser did not move; the check after this queue empties puts
      // the right address on the entry it is still on.
    } finally {
      _backArrived = null;
    }
  }

  @override
  Future<bool> didPushRouteInformation(RouteInformation routeInformation) async {
    if (!enabled) return false;
    final raw = routeInformation.uri.path;
    final waiting = _backArrived;
    if (waiting != null && !waiting.isCompleted) {
      waiting.complete(WebLocation.parse(raw)?.path ?? raw);
      return true;
    }
    _enqueue(() => _arrive(raw));
    return true;
  }

  /// The browser moved to [raw] by its Back or Forward button, or by an
  /// address typed in.
  Future<void> _arrive(String raw) async {
    final to = WebLocation.parse(raw);
    if (to == null) {
      final now = _current;
      _reported = raw;
      if (now != null) _send(now, replace: true);
      return;
    }
    _noteArrival(to.path);
    _reported = to.path;
    if (_host == null) {
      _pending = to.path;
      return;
    }
    await _apply(to);
  }

  void _noteArrival(String path) {
    if (_at > 0 && _trail[_at - 1] == path) {
      _at--;
    } else if (_at + 1 < _trail.length && _trail[_at + 1] == path) {
      _at++;
    } else {
      final known = _trail.indexOf(path);
      if (known >= 0) {
        _at = known;
      } else {
        _trail
          ..clear()
          ..add(path);
        _at = 0;
      }
    }
  }

  Future<void> _apply(WebLocation to) async {
    final host = _host;
    if (host == null) return;
    final sameBase = to.tab == _tab && to.section == _section;
    final keep = sameBase && to.popup != null
        ? _popups.lastIndexWhere((p) => p.path == to.popup)
        : -1;
    if (_popups.length > keep + 1) {
      final closing = _popups.sublist(keep + 1);
      _popups.removeRange(keep + 1, _popups.length);
      _close(closing);
    }
    if (!sameBase) await host.showTab(to.tab, section: to.section);
    if (to.popup != null && keep < 0) host.openPopup(to.popup!);
    await _settleAt(to.path);
  }

  /// Closes [closing], lowest first in the list, along with whatever was
  /// opened on top of them, such as a menu or a confirm box.
  void _close(List<_Popup> closing) {
    final lowest = closing.first.route;
    final navigator = lowest.navigator;
    if (navigator != null && lowest.isActive) {
      var reached = false;
      navigator.popUntil((route) {
        if (reached || route.isFirst) return true;
        if (identical(route, lowest)) reached = true;
        return false;
      });
    }
    for (final popup in closing.skip(1)) {
      final route = popup.route;
      if (route.isActive) route.navigator?.removeRoute(route);
    }
  }

  /// Tabs fade over and pop-ups report themselves a frame or two after they
  /// are asked for, so wait for the app to say it is at [path] before taking
  /// the next step.
  Future<void> _settleAt(String path) async {
    final giveUp = DateTime.now().add(const Duration(milliseconds: 1500));
    while (_current != path && DateTime.now().isBefore(giveUp)) {
      await Future<void>.delayed(const Duration(milliseconds: 40));
    }
  }
}
