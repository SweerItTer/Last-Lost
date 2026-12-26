"""Run from workspace with Pillow. Each coordinate is one painted pixel."""
import sys
sys.path.insert(0,'work/lib')
from PIL import Image, ImageDraw
from pathlib import Path
out=Path(__file__).resolve().parents[1]/'Relay'/'pixels'
ink='633c4a'; dark='875253'; wood='bd785b'; top='e7ac79'; hi='ffdfa1'; paper='fff2ce'; teal='558588'; mint='9cc7b1'; pink='e5716e'; red='af4859'
def start(w,h):
 global im,d
 im=Image.new('RGBA',(w,h));d=ImageDraw.Draw(im)
def b(x,y,w,h,c,o=None,r=0):
 d.rounded_rectangle([x,y,x+w-1,y+h-1],r,'#'+c,'#'+o if o else None)
def l(a,c):d.line(a,'#'+c)
def p(a,c):d.polygon(a,'#'+c)
def save(n):im.save(out/(n+'.png'))
start(80,40)
for i in range(4):
 y=i*10
 b(0,y,80,10,['d28d76','d89479','da957c','d59277'][i]);b(0,y,80,1,'bc7769');b(0,y+1,80,1,'e2a184');b([3,43,15,59][i],y,1,10,'bf7b6a')
save('floor')
start(32,64);b(0,0,32,64,'ffdab2');b(0,0,32,3,'edb494');b(0,43,32,21,'dd9378')
for x in range(0,32,8): b(x,44,1,20,'c47868')
for y,c,h in [(42,ink,1),(43,hi,1),(44,wood,2),(60,dark,4),(60,wood,1)]:b(0,y,32,h,c)
save('wall')
start(70,54);b(5,4,60,46,dark,ink);b(7,5,56,42,paper);b(9,7,52,38,'98ccd0')
for x,y in [(12,15),(41,22),(27,12)]:
 b(x,y,15,3,paper,None,2);b(x+4,y-2,7,3,paper,None,1)
for i,x in enumerate(range(9,59,6)):b(x,36-(i%3)*3,8,10,'81ad94',None,4)
b(9,25,52,2,paper);b(33,5,3,41,paper);b(3,46,64,4,wood,ink);b(4,46,62,1,hi)
for flip in [0,1]:
 p([(3,4),(16,4),(14,18),(9,31),(14,49),(1,51),(4,31)],teal);p([(4,5),(14,5),(8,30),(10,48),(3,49)],mint);l([(7,6),(6,28)],'d4ebbf');b(3,31,8,3,hi,dark)
 im=im.transpose(Image.Transpose.FLIP_LEFT_RIGHT);d=ImageDraw.Draw(im)
b(0,2,70,2,dark);save('window')
def table():
 for x in [4,53]:b(x,24,6,23,wood,ink);b(x+1,28,1,16,top)
 b(3,24,57,11,wood,ink);b(6,26,26,8,top,dark);b(16,28,6,3,hi,dark)
 b(0,9,63,18,wood,ink,2);b(1,10,61,13,top);b(1,23,61,1,hi)
def letter(x,y):
 b(x,y,18,11,paper,dark);l([(x+1,y+1),(x+9,y+7),(x+16,y+1)],wood);b(x+8,y+5,4,4,red,None,2)
