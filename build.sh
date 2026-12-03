#!/usr/bin/env bash
set -euo pipefail
rm -rf upstream
git clone https://github.com/halilozat/jarvis.git upstream
cd upstream
git checkout 657b10a139cdb51dbeed7c13e5ba2a3a3ed73eb4
node ../patch-gemini.mjs
node --input-type=module <<'JARVIS_MOBILE_FIX'
import fs from 'node:fs';
const p='web/src/App.tsx';
let app=fs.readFileSync(p,'utf8');
const start='          <button className="icon-btn cam" onClick={() => setKitapligim(true)}';
const end="          <button className={'mic ' + (core === 'listening' ? 'live' : '')}";
if(!app.includes(start)||!app.includes(end)) throw Error('Dock anchors missing');
app=app.replace(start,'          <div className="dock-tools" role="group" aria-label="JARVIS araçları">\n'+start).replace(end,'          </div>\n'+end);
fs.writeFileSync(p,app);
fs.appendFileSync('web/src/styles.css',"\n/* iPhone responsive fix: explicit grid track, no intrinsic-width overflow. */\nhtml, body, #root { width:100%; min-width:0; max-width:100%; }\n.app { width:100%; min-width:0; grid-template-columns:minmax(0,1fr); }\n.app > :is(.topbar,.strip,.stage,.ticker,.dock) { min-width:0; }\n.dock-tools { display:contents; }\n.dock .ask { min-width:0; }\n.dock > .icon-btn, .dock > .mic, .dock-tools > button { flex-shrink:0; }\n.tk-viewport { min-width:0; }\n.visual-slot, .caption, .cta, .chips { min-width:0; max-width:100%; }\n.caption p { overflow-wrap:anywhere; }\n@media (max-width:1100px) and (pointer:coarse), (max-width:600px) {\n  .app { height:100dvh; overflow:hidden; }\n  .app > .topbar { padding:6px 12px; gap:5px 8px; }\n  .topbar .brand { min-width:0; gap:6px; }\n  .topbar .right { min-width:0; gap:6px; }\n  .model-badge { min-width:0; max-width:36vw; overflow:hidden; text-overflow:ellipsis; }\n  .topbar .clock .time { font-size:14px; }\n  .topbar .clock .date { display:none; }\n  .topbar .dev span { display:none; }\n  .topbar .devices { gap:3px; }\n  .topbar .dev { padding:4px 7px; }\n  .strip { overflow-x:auto; justify-content:flex-start; scrollbar-width:none; gap:6px; font-size:11px; padding:2px 10px 4px; }\n  .strip > * { flex-shrink:0; }\n  .stage { padding:4px 10px; gap:6px; overflow-y:auto; overflow-x:hidden; overscroll-behavior:contain; }\n  .focus { min-width:0; gap:6px; }\n  .focus:not(.has-visual) .visual-wrap { display:none; }\n  .core-wrap { min-width:0; min-height:0; }\n  .core-canvas { width:min(65vw,32dvh,290px); height:auto; max-width:100%; aspect-ratio:1; }\n  .core-label { bottom:2px; font-size:10px; }\n  .caption { min-height:0; padding:2px 0; gap:5px; }\n  .caption p { font-size:clamp(15px,4vw,20px); }\n  .cta { gap:5px; width:100%; }\n  .cta-hint { font-size:12px; text-align:center; }\n  .chips { gap:5px; }\n  .chips button, .detail-cta { padding:7px 10px; font-size:12px; max-width:100%; white-space:normal; }\n  .ticker { margin:0 10px; height:27px; }\n  .ticker .tk-label { padding:0 8px; font-size:9px; }\n  .dock { display:grid; grid-template-columns:44px minmax(0,1fr) 48px auto; gap:5px 7px; padding:5px 10px 6px; align-items:center; }\n  .dock > .icon-btn:first-child { grid-column:1; grid-row:1; }\n  .dock > .ask { grid-column:2; grid-row:1; width:100%; }\n  .dock > .mic { grid-column:3; grid-row:1; width:48px; height:48px; }\n  .dock > .icon-btn:last-child:not(:first-child) { grid-column:4; grid-row:1; }\n  .dock .ask input { height:44px; min-width:0; padding:0 12px; font-size:16px; }\n  .dock-tools { display:flex; grid-column:1/-1; grid-row:2; align-items:center; gap:8px; min-width:0; width:100%; overflow-x:auto; overflow-y:hidden; overscroll-behavior-x:contain; -webkit-overflow-scrolling:touch; scrollbar-width:none; padding:2px 2px 4px; }\n  .dock-tools::-webkit-scrollbar, .strip::-webkit-scrollbar { display:none; }\n  .dock-tools > button { flex:0 0 44px; width:44px; height:44px; }\n  .drawer { max-height:85dvh; max-width:100%; }\n  .drawer-tabs { flex-wrap:wrap; }\n  .drawer-body { min-height:0; overflow:auto; overflow-wrap:anywhere; }\n}\n@media (orientation:portrait) and (max-width:600px) {\n  .app > .topbar .devices { order:0; width:auto; margin-left:auto; justify-content:flex-end; }\n  .app > .topbar .right { margin-left:auto; }\n  .stage { grid-template-rows:minmax(110px,1fr) auto; grid-template-columns:minmax(0,1fr); grid-template-areas:'focus' 'caption'; }\n  .focus { flex-direction:column; }\n  .focus:not(.has-visual) .core-wrap { height:100%; flex:1 1 auto; }\n  .stage:has(.focus.has-visual) { grid-template-rows:auto auto; align-content:start; }\n  .focus.has-visual .core-wrap { flex:0 0 auto; height:auto; min-height:100px; padding-bottom:10px; }\n  .focus.has-visual .core-canvas { width:min(37vw,19dvh,160px); }\n  .focus.has-visual .visual-wrap { flex:0 0 auto; width:100%; }\n  .focus.has-visual .visual-slot .panel { padding:12px; }\n}\n@media (orientation:landscape) and (max-height:600px) and (max-width:1100px) {\n  .app > .topbar { padding:4px 10px; flex-wrap:nowrap; }\n  .app > .topbar .devices { order:0; width:auto; }\n  .app > .strip { padding:0 10px 2px; }\n  .stage { grid-template-columns:minmax(0, 2fr) minmax(0,3fr); grid-template-rows:minmax(0,1fr); grid-template-areas:'focus caption'; align-items:stretch; }\n  .focus { flex-direction:row; }\n  .focus .core-wrap { height:100%; }\n  .core-canvas { width:min(38vw,43dvh,250px); height:auto; }\n  .stage:has(.focus.has-visual) { grid-template-columns:minmax(0,1fr); grid-template-rows:minmax(100px,1fr) auto; grid-template-areas:'focus' 'caption'; }\n  .focus.has-visual .core-wrap { flex:0 0 25%; }\n  .focus.has-visual .core-canvas { width:min(20vw,30dvh); }\n  .focus.has-visual .visual-wrap { flex:1 1 75%; max-height:100%; overflow:auto; }\n  .caption { align-self:center; }\n  .caption p { font-size:clamp(13px,2.5dvh,17px); }\n  .dock { grid-template-columns:44px minmax(100px,1fr) minmax(0,1.65fr) 48px auto; grid-template-rows:auto; padding:3px 8px 4px; }\n  .dock > .mic { grid-column:4; }\n  .dock > .icon-btn:last-child:not(:first-child) { grid-column:5; }\n  .dock-tools { grid-column:3; grid-row:1; }\n  .ticker { height:22px; }\n}\n");
fs.appendFileSync('web/src/mark2/mark2.css',"\n@media (max-width:600px), (max-width:1100px) and (pointer:coarse) {\n  .mk2 { min-width:0; max-width:100%; }\n  .m2-top, .m2-ruler, .m2-dock, .m2-btns, .m2-cmd, .m2-left, .m2-right { min-width:0; }\n  .m2-ruler-days { overflow:hidden; }\n  .m2-btns { justify-content:flex-start; overflow-x:auto; overflow-y:hidden; scrollbar-width:none; padding-bottom:18px; }\n  .m2-btns::-webkit-scrollbar { display:none; }\n  .m2-btn { min-width:44px; min-height:44px; flex-shrink:0; }\n  .m2-btn.big { min-width:48px; min-height:48px; }\n}\n@media (max-width:600px) and (orientation:portrait) {\n  .mk2 { grid-template-columns:repeat(2,minmax(0,1fr)); }\n  .m2-dock { padding-bottom:3px; }\n  .m2-btns { gap:8px; }\n}\n@media (orientation:landscape) and (max-height:600px) and (max-width:1100px) {\n  .mk2 { grid-template-columns:minmax(0,1fr); grid-template-rows:auto minmax(0,1fr) auto; grid-template-areas:'top' 'center' 'dock'; gap:3px; }\n  .mk2 .m2-left,.mk2 .m2-right { display:none; }\n  .m2-dock { gap:8px; padding-bottom:0; }\n  .m2-cmd { flex:0 1 180px; min-width:90px; }\n  .m2-btns { flex:1 1 0; }\n  .m2-btn { width:44px; height:44px; }\n  .m2-btn.big { width:50px; height:50px; }\n  .m2-caption p { font-size:15px; }\n}\n");
console.log('Responsive phone portrait and landscape patch applied');

