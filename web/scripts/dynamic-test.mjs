import {chromium} from 'playwright';
import {serve} from './serve.mjs';
import assert from 'node:assert/strict';
const server=await serve(0),b=await chromium.launch(),p=await b.newPage();
try{
 await p.goto('http://127.0.0.1:'+server.address().port+'/app-pdf-form-editor/dynamic.html');
 await p.locator('details:has(#data) summary').click();
 await p.fill('#data',JSON.stringify({number:'ABC',buyer:'Łódź 東京',items:[{name:'Pump',qty:3}]}));
 await p.click('#render');
 await p.waitForSelector('#downloads a',{timeout:15000});
 assert.equal(await p.locator('#downloads a').count(),5);
 assert.match(await p.frameLocator('iframe').locator('body').innerText(),/Łódź 東京/);
 await p.locator('details:has(#save) summary').click();await p.click('#save');await p.click('#add');await p.click('#load');
 assert.equal(await p.locator('article').count(),4);
}finally{console.log(await p.locator('output').innerText());await b.close();server.close()}
