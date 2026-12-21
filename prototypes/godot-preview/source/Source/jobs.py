"""从 UTF-8 委托源表编译 Godot 资源。可从任意目录执行。"""
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
rooms = ['书房','印刷室','档案室','传输室','玄关','储藏间','维护室','收件室']
jobs = {}
for raw in (HERE / '委托源表.txt').read_text(encoding='utf-8-sig').splitlines():
    if not raw or raw.startswith('#'):
        continue
    row = raw.replace('／','\n').split('|')
    assert len(row)==16, (len(row),raw)
    id, room, tools, title, hud, body, need, record, red, after, left, right, extra, question, options, answer = row
    assert id not in jobs, id
    room = int(room)
    tools = list(map(int,tools))
    options = options.split('、')
    answer = int(answer)
    assert 0 <= answer < len(options)==3 or (answer == -1 and len(options)==2)
    assert len(set(options))==len(options)
    for s in [title,hud,body,need,record,red,after,left,right,extra,question,*options]:
        assert s.strip() and len(s.splitlines())<=2 and all(len(t)<=21 for t in s.splitlines()), (id,s)
    assert '\n' not in red
    reward = int(id in 'A2 A5 B5 C6 D5 D6'.split())
    jobs[id] = dict(id=id, title=title,hud=hud,body=body,need=need,record=record,red=red,after=after,room=room,
                    clues=[left,right,extra],question=question,options=options,answer=answer,required_tools=tools,reward=reward)

chapters = [
    "A1 A2 A3+A4 A5", "B1 B2 B3 B4a/B4b B5 B6", "C1 C2+C3 C4 C5a/C5b C6",
    "D1 D2 D3+D4 D5 D6", "E1 E2 E3a/E3b E4 E5 E6", "F1 F2+F3 F4 F5a/F5b F6"]
flow = ' '.join(chapters).split()
deps={}
for i,step in enumerate(flow):
    for tag in step.replace('+','/').split('/'):
        deps[tag]=flow[i-1] if i else ''
for i,prev in enumerate(('A2','B5','C6','D6','E5'),1):
    deps[f'O{i}']=prev
for n,(tag,j) in enumerate(jobs.items()):
    prev=deps[tag]
    group=tag[:-1] if tag[-1] in 'ab' else ''
    side=tag.startswith('O')
    j.update(chapter=prev[0] if side else tag[0], prerequisites_all=prev.split('+') if prev and '/' not in prev else [],
      prerequisites_any=prev.split('/') if '/' in prev else [],branch_group=group,available_after=prev,
      visible_title=j['title'],detail_text=j['body']+'\n'+j['need'],objective_state={'inspect':[0,1],'submit_at':1,'answer':j['answer']},
      result_effects={'record':j['after'],'branch':group,'archive_key':tag},skill_reward=j['reward'],
      difficulty_deadline=0 if side else 60+10*j['room'],idle_window=15 if not side and tag!='F6' else 0,
      clue_refs=[tag+'.'+x for x in ['left','right','extra']],optional=side,retry_policy='retry_current',variant_seed=41700+n)
assert set(jobs)==set(deps) and len(jobs)==44,len(jobs)
dest = HERE.parent / 'Relay' / 'jobs.gd'
dest.write_text('extends RefCounted\n\n# 编辑 Source/委托源表.txt 后执行 Source/jobs.py。\nconst JOBS = '+json.dumps(jobs,ensure_ascii=False,indent='\t')+'\n',encoding='utf-8')
print('Validated:', len(jobs), 'rewards:', sum(j['reward'] for j in jobs.values()))
