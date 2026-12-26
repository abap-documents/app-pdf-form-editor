import {render} from './layout.js';
const $=id=>document.getElementById(id);
const status=t=>document.querySelector('output').textContent=t;
const run=fn=>async()=>{try{await fn()}catch(e){status(e.message)}};
const project=JSON.parse(sessionStorage.getItem('adoc.design.input')||'null');
const linked=project?.expires>Date.now()&&location.search.includes('studio');
$('return').hidden=!linked;
$('data').value=JSON.stringify(linked?project.data:{number:'INV-42',buyer:'Example AG',items:[{name:'Pump',qty:2},{name:'Valve',qty:3}],terms:'Due within 30 days'},null,2);
let blocks=[{kind:'Heading',text:'Document {number}'},{kind:'Paragraph',text:'Prepared for {buyer}'},{kind:'Table',text:'Item|Quantity',fields:'name|qty',list:'items'},{kind:'Paragraph',text:'{terms}',when:'terms'}];
// what restore takes: a layout with more could be saved and never opened again
const limit=80;
let logo='',version=0,urls=[],drag;
if(linked){$('color').value=project.color;if(project.logo?.startsWith('data:image/png;'))logo=project.logo}
function model(){
 const data=JSON.parse($('data').value);
 const field=(obj,k)=>{if(!Object.hasOwn(obj,k))throw Error('Missing field '+k);return String(obj[k]??'')};
 const result=[];let page=false;
 for(const b of blocks){
  // the number 0 is a value: only a missing or empty field and false hide the block
  if(b.when&&(!Object.hasOwn(data,b.when)||[null,'',false].includes(data[b.when])))continue;
  if(b.kind==='Page break'){page=true;continue}
  const fill=text=>text.replace(/\{(\w+)\}/g,(_,k)=>field(data,k));
  if(b.kind==='Table'){
   // the labels are cut before a value comes in: it may have a | of its own
   const rows=data[b.list];if(!Array.isArray(rows)||rows.length>300)throw Error('Choose an array of up to 300 rows');
   result.push({kind:'header',cells:b.text.split('|').map(fill),page_break:page});
   for(const row of rows)result.push({kind:'row',cells:b.fields.split('|').map(k=>field(row,k.trim()))});
  }else result.push({kind:b.kind.toLowerCase(),content:fill(b.text),page_break:page});
  page=false;
 }
 return result;
}
const snapshot=()=>JSON.stringify({schema:1,blocks,color:$('color').value,font:$('font').value,logo},null,2);
function restore(raw){
 const x=JSON.parse(raw);
 const text=v=>typeof v==='string',optional=v=>v==null||text(v);
 // every block needs the texts its kind is drawn from: a block without them fails at each refresh
 if(!x||x.schema!==1||!Array.isArray(x.blocks)||x.blocks.length>limit||
  x.blocks.some(b=>!b||!['Heading','Table','Paragraph','Page break'].includes(b.kind)||!optional(b.when)||
   (b.kind==='Page break'?!optional(b.text):!text(b.text))||(b.kind==='Table'&&(!text(b.list)||!text(b.fields))))||
  !['Sans','Serif'].includes(x.font)||!/^#[0-9a-f]{6}$/i.test(x.color)||!optional(x.logo)||
  (x.logo&&!/^data:[^,]*;base64,[A-Za-z0-9+/]+=*$/.test(x.logo)))throw Error('Invalid layout');
 blocks=x.blocks;logo=x.logo||'';$('font').value=x.font;$('color').value=x.color;list();
}
function list(){
 $('blocks').replaceChildren();
 blocks.forEach((b,i)=>{
  const el=document.createElement('article');el.draggable=true;
  const title=document.createElement('strong');title.textContent=b.kind+' ';el.append(title);
  function move(from,to){if(to<0||to>=blocks.length||!Number.isInteger(from))return;blocks.splice(to,0,blocks.splice(from,1)[0]);list()}
  el.ondragstart=()=>drag=i;el.ondragover=e=>e.preventDefault();el.ondrop=e=>{e.preventDefault();move(drag,i);drag=null};
  for(const [label,fn] of [['↑',()=>move(i,i-1)],['↓',()=>move(i,i+1)],['Remove',()=>{blocks.splice(i,1);list()}]]){
   const button=document.createElement('button');button.textContent=label;button.setAttribute('aria-label',label+' '+b.kind+' '+(i+1));button.onclick=fn;el.append(button);
  }
  function input(k,label){
   const node=document.createElement('label'),field=document.createElement(k==='text'?'textarea':'input');
   node.textContent=label;field.value=b[k]||'';field.oninput=()=>{b[k]=field.value;refresh()};node.append(field);el.append(node);
  }
  if(b.kind!=='Page break')input('text',b.kind==='Table'?'Column labels':'Text');
  if(b.kind==='Table'){input('list','Array');input('fields','Row fields')}
  input('when','Show if field has a value ');$('blocks').append(el);
 });
 refresh();
}
function refresh(){
 version++;urls.forEach(URL.revokeObjectURL);urls=[];$('downloads').replaceChildren();status('');
 clearTimeout(refresh.timer);refresh.timer=setTimeout(run(()=>generate(false)),260);
}
function download(name,data){
 const a=document.createElement('a');a.textContent=name;a.download=name;
 a.href=URL.createObjectURL(new Blob([data]));urls.push(a.href);$('downloads').append(a);
}
async function generate(exporting,back=false){
 const id=version,items=model();
 const files=await render(items,{color:$('color').value.slice(1),serif:$('font').value==='Serif',logo:logo?Uint8Array.from(atob(logo.split(',')[1]),c=>c.charCodeAt(0)):undefined});
 if(id!==version)return;
 document.querySelector('iframe').srcdoc=new TextDecoder().decode(files.html);
 if(!exporting)return;
 $('downloads').replaceChildren();
 for(const [ext,data] of Object.entries(files))download('document.'+ext,data);
 download('layout.json',snapshot());
 // ABAP takes no source line over 255 characters: a text goes into pieces of 100
 // joined with &&, as string literals so that a blank at the end of a piece stays;
 // a literal holds no line break, so that is a constant between two of them,
 // and every cell of a row gets its own line.
 const quote=s=>{
  const parts=[];
  s.split(/\r\n|\r|\n/).forEach((text,line)=>{
   if(line)parts.push('cl_abap_char_utilities=>newline');
   // a character of two units, as some of CJK are, stays in one piece
   for(let i=0,end;i<text.length;i=end){
    end=i+100;if(/[\uD800-\uDBFF]/.test(text[end-1]))end--;
    parts.push('`'+text.slice(i,end).replaceAll('`','``')+'`');
   }
  });
  if(!parts.length)parts.push('``');
  return parts.join(' &&\n  ');
 };
 const code=['DATA blocks TYPE zabapdoc_cl_adoc_layout=>ty_blocks.',...items.map(b=>"APPEND VALUE #( kind = '"+b.kind+"'"+(b.page_break?' page_break = abap_true':'')+(b.cells?' cells = VALUE #('+b.cells.map(s=>'\n  ( '+quote(s)+' )').join('')+' )':' content =\n  '+quote(b.content))+' ) TO blocks.'),'DATA(valid) = zabapdoc_cl_adoc_layout=>valid( blocks ).'];
 download('blocks.abap',code.join('\n'));status('Files ready');
 if(back){
  if(!linked||project.expires<Date.now())throw Error('Studio session expired');
  const db=await new Promise((ok,fail)=>{const r=indexedDB.open('adoc.designer',1);r.onupgradeneeded=()=>r.result.createObjectStore('files');r.onsuccess=()=>ok(r.result);r.onerror=()=>fail(r.error)});
  await new Promise((ok,fail)=>{const tx=db.transaction('files','readwrite');tx.objectStore('files').put(new File([files.pdf],'design.pdf'),project.id);tx.oncomplete=ok;tx.onabort=()=>fail(tx.error)});
  db.close();location.assign('/app-document-studio/projects.html?design='+encodeURIComponent(project.id));
 }
}
$('add').onclick=run(()=>{if(blocks.length>=limit)throw Error('A layout has up to '+limit+' blocks');blocks.push({kind:$('type').value,text:'New block',list:'items',fields:'name'});list()});
$('logo').onchange=run(async()=>{const f=$('logo').files[0];if(!f)return;if(f.size>300000)throw Error('PNG up to 300 KB');const reader=new FileReader();reader.onload=()=>{logo=reader.result;refresh()};reader.readAsDataURL(f)});
$('clear').onclick=()=>{logo='';$('logo').value='';refresh()};
$('save').onclick=run(()=>{localStorage.setItem('adoc.layout',snapshot());status('Saved locally')});
$('load').onclick=run(()=>{const raw=localStorage.getItem('adoc.layout');if(!raw)throw Error('No layout saved in this browser');restore(raw)});
$('import').onchange=run(async()=>{
 const file=$('import').files[0];if(!file)return;
 // the same file, corrected, is a change again
 try{if(file.size>600000)throw Error('File too large');restore(await file.text())}finally{$('import').value=''}
});
for(const k of ['data','font','color'])$(k).oninput=refresh;
$('render').onclick=run(()=>generate(true));$('return').onclick=run(()=>generate(true,true));list();
