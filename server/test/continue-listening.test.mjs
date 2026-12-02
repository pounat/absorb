import test from 'node:test';
import assert from 'node:assert/strict';
import http from 'node:http';
import {createBookOrbitApp} from '../bookorbit.mjs';
const listen=async handler=>{const s=http.createServer(handler);await new Promise(r=>s.listen(0,'127.0.0.1',r));return {s,url:`http://127.0.0.1:${s.address().port}`};};
async function fixture(t){
 const calls=[];let denied=false,rotate=false,held=null,entered=null;
 const up=await listen(async(req,res)=>{let text='';for await(const c of req)text+=c;calls.push({path:req.url,auth:req.headers.authorization,body:text});res.setHeader('Content-Type','application/json');
 if(req.url==='/api/v1/auth/login'){const u=JSON.parse(text).username;return res.end(JSON.stringify({accessToken:u,refreshToken:(u==='A'?'a':'b').repeat(64),user:{id:u==='A'?1:2,username:u}}));}
 if(req.url==='/api/v1/auth/logout')return res.end('{}');
 if(req.url==='/api/v1/auth/refresh'){rotate=false;return res.end(JSON.stringify({accessToken:'A-rotated',refreshToken:'a'.repeat(64)}));}
 if(req.url.startsWith('/api/v1/dashboard/scrollers/continue-listening?')){
 if(rotate){res.statusCode=401;return res.end('{}');}
 if(denied){res.statusCode=403;return res.end('{}');}
 if(held){entered?.();await held;}
 return res.end(JSON.stringify({books:[{id:req.headers.authorization==='Bearer B'?2:1,title:req.headers.authorization==='Bearer B'?'B-only':'A-only',path:'PRIVATE',secret:'PRIVATE'}],total:1}));}
 res.statusCode=404;res.end('{}');});
 const app=createBookOrbitApp({allowedUpstreams:[up.url],allowHttp:true,origins:['https://fixture.example'],secureCookie:false});const bff=await listen(app);
 t.after(async()=>{await app.dispose();for(const x of [bff,up]){x.s.closeAllConnections();await new Promise(r=>x.s.close(r));}});
 const headers={Origin:'https://fixture.example','Content-Type':'application/json'};
 async function login(username){const r=await fetch(bff.url+'/bookorbit/api/v1/auth/login',{method:'POST',headers,body:JSON.stringify({serverUrl:up.url,username,password:'Synthetic-only'})});assert.equal(r.status,200);return r.headers.get('set-cookie').split(';')[0];}
 const A=await login('A'),B=await login('B');
 const get=(suffix='?limit=50',cookie=A,method='GET')=>fetch(bff.url+'/bookorbit/api/v1/dashboard/scrollers/continue-listening'+suffix,{method,headers:{Cookie:cookie,...headers},...(method==='POST'?{body:'{}'}:{})});
 return {calls,A,B,get,deny:()=>denied=true,rotate:()=>rotate=true,hold:()=>{let release;held=new Promise(r=>release=r);const waiting=new Promise(r=>entered=r);return {release,waiting};},logout:cookie=>fetch(bff.url+'/bookorbit/api/v1/auth/logout',{method:'POST',headers:{...headers,Cookie:cookie},body:'{}'})};
}
test('listening shelf is user scoped and strips private fields',async t=>{const f=await fixture(t);for(const [cookie,title] of [[f.A,'A-only'],[f.B,'B-only']]){const r=await f.get('?limit=50',cookie);assert.equal(r.status,200);assert.deepEqual(await r.json(),{books:[{id:title==='A-only'?1:2,title}],total:1});}});
test('bounded canonical limit and literal route only',async t=>{const f=await fixture(t);for(const q of ['','?limit=0','?limit=51','?limit=100000','?limit=-1','?limit=01','?limit=1.0','?limit=NaN','?limit=1&limit=2','?limit=2&userId=2','?limit=2&smartScopeId=3','?limit=2&libraryId=3','?limit=2&extra=','/other?limit=2']){const n=f.calls.length;assert.equal((await f.get(q)).status,404,q);assert.equal(f.calls.length,n,q);}assert.equal((await f.get('?limit=2',f.A,'POST')).status,404);for(const limit of [1,9,10,49,50])assert.equal((await f.get('?limit='+limit)).status,200);});
test('upstream permission denial remains403',async t=>{const f=await fixture(t);f.deny();const r=await f.get();assert.equal(r.status,403);assert.deepEqual(await r.json(),{error:'upstream_rejected'});});
test('native401 rotates only owning credential then retries read',async t=>{const f=await fixture(t);f.rotate();assert.equal((await f.get()).status,200);assert.deepEqual(f.calls.filter(c=>c.path.includes('/dashboard/')).map(c=>c.auth),['Bearer A','Bearer A-rotated']);assert.equal((await f.get('?limit=1',f.B)).status,200);assert.equal(f.calls.at(-1).auth,'Bearer B');});
test('logout revokes held shelf response without leaking DTO and preserves B',async t=>{const f=await fixture(t);const h=f.hold();const pending=f.get();await h.waiting;assert.equal((await f.logout(f.A)).status,200);h.release();const r=await pending;assert.equal(r.status,401);assert.deepEqual(await r.json(),{error:'authentication_expired'});assert.equal((await f.get()).status,401);assert.equal((await f.get('?limit=1',f.B)).status,200);});
