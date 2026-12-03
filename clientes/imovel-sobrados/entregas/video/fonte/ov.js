const {chromium}=require('playwright');
(async()=>{const contact=process.argv[2]||'(00) 00000-0000';
const b=await chromium.launch();const p=await b.newPage({viewport:{width:1080,height:1920}});
await p.goto('file://'+process.cwd()+'/overlays.html');await p.evaluate(c=>{document.querySelector('.end .b').textContent=c},contact);
await p.evaluate(()=>document.fonts.ready);await p.waitForTimeout(800);
for(const id of ['intro','end','s02','s03','s04','s05','s06','s07']){const el=await p.$('#'+id);await el.screenshot({path:`ov_${id}.png`,omitBackground:id!=='end'});}
await b.close();})();