JARVIS_MOBILE_FIX
node --input-type=module <<'JARVIS_MODEL_FIX'
import fs from 'node:fs';
const p='server/src/routellm.ts';
let s=fs.readFileSync(p,'utf8');
function replace(a,b){if(!s.includes(a))throw new Error('Expected model request source missing');s=s.replace(a,b);}
replace('export async function routellm<T',"\n// Fail over only before any response bytes/scenes are consumed. Never replay tool calls.\nconst geminiCooldown = new Map<string, number>();\nconst retryableStatus = (status: number) => [404, 408, 429, 500, 502, 503, 504].includes(status);\nasync function modelFetch(path: string, body: unknown, method: string, signal?: AbortSignal): Promise<Response> {\n  const payload = body && typeof body === 'object' ? body as Record<string, unknown> : null;\n  const requested = typeof payload?.model === 'string' ? payload.model : '';\n  const eligible = PROVIDER.id === 'gemini' && path === '/chat/completions' && /^gemini-/.test(requested)\n    && !/(tts|live|embedding|image-generation|robotics|audio-preview)/i.test(requested)\n    && !Array.isArray(payload?.modalities);\n  const call = (value: unknown, s?: AbortSignal) => fetch(BASE_URL + path, {\n    method, headers: { ...yetki(), 'Content-Type': 'application/json' },\n    body: value ? JSON.stringify(value) : undefined, signal: s,\n  });\n  if (!eligible) return call(body, signal);\n  const models = [...new Set([requested, 'gemini-3.5-flash-lite', 'gemini-3.8-flash', 'gemini-3.1-flash-lite'])].filter(m => !/^gemini-2\\.5-/.test(m));\n  const now = Date.now();\n  const ready = models.filter(m => (geminiCooldown.get(m) ?? 0) <= now);\n  const candidates = ready.length ? ready : models;\n  let last: unknown;\n  for (const model of candidates) {\n    if (signal?.aborted) throw signal.reason;\n    const ctrl = new AbortController();\n    const timer = setTimeout(() => ctrl.abort(new Error('Model connection timed out')), 15000);\n    const combined = signal ? AbortSignal.any([signal, ctrl.signal]) : ctrl.signal;\n    let res: Response;\n    try {\n      res = await call({...payload, model}, combined);\n    } catch (e) {\n      if (signal?.aborted) throw signal.reason;\n      last = e;\n      geminiCooldown.set(model, Date.now()+30000);\n      console.warn('[beyin] '+model+' bağlantı hatası; yedek model deneniyor');\n      continue;\n    } finally { clearTimeout(timer); }\n    if (res.ok || !retryableStatus(res.status)) {\n      if (model !== requested && res.ok) console.info('[beyin] yedek model aktif: '+model);\n      return res;\n    }\n    const detail = await res.text().catch(()=>'');\n    last = new RouteLLMError(res.status,detail);\n    geminiCooldown.set(model, Date.now()+(res.status===404?600000:res.status===429?90000:45000));\n    console.warn('[beyin] '+model+' HTTP '+res.status+'; yedek model deneniyor');\n  }\n  if (last instanceof RouteLLMError) throw new RouteLLMError(503, 'Gemini sohbet modelleri kullanılamıyor; son durum: '+last.status);\n  throw new RouteLLMError(503,'Gemini modellerine şu anda ulaşılamıyor.');\n}\n"+'\nexport async function routellm<T');
replace("  const res = await fetch(BASE_URL + path, {\n    method,\n    headers: { ...yetki(), 'Content-Type': 'application/json' },\n    body: body ? JSON.stringify(body) : undefined,\n  });",'  const res = await modelFetch(path, body, method);');
replace("  const res = await fetch(BASE_URL + '/chat/completions', {\n    method: 'POST',\n    headers: { ...yetki(), 'Content-Type': 'application/json' },\n    body: JSON.stringify({ ...body, stream: true }),\n    signal, // Toplantı Odası: kullanıcı araya girince üretim iptal edilir\n  });", "  const res = await modelFetch('/chat/completions', { ...body, stream: true }, 'POST', signal);");
fs.writeFileSync(p,s);
const index='server/src/index.ts';let i=fs.readFileSync(index,'utf8');
const before="    broadcast({ type: 'error', error: String(e?.message || e), origin: client });\n    res.status(500).json({ error: String(e?.message || e) });";
if(!i.includes(before))throw Error('Error handler anchor missing');
i=i.replace(before,"    const temporary = [408,429,500,502,503,504].includes(e?.status);\n    const message = temporary ? 'Yapay zekâ servisi geçici olarak yoğun. Yedek modeller de yanıt vermedi. Lütfen tekrar deneyin.' : String(e?.message || e);\n    broadcast({ type: 'error', error: message, origin: client });\n    res.status(temporary ? 503 : 500).json({ error: message });");
fs.writeFileSync(index,i);
console.log('Gemini automatic model failover applied');

