"""Relay. Editable original pixel art, 48x64 cells. Run with Pillow."""
import sys,json
from pathlib import Path
OUT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(OUT.parent/'work/lib'))
from PIL import Image, ImageDraw
ink='#33293f'; skin='#ffdcbe'; cream='#fff2db'; blush='#e88779'; rose='#cd4558'; gold='#ffce60'
palettes=[
  ('#428bbd','#294c85','#93dcee','#263c66','#55cbe3'),
  ('#f3ad60','#bb6343','#ffe49b','#763354','#e75961'),
  ('#39616c','#273850','#66aa9d','#3b3559','#46e4bc'),
  ('#bc729e','#6f4a84','#f9ccdb','#533c6c','#fc976a')]
def cell(kind,row,act,f):
 hair,shade,hi,coat,trim=palettes[kind]
 im=Image.new('RGBA',(48,64)); d=ImageDraw.Draw(im)
 def r(x,y,w,h,c,o=None,k=0):
  d.rounded_rectangle((x,y,x+w-1,y+h-1),radius=k,fill=c,outline=o)
 def p(c,*pts,o=None):
  d.polygon(pts,fill=c,outline=o)
 side=row>1; back=row==1
 step=[0,1,0,-1][f] if act else 0
 lift=abs(step)*act
 b=-lift+int(act==0 and f==2)
 wave=[0,1,0,-1][f]
 for k in [-1,1]:
  x=20+(step*k*(3+act*2) if side else k*5)
  y=49-lift+min(0,k*step*(3+act))
  r(x,y,8,12,ink,None,2); r(x+1,y+1,6,7,cream)
  r(x+(1 if side else 0),y+7,9,6,coat,ink,2)
  r(x+2,y+8,4,1,trim)
 if kind==2 or (kind in (0,3) and side):
  # curved tail rises behind hem
  tip=37+wave*2
  p(shade,(23,49),(12,54),(6,51),(4,tip),(9,tip+4),(10,46),(21,44),o=ink)
  p(trim,(6,tip),(2,tip-2),(1,tip-7),(6,tip-5),(9,tip-10),(11,tip-3),(8,tip+3),o=ink)
  r(7,44,2,4,hi)
 if kind==1:
  for x in (7,32):
   for j in range(3):
    a=x+wave*j
    r(a,28+j*6+b,10,10,shade,ink,4)
    r(a+1,29+j*6+b,8,5,hair,None,2)
    r(a+2,30+j*6+b,5,2,hi)
 for k in (-1,1):
  x=20+(k*11 if not side else -step*k*5)
  y=37+b+k*step*2
  r(x,y,8,11,cream,ink,3)
  r(x+1,y+7,6,3,trim)
  r(x+1,y+10,6,5,skin,ink,2)
 w=11 if side else 14
 p(coat,(16,32+b),(31,32+b),(33,43+b),(23+w,51+b),(29,54+b),(18,54+b),(24-w,51+b),(15,43+b),o=ink)
 for a in range(24-w+2,23+w,5):
  r(a,49+b,3,3,cream if kind==1 else trim)
 r(16,43+b,16,3,trim,ink)
 if not back:
  x=23+side*6
  p(cream,(x-7,35+b),(x+5,35+b),(x,43+b))
  for k in [-1,1]:
   p(rose,(x,39+b),(x+5*k,36+b),(x+5*k,42+b),o=ink)
  r(x-1,38+b,3,3,gold)
 if side:
  x=18-step*6
  r(x,37+b,8,11,coat,ink,3);r(x+1,45+b,6,2,trim);r(x+1,47+b,6,5,skin,ink,2)
 # hair, face
 t=8+b
 r(7,t,34,30,shade,ink,12)
 r(8,t+1,32,23,hair,None,11)
 r(14,t+3,13,3,hi,None,1);r(11,t+6,5,2,hi)
 if not back:
  a=12+side*6
  r(a,t+10,25-side*2,19,skin,ink,7)
  r(a+5,t+26,13,2,'#f4b293')
  for x in ([33] if side else [16,29]):
   if not act and f==3: r(x,t+19,5,2,ink)
   else:
    r(x-1,t+15,6,2,ink);r(x,t+16,5,7,ink,None,1)
    r(x+1,t+20,3,2,trim);r(x+1,t+16,2,2,cream)
   r(x-1,t+23,4,1,blush)
  r(36 if side else 23,t+24,3,1,shade)
  x=side*4
  p(hair,(10+x,t+9),(34+x,t+9),(36+x,t+14),(29+x,t+12),(30+x,t+15),(23+x,t+11),(17+x,t+16),(18+x,t+12),(11+x,t+17))
  r(10+x,t+12,4,13,shade,None,2);r(10+x,t+12,3,9,hair)
  if side:r(12,t+21,4,5,gold,ink,2)
 else:
  for x in range(13,36,6):r(x,t+19,3,7,hair,None,1)
 if kind in (0,3):
  # whale hood and water spout
  r(6,t-1,36,15,hair,ink,7)
  r(9,t+9,30,5,cream,ink,2)
  r(11,t+10,26,2,cream)
  if not back:
   for x in ([32] if side else [12,33]):r(x,t+5,3,4,ink,None,1);r(x,t+5,1,1,cream)
  p(hi,(22,t),(17,t-4),(20,t-5),(24,t-3),(27,t-6),(31,t-4),(26,t-1),o=ink)
  r(13,t+2,7,2,hi)
  for x in ([5] if side else [3,38]):r(x,t+14+wave,7,11,hair,ink,3)
 elif kind==1:
  r(11,t+2,25,3,rose,ink,1)
  for k in (-1,1):
   p(rose,(15,t+4),(15+k*8,t-3),(15+k*9,t+6),(15,t+7),o=ink)
  r(12,t+2,6,6,gold,ink,2)
  if back:r(17,t+18,14,8,rose,ink,2)
 else:
  for k in (-1,1):
   x=24+12*k
   p(gold,(x-4*k,t+6),(x+2*k,t+10),(x+6*k,t+4),(x+5*k,t-6),(x+2*k,t+1),o=ink)
   r(x+1*k,t+3,3,2,'#f79450')
   p(trim,(x,t+14),(x+10*k,t+10),(x+4*k,t+20),(x,t+20),o=ink)
   r(x,t+19,3,5,gold,ink)
  r(23+side*6,t+6,4,5,trim,ink,2)
 if act==2:
  for x,y in [(1,51),(10,58)]:
   r(x,y+wave,5,1,trim);r(x+2,y+wave-2,1,5,cream)
 return im.transpose(Image.Transpose.FLIP_LEFT_RIGHT) if row==3 else im
meta=dict(version=1,width=48,height=64,anchor=[24,62],directions=['down','up','right','left'],actions=['idle','walk','sprint'],fps=[4,8,12],frames=4)
for i,name in enumerate(['whale','lady','dragon','example']):
 sheet=Image.new('RGBA',(192,768))
 for a in range(3):
  for j in range(4):
   for f in range(4):sheet.alpha_composite(cell(i,j,a,f),(48*f,64*(j+a*4)))
 sheet.save(OUT/'Relay'/'actors'/(name+'.png') if i<3 else OUT/'skins/example/sheet.png')
(OUT/'skins/example/manifest.json').write_text(json.dumps(dict(meta,name='晚霞鲸'),ensure_ascii=False,indent=2),encoding='utf-8')
Image.new('RGBA',(192,768)).save(OUT/'skins/blank.png')
