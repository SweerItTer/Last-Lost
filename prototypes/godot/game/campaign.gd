extends RefCounted
const JOBS=preload("res://jobs.gd").JOBS
const PATH=[0,4,5,1,2,6,3,7]
const GATES=["","A1","A1","A5","B6","C6","D5","D6"]
var timing={}
const KEYS=["timing","room","stage","tool","files","buffer","time_left","boosted","expired","carbon","brass","mark","hard","deadline","rest","points","rank","accepted","done","branches","current","seen","learned","seed_value","memo","origin_room","evidence","solved","stats","route","keyring","elapsed","checked"]
var room=0
var stage=0
var tool=0
var files={}
var buffer=""
var time_left=0.
var boosted=false
var expired=false
var carbon=""
var brass=false
var mark=""
var hard=false
var deadline=0.
var rest=0.
var points=0
var rank=0
var accepted=false
var done={}
var branches={}
var current="A1"
var seen=[]
var learned=[0]
var seed_value=randi()%100000
var memo=""
var origin_room=0
var evidence=[]
var solved=[]
var stats={}
var route=""
var keyring=[]
var elapsed=0.
var checked=[]
var ask=false
const NEED=["","A5","B5","D6","C6","A2","D5"]
const NAMES=["读写","复制","移动","加速","比对","索引","回声"]
const BASE=[-1,0,1,4,2,0,4]
func can_buy(i):
	return i>0 and not learned.has(i) and done.has(NEED[i]) and learned.has(BASE[i]) and points>0
func unlock(i):
	if room>=8 or not can_buy(i):return false
	learned.append(i)
	points-=1
	rank=learned.size()-1
	if i<5:tool=i
	return true
func equip(i):
	if room>=8 or not learned.has(i) or i>=5:return false
	tool=i
	return true
func place(i):
	if room>=8:return room+i if room+i>=8 and room+i<=12 else -1
	var n=PATH.find(room)+i
	return PATH[n] if n>=0 and n<8 and (n==0 or done.has(GATES[n])) else -1
func can_right():return place(1)>=0
func allowed(k):
	var j=JOBS[k]
	if done.has(k):return false
	for pre in j.prerequisites_all:
		if not done.has(pre):return false
	var ok=j.prerequisites_any.is_empty()
	for pre in j.prerequisites_any:
		if done.has(pre):ok=true
	return ok and (j.branch_group=="" or branches.get(j.branch_group,k)==k)
func available():
	var a=[]
	var b=[]
	for k in JOBS:
		if allowed(k):
			if JOBS[k].optional:b.append(k)
			else:a.append(k)
	if seed_value%2 and a.size()>1:a.reverse()
	return a+b
func chapter():
	for i in 5:
		if not done.has(["A5","B6","C6","D6","E6"][i]):return i
	return 5
func limit():
	return JOBS[current].difficulty_deadline if current!="" else 0
func timed_out():return room<8 and hard and accepted and limit()>0 and deadline<=0
func accept(k):
	if room>=8 or not allowed(k):return false
	if accepted and not timed_out():return false
	current=k
	if JOBS[k].branch_group!="":branches[JOBS[k].branch_group]=k
	rest=0.
	accepted=true
	deadline=limit() if hard else 0.
	seen=[]
	buffer=""
	boosted=false
	expired=false
	time_left=0.
	elapsed=0.
	return true
func tick(dt,sprint):
	if room>=8:return
	rest=maxf(0,rest-dt)
	if not accepted or timed_out():return
	elapsed+=dt
	if hard:deadline=maxf(0,deadline-dt)
	if timed_out():
		cancel()
		return
	if time_left>0:
		if sprint and room==JOBS[current].room:boosted=true
		if hard:
			time_left=maxf(0,time_left-dt)
			if time_left<=0:
				expired=true
				seen.erase(0)
				buffer=""
func cancel():
	if buffer!="" and current!="":files[current+".源"]=buffer
	buffer=""
	time_left=0.
	seen=[]
	boosted=false
func todo():
	if room>=8 or rest>0 or current=="":return ""
	if timed_out():return "已超时 · 重新接取"
	return ("" if accepted else "待接 · ")+JOBS[current].hud
func status():
	if time_left>0:return ("传输 %.1f 秒"%time_left if hard else "携带中") + (" · 已加速" if boosted else " · 需要加速")
	if expired:return "超时，请重新取件"
	if carbon!="":return "复写标签"
	return buffer.left(16)
