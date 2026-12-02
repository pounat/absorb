/* Trusted host only. Publisher markup never receives script execution. */
(() => {
  'use strict';
  const tags=new Set('p div span section article aside header footer main h1 h2 h3 h4 h5 h6 em strong b i u s small sub sup blockquote pre code br hr ol ul li dl dt dd figure figcaption table thead tbody tfoot tr td th caption img a'.split(' '));
  const styles=new Set('color background-color font-size font-style font-weight font-family text-align text-indent text-decoration line-height margin margin-top margin-bottom margin-left margin-right padding border border-bottom display white-space'.split(' '));
  const safePath=p=>typeof p==='string'&&p.length<=2048&&p.split('/').every(s=>s&&s!=='.'&&s!=='..'&&/^[a-zA-Z0-9_ .()-]+$/.test(s));
  const families=Object.freeze({serif:'Georgia,serif',sans:'Arial,Helvetica,sans-serif',system:'system-ui,sans-serif'});
  const palettes=Object.freeze({dark:['dark','#101114','#e2e6ec','#253e5b','#f2f6fc'],sepia:['light','#f4ecd8','#382b1f','#d8c49c','#21190f'],light:['light','#ffffff','#202124','#dbeafe','#142c4c']});
  function normalize(value) {
    const p=value&&typeof value==='object'?value:{};
    const number=(v,f,min,max)=>typeof v==='number'&&Number.isFinite(v)?Math.min(max,Math.max(min,v)):f;
    return {size:number(p.size,20,14,36),spacing:number(p.spacing,1.75,1.2,2.2),family:typeof p.family==='string'&&Object.hasOwn(families,p.family)?p.family:'serif',theme:typeof p.theme==='string'&&Object.hasOwn(palettes,p.theme)?p.theme:'dark'};
  }
  function appearanceCSS(p) {
    const [scheme,bg,fg,highlight,highlightText]=palettes[p.theme];
    return `:root{color-scheme:${scheme}}html,body{background:${bg}!important;color:${fg}!important}body{box-sizing:border-box;max-width:48rem;margin:0 auto!important;padding:24px 22px 45vh!important;overflow-wrap:anywhere;font-size:${p.size}px!important}body,body *{font-family:${families[p.family]}!important;line-height:${p.spacing}!important;color:${fg}!important}body *{background-color:transparent!important}body :is(p,div,span,section,article,aside,header,footer,main,li,blockquote,td,th,dd,dt,pre,code,a){font-size:inherit!important}h1{font-size:2em!important}h2{font-size:1.5em!important}h3{font-size:1.17em!important}h4{font-size:1em!important}h5,small,figcaption,caption{font-size:.85em!important}h6{font-size:.75em!important}img{max-width:100%;height:auto}::highlight(absorb-reading){background:${highlight};color:${highlightText}}[data-readalong-active],[data-readalong-active] *{background:${highlight}!important;color:${highlightText}!important;border-radius:4px;box-shadow:0 0 0 3px ${highlight}}`;
  }
  function create(frame,base,info) {
    const baseURL=new URL(base,location.href);
    if(baseURL.origin!==location.origin||!/^\/bookorbit\/(?:sessions\/[a-zA-Z0-9_-]+\/)?api\/v1\/epub\/[1-9]\d*\/publication\/[1-9]\d*\/$/.test(baseURL.pathname))throw Error('Invalid publication owner');
    if(frame.getAttribute('sandbox')!=='allow-same-origin')throw Error('Reader requires a script-disabled sandbox');
    const spine=new Set(info.spine.map(s=>s.href));
    const members=new Map(info.manifest.filter(m=>safePath(m.href)).map(m=>[m.href,m.mediaType]));
    let disposed=false,epoch=0,docHref=null,requested=null,active=null,block=null,manualUntil=0,abort=null,loading=null,pendingLoad=null;
    let appearance=normalize(null),trustedStyle=null,layout=null,resizeObserver=null,browsing=false;
    const readable=href=>safePath(href)&&spine.has(href)&&['application/xhtml+xml','text/html'].includes(members.get(href));
    const chapters=[],chapterKeys=new Set();
    function addChapter(entry,depth=0) {
      if(!entry||depth>32||chapters.length>=4096)return;
      if(typeof entry.href==='string'&&!/[\\\\%]/.test(entry.href)) {
        const hash=entry.href.indexOf('#'),href=hash<0?entry.href:entry.href.slice(0,hash);
        const fragment=hash<0?(typeof entry.fragment==='string'?entry.fragment:''):entry.href.slice(hash+1);
        const key=href+'#'+fragment;
        if(readable(href)&&!chapterKeys.has(key)&&fragment.length<=2048) {
          chapterKeys.add(key);
          const label=entry.label??entry.title;
          chapters.push({href,fragment,label:typeof label==='string'&&label.trim()?label.trim().slice(0,512):href.split('/').pop().replace(/\.[^.]+$/,'')});
        }
      }
      if(Array.isArray(entry.children))for(const child of entry.children.slice(0,4096))addChapter(child,depth+1);
    }
    if(Array.isArray(info.toc))for(const entry of info.toc.slice(0,4096))addChapter(entry);
    else addChapter(info.toc);
    // Include un-narrated/nonlinear reading resources; never infer audio chapters.
    for(const entry of info.spine)if(!chapters.some(c=>c.href===entry.href))addChapter(entry);
    function clearFocus() {
      frame.contentWindow?.CSS?.highlights?.delete('absorb-reading');
      active?.removeAttribute('data-readalong-active');active=block=null;
    }
    function cancelLoad() {
      epoch++;abort?.abort();loading=null;
      if(pendingLoad){frame.onload=null;pendingLoad();pendingLoad=null;docHref=null;frame.srcdoc='';}
    }
    function suspend() {
      browsing=true;cancelLoad();requested=null;clearFocus();
      const win=frame.contentWindow;if(win)win.scrollTo({top:win.scrollY,behavior:'instant'});
    }
    function chapterIndex() {
      const matches=chapters.map((c,i)=>({c,i})).filter(({c})=>c.href===docHref);
      let index=matches[0]?.i??-1;
      const doc=frame.contentDocument,target=requested?.fragment?doc?.getElementById(requested.fragment):null;
      for(const {c,i} of matches) {
        const heading=c.fragment?doc?.getElementById(c.fragment):null;
        if(heading&&target&&(heading===target||heading.contains(target)||(heading.compareDocumentPosition(target)&Node.DOCUMENT_POSITION_FOLLOWING)))index=i;
      }
      return index;
    }
    async function browse(index) {
      if(disposed||!Number.isInteger(index)||!chapters[index])return;
      suspend();
      const chapter=chapters[index];
      await display(chapter.href,chapter.fragment,false,0,false);
    }
    function setAppearance(value) {
      if(disposed)return;
      appearance=normalize(value);
      const doc=frame.contentDocument,win=frame.contentWindow;
      if(!trustedStyle||trustedStyle.ownerDocument!==doc||!doc?.body)return;
      // Preserve the first visible publication block, even paused or Follow off.
      const blocks='p,li,blockquote,h1,h2,h3,h4,h5,h6,pre,figcaption,td,th,div';
      const visible=[...doc.body.querySelectorAll(blocks)].find(el=>{
        const rect=el.getBoundingClientRect();
        return rect.bottom>0&&rect.top<frame.clientHeight&&!el.querySelector(blocks);
      });
      const top=visible?.getBoundingClientRect().top,scroll=win.scrollY;
      trustedStyle.textContent=appearanceCSS(appearance);
      layout=null;block=null;
      if(visible)win.scrollTo({top:scroll+visible.getBoundingClientRect().top-top,behavior:'instant'});
      highlight();
    }
    function resource(value,href,type) {
      if(typeof value!=='string'||/[\\%]/.test(value))return null;
      const u=new URL(value,new URL(href,baseURL));
      if(u.origin!==baseURL.origin||!u.pathname.startsWith(baseURL.pathname)||u.search||u.hash)return null;
      const path=decodeURIComponent(u.pathname.slice(baseURL.pathname.length));
      return safePath(path)&&type(members.get(path))?u.href:null;
    }
    function sanitize(text,href) {
      // Template contents are inert: parsing malicious <img> cannot send a request.
      const source=document.createElement('template');source.innerHTML=text;
      const clean=document.implementation.createHTMLDocument('Read Along');
      const csp=clean.createElement('meta');csp.httpEquiv='Content-Security-Policy';
      const scope=baseURL.href;
      csp.content=`default-src 'none'; script-src 'none'; connect-src 'none'; object-src 'none'; frame-src 'none'; media-src 'none'; form-action 'none'; base-uri 'none'; img-src ${scope}; font-src ${scope}; style-src 'unsafe-inline' ${scope}`;
      clean.head.append(csp);
      const meta=clean.createElement('meta');meta.name='referrer';meta.content='no-referrer';clean.head.append(meta);
      for(const link of source.content.querySelectorAll('link[rel="stylesheet"]')) {
        const url=resource(link.getAttribute('href'),href,t=>t==='text/css');
        if(url){const el=clean.createElement('link');el.rel='stylesheet';el.href=url;clean.head.append(el);}
      }
      function copy(node,parent) {
        if(node.nodeType===Node.TEXT_NODE){parent.append(clean.createTextNode(node.textContent));return;}
        if(node.nodeType!==Node.ELEMENT_NODE)return;
        const tag=node.localName.toLowerCase();
        if(!tags.has(tag)) {
          if(['html','body','head'].includes(tag))for(const child of node.childNodes)copy(child,parent);
          return;
        }
        const el=clean.createElement(tag);
        for(const name of ['id','class','lang','dir','title','alt','colspan','rowspan'])if(node.hasAttribute(name))el.setAttribute(name,node.getAttribute(name));
        for(const prop of styles){const value=node.style?.getPropertyValue(prop);if(value&&!/url\s*\(|@|expression|[\\<>]/i.test(value))el.style.setProperty(prop,value);}
        if(tag==='img'){const url=resource(node.getAttribute('src'),href,t=>/^image\/(png|jpeg|gif|webp)$/.test(t));if(url)el.src=url;}
        if(tag==='a'){const dest=node.getAttribute('href');if(dest?.startsWith('#'))el.setAttribute('href',dest);}
        parent.append(el);for(const child of node.childNodes)copy(child,el);
      }
      for(const child of source.content.childNodes)copy(child,clean.body);
      const theme=clean.createElement('style');theme.textContent=appearanceCSS(appearance);clean.head.append(theme);
      return '<!doctype html>'+clean.documentElement.outerHTML;
    }
    // Measure only the current paragraph. Ranges preserve publisher text, IDs and
    // inline markup. Absolute coordinates keep this cache valid while scrolling.
    function readingLines(container,doc,win) {
      const signature=[frame.clientWidth,frame.clientHeight,appearance.size,appearance.spacing,appearance.family].join(':');
      if(layout?.container===container&&layout.signature===signature)return layout.lines;
      const lines=[],walker=doc.createTreeWalker(container,NodeFilter.SHOW_TEXT);
      const leading=parseFloat(win.getComputedStyle(container).lineHeight)||appearance.size*appearance.spacing;
      let node;
      while((node=walker.nextNode()))for(const match of node.textContent.matchAll(/\S+/gu)) {
        const range=doc.createRange();range.setStart(node,match.index);range.setEnd(node,match.index+match[0].length);
        // A long unbroken token can wrap: subdivide only that token by Unicode
        // codepoint, never splitting a surrogate pair or altering source text.
        const rects=[...range.getClientRects()].filter(r=>r.width&&r.height);
        const add=(r,start,end)=>{
          const y=r.top+win.scrollY;
          let line=lines[lines.length-1];
          if(!line||Math.abs(line.top-y)>leading*.45)lines.push(line={top:y,bottom:r.bottom+win.scrollY,start,end});
          else {line.top=Math.min(line.top,y);line.bottom=Math.max(line.bottom,r.bottom+win.scrollY);line.end=end;}
        };
        if(rects.length<=1){if(rects[0])add(rects[0],[node,match.index],[node,match.index+match[0].length]);}
        else {let offset=match.index;for(const char of match[0]){range.setStart(node,offset);range.setEnd(node,offset+char.length);for(const r of range.getClientRects())if(r.width)add(r,[node,offset],[node,offset+char.length]);offset+=char.length;}}
      }
      layout={container,signature,lines};return lines;
    }
    function highlight() {
      if(disposed||!requested||docHref!==requested.href)return;
      const doc=frame.contentDocument,win=frame.contentWindow;if(!doc?.body)return;
      const next=requested.fragment?doc.getElementById(requested.fragment):null;
      if(requested.paint===false) {
        clearFocus();
        if(!requested.positioned){requested.positioned=true;win.scrollTo({top:next?Math.max(0,next.getBoundingClientRect().top+win.scrollY-24):0,behavior:'instant'});}
        return;
      }
      if(active!==next){active?.removeAttribute('data-readalong-active');active=next;}
      const clear=()=>{win.CSS?.highlights?.delete('absorb-reading');active?.removeAttribute('data-readalong-active');block=null;};
      if(!next){clear();return;}
      const container=next.closest('p,li,blockquote,h1,h2,h3,h4,h5,h6,pre,td,th,div')??next;
      const lines=readingLines(container,doc,win);if(!lines.length){clear();return;}
      const cue=doc.createRange();cue.selectNodeContents(next);
      const cueLines=[];
      for(let i=0;i<lines.length;i++) {
        const r=doc.createRange();r.setStart(...lines[i].start);r.setEnd(...lines[i].end);
        if(cue.compareBoundaryPoints(Range.END_TO_START,r)<0&&cue.compareBoundaryPoints(Range.START_TO_END,r)>0)cueLines.push(i);
      }
      if(!cueLines.length){clear();return;}
      // Count real vertical extent, including blank lines and block margins.
      // A single oversized rendered line is indivisible; never add more to it.
      const available=Math.max(1,frame.clientHeight-64);
      const fits=(start,end)=>end-start<6&&Math.max(...lines.slice(start,end+1).map(l=>l.bottom))-Math.min(...lines.slice(start,end+1).map(l=>l.top))<=available;
      const chunks=[];
      for(let start=0;start<lines.length;) {
        let end=start;
        while(end+1<lines.length&&fits(start,end+1))end++;
        chunks.push({start,end});start=end+1;
      }
      const first=cueLines[0],last=cueLines[cueLines.length-1];
      // Native SMIL still identifies the sentence. For unusually tall sentences
      // only, native clip fraction estimates visual-page navigation, NOT words.
      const focus=fits(first,last)?first:first+Math.min(last-first,Math.floor(requested.fraction*(last-first+1)));
      let {start,end}=chunks.find(c=>c.start<=focus&&c.end>=focus);
      if(fits(first,last)&&last>end){start=first;end=last;while(end+1<lines.length&&fits(start,end+1))end++;}
      const range=doc.createRange();range.setStart(...lines[start].start);range.setEnd(...lines[end].end);
      // Scrolling uses the whole visual chunk; blue uses only its intersection
      // with the authoritative native sentence (including inline markup).
      if(cue.compareBoundaryPoints(Range.START_TO_START,range)>0)range.setStart(cue.startContainer,cue.startOffset);
      if(cue.compareBoundaryPoints(Range.END_TO_END,range)<0)range.setEnd(cue.endContainer,cue.endOffset);
      if(win.CSS?.highlights&&win.Highlight)win.CSS.highlights.set('absorb-reading',new win.Highlight(range));
      else next.setAttribute('data-readalong-active','');
      const key=layout.signature+':'+start+':'+end;
      if(requested.follow&&(block?.container!==container||block.key!==key)&&performance.now()>manualUntil){
        block={container,key};
        const top=lines[start].top,bottom=lines[end].bottom;
        if(top-win.scrollY<30||bottom-win.scrollY>frame.clientHeight-30)
          win.scrollTo({top:Math.max(0,(top+bottom-frame.clientHeight)/2),behavior:matchMedia('(prefers-reduced-motion: reduce)').matches?'instant':'smooth'});
      }
    }
    async function show(href,fragment,follow,fraction=0) {
      if(disposed||browsing)return;
      return display(href,fragment,follow,fraction,true);
    }
    async function display(href,fragment,follow,fraction=0,paint=true) {
      if(disposed)return;
      if(!readable(href))throw Error('Not a publication spine item');
      requested={href,fragment,follow,paint,fraction:typeof fraction==='number'&&Number.isFinite(fraction)?Math.min(1,Math.max(0,fraction)):0};
      if(docHref===href){highlight();return;}
      if(loading?.href===href)return loading.promise;
      cancelLoad();const current=epoch;abort=new AbortController();
      const promise=(async()=>{
        try {
          const r=await fetch(new URL(href,baseURL),{credentials:'same-origin',cache:'no-store',signal:abort.signal});
          if(!r.ok)throw Error(r.status===401?'Sign in again to read this book.':'This chapter could not be loaded.');
          const raw=await r.text();if(raw.length>8*1024*1024)throw Error('Chapter exceeds reader limit.');
          if(disposed||current!==epoch)return;
          await new Promise(resolve=>{pendingLoad=resolve;frame.onload=()=>{
            pendingLoad=null;
            if(!disposed&&current===epoch){docHref=href;active=block=layout=null;resizeObserver?.disconnect();const doc=frame.contentDocument;
              trustedStyle=doc.head.lastElementChild;setAppearance(appearance);
              doc.addEventListener('click',e=>{e.preventDefault();const a=e.target.closest?.('a');if(a?.hash)doc.getElementById(decodeURIComponent(a.hash.slice(1)))?.scrollIntoView();},true);
              for(const event of ['wheel','touchstart','pointerdown','keydown'])doc.addEventListener(event,()=>{manualUntil=performance.now()+5000;block=null;const win=frame.contentWindow;win.scrollTo({top:win.scrollY,behavior:'instant'});},{passive:true});
              resizeObserver=new ResizeObserver(()=>{layout=null;block=null;highlight();});resizeObserver.observe(frame);
              doc.fonts?.ready.then(()=>{if(!disposed&&current===epoch){layout=null;block=null;highlight();}});
              highlight();
            }resolve();};frame.srcdoc=sanitize(raw,href);});
        }catch(e){if(disposed||current!==epoch||e.name==='AbortError')return;docHref=null;frame.srcdoc='';throw e;}
        finally{if(current===epoch)loading=null;}
      })();loading={href,promise};return promise;
    }
    return {show,setAppearance,browse,chapterIndex,getChapters:()=>chapters.map(c=>({...c})),suspend,resume(){if(disposed)return;cancelLoad();browsing=false;manualUntil=0;block=null;},dispose(){clearFocus();disposed=true;cancelLoad();resizeObserver?.disconnect();frame.onload=null;frame.srcdoc='';requested=active=block=layout=trustedStyle=null;}};
  }
  window.AbsorbReadAlong=Object.freeze({create});
})();
