/// The in-page script behind read along's Disappearing Ink look.
///
/// The book's text is never touched. The page is drawn through a mask that
/// shows only what has been read in the last half page: each word fades in
/// as it is read, or by sentence the next sentence seeps in while this one
/// is read, and the top of the writing fades out as it follows the voice
/// down. When the reading runs onto the next page,
/// that page is the auto scroll blind, a second copy of the book laid over
/// this one, written from its top while the last lines of the old page are
/// still fading below it. Once they are gone the page under the blind turns
/// for real and the blind moves on.
///
/// It needs pages (not scroll) and a left-to-right book. A two-column page
/// is written a column at a time, the way it is read.
///
/// Auto scroll can use the look too. Nothing is narrated there, so the
/// script reads the page itself at the chosen pace (`paceStart`), a line at
/// a time, in place of the rolling blind.
library;

import 'read_along_script.dart' show cssHex;

/// Installs `window.__absorbInk` in the reader page. Safe to run more than
/// once; a second run just refreshes the page color.
String inkBootstrap(int bgArgb) {
  return '(function() {'
      'var INK = window.__absorbInk = window.__absorbInk || {};'
      "INK.bg = '${cssHex(bgArgb)}';"
      'if (INK.made) return; INK.made = true;'
      '$_body'
      '})();';
}

