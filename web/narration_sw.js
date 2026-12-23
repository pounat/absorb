'use strict';

// Plays a narration's audio straight out of its EPUB. Audiobookshelf has no
// address for a file inside an EPUB, so the player is given one under
// __narration/ and this answers it with the matching bytes of the EPUB on the
// server. The address carries where the file sits (u = the EPUB, o = where the
// file starts in it, n = its length, m = its type), so nothing is kept here.
// Only runs on https and localhost; elsewhere the app fetches each file whole.

const MARK = '/__narration/';

self.addEventListener('install', () => self.skipWaiting());
self.addEventListener('activate', (event) => event.waitUntil(self.clients.claim()));

// The sign-in lives in the app, so the page is asked for it each time.
async function signIn(clientId, renew) {
  const asked = clientId ? await self.clients.get(clientId) : null;
  const pages = asked ? [asked] : await self.clients.matchAll({ type: 'window' });
  for (const page of pages) {
    const headers = await new Promise((resolve) => {
      const channel = new MessageChannel();
      const timer = setTimeout(() => resolve(null), 5000);
      channel.port1.onmessage = (m) => {
        clearTimeout(timer);
        resolve(m.data || null);
      };
      page.postMessage({ type: 'absorb-narration-auth', renew: renew }, [channel.port2]);
    });
    if (headers) return headers;
  }
  return {};
}

async function serve(event, url) {
  const epub = new URL(url.searchParams.get('u') || '', self.location.href);
  const at = Number(url.searchParams.get('o'));
  const size = Number(url.searchParams.get('n'));
  if (epub.origin !== self.location.origin || !(at >= 0) || !(size > 0)) {
    return new Response(null, { status: 400 });
  }
  let start = 0;
  let end = size - 1;
  let ranged = false;
  const m = /^bytes=(\d*)-(\d*)$/.exec((event.request.headers.get('range') || '').trim());
  if (m && (m[1] || m[2])) {
    ranged = true;
    if (!m[1]) {
      start = Math.max(0, size - Number(m[2]));
    } else {
      start = Number(m[1]);
      if (m[2]) end = Math.min(Number(m[2]), size - 1);
    }
  }
  if (start >= size || end < start) {
    return new Response(null, { status: 416, headers: { 'Content-Range': 'bytes */' + size } });
  }
  const get = (auth) =>
    fetch(epub, {
      headers: Object.assign({}, auth, { Range: 'bytes=' + (at + start) + '-' + (at + end) }),
      credentials: 'same-origin',
      cache: 'no-store',
      signal: event.request.signal,
    });
  let res = await get(await signIn(event.clientId, false));
  if (res.status === 401) res = await get(await signIn(event.clientId, true));
  if (res.status !== 206) return new Response(null, { status: 502 });
  const headers = {
    'Content-Type': url.searchParams.get('m') || 'audio/mp4',
    'Accept-Ranges': 'bytes',
    'Content-Length': String(end - start + 1),
    'Cache-Control': 'no-store',
  };
  if (ranged) headers['Content-Range'] = 'bytes ' + start + '-' + end + '/' + size;
  return new Response(res.body, { status: ranged ? 206 : 200, headers: headers });
}

self.addEventListener('fetch', (event) => {
  if (event.request.method !== 'GET') return;
  const url = new URL(event.request.url);
  if (url.origin !== self.location.origin || !url.pathname.includes(MARK)) return;
  event.respondWith(serve(event, url).catch(() => new Response(null, { status: 502 })));
});
