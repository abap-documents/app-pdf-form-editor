import {chromium} from 'playwright';
import {serve} from './serve.mjs';
import assert from 'node:assert/strict';
const server=await serve(0),b=await chromium.launch(),p=await b.newPage();
try{
 await p.goto('http://127.0.0.1:'+server.address().port+'/app-pdf-form-editor/dynamic.html');
 // Restore before anything was saved in this browser says so.
 await p.locator('details:has(#save) summary').click();await p.click('#load');
 assert.equal(await p.locator('output').innerText(),'No layout saved in this browser');
 await p.locator('details:has(#save) summary').click();
 await p.locator('details:has(#data) summary').click();
 await p.fill('#data',JSON.stringify({number:'ABC',buyer:'Łódź 東京',items:[{name:'Pump',qty:3}]}));
 await p.click('#render');
 await p.waitForSelector('#downloads a',{timeout:15000});
 assert.equal(await p.locator('#downloads a').count(),5);
 assert.match(await p.frameLocator('iframe').locator('body').innerText(),/Łódź 東京/);
 await p.locator('details:has(#save) summary').click();await p.click('#save');await p.click('#add');await p.click('#load');
 assert.equal(await p.locator('article').count(),4);
 // ABAP takes no source line over 255 characters: a long paragraph and a wide table are split.
 const long=('Payment is due within 30 days of the invoice date. It\'s `net`. ').repeat(9).trim();
 await p.locator('article textarea').nth(1).fill(long);
 await p.locator('article:has-text("Table") textarea').fill('Item|Quantity|'+Array.from({length:6},(_,i)=>'Column '+i+' with a long caption that fills the line').join('|'));
 await p.locator('article:has-text("Table") input').nth(1).fill('name|qty|name|name|name|name|name|name');
 await p.click('#render');
 await p.waitForSelector('#downloads a[download="blocks.abap"]',{timeout:15000});
 const code=await p.evaluate(async()=>(await fetch(document.querySelector('#downloads a[download="blocks.abap"]').href)).text());
 const longest=Math.max(...code.split('\n').map(line=>line.length));
 assert.ok(longest<=255,'A line of blocks.abap has '+longest+' characters');
 const paragraph=/kind = 'paragraph' content =([^]*?) \) TO blocks\./.exec(code)[1];
 assert.equal(paragraph.split('&&').map(part=>part.trim().slice(1,-1).replaceAll('``','`')).join(''),long);
 // A layout file whose blocks lack their texts is refused; the layout on screen stays.
 for(const broken of [{schema:1,blocks:[{kind:'Heading'}],font:'Sans',color:'#165950'},{schema:1,blocks:[{kind:'Table',text:'Item'}],font:'Sans',color:'#165950'},{schema:1,blocks:[],font:'Comic',color:'red'}]){
  await p.setInputFiles('#import',{name:'layout.json',mimeType:'application/json',buffer:Buffer.from(JSON.stringify(broken))});
  await p.getByText('Invalid layout',{exact:true}).waitFor({timeout:5000});
  assert.equal(await p.locator('article').count(),4);
  await p.click('#render');await p.getByText('Files ready',{exact:true}).waitFor({timeout:15000});
 }
 if(process.env.BLOCKS)(await import('node:fs')).writeFileSync(process.env.BLOCKS,code);
}finally{console.log(await p.locator('output').innerText());await b.close();server.close()}
