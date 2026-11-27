import {cp,mkdir,rm} from 'node:fs/promises';
await rm('dist',{recursive:true,force:true});
await cp('site','dist',{recursive:true});
await mkdir('dist/vendor/core',{recursive:true});
await cp('node_modules/@ffmpeg/ffmpeg/dist/esm','dist/vendor/ffmpeg',{recursive:true});
for(const f of ['ffmpeg-core.js','ffmpeg-core.wasm']) await cp('node_modules/@ffmpeg/core/dist/esm/'+f,'dist/vendor/core/'+f);
for(const p of ['ffmpeg','core']) {try {await cp('node_modules/@ffmpeg/'+p+'/LICENSE','dist/vendor/'+p+'/LICENSE');} catch {}}
console.log('Build selesai: dist');
