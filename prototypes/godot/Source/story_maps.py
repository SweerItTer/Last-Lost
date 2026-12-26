"""Regenerate the two developer maps with Python 3. No external libraries."""
from xml.sax.saxutils import escape
from pathlib import Path
import re
DOC = Path(__file__).resolve().parent.parent/'docs'
chapters = [
 ['A1','A2','A3+A4','A5'],
 ['B1','B2','B3','B4a/B4b','B5','B6'],
 ['C1','C2+C3','C4','C5a/C5b','C6'],
 ['D1','D2','D3+D4','D5','D6'],
 ['E1','E2','E3a/E3b','E4','E5','E6'],
 ['F1','F2+F3','F4','F5a/F5b','F6']]
optional=dict(zip(['A2','B5','C6','D6','E5'],['O1','O2','O3','O4','O5']))
def start(width,height,night=False):
 global out,fg,muted,bg,face,accent,edge,mark,alt
 if night:
  fg,muted,bg,face,accent,edge,mark,alt='#f1f2ee','#a1b4bd','#121d27','#1c303f','#8ee1ce','#668092','#ffa880','#e9b2d7'
 else:
  fg,muted,bg,face,accent,edge,mark,alt='#182f38','#4f6570','#f6f5ef','#ffffff','#11685e','#839994','#b04a25','#805280'
 out=[f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" width="{width}" height="{height}" font-family="Microsoft YaHei, Noto Sans CJK SC, sans-serif"><defs>']
 for i,c in enumerate([edge,mark,accent,alt]):
  out.append(f'<marker id="t{i}" markerWidth="6" markerHeight="6" orient="auto" refX="5" refY="3"><path d="M0 0L6 3L0 6Z" fill="{c}"/></marker>')
 out.append('</defs>')
 box(0,0,width,height,bg)
def box(x,y,w,h,color,border='none',r=0):
 out.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{color}" stroke="{border}" stroke-width="1.5"/>')
def line(d,color=None,arrow=True,dash=False):
 color=color or edge
 m=' marker-end="url(#t%d)"'%[edge,mark,accent,alt].index(color) if arrow else ''
 out.append(f'<path d="M{d}" stroke="{color}" fill="none" stroke-width="2.5" stroke-linejoin="round" stroke-dasharray="{"7 7" if dash else "none"}"{m}/>')
def text(x,y,s,size=20,col=None,bold=False,anchor='start'):
 out.append(f'<text x="{x}" y="{y}" fill="{col or fg}" font-size="{size}" font-weight="{700 if bold else 400}" text-anchor="{anchor}">{escape(str(s))}</text>')
def save(name,mermaid):
 (DOC/(name+'.svg')).write_text('\n'.join(out+['</svg>']),encoding='utf-8')
 (DOC/(name+'.mmd')).write_text('\n'.join(['flowchart TD']+mermaid+[
 'classDef main fill:#e3f5ee,color:#13463d,stroke:#529887',
 'classDef choice fill:#ffecdf,color:#8b321b,stroke:#b04a25',
 'classDef optional fill:#f4e6f4,color:#532653,stroke:#805280',
 'classDef dark fill:#1c303f,color:#f1f2ee,stroke:#668092'])+'\n',encoding='utf-8')
def label(k):
 return titles[k]
def mer_node(k,style):
 return f'{k}["{k}　{label(k)}"]:::{style}'
def main():
 start(2420,2040)
 text(72,62,'LastLost    /    开发资料        01    ·    表世界',22,accent,True)
 text(72,131,'用户委托与权限进程',48,fg,True)
 text(72,176,'设计稿　·　六章按顺序解锁，章内从左向右阅读。支线不阻断主线。',23,muted)
 for j,(lab,color) in enumerate([('并行 · 全部完成',accent),('分支 · 二选一',mark),('虚线 · 可选',alt)]):
  x=1350+j*285
  box(x,109,14,14,color,r=3)
  text(x+27,124,lab,21,color,True)
 mer=['S[启动并选择角色] --> A1']
 for row,seq in enumerate(chapters):
  y=355+row*296
  letter='ABCDEF'[row]
  startx=270
  stepx=300
  w=244
  mer.append(f'subgraph CH{letter}["{letter}　{sections[letter]}"]')
  line(f'72 {y-141}H2340',edge,False)
  text(72,y-35,'CH. 0'+str(row+1),19,muted,True)
  text(72,y+6,sections[letter],26,fg,True)
  text(72,y+48,f'接续 {chapters[row-1][-1]}' if row else '新游戏',19,accent,True)
  prev=[]
  for i,group in enumerate(seq):
   x=startx+i*stepx
   nodes=re.split('[+/]',group)
   color=mark if '/' in group else accent
   if prev:
    for (u,py) in prev:
     for k in nodes:
      ty=y if len(nodes)==1 else y-58+116*nodes.index(k)
      line(f'{x-stepx+w} {py}H{x-28}V{ty}H{x-3}',mark if '/' in group or '/' in seq[i-1] else edge)
      rule = '二选一' if '/' in group else ('任选其一完成' if '/' in seq[i-1] else ('全部完成' if '+' in seq[i-1] else ''))
      mer.append(f'{u} -->'+(f'|{rule}|' if rule else '')+f' {k}')
   prev=[]
   for k in nodes:
    ty=y if len(nodes)==1 else y-58+116*nodes.index(k)
    prev.append((k,ty))
    box(x,ty-46,w,92,face,color if len(nodes)>1 else '#c6d2cf',10)
    text(x+17,ty-13,k,18,color,True)
    if len(nodes)>1:
     text(x+w-16,ty-13,'都要做' if '+' in group else '二选一',16,color,True,'end')
    text(x+17,ty+22,label(k),min(21,209//max(1,len(label(k)))),fg,True)
    mer.append(mer_node(k,'choice' if '/' in group else 'main'))
    if k in optional:
     opt=optional[k]
     ox=2070
     line(f'{x+w//2} {ty+46}V{y+120}H{ox+123}V{y+49}',alt,True,True)
     box(ox,y-46,270,92,'#f1e9f1',r=10)
     text(ox+17,y-13,opt+'    /    可选',17,alt,True)
     text(ox+17,y+22,label(opt),min(21,230//max(1,len(label(opt)))),fg,True)
     mer.extend([mer_node(opt,'optional'),f'{k} -.-> {opt}'])
    if k=='E5':
     line(f'{x+122} {ty-46}V{y-98}H{x+234}',alt,True,True)
     text(x+248,y-91,'暗线条件见图 02',20,alt,True)
  mer.append('end')
  if row:mer.append(f'{chapters[row-1][-1]} --> {seq[0]}')
 text(72,2014,'LastLost     /     39 个主线节点　　5 个可选节点　　路径包含互斥分支',19,muted)
 save('SURFACE',mer)
def night():
 start(1320,1550,True)
 text(82,70,'LastLost    /    开发资料        02    ·    里世界',22,accent,True)
 text(82,137,'住客 04 的痕迹',48,fg,True)
 text(82,184,'设计稿　·　仅供开发者查阅。进入后移除委托看板与导航，玩家自行调查。',22,muted)
 box(82,232,730,145,face,r=12)
 text(111,274,'E5    /    '+label('E5'),22,accent,True)
 text(111,314,gate[0],20)
 text(111,346,gate[1],20)
 line('812 304H902',edge)
 text(926,295,'E6    →    F1 … F6',21,fg,True)
 text(926,330,'普通交付仍然成立',19,muted)
 line('235 377V462',accent,True,True)
 text(255,429,'主动尝试',19,accent,True)
 mer=['E5["E5　'+label('E5')+'"]:::main --> E6["E6　正常收尾"]:::main','E5 -.主动尝试.-> H1']
 for i,k in enumerate(['H1','H2','H3','H4','H5']):
  y=520+145*i
  box(82,y-54,298,108,face,r=12)
  text(109,y-13,k,18,accent,True)
  text(109,y+26,label(k),26,fg,True)
  text(434,y-7,clues[i][0],23,fg,True)
  text(434,y+31,clues[i][1],20,muted)
  mer.append(mer_node(k,'dark'))
  if i:
   mer.append(f'H{i} --> {k}')
   line(f'232 {y-91}V{y-58}',accent)
  if i<4:line(f'434 {y+73}H1238',edge,False)
 line('232 1154V1212H359V1266',mark)
 line('232 1212H954V1266',mark)
 text(580,1191,'选择其一',19,mark,True)
 for j,k in enumerate(['H6a','H6b']):
  x=82+592*j
  box(x,1270,563,176,face,mark,12)
  text(x+27,1313,k,20,mark,True)
  text(x+27,1360,label(k),25,fg,True)
  text(x+27,1405,choices[j],19,muted)
  mer.extend([mer_node(k,'choice'),f'H5 -->|二选一| {k}'])
 text(82,1508,'LastLost    /    只改变虚构记录，不接触现实文件。',19,muted)
 save('HIDDEN',mer)
sections=dict(zip('ABCDEF','初次上班 原件和副本 归档 维护 交付 收工'.split()))
titles={}
def add(keys,names):
 names=names.split()
 assert len(keys)==len(names)
 titles.update(zip(keys,names))
add('A1 A2 A3 A4 A5'.split(),'补录预约时间 编制物品索引 核对重复邮件 补齐编号和日期 交表并开放复制')
add('B1 B2 B3 B4a B4b B5 B6'.split(),'复制一份原件 按编号补齐夹页 选取整理方式 逐页验原件 整套批处理 装盒并开放移动 调整委托偏好')
add('C1 C2 C3 C4 C5a C5b C6'.split(),'重排三层货架 找同名异件 解开柜锁 处理状态冲突 保留并列备注 采用最新口径 定位材料并封存')
add(list(optional.values()),'找不到的钥匙 标签印错的小票 旧播放器 日程变更 重复校验')
add('H1 H2 H3 H4 H5 H6a H6b'.split(),'脱离工作区 旧缓存 居住记录 旧语音 回执室 留下一份可读记录 回去，保留所知')

add('D1 D2 D3 D4 D5 D6'.split(),'比对版本差异 跨房查找旧项目 核验只读缓存 修复灯与打印机 联合交付维修结果 传输演练与加速')
add('E1 E2 E3a E3b E4 E5 E6'.split(),'分配文件目的地 安排并发委托 逐份校验重试 加速批次传输 核对收件回执 查看结果与回访 汇总三批交付')
add('F1 F2 F3 F4 F5a F5b F6'.split(),'准备新工作区 对照旧时刻表 整理冲突备注 最后核账 保留本地副本 交还工作区 普通结局')
gate=['开放自由时段后，玩家可用已获权限尝试跨房操作。','至少两种规则组合可触发异常，选做任务不作为门槛。']
clues=[
 ('传输室空了，时钟停在 04:17。','撤下任务和倒计时。灯只照亮近处，开门没有下一单的提示音。'),
 ('同一个编号，两张没有签名的纸。','用 C5 的实际选择回放并列备注或显示状态，对比「本人拒绝」一栏。'),
 ('一张椅子，两只茶杯，一只修了两次的钟。','通过居室里的日常物件辨认成年住客。A 章的便签有了新的含义。'),
 ('水壶声又响了。这一次能听见「我没有同意离开」。','在播放器上回放和反转，O3 的声音可作旁证。核心信息不依赖外部工具。'),
 ('「04 已迁出」和「目标无应答」能否同时成立？','按日期与副本匹配三次操作。只回放本轮实际发生的行为，其余显示旧记录。')]
choices=['将工作记录的状态改回「待确认」，留下见证。','保留收藏里的旧标题，返回正常工作流程。']
main()
night()
from xml.etree import ElementTree as ET
for name in ['SURFACE','HIDDEN']:
 ET.parse(DOC/(name+'.svg'))
 print(name,'OK')
assert len(titles)==51

