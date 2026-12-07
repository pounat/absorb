import 'ink_script.dart';
import 'read_along_script.dart';

/// JavaScript for read along on a narrated EPUB: the sentence the narration
/// is on gets lit by its element id, and the reader is told whether it is on
/// the page in view so it can turn. Installed as `window.__absorbMO`.
String narrationBootstrap(int argb,
    {bool eink = false, String style = 'classic', int bgArgb = 0xFFFFFFFF}) {
  return '${inkBootstrap(bgArgb)}'
      '(function() {'
      'var MO = window.__absorbMO = window.__absorbMO || {};'
      "MO.color = '${cssHex(argb)}';"
      "MO.eink = ${eink ? 'true' : 'false'};"
      "MO.look = '${style == 'ink' ? 'ink' : 'classic'}';"
      "MO.ink = MO.look === 'ink';"
      '$_body'
      '})();';
}

const String _body = r'''
  MO.cur = MO.cur || null;

  MO.css = function() {
    if (MO.eink) {
      return '.absorb-mo-on { text-decoration: underline;' +
        ' text-decoration-thickness: 2px; text-underline-offset: 3px; }';
    }
    // Disappearing Ink colors nothing: the page is shown through a mask.
    if (MO.inking()) return '';
    return '.absorb-mo-on, .absorb-mo-on * { color: ' + MO.color + ' !important;' +
      ' transition: color 180ms ease; }';
  };

  // Whether Disappearing Ink is the look and the page can show it: it needs
  // pages and the auto scroll blind. Otherwise the sentence is
  // colored the classic way.
  MO.inking = function() {
    try { return MO.ink && !MO.eink && !!window.__absorbInk && __absorbInk.start(); }
    catch (e) { return false; }
  };

  // The spot the writing has reached: the end of the sentence.
  MO.endRect = function(el) { return __absorbInk.tail(el); };

  MO.setStyle = function(style) {
    if (MO.look === style) return;
    MO.look = style;
    MO.ink = style === 'ink';
    if (!MO.ink) { try { if (window.__absorbInk) __absorbInk.stop(); } catch (e) {} }
    var vs = MO.views();
    for (var i = 0; i < vs.length; i++) {
      var doc = vs[i].contents && vs[i].contents.document;
      if (doc && doc.getElementById('absorbNarrationStyle')) MO.style(doc);
    }
  };

  MO.style = function(doc) {
    try {
      var st = doc.getElementById('absorbNarrationStyle');
      if (!st) {
        st = doc.createElement('style');
        st.id = 'absorbNarrationStyle';
        (doc.head || doc.documentElement).appendChild(st);
      }
      st.textContent = MO.css();
    } catch (e) {}
  };

  MO.views = function() {
    try { return rendition.manager.views.all() || []; } catch (e) { return []; }
  };

  MO.same = function(a, b) {
    a = (a || '').split('#')[0];
    b = (b || '').split('#')[0];
    if (!a || !b) return false;
    if (a === b) return true;
    if (a.length > b.length) return a.slice(-b.length - 1) === '/' + b;
    return b.slice(-a.length - 1) === '/' + a;
  };

  MO.setColor = function(hex) {
    MO.color = hex;
    var vs = MO.views();
    for (var i = 0; i < vs.length; i++) {
      var doc = vs[i].contents && vs[i].contents.document;
      if (doc && doc.getElementById('absorbNarrationStyle')) MO.style(doc);
    }
  };

  // Judged against what is on screen, not the section's iframe, which holds
  // every page of the section side by side (or the whole scroll).
  MO.visible = function(el) {
    try {
      var rects = el.getClientRects();
      var rect = rects.length ? rects[0] : el.getBoundingClientRect();
      return MO.visibleRect(el.ownerDocument, rect);
    } catch (e) { return { v: true, dir: 0 }; }
  };

  MO.visibleRect = function(doc, rect) {
    var out = { v: true, dir: 0 };
    try {
      if (!rect || (rect.width === 0 && rect.height === 0)) return out;
      var fe = doc.defaultView.frameElement;
      var fr = fe ? fe.getBoundingClientRect() : { left: 0, top: 0 };
      var flow = '';
      try { flow = (rendition.settings && rendition.settings.flow) || ''; } catch (e0) {}
      if (flow.indexOf('scrolled') === -1) {
        var x = fr.left + (rect.left + rect.right) / 2;
        out.v = x >= 0 && x < window.innerWidth;
        out.dir = x < 0 ? -1 : (x >= window.innerWidth ? 1 : 0);
        out.far = x < -window.innerWidth || x >= window.innerWidth * 2;
      } else {
        var y = fr.top + (rect.top + rect.bottom) / 2;
        out.v = y >= 0 && y < window.innerHeight;
        out.dir = y < 0 ? -1 : (y >= window.innerHeight ? 1 : 0);
        out.low = out.v && y > window.innerHeight * 0.88;
      }
    } catch (e) {}
    return out;
  };

  MO.find = function(href, id) {
    var vs = MO.views();
    for (var i = 0; i < vs.length; i++) {
      var v = vs[i];
      if (!v.section || !MO.same(v.section.href, href)) continue;
      var doc = v.contents && v.contents.document;
      var el = doc ? doc.getElementById(id) : null;
      if (el) return el;
    }
    return null;
  };

  MO.clear = function() {
    if (MO.cur) {
      try { MO.cur.classList.remove('absorb-mo-on'); } catch (e) {}
      MO.cur = null;
    }
  };

  // 'on' when the sentence is on the page in view ('low' when that is near
  // the bottom of a scroll), 'before' or 'after' when it is on the page next
  // to it, 'far-before' or 'far-after' when it is further along the section,
  // 'missing' when its section isn't loaded.
  // Disappearing Ink is also told how far through the sentence the voice is
  // ([frac]) and which sentence is read next, which it starts to show early.
  MO.show = function(href, id, frac, nextHref, nextId) {
    var el = MO.find(href, id);
    if (!el) { MO.clear(); return 'missing'; }
    if (MO.cur !== el) {
      MO.clear();
      MO.style(el.ownerDocument);
      el.classList.add('absorb-mo-on');
      MO.cur = el;
    }
    // The whole sentence is written at once. Ending on the page in view, or
    // on the next one where the blind shows it, it is on screen.
    if (MO.inking()) {
      var er = MO.endRect(el);
      if (er && __absorbInk.see(el.ownerDocument, er) >= 0) {
        if (typeof frac === 'number') __absorbInk.voice(frac);
        var nel = nextId ? MO.find(nextHref, nextId) : null;
        __absorbInk.coming(nel ? nel.ownerDocument : null, nel ? MO.endRect(nel) : null);
        return 'on';
      }
    }
    var vis = MO.visible(el);
    if (vis.low) return 'low';
    if (vis.far) return vis.dir < 0 ? 'far-before' : 'far-after';
    return vis.v ? 'on' : (vis.dir < 0 ? 'before' : 'after');
  };

  // Where the voice is inside the lit sentence, [frac] of the way through
  // its text, and whether that spot is on the page in view. A sentence that
  // runs onto the next page gets the turn once the voice reaches that part,
  // not when the next sentence starts over there.
  MO.heard = function(href, id, frac) {
    var el = MO.find(href, id);
    if (!el) return JSON.stringify({ held: false });
    var out = { held: true, visible: true, dir: 0, low: false };
    try {
      var doc = el.ownerDocument;
      var tw = doc.createTreeWalker(el, NodeFilter.SHOW_TEXT, null, false), nodes = [], total = 0, n;
      while (n = tw.nextNode()) { nodes.push(n); total += n.textContent.length; }
      if (!total) return JSON.stringify(out);
      var want = Math.max(0, Math.min(total - 1, Math.floor(total * frac)));
      var at = 0, node = nodes[0], off = 0;
      for (var i = 0; i < nodes.length; i++) {
        var len = nodes[i].textContent.length;
        if (want < at + len) { node = nodes[i]; off = want - at; break; }
        at += len;
      }
      var r = doc.createRange();
      r.setStart(node, off);
      r.setEnd(node, Math.min(node.textContent.length, off + 1));
      var hr = r.getBoundingClientRect();
      var vis = MO.visibleRect(doc, hr);
      out.visible = vis.v;
      out.dir = vis.dir;
      out.low = !!vis.low;
      // A voice on the next page is on the blind, so there is no turn to ask for.
      if (!vis.v && MO.inking() && __absorbInk.see(doc, hr, true) >= 0) { out.visible = true; out.dir = 0; }
    } catch (e) {}
    return JSON.stringify(out);
  };

  // Where the sentence is, the same way, without lighting it.
  MO.where = function(href, id) {
    var el = MO.find(href, id);
    if (!el) return 'missing';
    var vis = MO.visible(el);
    return vis.v ? 'on' : (vis.dir < 0 ? 'before' : 'after');
  };

  // Scroll mode: glide the lit sentence up near the top of the screen,
  // rather than jumping a whole screen at a time.
  MO.reveal = function(href, id) {
    var el = MO.find(href, id);
    var c = null;
    try { c = rendition.manager && rendition.manager.container; } catch (e0) {}
    if (!el || !c) return false;
    try {
      var fe = el.ownerDocument.defaultView.frameElement;
      var fr = fe ? fe.getBoundingClientRect() : { top: 0 };
      var r = el.getBoundingClientRect();
      var y = fr.top + r.top;
      c.scrollTo({ top: c.scrollTop + y - window.innerHeight * 0.08, behavior: 'smooth' });
      return true;
    } catch (e) {
      return false;
    }
  };

  MO.go = function(href, id) {
    var items = [];
    try { items = book.spine.spineItems || []; } catch (e) {}
    for (var i = 0; i < items.length; i++) {
      if (MO.same(items[i].href, href)) {
        rendition.display(items[i].href + (id ? '#' + id : ''));
        return true;
      }
    }
    return false;
  };

  // The ids around a selection (its own element and those it sits in), then
  // the ones after it, with their section: where "play from here" starts.
  MO.idsAt = function(cfi) {
    var out = { href: '', ids: [] };
    var vs = MO.views();
    for (var i = 0; i < vs.length; i++) {
      var v = vs[i];
      var r = null;
      try { r = v.contents.range(cfi); } catch (e) {}
      if (!r || !v.section) continue;
      out.href = v.section.href;
      var n = r.startContainer;
      while (n && n.nodeType !== 1) n = n.parentNode;
      for (var el = n; el && el.tagName && el.tagName.toLowerCase() !== 'body'; el = el.parentElement) {
        if (el.id) out.ids.push(el.id);
      }
      var doc = v.contents.document;
      var all = doc.body ? doc.body.querySelectorAll('[id]') : [];
      for (var j = 0; j < all.length && out.ids.length < 60; j++) {
        if (n && (n.compareDocumentPosition(all[j]) & 4)) out.ids.push(all[j].id);
      }
      break;
    }
    return JSON.stringify(out);
  };

  // The ids on the page in view, in reading order, with their section: where
  // read along starts the narration when the book isn't playing yet.
  MO.onPage = function() {
    var out = { href: '', ids: [] };
    var vs = MO.views();
    for (var i = 0; i < vs.length && out.ids.length < 300; i++) {
      var v = vs[i];
      var doc = v.contents && v.contents.document;
      if (!doc || !v.section) continue;
      var els = doc.body ? doc.body.querySelectorAll('[id]') : [];
      for (var j = 0; j < els.length && out.ids.length < 300; j++) {
        var vis = MO.visible(els[j]);
        if (vis.v) {
          if (!out.href) out.href = v.section.href;
          if (v.section.href === out.href) out.ids.push(els[j].id);
        } else if (vis.dir > 0 && out.ids.length) {
          break;
        }
      }
    }
    return JSON.stringify(out);
  };
''';
