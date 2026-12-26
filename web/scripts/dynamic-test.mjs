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
 // A text of the data that has a line break, a null, a | and a character of two UTF-16 units where a literal is cut.
 const table=n=>p.locator('article:has-text("Table") '+n);
 await table('textarea').fill('{head}|Quantity');await table('input').nth(1).fill('name|qty');
 await p.locator('article textarea').nth(1).fill('{buyer}');
 const address='Example AG\nMain Street 1\n\n'+'x'.repeat(99)+'\u{20BB7}y';
 await p.fill('#data',JSON.stringify({number:'ABC',head:'A|B',buyer:address,items:[{name:'Pump',qty:null}]}));
 await p.click('#render');await p.getByText('Files ready',{exact:true}).waitFor({timeout:15000});
 const file=await p.evaluate(async()=>(await fetch(document.querySelector('#downloads a[download="blocks.abap"]').href)).text());
 const value=expr=>expr.split('&&').map(part=>part.trim()).map(part=>part==='cl_abap_char_utilities=>newline'?'\n':part.slice(1,-1).replaceAll('``','`')).join('');
 assert.equal(value(/kind = 'paragraph' content =([^]*?) \) TO blocks\./.exec(file)[1]),address);
 assert.deepEqual([...file.matchAll(/^  \( ([^]*?) \)/gm)].map(m=>value(m[1])),['A|B','Quantity','Pump','']);
 // The same logo can be chosen again after it was removed: the browser reports a file only when it is another one.
 const png=Buffer.from('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==','base64');
 await p.setInputFiles('#logo',{name:'logo.png',mimeType:'image/png',buffer:png});await p.locator('#clear').evaluate(e=>e.click());
 assert.equal(await p.locator('#logo').evaluate(e=>e.value),'');
 // A layout file whose blocks lack their texts is refused; the layout on screen stays.
 for(const broken of [{schema:1,blocks:[{kind:'Heading'}],font:'Sans',color:'#165950'},{schema:1,blocks:[{kind:'Table',text:'Item'}],font:'Sans',color:'#165950'},{schema:1,blocks:[],font:'Comic',color:'red'}]){
  await p.setInputFiles('#import',{name:'layout.json',mimeType:'application/json',buffer:Buffer.from(JSON.stringify(broken))});
  await p.getByText('Invalid layout',{exact:true}).waitFor({timeout:5000});
  assert.equal(await p.locator('article').count(),4);
  await p.click('#render');await p.getByText('Files ready',{exact:true}).waitFor({timeout:15000});
 }
 // The same file is read again, and a file dialog that was left without one changes nothing.
 const good={name:'layout.json',mimeType:'application/json',buffer:Buffer.from(JSON.stringify({schema:1,blocks:[{kind:'Heading',text:'Imported'}],font:'Serif',color:'#112233'}))};
 for(let i=0;i<2;i++){
  await p.setInputFiles('#import',good);
  await p.waitForFunction(()=>document.querySelectorAll('article').length===1);
  await p.click('#add');assert.equal(await p.locator('article').count(),2);
 }
 await p.click('#render');await p.getByText('Files ready',{exact:true}).waitFor({timeout:15000});
 await p.locator('#import').dispatchEvent('change');await p.locator('#logo').dispatchEvent('change');
 assert.equal(await p.locator('output').innerText(),'Files ready');
 // "Show if field has a value": 0 is one, a missing or empty field and false are not.
 await p.setInputFiles('#import',{name:'when.json',mimeType:'application/json',buffer:Buffer.from(JSON.stringify({schema:1,blocks:[{kind:'Heading',text:'Always'},...['zero','no','empty','none','missing'].map(when=>({kind:'Paragraph',text:'Shown if '+when,when}))],font:'Sans',color:'#112233'}))});
 await p.fill('#data',JSON.stringify({zero:0,no:false,empty:'',none:null}));
 await p.frameLocator('iframe').getByText('Always').waitFor({timeout:15000});
 await p.click('#render');await p.getByText('Files ready',{exact:true}).waitFor({timeout:15000});
 assert.deepEqual((await p.frameLocator('iframe').locator('body').innerText()).match(/Shown if \w+/g),['Shown if zero']);
 await p.fill('#data','{}');
 // No more blocks than a saved layout is restored with.
 for(let i=await p.locator('article').count();i<80;i++)await p.click('#add');
 await p.click('#add');
 assert.equal(await p.locator('output').innerText(),'A layout has up to 80 blocks');
 assert.equal(await p.locator('article').count(),80);
 if(process.env.BLOCKS)(await import('node:fs')).writeFileSync(process.env.BLOCKS,code);
}finally{console.log(await p.locator('output').innerText());await b.close();server.close()}
