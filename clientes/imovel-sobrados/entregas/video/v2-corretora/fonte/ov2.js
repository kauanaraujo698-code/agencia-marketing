const {chromium}=require('playwright');
(async()=>{const c=process.argv[2]||'(00) 00000-0000';const b=await chromium.launch();const p=await b.newPage({viewport:{width:1080,height:1920}});
await p.goto('file://'+process.cwd()+'/ov2.html');await p.evaluate(c=>document.querySelectorAll('.num').forEach(e=>e.textContent=c),c);
await p.evaluate(()=>document.fonts.ready);await p.waitForTimeout(800);
for(const id of ['c_intro','fach','c_outro','end','r02','r03','r04','r05','r06','r07']){const el=await p.$('#'+id);await el.screenshot({path:`o_${id}.png`,omitBackground:id!=='end'});}
await b.close();})();