start(63,48);table();letter(23,11);b(7,13,10,4,dark,ink,2);b(11,2,2,13,dark);p([(8,0),(15,0),(20,8),(3,8)],red);b(5,7,13,2,hi);b(47,11,10,9,red,ink);b(47,13,9,2,paper);save('mail')
start(63,48);table();b(21,8,21,7,dark,ink);b(15,0,33,17,'d0ac91',ink,2);b(16,1,29,14,paper,None,2);b(18,2,25,12,'344253',dark,2);b(21,5,8,1,mint);b(21,8,13,1,teal);b(35,8,2,2,mint);b(16,17,30,6,paper,dark)
for x in range(18,44,3):b(x,19,2,1,wood)
b(25,21,11,1,wood);b(49,16,5,6,paper,dark,2);save('pc')
start(64,50);b(1,3,62,44,wood,ink,4);b(2,4,60,37,top,dark,3);b(5,7,54,30,'f1bd8d',None,2)
for i in range(3):b(6+i,9-i,30,26,paper,dark);b(11,11,4,4,red)
for i in range(4): b(14,17+i*3,17-i,1,wood)
b(42,8,13,12,teal,ink,2);b(44,9,9,5,mint);b(43,18,11,3,red);save('draft')
start(52,55);b(4,14,44,40,'c3b9a3',ink,2);b(5,21,42,27,paper);b(7,25,37,9,ink);b(10,29,29,7,'f5dcae',dark);b(8,39,36,8,'cab79f',dark);b(20,40,12,2,ink);b(1,9,50,14,'e8d5b6',ink);b(3,11,32,6,teal);b(38,13,6,5,mint,ink);p([(3,10),(6,0),(46,0),(49,10)],ink);b(7,1,38,7,paper);save('copy')
start(43,68);b(0,0,43,68,teal,ink,2);b(1,1,41,6,mint)
for i in range(3):
 y=7+19*i;b(2,y,39,18,'83aaa1',ink);b(15,y+3,13,5,paper,dark);b(16,y+10,11,3,ink);b(17,y+10,9,1,hi)
save('cabinet')
start(51,55);b(0,0,51,55,'454356',ink,3);b(2,1,47,6,'8e8190');b(4,10,43,41,'737081',ink,3);b(9,17,22,22,'373b53',ink,11);b(11,19,18,18,top,dark,9);b(14,22,12,12,'555166',ink,6);b(19,20,2,6,hi);b(36,22,5,16,hi,dark,2);save('safe')
start(34,42);b(1,12,32,30,'585164',ink,3);b(5,22,24,16,ink);b(0,9,34,11,'988394',ink);b(3,12,27,3,ink);b(8,0,17,14,paper,dark)
for i in range(5):b(8+i*4,22,2,9+i%3*2,'e3bd9b')
save('shred')
start(44,32);b(1,1,42,31,wood,ink);b(2,2,40,10,top);b(2,12,40,1,ink);b(18,2,7,17,hi);b(6,20,8,7,paper,dark);save('box')
start(35,46);b(8,29,20,16,red,ink,3);b(5,27,26,6,top,dark)
for x,y in [(3,9),(22,10),(12,0),(0,18),(24,21)]:
 l([(17,29),(x+5,y+5)],teal);b(x,y,11,12,teal,None,5);b(x+1,y,8,8,'97b569',None,4)
save('pot')
start(64,47);table();b(7,0,45,20,dark,ink,3);b(9,2,41,15,top,ink,2);b(11,4,20,10,paper,ink);l([(20,12),(23,6)],red)
for x in [34,42]:b(x,7,7,7,ink,None,3);b(x+2,8,2,3,hi)
b(53,0,2,20,ink);save('radio')
start(32,32);b(2,27,28,5,dark,ink);b(1,0,30,30,wood,ink,15);b(4,3,24,24,paper,dark,12);l([(16,6),(16,15),(23,16)],ink);save('clock')
start(68,86);b(1,1,66,85,wood,ink,4);b(3,3,62,76,'e3b592',None,4);b(4,10,60,67,paper,dark,4);b(13,12,41,17,'e7bba0',None,5);b(13,11,41,15,'fff8db',None,5);b(3,31,62,48,red,ink,4);b(4,32,59,40,pink,None,4);b(3,31,62,8,'ffb391',dark,2)
for x in [12,51]:b(x,40,2,33,'ef9381')
save('bed')
start(87,53);b(3,4,81,48,red,ink,7);b(5,2,77,31,pink,ink,7);b(10,3,65,2,'ffab92')
for x in [10,43]:b(x,26,34,17,'f38679',red,4);b(x+2,27,30,2,'ffae8e')
for x in [1,74]:b(x,18,12,30,red,ink,5);b(x+1,19,10,24,pink,None,5)
save('sofa')
start(23,54);b(1,1,22,53,ink);b(3,4,17,48,wood);b(5,6,13,39,top,dark);b(5,28,5,4,hi,ink);save('door')

# Layered closing scene. Compose the skyline, sash, lamp and character in Godot.
start(320,200)
for y in range(200):
 f=min(1,y/113)
 c=[int(a+(z-a)*f) for a,z in zip((94,103,158),(255,192,148))]
 d.line((0,y,319,y),tuple(c))
