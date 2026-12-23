// Original cloth pattern. Run from the project root with Node.
import { deflateSync } from 'node:zlib';
import { writeFileSync } from 'node:fs';
import { crc32 } from 'node:zlib';
const size=1024;
function word(n){ const b=Buffer.alloc(4); b.writeUInt32BE(n); return b; }
function chunk(name,data){
    const body=Buffer.concat([Buffer.from(name),data]);
    return Buffer.concat([word(data.length),body,word(crc32(body))]);
}
for (const [name,rgb] of [['jade',[26,105,94]],['indigo',[49,72,116]],['wine',[109,48,64]]]){
    let seed=7461;
    function random(){ seed=(Math.imul(seed,1664525)+1013904223)>>>0; return seed/4294967296; }
    const raw=Buffer.alloc(size*(1+3*size));
    let pos=0;
    for(let y=0;y<size;y++){
        raw[pos++]=0;
        for(let x=0;x<size;x++){
            const a=Math.min(x,size-1-x), b=Math.min(y,size-1-y);
            const d=Math.min(a,b);
            const light=1.11-0.25*((a-512)**2+(b-512)**2)/262144-0.32*Math.exp(-d/16);
            const fiber=9*(random()+random()-1)+1.6*Math.sin(2.1*(x+y))+1.2*Math.sin(1.4*(x-y));
            const stitch=d===18 || d===21 || (d===26 && Math.max(a,b)<78);
            const diamond=Math.abs(a-44)+Math.abs(b-44);
            const gold=stitch ? .48 : diamond===15 || diamond===10 || diamond<=3 ? .77 : 0;
            for(let c=0;c<3;c++)
                raw[pos++]=Math.max(0,Math.round(rgb[c]*light*(1-gold)+gold*[232,190,111][c]+fiber));
        }
    }
    writeFileSync('bin/Data/Textures/felt_'+name+'.png',Buffer.concat([
        Buffer.from('89504e470d0a1a0a','hex'),
        chunk('IHDR',Buffer.concat([word(size),word(size),Buffer.from([8,2,0,0,0])])),
        chunk('IDAT',deflateSync(raw)),chunk('IEND',Buffer.alloc(0))
    ]));
}
