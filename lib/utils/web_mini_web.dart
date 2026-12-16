import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

// The mini player in a browser is a small window of its own that the browser
// keeps on top of everything, the same kind a video call drops into when its
// tab is left. Only Chrome and Edge have it. It is a plain page, so what it
// shows is built here by hand and the app fills it in.

web.Window? _mini;
String? _coverFor;
String? _coverAddress;
String _lastColors = '';

JSObject? get _opener {
  try {
    return web.window.getProperty<JSObject?>('documentPictureInPicture'.toJS);
  } catch (_) {
    return null;
  }
}

bool get webMiniSupported => _opener != null;

bool get webMiniOpen => _mini != null;

const _css = '''
*{box-sizing:border-box}
html,body{height:100%;margin:0}
body{padding:14px;display:flex;flex-direction:column;gap:10px;background:var(--bg,#111);color:var(--fg,#eee);
font-family:Roboto,"Segoe UI",system-ui,sans-serif;overflow:hidden;user-select:none}
#cover{flex:1;min-height:0;display:flex;align-items:center;justify-content:center}
#art{height:100%;max-width:100%;aspect-ratio:1/1;object-fit:cover;border-radius:14px;background:var(--dim,#222)}
#art:not([src]){visibility:hidden}
#row{display:flex;align-items:center;gap:8px}
#text{flex:1;min-width:0}
#title{font-size:15px;font-weight:700;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
#line{font-size:12px;margin-top:2px;min-height:15px;color:var(--muted,#aaa);white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
#bar{height:4px;border-radius:2px;background:var(--dim,#222);overflow:hidden}
#fill{height:100%;width:0;background:var(--accent,#888)}
#controls{display:flex;align-items:center;justify-content:space-between}
button{border:0;padding:0;background:transparent;color:var(--muted,#aaa);width:44px;height:44px;border-radius:50%;
display:flex;align-items:center;justify-content:center;cursor:pointer}
button:hover{background:var(--dim,#222)}
button:disabled{opacity:.3;cursor:default;background:transparent}
button svg{width:28px;height:28px;fill:currentColor}
#back{width:32px;height:32px}
#back svg{width:18px;height:18px}
#play,#play:hover{width:48px;height:48px;background:var(--fill,#444);color:var(--onfill,#fff)}
text{font:700 7px Roboto,"Segoe UI",system-ui,sans-serif}
''';

const _turn =
    'M12 5V1L7 6l5 5V7c3.31 0 6 2.69 6 6s-2.69 6-6 6-6-2.69-6-6H4c0 4.42 3.58 8 8 8s8-3.58 8-8-3.58-8-8-8z';
const _playPath = 'M8 5v14l11-7z';
const _pausePath = 'M6 19h4V5H6v14zm8-14v14h4V5h-4z';

String _icon(String path) => '<svg viewBox="0 0 24 24"><path d="$path"/></svg>';

String _skipIcon(bool forward) => '<svg viewBox="0 0 24 24">'
    '<path d="$_turn"${forward ? ' transform="translate(24 0) scale(-1 1)"' : ''}/>'
    '<text x="12" y="15.6" text-anchor="middle"></text></svg>';

final _body = '<div id="cover"><img id="art" alt=""></div>'
    '<div id="row"><div id="text"><div id="title"></div><div id="line"></div></div>'
    '<button id="back">${_icon('M21 11V3h-8l3.29 3.29-10 10L3 13v8h8l-3.29-3.29 10-10z')}</button></div>'
    '<div id="bar"><div id="fill"></div></div>'
    '<div id="controls">'
    '<button id="prev">${_icon('M6 6h2v12H6zm3.5 6l8.5 6V6z')}</button>'
    '<button id="rew">${_skipIcon(false)}</button>'
    '<button id="play">${_icon(_playPath)}</button>'
    '<button id="fwd">${_skipIcon(true)}</button>'
    '<button id="next">${_icon('M6 18l8.5-6L6 6v12zM16 6v12h2V6h-2z')}</button>'
    '</div>';

