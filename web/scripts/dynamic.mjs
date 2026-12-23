import {layout} from './layout-source.mjs';
import fs from 'node:fs';
import {execFileSync} from 'node:child_process';
fs.cpSync('dynamic','build',{recursive:true});
fs.cpSync(layout+'/fonts','build/fonts',{recursive:true});
execFileSync(layout+'/node_modules/.bin/esbuild',[layout+'/layout.mjs','--bundle','--format=esm','--outfile=build/layout.js','--minify'],{stdio:'inherit'});
const licenses=[layout,...fs.readdirSync(layout+'/node_modules').filter(n=>!n.startsWith('.')).map(n=>layout+'/node_modules/'+n)];
fs.writeFileSync('build/layout-notices.txt',licenses.flatMap(dir=>fs.readdirSync(dir).filter(n=>/^license/i.test(n)).map(n=>dir.split('/').pop()+'\n'+fs.readFileSync(dir+'/'+n,'utf8'))).join('\n'));
