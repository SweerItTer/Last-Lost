/* Original pixel art; edit each eight-pixel row. "." is transparent. */
(function(g){
const bright={o:'#304058',s:'#57708b',l:'#ffe3ac',b:'#a4daca',w:'#fff7db',r:'#ea7775',a:'#f4ba54',d:'#70688e',n:'#879ea1'};
const dim={o:'#151d27',s:'#323d48',l:'#78634f',b:'#51686b',w:'#c1b898',r:'#a85856',a:'#ae7c4e',d:'#4d4559',n:'#384447'};
const art={
floor:['nnnnnnns','nbbbbbbs','nbbbbbbs','nbbbn bbs'.replace(' ',''),'nbbbbbbs','nbbbbbbs','nbbbbbbs','ssssssss'],
wall:['ssssssss','snnnnsnn','snnnnsnn','ssssssss','nnsnnnns','nnsnnnns','ssssssss','oooooooo'],
door:['.oooooo.','.olllso.','.olnnlo.','.olnnlo.','.ollllo.','.olllao.','.ollllo.','oooooooo'],
seam:['ssssssss','snnnnsnn','snnnnsnn','ssssssss','nnsnnnns','nnsnnnns','ssrsssss','oooooooo'],
cabinet:['.oooooo.','oll l llo'.replace(/ /g,''),'ossss sso'.replace(' ',''),'olall alo'.replace(' ',''),'ossss sso'.replace(' ',''),'olall alo'.replace(' ',''),'oooooooo','.o....o.'],
painting:['........','.oooooo.','.olwwlo.','.olbalo.','.obrbro.','.ollllo.','.oooooo.','........'],
safe:['.oooooo.','osnnnnso','onssnsno','onsana no'.replace(' ',''),'onssnsno','osnnnnso','oooooooo','.o....o.'],
terminal:['.ooooo..','osbbbo..','obwbbo..','obb bbo..'.replace(' ',''),'.ooooo..','...s....','.osnso..','ooooooo.'],
arrow:['...w....','...ww...','...wa w..'.replace(' ',''),'wwwwaaw.','waaaaaw.','wwwwaw..','...ww...','...w....'],
key:['.oo.....','ollo....','olwo....','.oloooo.','..ollllo','...oooao','......o.','........'],
crate:['.oooooo.','olaaaalo','oaloaalo','oal loao'.replace(' ',''),'oaloaalo','olaaaalo','oooooooo','........'],
whale:['......o.','.....obo','..oooobo','.obbbbo.','obwbbbbo','obwbbbo.','.owwwo..','..ooo...'],
dragon:['.o..o...','ob oob o..'.replace(/ /g,''),'.obbbbo.','obwbbbo.','obbbbao.','.oobbo..','.obbooo.','..oo....'],
lady:['..ooo...','.ordro..','orrrrro.','.owowo..','..owo...','.odddo..','odwwddo.','.oo.oo..']
};
const tidy={'floor':{3:'nbbbnbbs'},cabinet:{1:'ollllllo',2:'osssssso',3:'olallalo',4:'osssssso',5:'olallalo'},safe:{3:'onsanano'},terminal:{3:'obbbbo..'},arrow:{2:'...waw..'},crate:{3:'oalllaao'},dragon:{1:'oboobo..'}};
for(const [id,rows] of Object.entries(tidy)) for(const [i,row] of Object.entries(rows)) art[id][i]=row;
function draw(ctx,id,x,y,w,h=w,dark=false){
 const rows=art[id];if(!rows)return false;const p=dark?dim:bright;
 for(let r=0;r<8;r++) for(let c=0;c<8;c++){const color=p[rows[r][c]];if(!color)continue;
 const i=Math.floor(c*w/8),j=Math.floor(r*h/8);
 ctx.fillStyle=color;ctx.fillRect(x+i,y+j,Math.floor((c+1)*w/8)-i,Math.floor((r+1)*h/8)-j);
 }return true;
}
g.PixelKit={draw,art,bright,dim};
})(globalThis);