const OBJECTS=[["来信桌","电脑","盆栽"],["底稿","复印机","包装箱"],["文件柜","封存柜","碎纸机"],["发送台","接收机","时钟"],["信箱","签收台","旧钟"],["甲乙柜","丙柜","旧箱"],["电台","检修台","工具箱"],["收件盘","回执机","清单"],["旧电台","旧机","停摆的钟"],["纸页","终端","副本"],["杯子","留言","时钟"],["播放器","磁带","信封"],["签收联","工作台","底联"]]
func label(id):return OBJECTS[room][id]
func act(i):
	ask=false
	if room>=8:return hidden(i)
	if done.has("E5") and room in [2,6]:
		if tool==1 and i==1:
			carbon=str(room)
			return "复写纸上有半行没干的墨。"
		if carbon!="" and i==2 and ((tool==2 and room==2) or (tool==4 and room==6 and carbon=="2")):
			origin_room=room
			room=8
			carbon=""
			return "听不见纸张的声音了。"
	if not accepted or room!=JOBS[current].room:
		if tool==1 and i==0:
			mark=label(i)
			return "复制了标签 · "+mark
		if tool==2 and i==1 and mark!="":
			files[str(room)+"附签"]=mark
			mark=""
			return "附签已移交。"
		if i==1 and files.has(str(room)+"附签"):return "附签 · "+files[str(room)+"附签"]
		if i==2 and learned.has(6):return ["茶杯底写着「04」","夹页背面印着一只小鲸。","签名处留白。","快了五分钟。","有一封退信。","这箱东西要带回家。","钟修过两次。","最后一行没有日期。"][room]
		if i==2 and room==1:brass=true;return "箱底压着一把黄铜钥匙。"
		return ["信里夹着一张搬运通知。","印台上粘着白纸边。","第四只抽屉很轻。","用户离线。","旧日历停在四月。","有一个没写地址的箱子。","指针摆了两下。","回执台在等下一张纸。"][room]
	if timed_out():return "已超时，请在委托页重试。"
	var j=JOBS[current]
	if i==2:
		if not seen.has(2):seen.append(2)
		return j.clues[i]
	var need=j.required_tools[0]
	if not learned.has(need):return "尚未解锁「"+NAMES[need]+"」。"
	if tool!=need:return "需要装备「"+NAMES[need]+"」。"
	if i==0:
		if need==2 and seen.has(0):
			files[current+".源"]=buffer
			seen.erase(0)
			buffer=""
			return "已放回原件。"
		if need in [1,2]:
			files[current+".源"]=j.title
			buffer=j.title
			if need==2:files.erase(current+".源")
		if need==3:
			time_left=3.5
			expired=false
			boosted=false
			buffer="传输件"
		if not seen.has(0):seen.append(0)
		return j.clues[0]
	if not seen.has(0):return "材料不全。还没看过"+label(0)+"。"
	if need==3 and not boosted:return "传输件尚未加速。"
	if current in ["A2","C3","D4","F4"] and not seen.has(2):return "交接单上还缺一项："+label(2)+"。"
	if not seen.has(1):seen.append(1)
	ask=true
	return ""
func finish(answer):
	if not accepted or not allowed(current) or timed_out() or not seen.has(0) or not seen.has(1):return false
	var j=JOBS[current]
	if room!=j.room or (j.answer!=-1 and j.answer!=answer):return false
	var k=current
	done[k]=j.options[answer]
	stats[k]=elapsed
	files[k]=j.after
	if k in ["B3","C4","F4"]:
		var group={"B3":"B4","C4":"C5","F4":"F5"}[k]
		branches[group]=group+("a" if answer==0 else "b")
	if k=="O1":keyring.append("备用钥匙")
	if k=="C3":brass=true
	if k=="O5":evidence.append("旧回执")
	points+=j.reward
	if not j.optional:stage+=1
	rest=j.idle_window
	accepted=false
	buffer=""
	time_left=0.
	deadline=0.
	seen=[]
	var a=available()
	current=a[0] if a.size() else ""
	return true
func hidden(i):
	if not evidence.has([room,i]):evidence.append([room,i])
	match room:
		8:return ["没有频道。","屏幕映着一个空座位。","04:17。后盖上有两张维修标。"][i]
		9:return ["04 的签字栏是空的。","你当时选的是："+str(done.get("C4","未填写")),"本人拒绝。纸角有一道撕痕。"][i]
		10:return ["两只杯子，一只留了茶垢。","「我都三十二了，回家还得等他点头。」","小茶：钟修好了，拿完东西就走。"][i]
		11:return ["水开了。门闩轻轻弹响。","「我没有同意离开。」","纸袋上是你填过的 "+str(done.get("A1",""))][i]
		12:
			if i==1 and evidence.has([9,2]) and evidence.has([11,1]):ask=true
			return ["记录 04 · "+str(done.get("C4","")),"已接收。目标无应答。","你交付了 "+str(done.get("E4",""))][i]
	return ""
