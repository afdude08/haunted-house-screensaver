// screenshot_enhanced.js - dev tool: with the screensaver running as `HauntedHouse.scr /w` and WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS=--remote-debugging-port=9333,
// composes a showcase frame (cat walking, door ajar, study lit, bats) and saves the 4K canvas to %TEMP%/poster.png. Usage: node screenshot_enhanced.js 7
const http=require('http'),fs=require('fs');
const get=(u)=>new Promise((r,j)=>http.get(u,(s)=>{let d='';s.on('data',c=>d+=c);s.on('end',()=>r(JSON.parse(d)))}).on('error',j));
const sleep=(ms)=>new Promise(r=>setTimeout(r,ms));
(async()=>{
  const tabs=await get('http://127.0.0.1:9333/json'); const t=tabs.find(x=>x.type==='page');
  const ws=new WebSocket(t.webSocketDebuggerUrl); let id=0; const pend={};
  ws.onmessage=(m)=>{const d=JSON.parse(m.data); if(d.id&&pend[d.id]){pend[d.id](d.result||d.error);delete pend[d.id]}};
  await new Promise(r=>ws.onopen=r);
  const send=(method,params={})=>new Promise(r=>{pend[++id]=r;ws.send(JSON.stringify({id,method,params}))});
  const ev=async(e)=>{const r=await send('Runtime.evaluate',{expression:e,returnByValue:true,awaitPromise:true});return r.result&&r.result.value};
  const url='https://haunted.local/index.html?bf=2&bl=3&w=2&fog=100&stars=80&clouds=8&speed=100&res=3840&owl=1&skel=1&cat=1&pump=1&flick=1&burst=1&moon=1&lit=1&vol=0&scene=vector&zoom=50&debug';
  await send('Page.enable'); await send('Page.navigate',{url}); await sleep(14000);
  const wait=parseFloat(process.argv[2]||'6');
  console.log(await ev(`(()=>{const e=HH.engine; HH.config.moonTravel=false; e.t=0; const c=e.cat; c.state='walk';c.mode='walk';c.dir=1;c.x=-300;c.y=2030;c.v=1;c.phase=0.3;c.sit=0;c.sitX=null;c.sc=1.1;
    const L=e.lights; L.st.state='hold'; L.st.t=999; L.st.level=1;
    let lit=L.lights.filter(l=>l.on&&!l.always).length; for(const l of L.lights){ if(lit<5&&!l.on&&!l.always&&!l.study&&l.w.shape!=='round'){l.on=true;l.timer=999;lit++;} else if(l.on) l.timer=999; }
    const d=e.door; d.state='swing'; d.st=0.7; d.timer=999; return 'set '+lit})()`));
  await sleep(wait*1000);
  await ev(`(()=>{const e=HH.engine; e.door.state='swing'; e.door.st=0.7; HH.config.speed=0; return 1})()`);
  await sleep(600);
  const data=await ev(`HH.engine.canvas.toDataURL('image/png')`);
  fs.writeFileSync(process.env.TEMP+'/poster.png',Buffer.from(data.split(',')[1],'base64'));
  console.log('saved');
  process.exit(0);
})();