/// Opens the small window. It has to be asked for straight from a click, or
/// the browser refuses. [onAction] gets the id of a pressed button, and
/// [onClosed] runs however the window goes away.
Future<bool> webMiniShow({
  required double width,
  required double height,
  required void Function(String action) onAction,
  required void Function() onClosed,
}) async {
  final opener = _opener;
  if (opener == null) return false;
  if (_mini != null) return true;
  try {
    final options = JSObject()
      ..setProperty('width'.toJS, width.round().toJS)
      ..setProperty('height'.toJS, height.round().toJS);
    final opened = await opener
        .callMethod<JSPromise<JSObject>>('requestWindow'.toJS, options)
        .toDart;
    final mini = opened as web.Window;
    final doc = mini.document;
    doc.title = 'Absorb';
    doc.head?.append(doc.createElement('style')..textContent = _css);
    doc.body?.innerHTML = _body.toJS;
    for (final id in const ['back', 'prev', 'rew', 'play', 'fwd', 'next']) {
      doc.getElementById(id)?.addEventListener(
            'click',
            ((web.Event _) => onAction(id)).toJS,
          );
    }
    mini.addEventListener(
      'pagehide',
      ((web.Event _) {
        if (!identical(_mini, mini)) return;
        _mini = null;
        _coverFor = null;
        onClosed();
      }).toJS,
    );
    _lastColors = '';
    _coverFor = null;
    _mini = mini;
    return true;
  } catch (_) {
    return false;
  }
}

void webMiniClose() {
  final mini = _mini;
  _mini = null;
  _coverFor = null;
  try {
    mini?.close();
  } catch (_) {}
}

void _text(web.Document doc, String id, String value) {
  final el = doc.getElementById(id);
  if (el != null && el.textContent != value) el.textContent = value;
}

void webMiniUpdate({
  required String title,
  required String line,
  required double progress,
  required bool playing,
  required bool enabled,
  required bool canPlay,
  required int backSeconds,
  required int forwardSeconds,
  required String backLabel,
  required Map<String, String> colors,
}) {
  final mini = _mini;
  if (mini == null) return;
  try {
    final doc = mini.document;
    final key = colors.entries.map((e) => '${e.key}:${e.value}').join(';');
    if (key != _lastColors) {
      _lastColors = key;
      final style = (doc.documentElement as web.HTMLElement?)?.style;
      colors.forEach((name, value) => style?.setProperty('--$name', value));
    }
    _text(doc, 'title', title);
    _text(doc, 'line', line);
    (doc.getElementById('fill') as web.HTMLElement?)?.style.width =
        '${(progress * 100).toStringAsFixed(2)}%';
    final back = doc.getElementById('back');
    if (back != null && back.getAttribute('title') != backLabel) {
      back.setAttribute('title', backLabel);
    }
    final wanted = playing ? _pausePath : _playPath;
    final shape = doc.querySelector('#play path');
    if (shape != null && shape.getAttribute('d') != wanted) {
      shape.setAttribute('d', wanted);
    }
    final rew = doc.querySelector('#rew text');
    if (rew != null && rew.textContent != '$backSeconds') {
      rew.textContent = '$backSeconds';
    }
    final fwd = doc.querySelector('#fwd text');
    if (fwd != null && fwd.textContent != '$forwardSeconds') {
      fwd.textContent = '$forwardSeconds';
    }
    for (final id in const ['prev', 'rew', 'play', 'fwd', 'next']) {
      final on = id == 'play' ? canPlay : enabled;
      final button = doc.getElementById(id) as web.HTMLButtonElement?;
      if (button != null && button.disabled == on) button.disabled = !on;
    }
  } catch (_) {}
}

/// Covers need the sign-in headers, which a plain picture tag cannot send, so
/// the picture is fetched here and handed over from memory.
Future<void> webMiniSetCover(String? url, Map<String, String> headers) async {
  final mini = _mini;
  if (mini == null || url == _coverFor) return;
  _coverFor = url;
  final art = mini.document.getElementById('art');
  String? address;
  if (url != null && url.isNotEmpty) {
    try {
      final response = await web.window
          .fetch(url.toJS, web.RequestInit(headers: headers.jsify() as web.HeadersInit))
          .toDart;
      if (response.ok) {
        address = web.URL.createObjectURL(await response.blob().toDart);
      }
    } catch (_) {}
  }
  if (url != _coverFor) {
    if (address != null) web.URL.revokeObjectURL(address);
    return;
  }
  final old = _coverAddress;
  _coverAddress = address;
  if (identical(_mini, mini) && art != null) {
    if (address != null) {
      art.setAttribute('src', address);
    } else {
      art.removeAttribute('src');
    }
  }
  if (old != null) web.URL.revokeObjectURL(old);
}