JARVIS_MODEL_FIX
npm run setup
cat > server/src/failover-test.ts <<'JARVIS_TEST'
import assert from 'node:assert/strict';
import { beyinUygula, routellm, routellmStream } from './routellm.js';
async function main(){
beyinUygula({saglayici:'gemini',anahtar:'test-only',modeller:{chat:'gemini-test-primary'}},'env');
const original=globalThis.fetch;
const used:string[]=[];
try{
globalThis.fetch=async (_url,init)=>{
const body=JSON.parse(String(init?.body)); used.push(body.model);
if(body.model==='gemini-test-primary') return new Response('overloaded',{status:503});
return new Response(body.stream?'data: {"model":"gemini-3.5-flash-lite","choices":[{"delta":{"content":"OK"}}]}\n\ndata: [DONE]\n\n':JSON.stringify({ok:true}),{status:200});
};
const result=await routellmStream({model:'gemini-test-primary',messages:[]});
assert.equal(result.content,'OK'); assert.deepEqual(used,['gemini-test-primary','gemini-3.5-flash-lite']);
used.length=0;
assert.deepEqual(await routellm('/chat/completions',{model:'gemini-test-primary',messages:[]}),{ok:true});
assert.deepEqual(used,['gemini-3.5-flash-lite']);
console.log('PASS: HTTP 503 fallback, streamed reply, and cooldown');
}finally{globalThis.fetch=original;}
}
main().catch(e=>{console.error(e);process.exitCode=1});

JARVIS_TEST
(cd server && ./node_modules/.bin/tsx src/failover-test.ts)
rm server/src/failover-test.ts
cat > server/src/live-model-check.ts <<'JARVIS_LIVE_TEST'
import { CHAT_MODEL, PROVIDER, routellmStream } from './routellm.js';
async function main(){
if(PROVIDER.id!=='gemini'){console.log('LIVE CHECK skipped: Gemini not configured');return;}
try {
 const result=await routellmStream({model:CHAT_MODEL,messages:[{role:'user',content:'Reply with only OK.'}],max_tokens:64},undefined,AbortSignal.timeout(50000));
 console.log('LIVE CHECK '+(result.content.trim()?'PASS':'EMPTY')+' model='+(result.model||CHAT_MODEL)+' chars='+result.content.length);
}catch(e:any){console.log('LIVE CHECK FAILED status='+(e?.status||e?.name||'unknown'));}
}
main();

JARVIS_LIVE_TEST
(cd server && ./node_modules/.bin/tsx src/live-model-check.ts)
rm server/src/live-model-check.ts
npm run build