d.ellipse((208,62,251,105),'#fff3c5')
for x,y,w in [(172,47,29),(89,65,42),(219,40,22),(221,82,58),(102,87,35),(293,73,18)]:
 b(x,y,w,2,'ffdbb0');b(x+5,y-2,w//2,3,'ffdbb0')
for x in range(0,320,13):
 y=85+(x*17%26)
 b(x,y,15,56,'a67988')
 b(x+4,y-3,7,4,'a67988')
for x in range(0,320,21):
 y=98+(x*17%29)
 b(x,y,22,56,'664e6d')
 b(x+1,y-1,22,1,'ce8f85')
 for k in range(3):
  for j in range(3):b(x+2+k*6,y+4+6*j,3,3,'efb587' if (x+j+k)%5==0 else '443955')
for x in [22,140,270]:
 b(x,0,6,153,'382d44');b(x+6,0,1,155,'db9782')
b(0,54,320,4,'54394d');b(0,58,320,1,'f2ad8a')
b(0,144,320,56,'30293b');b(0,142,320,3,'ffcc96')
p([(0,0),(87,0),(57,83),(74,158),(0,174)],'393448')
p([(320,0),(264,0),(297,95),(276,158),(320,170)],'48344b')
for x in [18,33,55,71]:l([(x,0),(x-18,87),(x-8,152)],'564058')
b(0,157,320,43,'493047');b(0,158,320,2,'865257')
letter(240,170);save('dawn')
start(46,42)
b(0,19,46,22,wood,ink,2)
b(1,20,44,7,top)
for x,c in [(8,paper),(26,mint)]:
 b(x+7,11,7,8,c,ink,3);b(x,9,10,13,c,ink,3);b(x+1,10,8,3,dark)
 l([(x+4,7),(x+6,4),(x+4,0)],paper)
save('tea')
start(48,32);b(0,3,48,28,teal,ink,3);b(1,4,46,10,mint);b(6,6,25,17,'434052',ink)
for x in [13,23]:b(x,10,6,6,paper,None,3);b(x+2,12,2,2,ink)
b(33,6,11,15,ink,None,2)
for x in range(6,43,6):b(x,24,5,4,paper if x>6 else pink,ink)
save('tape')


start(40,40)
b(0,0,40,40,'a2a2a3')
for x,y,c in [(1,1,'d4c4ad'),(21,1,'c6bcae'),(1,21,'c6bcae'),(21,21,'d4c4ad')]:
 b(x,y,19,19,c);b(x,y,18,1,'ecd9bb')
save('stone')
start(50,56);b(1,5,48,49,wood,ink,3);b(4,7,42,44,top,dark);b(6,9,38,7,red)
for y in (19,26,33,40):
 for x in range(8,43,6):b(x,y,4,4,paper)
b(26,33,4,4,red)
for x in (9,37):b(x,2,4,10,ink,None,2)
save('calendar')
start(42,50);b(1,1,40,47,teal,ink,4);b(3,2,36,7,mint)
for i in range(3):
 y=11+11*i;b(4,y,34,9,'37405a',ink);b(7,y+2,15,2,teal);b(31,y+3,3,3,[hi,mint,pink][i])
save('server')
start(52,80);b(4,0,44,80,wood,ink,2);b(6,2,40,69,'664452')
for i in [2,24,46]:
 b(7,i,38,3,top);b(8,i+3,9,18,teal,ink);b(18,i+4,9,17,red,ink);b(27,i+3,10,18,wood,ink);b(11,i+6,3,6,paper);b(21,i+7,3,6,paper)
b(2,67,48,7,top,ink);save('shelf')
start(56,60);b(1,0,54,59,teal,ink,5);b(4,2,48,13,mint);b(7,15,42,32,'d7ad88',ink);b(10,18,36,21,paper,dark)
for i in range(3):b(15,21+4*i,22-i*5,1,wood)
b(9,43,38,4,ink);b(42,6,6,5,pink,ink);save('ticket')
start(40,50);b(3,4,32,44,top,ink,3);b(4,5,30,9,hi);b(5,15,28,29,wood)
for i in [0,1,2]:
 b(8,17+9*i,23,7,red if i==1 else teal,ink)
 b(16,18+9*i,6,3,paper)
save('small')

