import fs from 'node:fs';
function change(file, edits) {
 let s=fs.readFileSync(file,'utf8');
 for(const [a,b] of edits){if(!s.includes(a))throw Error('Expected source missing: '+file+' '+a);s=s.replace(a,b);}
 fs.writeFileSync(file,s);
}
change('server/src/providers.ts',[
 ["stt: 'chat-audio', tts: null,", "stt: 'chat-audio', tts: 'speech', sesler: ['Alnilam'],"],
 ["seslendirme tarayıcıdan.", "Alnilam doğal Gemini seslendirmesi."],
 ["varsayilan: { chat: 'gemini-2.5-flash', vision: 'gemini-2.5-flash', stt: 'gemini-2.5-flash' },", "varsayilan: { chat: 'gemini-3.8-flash', vision: 'gemini-3.8-flash', stt: 'gemini-3.8-flash', tts: 'gemini-3.1-flash-tts-preview' },"]
]);
const native = String.raw`async function viaGeminiNative(text: string, sel: VoiceSel): Promise<Speech> {
  const model = process.env.TTS_MODEL || 'gemini-3.1-flash-tts-preview';
  const r = await fetch('https://generativelanguage.googleapis.com/v1beta/models/' + encodeURIComponent(model) + ':generateContent', {
    method:'POST', headers:{'x-goog-api-key':API_KEY,'Content-Type':'application/json'},
    body: JSON.stringify({contents:[{parts:[{text:'Speak naturally in Turkish, calm elegant confident male assistant. Read only the following text verbatim: '+text}]}],generationConfig:{responseModalities:['AUDIO'],speechConfig:{voiceConfig:{prebuiltVoiceConfig:{voiceName:sel.voice}}}}}),
    signal:AbortSignal.timeout(45000)
  });
  const d:any=await r.json();
  if(!r.ok) throw Error('Gemini native TTS HTTP '+r.status);
  const a=d.candidates?.[0]?.content?.parts?.find((p:any)=>p.inlineData?.data)?.inlineData;
  if(!a?.data)throw Error('Gemini ses verisi yok');
  const raw=Buffer.from(a.data,'base64');
  return {buf:isWav(raw)?raw:pcmToWav(raw),mime:'audio/wav'};
}
async function viaGeminiLive(text:string,sel:VoiceSel):Promise<Speech>{
  return new Promise((resolve,reject)=>{
    const chunks:Buffer[]=[];
    const ws=new WebSocket('wss://generativelanguage.googleapis.com/ws/google.ai.generativelanguage.v1beta.GenerativeService.BidiGenerateContent?key='+encodeURIComponent(API_KEY));
    let done=false;
    const fail=(msg:string)=>{if(done)return;done=true;clearTimeout(timer);try{ws.close()}catch{}reject(Error(msg))};
    const timer=setTimeout(()=>fail('Gemini Live zaman asimi'),25000);
    ws.onopen=()=>ws.send(JSON.stringify({setup:{model:'models/'+(process.env.GEMINI_LIVE_MODEL||'gemini-3.8-live'),generationConfig:{responseModalities:['AUDIO'],speechConfig:{voiceConfig:{prebuiltVoiceConfig:{voiceName:sel.voice}}}},systemInstruction:{parts:[{text:'Sen Jarvis seslendirme sistemisin. Verilen metni aynen, eksiksiz ve dogal Turkceyle oku. Yeni cumle ekleme. Sadece metni seslendir.'}]}}}));
    ws.onmessage=async e=>{try{
      const d=JSON.parse(typeof e.data==='string'?e.data:await e.data.text());
      if(d.setupComplete)ws.send(JSON.stringify({realtimeInput:{text}}));
      if(d.error)return fail('Gemini Live hata');
      const c=d.serverContent;
      for(const p of c?.modelTurn?.parts||[])if(p.inlineData?.data&&p.inlineData?.mimeType?.startsWith('audio/'))chunks.push(Buffer.from(p.inlineData.data,'base64'));
      if(c?.turnComplete){if(!chunks.length)return fail('Gemini Live ses verisi yok');done=true;clearTimeout(timer);resolve({buf:pcmToWav(Buffer.concat(chunks)),mime:'audio/wav'});ws.close()}
    }catch(e){fail(String(e))}};
    ws.onerror=()=>fail('Gemini Live baglanti hatasi');
    ws.onclose=e=>{if(!done)fail('Gemini Live kapandi: '+e.code)};
  });
}
`;
change('server/src/tts.ts',[
 ['async function generateOnce(',native+'\nasync function generateOnce('],
 ["  if (PROVIDER.tts === 'speech') {\n    const r = await viaSpeech(text, sel)", "  if (PROVIDER.id === 'gemini') {\n    const speech = await viaGeminiLive(text, sel).catch(() => viaGeminiNative(text, sel));\n    return {speech, method:'chat'};\n  }\n  if (PROVIDER.tts === 'speech') {\n    const r = await viaSpeech(text, sel)"]
]);
console.log('Gemini Alnilam + Live/native ses uyarlamasi tamam.');
