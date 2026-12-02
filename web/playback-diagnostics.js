// Ephemeral, same-origin diagnostics only. Never intercept, retry or send requests.
(() => {
  'use strict';
  const reasons = ['read-http','read-timeout','read-transport','read-invalid-json','read-invalid-progress','server-position-changed','write-http','write-unconfirmed'];
  let entries = [], failure = null, panel = null, active = true;
  let ownerAt = performance.now(), previous = ownerAt, peakLag = 0;
  let readAt = ownerAt, writeAt = ownerAt;
  const bounded = n => Number.isFinite(n) ? Math.max(0, Math.round(n)) : null;
  const status = n => Number.isInteger(n) && n >= 100 && n <= 599 ? n : null;
  const append = row => { entries.push(row); if (entries.length > 128) entries.shift(); };
  function render() {
    if (!failure) return;
    if (!panel && document.body) {
      panel = document.createElement('div');
      panel.setAttribute?.('role','status');
      // A DOM label remains visible even when CanvasKit semantics is disabled.
      Object.assign(panel.style,{position:'fixed',top:'4px',left:'4px',right:'4px',zIndex:'2147483647',font:'14px sans-serif',color:'#fff',background:'#202020',padding:'6px',pointerEvents:'none',whiteSpace:'normal'});
      document.body.appendChild(panel);
    }
    const category = failure.reason.startsWith('write-') ? 'checkpoint_write' : 'progress_read';
    const phaseAt = category === 'checkpoint_write' ? writeAt : readAt;
    const row = entries.filter(e => e.category === category && e.fetchAtMs >= phaseAt).at(-1);
    const value = n => n == null ? 'unknown' : `${n}ms`;
    if (panel) panel.textContent = `Playback diagnostic: ${failure.reason} / ${failure.reason === 'server-position-changed' ? 'code' : 'HTTP'} ${failure.status ?? 'unknown'}; ${category}; browser HTTP ${row?.status ?? 'unknown'}; protocol ${row?.protocol ?? 'unknown'}; queue ${value(row?.queueMs)}; headers ${value(row?.headersMs)}; body ${value(row?.bodyMs)}; duration ${value(row?.durationMs)}; lag ${value(peakLag)}; ${document.visibilityState === 'visible' ? 'visible' : 'hidden'}${row ? '' : '; timing pending/unavailable'}`;
  }
  function clear(enabled, atMs = performance.now()) {
    entries = []; failure = null; peakLag = 0; ownerAt = atMs; previous = performance.now();
    readAt = writeAt = ownerAt;
    panel?.remove(); panel = null; active = enabled;
  }
  const onMessage = e => {
    if (e.source !== window || e.origin !== location.origin) return;
    const d = e.data;
    if (!d || typeof d !== 'object' || Object.keys(d).sort().join(',') !== 'action,atMs,reason,status,type' || d.type !== 'absorb-playback-diagnostic' || !Number.isFinite(d.atMs) || d.atMs < 0 || d.atMs > performance.now()) return;
    if (d.action === 'reset' && d.reason === null && d.status === null) { clear(true,d.atMs); return; }
    if (d.action === 'retire' && d.reason === null && d.status === null) { clear(false,d.atMs); return; }
    if (active && !failure && d.reason === null && d.status === null && d.atMs >= ownerAt) {
      if (d.action === 'read-start') { readAt = d.atMs; return; }
      if (d.action === 'write-start') { writeAt = d.atMs; return; }
    }
    if (d.action !== 'failure' || !active || failure || d.atMs < ownerAt || !reasons.includes(d.reason) || (d.status !== null && status(d.status) === null)) return;
    failure = {reason:d.reason,status:status(d.status),atMs:performance.now()};
    render();
  };
  addEventListener('message',onMessage);
  let observer;
  try {
    observer = new PerformanceObserver(list => {
      if (!active || (failure && performance.now() > failure.atMs + 20000)) return;
      for (const e of list.getEntries()) {
        let u; try { u = new URL(e.name); } catch { continue; }
        if (u.origin !== location.origin || e.fetchStart < ownerAt) continue;
        const category = /^(?:\/sessions\/[A-Za-z0-9_-]{24})?\/api\/me\/progress\/[^/]+(?:\/[^/]+)?$/.test(u.pathname) ? 'progress_read' : /^(?:\/sessions\/[A-Za-z0-9_-]{24})?\/api\/session\/[^/]+\/sync$/.test(u.pathname) ? 'checkpoint_write' : null;
        if (!category) continue;
        append({event:'resource',category,fetchAtMs:e.fetchStart,queueMs:e.requestStart>0?bounded(e.requestStart-e.fetchStart):null,headersMs:e.requestStart>0&&e.responseStart>0?bounded(e.responseStart-e.requestStart):null,bodyMs:e.responseStart>0&&e.responseEnd>0?bounded(e.responseEnd-e.responseStart):null,durationMs:bounded(e.duration),status:status(e.responseStatus),protocol:['h2','h3','http/1.1'].includes(e.nextHopProtocol)?e.nextHopProtocol:null});
      }
      render();
    });
    observer.observe({type:'resource',buffered:false});
  } catch (_) { /* Timing may be unavailable in older browsers. */ }
  const timer = setInterval(() => {
    const now = performance.now(), lag = bounded(now-previous-200); previous = now;
    if (!active || (failure && now > failure.atMs + 20000)) return;
    peakLag = Math.max(peakLag,lag ?? 0);
    append({event:'heartbeat',lagMs:lag,visible:document.visibilityState==='visible'});
    render();
  },200);
  addEventListener('pagehide',() => { clear(false); clearInterval(timer); observer?.disconnect(); });
  // A bounded sanitized snapshot aids offline qualification, not automatic export.
  window.__absorbPlaybackDiagnostics = Object.freeze({snapshot:()=>entries.map(e=>({...e}))});
})();
