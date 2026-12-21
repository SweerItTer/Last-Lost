const vm=require('node:vm'), fs=require('node:fs');
const body=fs.readFileSync(require('node:path').join(__dirname,'index.html'),'utf8').split('<script>')[1].split('</script>')[0];
let ctx=new Proxy({}, {get(_,k){if(k==='createRadialGradient')return()=>({addColorStop(){}});return()=>{}}});
let events={}, els={}, cb=null, stamp=0;function q(k){return els[k]??={hidden:['#todo','#map'].includes(k),textContent:'',style:{},getContext:()=>ctx}}
let env=vm.createContext({console, document:{querySelector:q,getElementById:k=>q('#'+k)},requestAnimationFrame:f=>cb=f,addEventListener:(k,f)=>events[k]=f});env.window=env;
vm.runInContext(body,env);
function fire(k,t){events[t]?.({key:k,repeat:false,preventDefault(){}})}
const p={evaluate:f=>vm.runInContext('('+f.toString()+')()',env),clock:{install(){},runFor(n){for(let i=0;i<n;i+=10){stamp+=10;cb(stamp)}}},goto(){},on(){},keyboard:{press(k){fire(k,'keydown');fire(k,'keyup')},down:k=>fire(k,'keydown'),up:k=>fire(k,'keyup')},locator:k=>({innerText:()=>q(k).textContent,isVisible:()=>!q(k).hidden&&q(k).style.display!=='none',click:()=>q(k).onclick()}),screenshot(){}};

const assert=require('node:assert/strict');
(async()=>{let errs=[];try{p.on('pageerror',e=>errs.push(e.message));await p.clock.install();await p.goto('file:///mnt/data/pixel-sandbox/index.html');const at=()=>p.evaluate(()=>[s.room,s.x,s.y,s.flag]);const key=k=>p.keyboard.press(k);const move=async(k,n)=>{await p.keyboard.down(k);await p.clock.runFor(n);await p.keyboard.up(k)};
await key('j');assert.match(await p.locator('#todo').innerText(),/未分配/);await key('Escape');
await move('d',193);await move('w',410);await key('e');assert((await at())[3].key);
await move('s',259);await move('d',520);let z=await at();assert(z[1]<133);
await move('s',510);await move('d',1790);await move('w',330);await key('e');z=await at();assert(z[3].delivered,JSON.stringify(z));
await move('d',920);await key('e');assert((await at())[3].done);await key('j');assert.equal((await p.locator('#todo').innerText()).split('✓').length-1,3);
await p.locator('#restart').click();assert.deepEqual(JSON.parse(JSON.stringify(await at())),['work',45,117,{}]);
await move('w',255);await move('d',2970);await move('w',370);z=await at();assert(z[1]<309&&z[1]>282,JSON.stringify(z));await move('d',20);await key('Shift');await p.clock.runFor(150);assert.equal((await at())[0],'hall');assert.equal(await p.locator('.hud').isVisible(),false);await key('j');assert.equal(await p.locator('#todo').isVisible(),false);
await move('s',165);await move('d',3470);await move('w',480);await key('e');z=await at();assert.equal(z[0],'archive',JSON.stringify(z));
await move('d',535);await move('w',333);await key('e');assert((await at())[3].list);
await move('d',1270);await move('w',356);await key('e');assert((await at())[3].record);
await move('d',1240);await move('s',385);await key('e');assert((await at())[3].end);
assert.equal(errs.length,0,JSON.stringify(errs));await p.screenshot({path:'/mnt/data/pixel-sandbox/archive.png'});await p.locator('#restart').click();await p.clock.runFor(160);await p.screenshot({path:'/mnt/data/pixel-sandbox/surface.png'});console.log('PASS Node VM mock DOM, actual game JS/key handlers: sequential todo, collision, normal ending, reset, seam dash, no inner todo/HUD, archive three clues');}finally{}})().catch(e=>{console.error(e);process.exit(1)});