const String _body = r'''
  INK.on = false;
  // The page after this one is laid out behind the blind, ready to show.
  INK.ready = false;
  // The reader is browsing somewhere else: the page shows whole.
  INK.resting = false;
  INK.swapping = false;
  // Mid swap, the page under the blind has turned.
  INK.turned = false;
  INK.cover = false;
  // Columns to a page (two on a wide screen), and how wide each is.
  INK.n = 1;
  INK.cw = 0;
  // The column being written in, counted from the first one in view: the
  // page in view holds the first [n], the page after it, on the blind, the
  // next [n]. Every spot below is measured down that column, so the column
  // before it is one column height up.
  INK.col = 0;
  // Where the writing ends, and how much of it has finished appearing.
  INK.end = null;
  INK.done = null;
  // Stretches of writing still appearing, oldest first.
  INK.fresh = [];
  // Where the sentence being read started, and where the one after it ends.
  // That next sentence seeps in while this one is read.
  INK.back = null;
  INK.next = null;
  // How far through its sentence the voice is, as told and as drawn.
  INK.p = 1;
  INK.pShown = 1;
  INK.pNew = false;
  INK.drawnCome = 0;
  // The top of what is still written. It follows the writing down the page.
  INK.from = 0;
  INK.vel = 0;
  // When the first writing on a page began to appear.
  INK.rise = 0;
  INK.raf = null;
  INK.last = 0;
  INK.drawnFrom = null;
  INK.dirty = false;
  INK.seatRun = 0;
  // The page in view the last time this script looked.
  INK.livePage = null;
  INK.blankTimer = null;
  INK.blank = false;
  // How much of a page stays written behind the word being read.
  INK.keep = 0.5;
  // Seconds the fading edge takes to catch up with the writing.
  INK.trail = 1.4;
  // The writing has moved to the next page: when that happened, and when the
  // last of this page began to fade out, which it does all together.
  INK.crossed = 0;
  INK.leave = 0;
  INK.leaveMs = 2600;
  INK.riseMs = 400;
  INK.HIDE = { hide: true };

  INK.live = function() { return document.getElementById('viewer'); };
  INK.host = function() { return document.getElementById('viewerNext'); };
  INK.box = function(el) {
    try { return el ? (el.querySelector('.epub-container') || null) : null; } catch (e) { return null; }
  };
  INK.now = function() {
    return (window.performance && performance.now) ? performance.now() : Date.now();
  };
  INK.fadeOf = function(h) { return Math.max(48, Math.min(170, h * 0.2)); };
  // Where the top of the writing comes to rest: half a page above its end,
  // with the fade lying across that.
  INK.aim = function(top, h) { return top - h * INK.keep - INK.fadeOf(h) / 2; };
  // How much of the next sentence shows: all of it by the time this one ends.
  INK.come = function() { return INK.next ? Math.max(0, Math.min(1, INK.pShown / 0.9)) : 0; };
  INK.ease = function(t) { return t >= 1 ? 1 : (t <= 0 ? 0 : t * t * (3 - 2 * t)); };

  INK.usable = function() {
    try {
      if (typeof rendition === 'undefined' || !rendition) return false;
      if (scrolledFlow()) return false;
      if (blindIsRtl()) return false;
      return !!INK.host();
    } catch (e) { return false; }
  };

  INK.forget = function() {
    INK.end = null;
    INK.done = null;
    INK.fresh = [];
    INK.back = null;
    INK.next = null;
    INK.p = 1;
    INK.pShown = 1;
    INK.pNew = false;
    INK.vel = 0;
    INK.rise = 0;
    INK.leave = 0;
    INK.last = 0;
    INK.drawnFrom = null;
  };

  // Turns the look on if it isn't, and says whether it is.
  INK.start = function() {
    if (INK.on) return true;
    try {
      if (!INK.usable() || blindRendition || glideActive) return false;
      var host = INK.host(), live = INK.live();
      INK.on = true;
      INK.ready = false;
      INK.swapping = false;
      INK.turned = false;
      INK.cover = false;
      INK.blank = false;
      INK.col = 0;
      INK.forget();
      INK.livePage = blindPageIdOf(rendition);
      host.style.display = 'block';
      blindMatchViewerBox();
      // The blind has to cover the page under it, and what the mask hides
      // shows the viewer behind the page, so both are the page color. The
      // reader page's own sheet makes every background transparent with
      // !important, hence the same here.
      host.style.setProperty('background-color', INK.bg, 'important');
      live.style.setProperty('background-color', INK.bg, 'important');
      INK.clip(null);
      var liveRendition = rendition;
      blindRendition = book.renderTo('viewerNext', lastRenderOpts);
      window.__absorbBlindRendition = blindRendition;
      try {
        blindRendition.hooks.content.register(function(contents) {
          if (window.__absorbApplyFontToDoc) window.__absorbApplyFontToDoc(contents.document);
        });
        blindRendition.hooks.content.register(markParagraphs);
      } catch (e) {}
      // renderTo points the book at what it just made; the live one owns it.
      book.rendition = liveRendition;
      blindThemeApply(blindRendition);
      var mine = blindRendition;
      mine.on('rendered', function() { if (blindRendition === mine) blindThemeApply(mine); });
      if (INK.hookedTo !== liveRendition) {
        INK.hookedTo = liveRendition;
        liveRendition.on('relocated', function() { INK.moved(); });
      }
      INK.seat();
      return true;
    } catch (e) {
      INK.fail = String(e);
      INK.stop();
      return false;
    }
  };

  // Puts the blind on the page after the one in view.
  INK.seat = function() {
    if (!INK.on || !blindRendition) return;
    INK.ready = false;
    var mine = blindRendition, run = ++INK.seatRun;
    var cfi = null;
    try {
      var loc = rendition.currentLocation();
      cfi = loc && loc.start ? loc.start.cfi : null;
    } catch (e) {}
    Promise.resolve(cfi ? mine.display(cfi) : mine.display())
      .then(function() { return blindAdvancePastLive(0); })
      .then(function() {
        if (blindRendition !== mine || run !== INK.seatRun) return;
        blindThemeApply(mine);
        // False on the last page of the book: there is nothing after it.
        INK.ready = INK.align();
        INK.draw();
      })
      .catch(function(e) { INK.fail = String(e); });
  };

  // Puts the blind exactly one page on from the page in view, and says
  // whether it is there. The reader page seats the blind by whole pages
  // counted from the start of a chapter. With two columns to a page, a
  // chapter that ran to an odd number of columns leaves the next one
  // starting in the right-hand column of the page in view, and the blind,
  // which came to it afresh, a column out. False when what comes next isn't
  // laid out in the blind, or nothing does.
  INK.align = function() {
    try {
      if (!blindRendition) return false;
      var lm = rendition.manager, bm = blindRendition.manager;
      var lc = lm.container.getBoundingClientRect(), bc = bm.container.getBoundingClientRect();
      var delta = lm.layout.delta || lc.width;
      // The left edge of the page after this one, as the live book has it.
      var x = lc.left + delta, sec = -1, into = 0, last = null, i, v, r;
      var lv = lm.views.all();
      for (i = 0; i < lv.length; i++) {
        v = lv[i];
        if (!v || !v.element || !v.section) continue;
        r = v.element.getBoundingClientRect();
        if (r.width < 1) continue;
        if (r.left <= x + 1 && r.right > x + 1) { sec = v.section.index; into = x - r.left; break; }
        if (!last || r.right > last.right) last = { right: r.right, sec: v.section.index };
      }
      if (sec < 0) {
        // Past what the live book has laid out: that far into the chapter after.
        if (!last || x + 1 < last.right) return false;
        sec = last.sec + 1;
        into = x - last.right;
      }
      var bv = bm.views.all();
      for (i = 0; i < bv.length; i++) {
        v = bv[i];
        if (!v || !v.element || !v.section || v.section.index !== sec) continue;
        r = v.element.getBoundingClientRect();
        if (r.width < 1 || into > r.width - 1) return false;
        var off = r.left + into - bc.left;
        if (Math.abs(off) > 1) {
          bm.container.scrollLeft += off;
          INK.nudged = (INK.nudged || 0) + 1;
        }
        return true;
      }
      return false;
    } catch (e) { return false; }
  };

  // The page in view changed and it wasn't this script turning it.
  INK.moved = function() {
    if (!INK.on || INK.swapping) return;
    // The reader reports its place more often than the page changes.
    var page = blindPageIdOf(rendition);
    if (page && page === INK.livePage) return;
    INK.livePage = page;
    INK.col = 0;
    INK.wipe();
    INK.seat();
  };

  // What is written goes. The page stays unwritten for a moment, until the
  // reading is placed on it; if that never comes it shows whole.
  INK.wipe = function() {
    if (INK.pace) INK.pace.lost = true;
    INK.forget();
    INK.blank = !INK.resting;
    INK.draw();
    if (INK.blankTimer) clearTimeout(INK.blankTimer);
    INK.blankTimer = setTimeout(function() {
      INK.blankTimer = null;
      if (INK.blank) { INK.blank = false; INK.draw(); }
    }, 700);
  };

  // The reading skipped to somewhere else: the new place is written in
  // afresh when it is found.
  INK.jump = function() {
    if (!INK.on || INK.swapping) return;
    INK.wipe();
  };

  INK.stop = function() {
    var was = INK.on;
    INK.on = false;
    INK.resting = false;
    INK.pace = null;
    if (INK.paceRaf) { try { cancelAnimationFrame(INK.paceRaf); } catch (e) {} INK.paceRaf = null; }
    INK.ready = false;
    INK.swapping = false;
    INK.turned = false;
    INK.cover = false;
    INK.blank = false;
    INK.col = 0;
    INK.forget();
    if (INK.raf) { try { cancelAnimationFrame(INK.raf); } catch (e) {} INK.raf = null; }
    if (INK.blankTimer) { clearTimeout(INK.blankTimer); INK.blankTimer = null; }
    try { INK.mask(INK.box(INK.live()), null); } catch (e) {}
    try { INK.mask(INK.box(INK.host()), null); } catch (e) {}
    if (!was) return;
    try {
      INK.live().style.removeProperty('background-color');
      INK.host().style.removeProperty('background-color');
    } catch (e) {}
    try { INK.stopBlind(); } catch (e) {}
  };

  // The reader is browsing: nothing is hidden. If the writing was
  // already on the next page, that page is turned to first.
  INK.rest = function(on) {
    on = !!on;
    if (INK.resting === on) return;
    INK.resting = on;
    if (!INK.on) return;
    if (on) {
      INK.blank = false;
      if (INK.end && INK.col >= (INK.n || 1) && INK.ready && !INK.swapping) INK.swap();
    }
    INK.draw();
    if (!on) INK.kick();
  };

  // The reading is nowhere on these two pages.
  INK.none = function() {
    if (!INK.on) return;
    INK.forget();
    INK.blank = false;
    INK.draw();
  };

  // Where the last letter of [el] is drawn, leaving out any space after it.
  INK.tail = function(el) {
    try {
      var doc = el.ownerDocument;
      var walker = doc.createTreeWalker(el, 4, null);
      var last = null, n;
      while ((n = walker.nextNode())) { if (/\S/.test(n.nodeValue)) last = n; }
      if (last) {
        var v = last.nodeValue, i = v.length;
        while (i > 0 && /\s/.test(v.charAt(i - 1))) i--;
        var j = i - 1, c = v.charCodeAt(j);
        if (c >= 0xDC00 && c <= 0xDFFF && j > 0) j--;
        var r = doc.createRange();
        r.setStart(last, j);
        r.setEnd(last, i);
        var rs = r.getClientRects();
        if (rs.length && (rs[rs.length - 1].width || rs[rs.length - 1].height)) return rs[rs.length - 1];
      }
    } catch (e) {}
    try {
      var all = el.getClientRects();
      return all.length ? all[all.length - 1] : null;
    } catch (e2) { return null; }
  };

  // Where [rect], a spot in a page of the live book, sits: which column,
  // counted from the first one in view, and where in that column. The right
  // edge is what counts: the end of the last word written.
  INK.spot = function(doc, rect) {
    var box = INK.box(INK.live());
    if (!box) return null;
    var b = box.getBoundingClientRect();
    var fe = doc.defaultView.frameElement;
    var fr = fe ? fe.getBoundingClientRect() : { left: 0, top: 0 };
    var n = blindColumns();
    var delta = 0;
    try { delta = rendition.manager.layout.delta; } catch (e0) {}
    if (!delta) delta = b.width;
    var cw = delta / n;
    var mid = fr.left + (rect.left + rect.right) / 2 - b.left;
    var col = Math.floor(mid / cw);
    INK.n = n;
    INK.cw = cw;
    return {
      col: col,
      x: fr.left + rect.right - b.left - col * cw + 2,
      top: fr.top + rect.top - b.top - 2,
      bottom: fr.top + rect.bottom - b.top + 2
    };
  };

  // Places the writing at [rect], a spot in a page of the live book: the
  // right edge of the last word written, on its line. Returns 0 when that is
  // on the page in view, 1 when it is on the page after and the blind has it,
  // -1 when the look can't show it. With [peek] nothing is drawn. [quick] is
  // a single word, which appears faster than a sentence does.
  INK.see = function(doc, rect, peek, quick) {
    try {
      if (!INK.on || INK.resting || !rect || (rect.width === 0 && rect.height === 0)) return -1;
      // The page under the blind is turning: nothing can be placed for a moment.
      if (INK.swapping && !INK.turned) return 0;
      var g = INK.spot(doc, rect);
      if (!g) return -1;
      var n = INK.n, col = g.col;
      if (col >= 2 * n && col < 3 * n && INK.end && INK.col >= n && INK.ready && !INK.swapping) {
        // The reading has left the blind's page before the old page finished
        // fading: turn now, and the blind moves on to where the reading is.
        if (!peek) INK.swap();
        return 0;
      }
      if (col < 0 || col >= 2 * n) return -1;
      // Mid swap the blind is on its way to the next page: wait for it.
      if (col >= n && !INK.ready) return INK.swapping ? 1 : -1;
      var where = col >= n ? 1 : 0;
      if (peek) return where;
      INK.place(col, { x: g.x, top: g.top, bottom: g.bottom }, quick ? 200 : 450);
      return where;
    } catch (e) { return -1; }
  };

  // The voice is [p] of the way through the sentence the writing ends with.
  INK.voice = function(p) {
    if (!INK.on || !INK.end || !(p >= 0)) return;
    if (INK.swapping && !INK.turned) return;
    INK.p = Math.min(1, p);
    if (INK.pNew) {
      INK.pNew = false;
      INK.pShown = INK.p;
      INK.dirty = true;
    }
    INK.kick();
  };

  // The sentence read next ends at [rect]. It shows faintly at first and is
  // all there by the time the voice gets to it. Null when there is none.
  INK.coming = function(doc, rect) {
    try {
      if (!INK.on || INK.resting || !INK.end) return;
      if (INK.swapping && !INK.turned) return;
      var nx = null, h = blindHeight();
      var g = (doc && rect && (rect.width || rect.height)) ? INK.spot(doc, rect) : null;
      if (g) {
        var n = INK.n, step = g.col - INK.col;
        // The last column that can show anything: the blind's, when it is
        // seated on the page after.
        var last = ((INK.col >= n || INK.ready) ? 2 * n : n) - 1;
        if (step >= 0 && g.col <= last) {
          nx = { x: g.x, top: g.top + step * h, bottom: g.bottom + step * h };
        } else if (step > 0) {
          // It ends further on than that: only its start can show.
          var rows = (last - INK.col + 1) * h;
          nx = { x: INK.cw, top: rows - 1, bottom: rows };
        }
      }
      var e = INK.end;
      if (nx && (nx.top < e.top - 3 || (Math.abs(nx.top - e.top) <= 3 && nx.x <= e.x + 1))) nx = null;
      var was = INK.next;
      if (!nx && !was) return;
      if (nx && was && Math.abs(nx.top - was.top) < 1 && Math.abs(nx.x - was.x) < 1) return;
      INK.next = nx;
      INK.dirty = true;
      INK.kick();
    } catch (e1) {}
  };

  // The writing now ends at [e] in column [col]. What lies between the old
  // end and this one fades in over [ms], from however much of it was
  // already showing.
  INK.place = function(col, e, ms) {
    var h = blindHeight(), n = INK.n || 1;
    var old = INK.end;
    var shown = INK.come();
    var step = col - INK.col;
    INK.blank = false;
    var back = !!old && (step < 0 || (step === 0 &&
      (e.top < old.top - 3 || (Math.abs(e.top - old.top) <= 3 && e.x < old.x - 2))));
    if (!old || back) {
      // The first writing here fades in with what is above it. A reading
      // that went back up the page is just shown where it is.
      INK.col = col;
      INK.crossed = INK.now();
      INK.leave = 0;
      INK.end = e;
      INK.done = e;
      INK.fresh = [];
      INK.back = null;
      INK.next = null;
      INK.p = 1;
      INK.pShown = 1;
      INK.pNew = true;
      INK.from = INK.aim(e.top, h);
      INK.vel = 0;
      INK.rise = old ? 0 : INK.now();
      INK.dirty = true;
      INK.kick();
      return;
    }
    if (step === 0 && Math.abs(e.top - old.top) <= 1 && Math.abs(e.x - old.x) <= 1) return;
    if (step > 0) {
      // On to the next column: everything so far is now a column height up.
      var wasLive = INK.col < n;
      INK.shift(-h * step);
      INK.col = col;
      if (wasLive && col >= n) {
        INK.crossed = INK.now();
        INK.leave = 0;
      } else if (col >= n && !INK.leave) {
        INK.leave = INK.now();
      }
      old = INK.end;
    } else if (INK.col >= n && !INK.leave) {
      INK.leave = INK.now();
    }
    INK.fresh.push({ s: old, e: e, at: INK.now(), ms: Math.max(140, ms * (1 - shown)), a0: shown });
    while (INK.fresh.length > 4) INK.done = INK.fresh.shift().e;
    INK.end = e;
    // Until the voice is placed in it, the new sentence counts as heard.
    INK.back = old;
    INK.next = null;
    INK.p = 1;
    INK.pShown = 1;
    INK.pNew = true;
    INK.dirty = true;
    INK.kick();
  };

  INK.shift = function(dy) {
    var seen = [];
    var move = function(p) {
      if (!p || seen.indexOf(p) >= 0) return;
      seen.push(p);
      p.top += dy;
      p.bottom += dy;
    };
    move(INK.end);
    move(INK.done);
    move(INK.back);
    move(INK.next);
    for (var i = 0; i < INK.fresh.length; i++) { move(INK.fresh[i].s); move(INK.fresh[i].e); }
    INK.from += dy;
  };

  INK.kick = function() {
    if (INK.raf || !INK.on) return;
    INK.raf = requestAnimationFrame(INK.frame);
  };

  // One step of the look: writing fades in where it was placed, and the top
  // of what is written glides down after it.
  INK.frame = function() {
    INK.raf = null;
    if (!INK.on || !INK.end || INK.resting) { INK.last = 0; return; }
    var now = INK.now(), h = blindHeight(), n = INK.n || 1;
    var dt = INK.last ? Math.min(0.064, (now - INK.last) / 1000) : 0.016;
    INK.last = now;
    while (INK.fresh.length && now - INK.fresh[0].at >= INK.fresh[0].ms) {
      INK.done = INK.fresh.shift().e;
      INK.dirty = true;
    }
    if (INK.rise && now - INK.rise >= INK.riseMs) { INK.rise = 0; INK.dirty = true; }
    var busy = INK.fresh.length > 0 || !!INK.rise;
    var told = Math.abs(INK.p - INK.pShown) > 0.002;
    if (told) INK.pShown += (INK.p - INK.pShown) * (1 - Math.exp(-dt / 0.3));
    else INK.pShown = INK.p;
    // The top of the writing follows the voice down its sentence, not the
    // sentence's end, so it keeps moving through a long one.
    var heardTop = INK.back ? INK.back.top + (INK.end.top - INK.back.top) * INK.pShown : INK.end.top;
    var aim = INK.aim(heardTop, h);
    if (aim < INK.from) aim = INK.from;
    // The old page starts to go once the next thing is written on the new
    // one, or after a while if nothing more is.
    var onBlind = INK.col >= n;
    if (onBlind && !INK.leave && now - INK.crossed > 6000) INK.leave = now;
    var leaving = onBlind && !!INK.leave;
    var gone = leaving && now - INK.leave >= INK.leaveMs;
    if (leaving && !gone) busy = true;
    var omega = 2 / INK.trail, x = omega * dt;
    var k = 1 / (1 + x + 0.48 * x * x + 0.235 * x * x * x);
    var gap = INK.from - aim, push = (INK.vel + omega * gap) * dt;
    INK.vel = (INK.vel - omega * push) * k;
    INK.from = aim + (gap + push) * k;
    var gliding = Math.abs(aim - INK.from) > 0.3 || Math.abs(INK.vel) > 1;
    if (!gliding) { INK.from = aim; INK.vel = 0; }
    if (busy || INK.dirty || INK.drawnFrom === null || Math.abs(INK.from - INK.drawnFrom) >= 0.5 ||
        Math.abs(INK.come() - INK.drawnCome) >= 0.004) INK.draw();
    // The old page has faded out, or the top of the writing has left it:
    // the page under the blind turns.
    if (onBlind && !INK.swapping && INK.ready && (gone || INK.from >= (n - INK.col) * h - 12)) INK.swap();
    if (busy || gliding || told) INK.kick(); else INK.last = 0;
  };

  // The blind is taken right down, the page under it turns, and the same
  // writing is drawn on that page before the blind lets go. Nothing on
  // screen moves.
  INK.swap = function() {
    if (INK.swapping || !INK.ready || !blindRendition) return;
    INK.swapping = true;
    INK.turned = false;
    INK.ready = false;
    INK.cover = true;
    INK.draw();
    try { clearSelection(); } catch (e) {}
    var mine = blindRendition;
    Promise.resolve(rendition.next())
      .then(function() {
        INK.turned = true;
        INK.col = Math.max(0, INK.col - (INK.n || 1));
        INK.leave = 0;
        return blindFrames(2);
      })
      .then(function() {
        INK.cover = false;
        INK.draw();
        return blindFrames(1);
      })
      .then(function() { return blindAdvancePastLive(0); })
      .then(function() {
        INK.swapping = false;
        INK.livePage = blindPageIdOf(rendition);
        if (blindRendition !== mine || !INK.on) return;
        blindThemeApply(mine);
        INK.ready = INK.align();
        INK.kick();
      })
      .catch(function(e) {
        INK.fail = String(e);
        INK.swapping = false;
        INK.cover = false;
        if (INK.on) { INK.draw(); INK.seat(); }
      });
  };

  // How far down each of its columns the blind shows, from the top. What it
  // shows covers the page under it. Null hides all of it.
  INK.clip = function(covers) {
    var host = INK.host();
    if (!host) return;
    var v = 'inset(0px 0px 100% 0px)', any = false, i;
    for (i = 0; covers && i < covers.length; i++) { if (covers[i] > 0) any = true; }
    if (any) {
      var n = covers.length, wide = host.offsetWidth || n * INK.cw, cw = wide / n;
      var pts = ['0px 0px', wide.toFixed(1) + 'px 0px'];
      for (i = n - 1; i >= 0; i--) {
        var y = Math.max(0, covers[i]).toFixed(1) + 'px';
        pts.push((i + 1 === n ? wide : (i + 1) * cw).toFixed(1) + 'px ' + y);
        pts.push((i * cw).toFixed(1) + 'px ' + y);
      }
      v = 'polygon(' + pts.join(', ') + ')';
    }
    // The reader page sets this clip itself now and then (a resize), so
    // what was last asked for is checked against what is there.
    if (host.__inkClip === v && host.style.clipPath === host.__inkClipRead) return;
    host.__inkClip = v;
    host.style.clipPath = v;
    host.style.webkitClipPath = v;
    host.__inkClipRead = host.style.clipPath;
  };

  // What shows of one column: everything from the fading top of the writing
  // down to where it has finished appearing, plus each stretch still fading
  // in. [dy] is how far down that column the writing column's top would be,
  // [left] where the column sits in its box, [dim] how much of the page is
  // left when it is fading out whole.
  INK.layers = function(out, dy, left, dim) {
    var now = INK.now(), h = blindHeight(), fade = INK.fadeOf(h);
    var w = INK.cw || 4000;
    var up = (INK.rise ? INK.ease((now - INK.rise) / INK.riseMs) : 1) * (dim == null ? 1 : dim);
    var top = INK.from, d = INK.done;
    var rect = function(x0, x1, y0, y1, a) {
      x1 = Math.min(x1, w);
      if (x1 - x0 < 0.5 || y1 - y0 < 0.5 || y1 <= top || a < 0.004) return;
      if (y1 + dy <= 0 || y0 + dy >= h) return;
      var c = 'rgba(0,0,0,' + a.toFixed(3) + ')';
      out.images.push('linear-gradient(' + c + ',' + c + ')');
      out.sizes.push((x1 - x0).toFixed(1) + 'px ' + (y1 - y0).toFixed(1) + 'px');
      out.spots.push((x0 + left).toFixed(1) + 'px ' + (y0 + dy).toFixed(1) + 'px');
    };
    var stretch = function(s, e, a) {
      if (Math.abs(s.top - e.top) <= 3) {
        rect(s.x, e.x, Math.min(s.top, e.top), Math.max(s.bottom, e.bottom), a);
      } else {
        rect(s.x, w, s.top, s.bottom, a);
        rect(0, w, s.bottom, e.top, a);
        rect(0, e.x, e.top, e.bottom, a);
      }
    };
    for (var i = 0; i < INK.fresh.length; i++) {
      var f = INK.fresh[i], a0 = f.a0 || 0;
      stretch(f.s, f.e, (a0 + (1 - a0) * INK.ease((now - f.at) / f.ms)) * up);
    }
    if (INK.next) stretch(INK.end, INK.next, INK.come() * up);
    rect(0, d.x, d.top, d.bottom, up);
    var a = top + dy, b = Math.max(a, d.top + dy);
    if (b <= 0 || a >= h || up < 0.004) return;
    var soft = Math.min(fade, b - a);
    var ink = 'rgba(0,0,0,' + up.toFixed(3) + ')';
    out.images.push('linear-gradient(to bottom, transparent ' + a.toFixed(1) + 'px, ' + ink + ' ' +
      (a + soft).toFixed(1) + 'px, ' + ink + ' ' + b.toFixed(1) + 'px, transparent ' + b.toFixed(1) + 'px)');
    out.sizes.push((INK.cw ? INK.cw.toFixed(1) + 'px' : '100%') + ' 100%');
    out.spots.push(left.toFixed(1) + 'px 0px');
  };

  // The mask for a whole box: its columns side by side, the first of them
  // being column [first] counted from the first one in view.
  INK.sheet = function(first, dim) {
    var n = INK.n || 1, h = blindHeight();
    var out = { images: [], sizes: [], spots: [] };
    for (var j = 0; j < n; j++) {
      INK.layers(out, (INK.col - first - j) * h, j * (INK.cw || 0), dim);
    }
    return out.images.length ? out : INK.HIDE;
  };

  // Shows [el] through the layers of [m]. Null shows all of it, HIDE none.
  INK.mask = function(el, m) {
    if (!el) return;
    var images = '', sizes = '', spots = '';
    if (m === INK.HIDE) {
      images = 'linear-gradient(transparent, transparent)';
      sizes = '100% 100%';
      spots = '0 0';
    } else if (m) {
      images = m.images.join(', ');
      sizes = m.sizes.join(', ');
      spots = m.spots.join(', ');
    }
    var key = images + '|' + sizes + '|' + spots;
    if (el.__inkMask === key) return;
    el.__inkMask = key;
    var s = el.style;
    s.webkitMaskImage = images;
    s.maskImage = images;
    s.webkitMaskSize = sizes;
    s.maskSize = sizes;
    s.webkitMaskPosition = spots;
    s.maskPosition = spots;
    s.webkitMaskRepeat = images ? 'no-repeat' : '';
    s.maskRepeat = images ? 'no-repeat' : '';
  };

  INK.draw = function() {
    if (!INK.on) return;
    var liveBox = INK.box(INK.live()), hostBox = INK.box(INK.host());
    var e = INK.end;
    var h = blindHeight(), n = INK.n || 1;
    var j, covers = [];
    for (j = 0; j < n; j++) covers.push(0);
    INK.dirty = false;
    INK.drawnCome = INK.come();
    if (INK.cover) {
      // Mid swap: the blind is the whole screen. Its columns are the ones
      // after those in view until the page under it has turned.
      for (j = 0; j < n; j++) covers[j] = h;
      INK.clip(covers);
      INK.mask(liveBox, INK.HIDE);
      INK.mask(hostBox, (INK.resting || !e) ? null : INK.sheet(INK.turned ? 0 : n));
      INK.drawnFrom = INK.from;
      return;
    }
    if (INK.resting || (!e && !INK.blank)) {
      INK.clip(null);
      INK.mask(liveBox, null);
      INK.mask(hostBox, null);
      INK.drawnFrom = null;
      return;
    }
    if (!e) {
      INK.clip(null);
      INK.mask(liveBox, INK.HIDE);
      return;
    }
    // The blind shows the page after from the top of each column down to
    // the writing, over this page. It covers what is under it, so this
    // page's writing has to start below that.
    var jw = INK.col - n, any = false;
    for (j = 0; j < n && jw >= 0; j++) {
      covers[j] = j < jw ? h : (j === jw ? Math.min(h, e.bottom + 2) : 0);
      if (covers[j] <= 0) continue;
      any = true;
      var under = (j - INK.col) * h + covers[j];
      if (INK.from < under) INK.from = under;
    }
    // A next sentence that runs onto the blind seeps in there too, as long
    // as what the blind would cover to show it has faded already.
    var nx = INK.next;
    if (nx && INK.ready && INK.drawnCome > 0.004) {
      for (j = Math.max(0, jw); j < n; j++) {
        var top = (n + j - INK.col) * h;
        if (nx.bottom + 2 <= top) break;
        var want = Math.min(h, nx.bottom + 2 - top);
        if (want > covers[j]) {
          if (INK.from < (j - INK.col) * h + want) break;
          covers[j] = want;
          any = true;
        }
        if (want < h) break;
      }
    }
    if (any) INK.mask(hostBox, INK.sheet(n));
    INK.clip(covers);
    var left = (jw >= 0 && INK.leave) ? 1 - INK.ease((INK.now() - INK.leave) / INK.leaveMs) : 1;
    INK.mask(liveBox, left < 0.004 ? INK.HIDE : INK.sheet(0, left));
    INK.drawnFrom = INK.from;
  };

  // Auto scroll with this look. Nothing is narrated, so the page is read at
  // a steady pace instead, a line at a time: the line after the one being
  // read seeps in while it is read, and the pace stands in for the voice.
  // The reader page's own auto scroll pad takes the touches (tap to pause,
  // drag for speed, hold to stop).
  INK.pace = null;
  INK.paceRaf = null;

  // The text of a section in the order it is written. Its lines are found
  // as the reading gets to them.
  INK.paceRead = function(doc, sec) {
    var tw = doc.createTreeWalker(doc.body || doc, 4, null);
    var nodes = [], node;
    while ((node = tw.nextNode())) {
      var pe = node.parentElement;
      var tag = pe && pe.tagName ? pe.tagName.toLowerCase() : '';
      if (tag === 'script' || tag === 'style') continue;
      if (/\S/.test(node.nodeValue)) nodes.push(node);
    }
    return { doc: doc, sec: sec, nodes: nodes, k: 0, list: [], cur: null };
  };

  // Where a piece of text is drawn: a box for each line it runs over.
  INK.fragsOf = function(doc, node) {
    var out = [];
    try {
      var r = doc.createRange();
      r.selectNodeContents(node);
      var rs = r.getClientRects();
      for (var i = 0; i < rs.length; i++) {
        if (rs[i].width > 0.5 && rs[i].height > 0.5) out.push(rs[i]);
      }
    } catch (e) {}
    return out;
  };

  // How far a section's page sits from the first column in view, and how
  // wide a column is.
  INK.frameAt = function(doc) {
    try {
      var box = INK.box(INK.live());
      if (!box || !doc.defaultView) return null;
      var b = box.getBoundingClientRect();
      var fe = doc.defaultView.frameElement;
      var fr = fe ? fe.getBoundingClientRect() : { left: 0 };
      var delta = 0;
      try { delta = rendition.manager.layout.delta; } catch (e0) {}
      if (!delta) delta = b.width;
      return { off: fr.left - b.left, cw: delta / blindColumns() };
    } catch (e) { return null; }
  };

  // Line [i] of [t], or null past its last. The text is taken a piece at a
  // time and a line is finished when a piece starts the one after it.
  INK.lineAt = function(t, i) {
    var g = null;
    while (t.list.length <= i) {
      if (t.k >= t.nodes.length) {
        if (!t.cur) return null;
        t.list.push(t.cur);
        t.cur = null;
        break;
      }
      if (!g && !(g = INK.frameAt(t.doc))) return null;
      var node = t.nodes[t.k++];
      var fs = INK.fragsOf(t.doc, node), wide = 0, j;
      if (!fs.length) continue;
      for (j = 0; j < fs.length; j++) wide += fs[j].width;
      var words = (node.nodeValue.match(/\S+/g) || []).length;
      for (j = 0; j < fs.length; j++) {
        var f = fs[j], c = t.cur, w = words * f.width / wide;
        if (c) {
          var col = Math.floor((g.off + (f.left + f.right) / 2) / g.cw);
          var ccol = Math.floor((g.off + (c.left + c.right) / 2) / g.cw);
          var mid = (f.top + f.bottom) / 2, cmid = (c.top + c.bottom) / 2;
          if (col === ccol && ((mid > c.top && mid < c.bottom) || (cmid > f.top && cmid < f.bottom))) {
            c.left = Math.min(c.left, f.left);
            c.right = Math.max(c.right, f.right);
            c.top = Math.min(c.top, f.top);
            c.bottom = Math.max(c.bottom, f.bottom);
            c.words += w;
            c.node = node;
            c.fl = f.left;
            c.ft = f.top;
            continue;
          }
          if (col < ccol || (col === ccol && mid < c.bottom)) {
            // Set beside or above what was just read (the next cell of a
            // table): it takes its time to read but the writing stays put.
            c.words += w;
            continue;
          }
          t.list.push(c);
        }
        t.cur = { left: f.left, right: f.right, top: f.top, bottom: f.bottom, words: w, node: node, fl: f.left, ft: f.top };
      }
    }
    return t.list[i] || null;
  };

  // Whether [l] is still drawn where it was found. The page can be laid out
  // again under the reading (a font or a picture arriving late).
  INK.lineHolds = function(t, l) {
    var fs = INK.fragsOf(t.doc, l.node);
    for (var i = 0; i < fs.length; i++) {
      if (Math.abs(fs[i].left - l.fl) < 1 && Math.abs(fs[i].top - l.ft) < 1) return true;
    }
    return false;
  };

  // Line [i] of [t] as the place its writing ends.
  INK.paceRect = function(t, i) {
    var l = INK.lineAt(t, i);
    if (!l) return null;
    return { left: l.left, right: l.right, top: l.top, bottom: l.bottom, width: l.right - l.left, height: l.bottom - l.top };
  };

  // The sections the live book has laid out, in reading order.
  INK.paceDocs = function() {
    var out = [];
    try {
      var cs = rendition.getContents();
      for (var i = 0; i < cs.length; i++) {
        if (cs[i] && cs[i].document) out.push({ doc: cs[i].document, sec: cs[i].sectionIndex });
      }
    } catch (e) {}
    out.sort(function(a, b) { return a.sec - b.sec; });
    return out;
  };

  // Starts the reading at the first line of the page in view.
  INK.paceAnchor = function(P) {
    var ds = INK.paceDocs();
    for (var d = 0; d < ds.length; d++) {
      var t = INK.paceRead(ds[d].doc, ds[d].sec);
      var g = INK.frameAt(t.doc);
      if (!g || !t.nodes.length) continue;
      // Text runs through the columns in the order it is written, so the
      // first of it in view is found by halving.
      var lo = 0, hi = t.nodes.length;
      while (lo < hi) {
        var mid = (lo + hi) >> 1, m = mid, fs = [];
        while (m < hi && !(fs = INK.fragsOf(t.doc, t.nodes[m])).length) m++;
        var f = fs.length ? fs[fs.length - 1] : null;
        if (!f || g.off + (f.left + f.right) / 2 >= 0) hi = mid; else lo = m + 1;
      }
      if (lo >= t.nodes.length) continue;
      t.k = Math.max(0, lo - 2);
      for (var i = 0; ; i++) {
        var l = INK.lineAt(t, i);
        if (!l) break;
        if (g.off + (l.left + l.right) / 2 < 0) continue;
        P.t = t;
        P.i = i;
        P.p = 0;
        P.lost = false;
        P.shown = false;
        P.seenAt = 0;
        P.stuck = 0;
        P.nextT = null;
        P.nextFor = null;
        return true;
      }
    }
    return false;
  };

  // The text of the section after the one being read, once it is laid out.
  INK.paceNext = function(P) {
    var ds = INK.paceDocs();
    for (var d = 0; d < ds.length; d++) {
      if (ds[d].sec <= P.t.sec) continue;
      var t = INK.paceRead(ds[d].doc, ds[d].sec);
      if (INK.lineAt(t, 0)) return t;
    }
    return null;
  };

  INK.atEnd = function() {
    try { return !!blindLiveAtEnd(); } catch (e) { return false; }
  };

  // Turns the page for a stretch with nothing to read on it (a picture).
  INK.paceTurn = function() {
    try { Promise.resolve(rendition.next()).catch(function() {}); } catch (e) {}
  };

  INK.paceEnd = function() {
    INK.stop();
    try { blindNotify('absorbAutoScrollEnded', 'end'); } catch (e) {}
  };

  INK.paceStep = function(P, dt) {
    var now = INK.now(), n = INK.n || 1;
    var held = P.paused || blindTouchHold;
    if (P.lost || !P.t || !P.t.doc.defaultView) {
      if (!INK.paceAnchor(P)) {
        // Nothing to read on the pages in view: move on after a look.
        if (!held) P.stuck += dt;
        if (P.stuck > 2.5 && !INK.swapping) {
          P.stuck = 0;
          if (INK.atEnd()) INK.paceEnd(); else INK.paceTurn();
        }
        return;
      }
    }
    var line = INK.lineAt(P.t, P.i);
    if (!line) {
      var after = INK.paceNext(P);
      if (after) {
        P.t = after;
        P.i = 0;
        P.p = 0;
        P.shown = false;
        P.seenAt = 0;
        P.stuck = 0;
        P.nextT = null;
        P.nextFor = null;
      } else {
        // The next chapter isn't laid out yet, or this was the last one.
        // Writing on the blind, the page under it is about to turn anyway.
        if (!held) P.stuck += dt;
        if (P.stuck > 2.5 && !INK.swapping && INK.col < n) {
          P.stuck = 0;
          if (INK.atEnd()) INK.paceEnd(); else INK.paceTurn();
        }
        return;
      }
      return;
    }
    if (!P.shown || now - P.seenAt > 250) {
      if (!P.shown && now - (P.heldAt || 0) > 1000 && !INK.lineHolds(P.t, line)) {
        // The page was laid out again: find the lines afresh.
        P.heldAt = now;
        P.lost = true;
        return;
      }
      P.seenAt = now;
      var r = INK.paceRect(P.t, P.i);
      if (INK.see(P.t.doc, r) >= 0) {
        P.shown = true;
        P.stuck = 0;
        INK.voice(Math.min(1, P.p));
        var nt = P.t, ni = P.i + 1;
        if (!INK.lineAt(nt, ni)) {
          if (P.nextFor !== P.t || !P.nextT) {
            P.nextT = INK.paceNext(P);
            P.nextFor = P.t;
          }
          nt = P.nextT;
          ni = 0;
        }
        INK.coming(nt ? nt.doc : null, nt ? INK.paceRect(nt, ni) : null);
      } else {
        P.shown = false;
        P.where = INK.spot(P.t.doc, r);
      }
    }
    if (!P.shown) {
      if (!held) P.stuck += dt;
      if (P.stuck > 2.5 && !INK.swapping) {
        P.stuck = 0;
        var g = P.where;
        if (g && g.col < 0) {
          // The page moved on past it: start again from what is in view.
          P.lost = true;
        } else if (g && g.col >= n && g.col < 2 * n) {
          // It is on the page after, which the blind hasn't reached.
          if (INK.atEnd()) INK.paceEnd(); else INK.seat();
        } else {
          INK.paceTurn();
        }
      }
      return;
    }
    if (held) return;
    // A line of a word or two still takes a moment to come in.
    P.p += dt * Math.max(30, blindWpm) / 60 / Math.max(2, line.words);
    INK.voice(Math.min(1, P.p));
    if (P.p >= 1) {
      P.i++;
      P.p = 0;
      P.shown = false;
      P.seenAt = 0;
    }
  };

  INK.paceTick = function() {
    INK.paceRaf = null;
    var P = INK.pace;
    if (!INK.on || !P) return;
    var now = INK.now();
    // Frames stop while the app is away; the first one back carries the gap.
    var dt = P.last ? (now - P.last) / 1000 : 0;
    if (dt > 0.25) dt = 0;
    P.last = now;
    try { INK.paceStep(P, dt); } catch (e) { INK.fail = String(e); }
    if (INK.on && INK.pace === P) INK.paceRaf = requestAnimationFrame(INK.paceTick);
  };

  // Starts auto scroll with this look at [wpm] words a minute. False when
  // the page can't show it (scroll mode, a right-to-left book).
  INK.paceStart = function(wpm) {
    try {
      if (INK.on || blindRendition || glideActive) return false;
      if (typeof wpm === 'number' && wpm > 0) blindWpm = wpm;
      INK.resting = false;
      if (!INK.start()) return false;
      // A live selection makes a page turn do nothing.
      try { clearSelection(); } catch (e0) {}
      INK.pace = { paused: false, t: null, i: 0, p: 0, lost: true, shown: false, seenAt: 0, stuck: 0, last: 0 };
      blindTouchAttach();
      INK.paceRaf = requestAnimationFrame(INK.paceTick);
      return true;
    } catch (e) {
      INK.fail = String(e);
      return false;
    }
  };

  INK.pacePause = function(paused) {
    if (INK.pace) INK.pace.paused = !!paused;
  };

  // The page was laid out again or moved for some other reason: the reading
  // starts over from what is in view, and the blind is seated again.
  INK.paceResync = function() {
    if (!INK.on || INK.swapping) return;
    INK.col = 0;
    INK.wipe();
    INK.seat();
  };

  // The reader page seats the blind again itself when the window changes
  // size. What was written no longer lines up, so it goes, and the blind
  // counts as ready once that is done.
  window.addEventListener('resize', function() {
    if (!INK.on) return;
    INK.col = 0;
    INK.ready = false;
    INK.wipe();
    var run = ++INK.seatRun;
    var wait = function(left) {
      setTimeout(function() {
        if (!INK.on || run !== INK.seatRun) return;
        if (blindSwapping && left > 0) { wait(left - 1); return; }
        INK.ready = INK.align();
        INK.draw();
      }, 300);
    };
    wait(12);
  });

  // At the last page the reader page finds nothing for the blind to show and
  // stops auto scroll, which would take the blind away under this look and
  // tell the app it had ended with the last page still unread. While the look
  // is on it carries on without a page after, and ends in its own time. Any
  // other stop the reader page makes (a page that failed to load) ends it.
  INK.stopBlind = autoScrollStop;
  autoScrollStop = function(reason) {
    if (!INK.on || !reason) return INK.stopBlind(reason);
    if (reason === 'end') {
      INK.ready = false;
      return;
    }
    var paced = !!INK.pace;
    INK.stop();
    if (paced) { try { blindNotify('absorbAutoScrollEnded', reason); } catch (e) {} }
  };
''';
