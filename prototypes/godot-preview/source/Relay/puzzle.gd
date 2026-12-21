extends RefCounted
# Each challenge owns only its scratch state. The caller commits the task on success.
const IDS:Array = ["O1","O2","O3","O4","O5","B6","C2","F3","A2","A4","B5","C1","D1","E2","E3a","F1","B2","B4a","B4b","C3","D4","E1","F4"]
const SOLUTIONS = {
	"O1":["pz0","pz1","pz2","pzok"],
	"O2":["pz0","pz1","pz0","pz1","pz2","pzok"],
	"O3":["pz0","pz1","pz2","pzok"],
	"O4":["pz0","pz2","pz1","pz4","pzok"],
	"O5":["pz1","pz3","pz7","pzok"],
	"B6":["pz0","pz3","pz4","pzok"],
	"C2":["pz0","pz3","pz6","pzok"],
	"F3":["pz0","pz4","pz8","pzok"],
	"A2":["pz0","pz1","pz2","pz6","pzok"],
	"A4":["pz1","pz5","pzok"],
	"B5":["pz1","pz3","pz4","pz5","pz6","pz7","pzok"],
	"C1":["pz1","pz3","pz6","pzok"],
	"D1":["pz0","pz1","pz3","pzok"],
	"E2":["pz1","pz2","pzok"],
	"E3a":["pz1","pz3","pzok"],
	"F1":["pz1","pz0","pz5","pzok"],
	"B2":["pz1","pz3","pz0","pz2","pz4","pz4","pzok"],
	"B4a":["pz4","pz7","pzok"],
	"B4b":["pz1","pz3","pz4","pzok"],
	"C3":["pz0","pz1","pz2","pz3","pz3","pz3","pz4","pz5","pz5","pzok"],
	"D4":["pz0","pz1","pz1","pz2","pzok"],
	"E1":["pz0","pz1","pz1","pz2","pz4","pz5","pz3","pzok"],
	"F4":["pz1","pz3","pz4","pz4","pzok"]
}
const PROMPTS = {
	"O1":["找不到的钥匙","复现两次换位，再打开装着茶叶的抽屉。","搬家单写着先换上中，再换中下。钥匙跟茶叶走。","复核换位顺序，再拉开茶屉。"],
	"O2":["透光的小票","把正反面分别透光，翻回正面，将两道笔迹叠印。","每一面都要透光。反面的圈要先翻正。","还缺一层透印，或小票还没翻正。"],
	"O3":["水开之前","让乙轨的关门声与甲轨同时、同响，再试听。","横向位置表示时间，高度表示音量。放慢会让门声推迟。","对比两条波峰的时间和高度，调整后重新试听。"],
	"O4":["等在门外","给两次取消配上回条或标为缺信。别把提醒算进去。","先点取消日，再点同日的取消回条。没回条就点缺信。","有一封是提醒，不能当作取消回条。"],
	"O5":["同一个印章","旧联是 04 号。配对同号同刻的新联，再点变化栏留底。","先核编号与时刻，留意原来没有填写的格子。","先把对应的两联放到一起，再选出改动。"],
	"B6":["少问一次","给两类文件各定一条规则，再用今天的材料试跑。","相同副本可以直接归类。内容不同的同名原件要问。","先为两种情况选择处理方式，再试跑。"],
	"C2":["同名的两联","按印章和页数筛出同一组。保留甲原件，只移走重复联。","看甲的章沿和页数，乙与丙只有一张符合。","先筛出同组的两份登记，别把原件移走。"],
	"F3":["报告里的三句话","按证据来源逐句贴签。没有记录支持的句子不能写进报告。","到站章只能证明送到。没有签名就不能认定本人签收。","核对每句话的依据。区分到站、应答和本人签收。"],
	"A2":["今日入柜","逐张勾选今天收妥的蓝章纸件。再点一次可撤销。","看清柜门上的日期。红章不算，蓝章有退件戳也不算。","日期、颜色或退件状态不符。"],
	"A4":["搬运交接表","从存根和台历找出编号和取件日，填入白格。","取件比签收晚两天。电费与搬运是两张不同单据。","请核对编号与取件日期，别把签收当取件。"],
	"B5":["明日出库","先挑空箱，装入四套后封箱。切换箱子会取出全部。","四套同箱。只收明早发车、没有旧件的箱子。","需要同箱装齐四套并封箱。"],
	"C1":["重排三层货架","把四月的纸质原件放好。依次选择层、柜、抽屉。","三月从顶层开始。左纸右盘，副本平放，原件放深屉。","检查月份、材料和版本。"],
	"D1":["灯下的旧版本","逐行比对，圈出所有改动过的行。再点一次撤销。","同一行的灯色、纸面、钥匙和铃声，哪项没有变化？","有漏标或多标的行。"],
	"E2":["两轮交接","每轮安排一个窗口。盖章和收信各做一次。","先看关窗时间。已关窗的业务不能安排在那一轮。","有业务错过了窗口，或重复安排了同一件。"],
	"E3a":["逐页重传","对照上下两排。只点错页，然后执行一次重传。","同色未必同图。只换缺失的那页，别重送整包。","比对颜色与图案，选中一页后点重传。"],
	"F1":["整理新桌面","依次摆放两份副本，借来的东西还给夜班。","最常用的放左边，偶尔查的放右边。再点可撤回。","检查使用频率，桌上不能留借用物。"],
	"B2":["四套夹页","先排内页，再备纸。每套四页，单面印刷。","看页脚的小数点。先排册号，再排册内页码。","页序或纸量不符。再点已选纸页可以取下。"],
	"B4a":["逐页校样","左列是原版。点出右侧两处错印，保留异常票。","一行是一张票。每行从左往右，比对三组印记。","圈出的印记与原版不符。再点一次可以撤销。"],
	"B4b":["补齐批次","甲、乙、丙各需一至三页。只补缺页，别重印。","逐组划掉已有页码，余下的从备用盘补齐。","有页码缺失或重复。再点一次取消补页。"],
	"C3":["抽屉上的三位锁","翻看房间中的物件。锁上刻着「穿、坐、挂」。","前两位数完好物件，末位数画里的船。","锁舌没动。核对物件与三个字的顺序。"],
	"D4":["三路转接片","旋转三块接片，让右端从上到下接到纸、灯、钟。","每片可直通或交换相邻两路。先让纸线升到最顶。","接口仍有错位。先从左边跟踪纸线。"],
	"E1":["三份投递单","逐行选择 cp 或 mv，再按截止时间从早到晚装车。","cp 留下原件，mv 清空原位。收件时间都在同一天。","保留策略或装车顺序有误。再点编号可撤回。"],
	"F4":["核对最后一笔账","勾出两笔错账，填上按数量和单价算出的总额。","先按每行的数量乘单价，再相加。不要照抄小票。","复算仍有出入。检查勾选行和结算总额。"]
}
const INK=Color("453446")
const JADE=Color("246b67")
const RED=Color("aa3c4c")
const SEP=Color("d9bfa4")
var drawers := ["针线","茶叶","信封"]
var _host:WeakRef
var _player:AudioStreamPlayer
var task := ""
var picks:Array = []
var values := [0,0,0]
var note := ""
var done := false
var alert := false

func start(id:String):
	_stop_tape()
	drawers=["针线","茶叶","信封"]
	task = id if id in IDS else ""
	picks.clear()
	values=[0,0,0]
	note=""
	done=false
	alert=false

func _toggle(i:int):
	if i in picks: picks.erase(i)
	else: picks.append(i)

func _rotate(i:int,n:int):
	values[i]=(values[i]+1)%n

func _ports(port:Array,state:int)->Array:
	var dst=port.duplicate()
	if state!=0:
		dst[state]=port[state-1]
		dst[state-1]=port[state]
	return dst

func _match()->bool:
	var ordered=picks.duplicate()
	ordered.sort()
	match task:
		"O1":return picks==[0,1] and values[0]==1
		"O2":return values==[0,1,1] and 2 in picks
		"O3":return values==[1,1,1]
		"O4":return values==[1,3,0]
		"O5":return values==[2,2,4]
		"B6":return values==[1,2,1]
		"C2":return values==[1,2,3]
		"F3":return values==[1,2,3]
		"A2":return ordered==[0,1,2,6]
		"A4":return values[0]==2 and values[1]==4
		"B5":return values[0]==2 and ordered==[3,4,5,6] and values[1]==1
		"C1":return values==[2,1,2]
		"D1":return ordered==[0,1,3]
		"E2":return values[0]==2 and values[1]==1
		"E3a":return values[1]==1
		"F1":return picks==[1,0] and values[0]==3
		"B2":return picks==[1,3,0,2] and values[0]==2
		"B4a":return ordered==[4,7]
		"B4b":return ordered==[1,3,4]
		"C3":return ordered==[0,1,2] and values==[3,1,2]
		"D4":
			var port=[0,1,2]
			for state in values: port=_ports(port,state)
			return port==[2,1,0]
		"E1":return picks==[1,2,0] and values==[1,2,1]
		"F4":return ordered==[1,3] and values[0]==2
	return false

func click(action:String)->bool:
	if done or task=="" or not action.begins_with("pz"): return false
	alert=false
	note=""
	match action:
		"pzok":
			done=_match()
			if done:_stop_tape()
			alert=not done
			note="已核对。" if done else PROMPTS[task][3]
			if not done:
				match task:
					"O1":
						if picks.size()==2 and picks!=[0,1]:note="搬家顺序不符，请重置后再试。"
					"O3":
						if values[0]!=1:note="两个关门声的时间还不一致。"
						elif values[1]!=1:note="关门声对齐了，乙轨的音量还不对。"
						else:note="调整完成。请试听一次，对比两条轨迹。"
					"O5":
						if values.slice(0,2)==[2,2]:note="看最右边。原来的空白也是一条记录。"
					"B6":
						if values[2]:note="试跑未通过，请调整规则，重新试跑。"
					"A2":
						if 3 in picks:note="甲柜最后一张是红章。"
						elif 4 in picks or 5 in picks:note="乙柜还保留着昨天的纸件。"
						elif 7 in picks:note="有一张已经退回，不能记作今日收妥。"
						else:note="还有蓝章件没有勾选，请检查甲、丙两柜。"
					"A4":note="交接对象是搬运单。" if values[0]!=2 else "取件日比签收日晚两天。"
					"C1":
						if values[0]!=2:note="月份不符。从三月起，每往下一层加一个月。"
						elif values[1]!=1:note="右边只存盘。"
						else:note="原件放在深抽屉。"
					"D1":note="铜钥匙仍挂在那里。" if 2 in picks else "漏掉了改过的行，再核对一遍。"
					"E2":note="第二轮印章窗口已经关闭。" if values[1]==2 else "两个窗口各去一次。"
			if task=="C3" and picks.size()<3:note="先查完三处，才能对照锁上的刻字。"
			return done
		"pzclear": start(task); return false
		"pzhelp": note=PROMPTS[task][2]; return false
	var key=action.substr(2)
	if not key.is_valid_int():return false
	var i=key.to_int()
	if i<0 or i>8:return false
	match task:
		"O1":
			if i<2:
				if picks.size()>=2:
					note="两次换位已经用完。可重置。"
				else:
					var held=drawers[i]
					drawers[i]=drawers[i+1]
					drawers[i+1]=held
					picks.append(i)
					values[0]=0
			elif i<5:
				if picks.size()<2:note="先复现搬家单上的两次换位。"
				elif picks!=[0,1]:note="顺序对不上搬家单。请重置。"
				else:
					values[0]=i-1
					note="茶袋下面有一把备用钥匙。圈上刻着「小茶」。" if i==2 else "这里只有"+drawers[i-2]+"。"
		"O2":
			if i==0:
				values[0]=1-values[0]
				picks.clear()
			elif i==1:
				values[values[0]+1]=1
				note="纸角旁边像一把椅子。" if not values[0] else "圆圈在反面靠右，翻正才是原来的位置。"
			elif i==2:
				if values==[0,1,1]:
					picks=[2]
					note="两层笔迹对上了。下方铅笔写着「不要补印」。"
				else:note="两面都透光后，翻回正面再叠印。"
		"O3":
			if i in [0,1]:
				_stop_tape()
				values[2]=0
				_rotate(i,3)
			elif i==2:
				values[2]=1
				_play_tape()
				note="两声叠在一起，水壶响了。" if _match() else "两个峰值都要相同，再调整一下。"
		"O4":
			if i<2:
				values[2]=i+1
				values[i]=0
			elif i<5:
				if values[2]==0:note="先选一个取消日期。"
				else:
					values[values[2]-1]=i-1
					values[2]=0
		"O5":
			if i<4:
				values[floori(i/2.0)]=i%2+1
				values[2]=0
			elif i<8:
				if values[0]*values[1]==0:note="请各选一张旧联和新联。"
				elif values[0]!=2:note="先看旧联，找 04 号。"
				elif values[1]!=2:note="两个时间有一分钟的差别。"
				else: values[2]=i-3
		"B6":
			if i<4:
				values[floori(i/2.0)]=i%2+1
				values[2]=0
			elif i==4:
				if values[0]*values[1]==0:note="还缺一条规则。"
				else:
					values[2]=1
					if values[0]==2:note="十六张相同副本弹出了十六次询问。"
					elif values[1]==1:note="同名原件的内容不符，已拦截自动归类。"
					else:note="十六张副本归入同一批。两张原件停下来等你。"
		"C2":
			if i<4:
				values[floori(i/2.0)]=i%2+1
				values[2]=0
			elif i<7:
				if values[0]!=1 or values[1]!=2:note="当前筛选无法得到一对重复联。"
				elif i==4:note="甲是原件，要留在柜里。"
				elif i==5:note="乙的印章与甲不同。"
				else:
					values[2]=3
					note="丙移入重复联夹。甲和乙仍在柜中。"
		"F3":values[floori(i/3.0)]=i%3+1
		"A2":
			if i<8:_toggle(i)
		"A4":
			if i<2:values[0]=i+1
			elif i<6:values[1]=i-1
		"B5":
			if i<3:
				if values[0]!=i+1:picks.clear()
				values=[i+1,0,0]
			elif i<7:
				if values[0]==0:note="请先选箱。"
				elif values[0]==3:note="还有旧件，且这箱要等下周。"
				elif i not in picks and picks.size()>=3 and values[0]==1:note="甲箱只能放三套。换个箱子吧。"
				else:
					values[1]=0
					_toggle(i)
			elif i==7:
				if picks.size()==4:values[1]=1
				else:note="四套要一起出库。"
		"C1":
			if i<3:values[0]=i+1
			elif i<5:values[1]=i-2
			elif i<7:values[2]=i-4
		"D1":
			if i<4:_toggle(i)
		"E2":
			if i<4:values[floori(i/2.0)]=i%2+1
		"E3a":
			if i<3 and not values[1]:values[0]=i+1
			elif i==3:
				if values[1]:note="已经修复，不必重复传送。"
				elif values[0]==2:
					values[1]=1
					note="回执更新。三页已经对齐。"
				elif values[0]:note="这页本来就一致，未耗纸。换一页试试。"
				else:note="先选中需要补传的那一页。"
		"F1":
			if i<3:
				if values[0]==i+1:note="已归还，先撤回归还操作。"
				elif picks.size()==2 and i not in picks:note="桌面已满，先撤一份。"
				else:_toggle(i)
			elif i<6:
				if i-3 in picks:note="已经留在桌上，先取消复制。"
				else:values[0]=0 if values[0]==i-2 else i-2
		"B2":
			if i==4: _rotate(0,4)
			elif i<4: _toggle(i)
		"B4a":_toggle(i)
		"B4b":
			if i<6: _toggle(i)
		"C3":
			if i<3:
				if i not in picks:picks.append(i)
				note=["衣柜里挂着三件外套，另有一只空衣架。","两个坐垫，其中一个已经开线。","壁画画着一座桥，桥下两艘小船。"][i]
			elif i<6:_rotate(i-3,6)
		"D4":
			if i<3:_rotate(i,3)
		"E1":
			if i<3:_rotate(i,3)
			elif i<6:_toggle(i-3)
		"F4":
			if i==4:_rotate(0,4)
			elif i<4:_toggle(i)
	return false

func _btn(ui,x,y,w,s,i):
	ui.button(x,y,w,s,"pz"+str(i))

func _pick(ui,x,y,w,s,i):
	_btn(ui,x,y,w,("●  " if i in picks else "○  ")+s,i)

func _order(labels:Array)->String:
	var chunks=PackedStringArray()
	for i in picks:chunks.append(labels[i])
	return "尚未选择" if chunks.is_empty() else "  →  ".join(chunks)

func _wires(ui):
	var colors=[Color("9a3a5b"),Color("237d79"),Color("b67526")]
	var labels=["钟","灯","纸"]
	var port=[0,1,2]
	for i in 3:ui.txt(89,181+31*i,labels[i],colors[i],15)
	for j in 3:
		var x=121+j*131
		var nxt=_ports(port,values[j])
		for i in 3:
			var dst=nxt.find(port[i])
			for t in 65:
				var yy=roundi(lerpf(i,dst,t/64.0)*31)
				ui.box(x+2*t,173+yy,3,4,colors[port[i]])
			ui.box(x,171+31*i,7,8,colors[port[i]])
		_btn(ui,x+23,270,95,["直通","换上两路","换下两路"][values[j]],j)
		port=nxt
	for i in 3: ui.txt(528,181+31*i,labels[port[i]],colors[port[i]],15)

const PAPER=Color("fffdf5")
const SELECTED=Color("bde2d6")
const BLUE=Color("345885")

func _slot(ui,x,y,w,label,i,selected):
	ui.box(x-9,y-19,w+9,26,SELECTED if selected else PAPER)
	_btn(ui,x,y,w,label,i)

func _stamp(ui,x,y,kind):
	var c=[PAPER,BLUE,RED,BLUE][kind]
	var shape=["0011100","0110000","1100000","1100000","1100001","0110011","0011110"]
	if kind==1:shape=["0010100","0111110","1100011","0110110","1100011","0111110","0010100"]
	if kind==2:shape=["0001000","0001000","1111111","0111110","0011100","0101010","1000001"]
	ui.box(x-3,y-3,20,20,Color("76635e") if kind==0 else PAPER)
	for row in 7:
		for col in 7:
			if shape[row][col]=="1":ui.box(x+2*col,y+2*row,2,2,c)

func draw(ui):
	if task=="":return
	ui.txt(85,112,PROMPTS[task][0],JADE,17)
	ui.txt(85,139,PROMPTS[task][1],INK,14)
	match task:
		"O1":
			ui.txt(86,167,"搬家单     先交换上中层，再交换中下层。",JADE,14)
			for j in 3:
				var y=199+34*j
				_slot(ui,100,y,182,["上层","中层","下层"][j]+"     "+drawers[j],2+j,values[0]==j+1)
				ui.box(233,y-11,26,5,Color("ad7b4b"))
			_btn(ui,327,208,118,"交换上中层",0)
			_btn(ui,327,250,118,"交换中下层",1)
			ui.txt(464,231,"%d / 2"%picks.size(),JADE,15)
		"O2":
			var reverse=values[0]==1
			ui.box(85,158,222,113,PAPER)
			ui.txt(102,182,"存根      "+("反面" if reverse else "正面"),JADE,14)
			ui.box(101,193,188,1,SEP)
			ui.txt(133,248,"0" if 2 in picks else "·",BLUE,42)
			ui.txt(202,248,("0" if reverse else "4") if values[values[0]+1] else "·",INK,42)
			if picks.is_empty():
				for x in 24:ui.box(124+x*5,239-x,5,2,RED)
			for j in 3:
				_btn(ui,345,181+j*40,180,["翻到正面" if reverse else "翻到反面","透光留印","叠印存根"][j],j)
			ui.txt(458,221,"%d / 2"%(values[1]+values[2]),JADE,14)
		"O3":
			_host=weakref(ui)
			_tracks(ui)
		"O4":
			ui.txt(91,166,"取消日程",JADE,14)
			ui.txt(351,166,"投递箱",JADE,14)
			for j in 2:
				var status=["待核","六日回条","十日提醒","缺信"][values[j]]
				_slot(ui,100,205+49*j,192,["六日","八日"][j]+"    →    "+status,j,values[2]==j+1)
			for j in 3:_btn(ui,354,194+j*36,188,["十日   正常探访提醒","标记为缺信","六日   取消回条"][j],2+((j+1)%3))
		"O5":
			for j in 2:
				ui.txt(88,174+j*31,["旧联","新联"][j],JADE,14)
				for k in 2:
					var idx=j*2+k
					_slot(ui,160+187*k,174+j*31,156,["03      04:17","04      04:17","04      04:16","04      04:17"][idx],idx,values[j]==k+1)
			if values[0]*values[1]>0:
				for j in 4:
					var x=98+j*118
					var before=["03" if values[0]==1 else "04","04:17","已接收","空白"][j]
					var after=["04","04:16" if values[1]==1 else "04:17","已接收","无应答"][j]
					ui.txt(x-7,239,before+"→"+after,INK,12)
					_slot(ui,x,267,95,["编号","到站时间","收件","应答"][j],4+j,values[2]==j+1)
			else:ui.txt(86,258,"各点选一联展开对照。",JADE,14)
		"B6":
			for j in 2:
				var y=179+38*j
				ui.txt(88,y,["同一批的重复副本","内容冲突的同名原件"][j],INK,14)
				for k in 2:
					_slot(ui,261+143*k,y,125,["自动归类","停下询问"][k],j*2+k,values[j]==k+1)
			_btn(ui,97,264,99,"试跑规则",4)
			ui.txt(216,264,"副本  × 16      原件  × 2",JADE,14)
		"C2":
			for j in 4:
				_slot(ui,99+j*117,175,90,["圆章","方章","一页","两页"][j],j,values[floori(j/2.0)]==j%2+1)
			for j in 3:
				var x=99+j*153
				var matches=(values[0] in [0,2 if j==1 else 1]) and values[1]!=1
				var col=RED if matches else Color("bdada0")
				ui.box(x-9,194,129,44,PAPER if matches else SEP)
				ui.txt(x,221,["甲 原件 2页","乙 两页","丙 两页"][j],INK,14)
				_seal(ui,x+93,216,j==1,col)
				_btn(ui,x,265,127,"已移出" if values[2]==j+1 else "移出"+["甲","乙","丙"][j],j+4)
		"F3":
			ui.txt(87,168,"到站联盖章。传输日志写着「无应答」。签名处空着。",JADE,14)
			for j in 3:
				var y=199+35*j
				ui.txt(87,y,["信袋已到站","目标没有应答","本人已经签收"][j],INK,14)
				for k in 3:_slot(ui,224+113*k,y,92,["到站联","日志","无凭据"][k],j*3+k,values[j]==k+1)
		"A2":
			for row in 3:
				var y=176+37*row
				ui.txt(87,y,["甲柜   今天","乙柜   昨天","丙柜   今天"][row],INK,14)
				for j in (4 if row==0 else 2):
					var i=[0,4,6][row]+j
					var x=210+90*j
					_slot(ui,x,y,68,"红" if i==3 else ("蓝  退" if i==7 else "蓝"),i,i in picks)
					ui.box(x+51,y-13,10,10,RED if i==3 else BLUE)
			ui.txt(88,276,"已勾选   %d 张"%picks.size(),JADE,14)
		"A4":
			ui.txt(86,170,"存根    13 电费    31 搬运        取件在签收两天后",JADE,14)
			ui.txt(86,192,"台历    四月五日签收电费单，六日签收搬运单。",INK,14)
			ui.txt(88,229,"搬运单号",INK,14)
			for i in 2:_slot(ui,189+i*88,229,56,["13","31"][i],i,values[0]==i+1)
			ui.box(352,210,186,26,Color("e1d3c5"))
			ui.txt(365,229,"电话    ····  04   不可填",INK,13)
			ui.txt(88,265,"四月取件",INK,14)
			for i in 4:_slot(ui,189+i*92,265,66,str(5+i)+" 日",i+2,values[1]==i+1)
		"B5":
			for i in 3:
				var x=99+155*i
				_slot(ui,x,178,121,["甲箱   明早","乙箱   明早","丙箱   下周"][i],i,values[0]==i+1)
				ui.box(x-8,190,128,7,Color("b88453"))
				for j in [3,4,4][i]:
					var filled=(j<picks.size() and values[0]==i+1)
					ui.box(x+29*j,193,23,19,RED if i==2 and j==0 else (JADE if filled else Color("dec298")))
			for i in 4:_slot(ui,99+81*i,253,56,"第"+str(i+1)+"套",i+3,i+3 in picks)
			_btn(ui,452,253,105,"已封箱" if values[1] else "封箱",7)
			ui.txt(88,277,"红格是旧件。每格一套。已装 %d / 4"%picks.size(),JADE,13)
		"C1":
			ui.txt(87,166,"每层隔一月。左边存纸，右边存盘，原件需深屉。",JADE,14)
			for i in 3:
				var y=196+i*36
				_slot(ui,99,y,106,["顶层  三月","中层","下层"][i],i,values[0]==i+1)
				ui.box(90,y+7,119,3,Color("a47a62"))
			for i in 2:
				_slot(ui,265,202+47*i,100,["左柜","右柜"][i],i+3,values[1]==i+1)
				_slot(ui,417,202+47*i,102,["平抽屉","深抽屉"][i],i+5,values[2]==i+1)
				ui.box(477,190+47*i,32,5+i*8,Color("97705a"))
		"D1":
			for i in 4:
				var y=172+32*i
				_slot(ui,100,y,91,("● " if i in picks else "○ ")+"行 0"+str(i+1),i,i in picks)
				ui.txt(214,y,"旧   "+["白灯","单面","铜钥匙","长铃"][i],INK,15)
				ui.txt(343,y,"→",JADE,16)
				ui.txt(400,y,"新   "+["黄灯","双面","铜钥匙","短铃"][i],INK,15)
		"E2":
			ui.txt(87,174,"窗口告示    印章只开第一轮，信袋两轮都开。",JADE,14)
			for i in 2:
				var y=213+46*i
				ui.txt(88,y,["第一轮","第二轮"][i],INK,15)
				for j in 2:
					_slot(ui,200+140*j,y,106,["收信","盖章"][j],2*i+j,values[i]==j+1)
				ui.box(481,y-12,57,9,JADE if values[i] else SEP)
		"E3a":
			ui.txt(88,180,"源件",INK,15)
			ui.txt(88,218,"回执",INK,15)
			for i in 3:
				var x=178+i*129
				_stamp(ui,x,167,i)
				_stamp(ui,x,205,3 if i==1 and not values[1] else i)
				ui.txt(x+29,180,["白月","蓝花","红星"][i],INK,14)
				ui.txt(x+29,218,"蓝月" if i==1 and not values[1] else ["白月","蓝花","红星"][i],INK,14)
				_slot(ui,x+3,257,86,"第 %d 页"%(i+1),i,values[0]==i+1)
			_btn(ui,92,257,62,"重传",3)
		"F1":
			for i in 3:
				var y=176+i*34
				ui.txt(88,y,["手册     出错时查","工作表  每天使用","印章     夜班借入"][i],INK,14)
				_slot(ui,277,y,94,"复制",i,i in picks)
				_slot(ui,421,y,94,"归还",i+3,values[0]==i+1)
			ui.txt(88,275,"新桌面     "+_order(["手册","工作表","印章"]),JADE,14)
		"B2":
			var pages=["2.1","1.1","2.2","1.2"]
			for i in 4:
				var x=99+i*115
				ui.box(x-9,158,81,42,Color("fffbeb") if i not in picks else Color("c8e1d6"))
				_btn(ui,x,185,71,"页  "+pages[i],i)
			ui.txt(90,227,"装订顺序     "+_order(pages),INK,14)
			_btn(ui,100,263,176,"补纸   +6 张",4)
			ui.txt(300,263,"纸盘    %d 张"%(4+6*values[0]),JADE,15)
		"B4a":
			var marks=["月","星","日","星","月","日","日","星","月"]
			for i in 3:
				ui.txt(89,182+38*i,["月  星  日","星  日  日","日  月  月"][i],INK,16)
				ui.txt(186,182+38*i,"→",JADE,17)
			for i in 9:_pick(ui,243+i%3*106,182+38*floori(i/3.0),81,marks[i],i)
		"B4b":
			ui.txt(91,181,"已有      甲  1 · 3             乙  2 · 3             丙  1 · 2",JADE,15)
			for i in 6:_pick(ui,101+i%3*154,222+37*floori(i/3.0),119,["甲 1","甲 2","乙 3","乙 1","丙 3","丙 2"][i],i)
		"C3":
			for i in 3:
				var x=101+i*156
				_pick(ui,x,179,110,["衣柜","坐垫","壁画"][i],i)
				ui.txt(x+24,217,["穿","坐","挂"][i],JADE,14)
				_btn(ui,x,256,90,"[   %d   ]  +"%values[i],i+3)
		"D4":_wires(ui)
		"E1":
			for i in 3:
				var y=177+i*32
				ui.txt(89,y,["甲  09:40    原稿须留底","乙  09:10    清空寄件箱","丙  09:25    留一份自用"][i],INK,14)
				_btn(ui,302,y,90,["选工具","cp","mv"][values[i]],i)
				_pick(ui,430,y,108,"装车 "+["甲","乙","丙"][i],i+3)
			ui.txt(88,272,"队列    "+_order(["甲","乙","丙"]),JADE,14)
		"F4":
			for i in 4:_pick(ui,98,173+i*31,244,["纸盒    3 × 8     记账 24","印泥    2 × 9     记账 19","纸带    5 × 3     记账 15","封条    4 × 2     记账 12"][i],i)
			ui.txt(392,191,"实付总额",JADE,14)
			_btn(ui,386,232,137,"[  %s  ]  +"%["—","70","65","69"][values[0]],4)
	ui.txt(85,296,note,RED if alert else JADE,13)
	ui.box(85,306,467,1,SEP)
	_btn(ui,92,332,93,"重置","clear")
	_btn(ui,246,332,105,"提示","help")
	_btn(ui,466,332,86,"核对","ok")

func _seal(ui,x,y,square,col):
	for i in range(-5,6):
		for j in range(-5,6):
			var distance=maxi(absi(i),absi(j)) if square else sqrt(i*i+j*j)
			if distance>=4 and distance<=5.4:ui.box(x+i*2,y+j*2,2,2,col)

func _tracks(ui):
	for row in 2:
		var y=177+42*row
		var moment=6.0 if row==0 else _moment()
		var level=1.0 if row==0 else _level()
		ui.txt(89,y+4,["甲","乙"][row],INK,15)
		ui.box(121,y,309,1,SEP)
		for sec in 8:ui.box(121+sec*43,y-3,1,7,INK)
		for j in 10:
			var h=maxi(1,roundi(level*4*(1.0-.09*j)*(1.0 if j%2==0 else .55)))
			ui.box(121+roundi(43*moment)+j*3,y-h,2,h*2,JADE if not row else BLUE)
		ui.txt(445,y+4,"%.1f 秒  × %d"%[moment,int(level)],INK,13)
	if is_instance_valid(_player) and _player.playing:
		var at=clampf(_player.get_playback_position()/.16,0,7.1)
		ui.box(121+roundi(at*43),156,2,83,RED)
	_btn(ui,94,265,150,["乙速  原速","乙速  半速","乙速  倍速"][values[0]],0)
	_btn(ui,258,265,150,["乙音量  原声","乙音量  减半","乙音量  加倍"][values[1]],1)
	_btn(ui,453,265,96,"试听",2)

func _moment()->float:
	return [3.0,6.0,1.5][values[0]]

func _level()->float:
	return [2.0,1.0,4.0][values[1]]

func _stop_tape():
	if is_instance_valid(_player):
		_player.stop()
		_player.queue_free()
	_player=null

func _play_tape():
	_stop_tape()
	if not _host or not _host.get_ref() is Node: return
	var owner=_host.get_ref()
	if not owner.is_inside_tree():return
	_player=AudioStreamPlayer.new()
	_player.bus=&"SFX"
	owner.add_child(_player)
	_player.stream=_mix()
	_player.finished.connect(_player.queue_free)
	_player.play()

# Compress the seven-second timeline for instant comparison. No microphone or disk input.
func _mix()->AudioStreamWAV:
	var wav=AudioStreamWAV.new()
	wav.mix_rate=11025
	wav.format=AudioStreamWAV.FORMAT_16_BITS
	var pcm=PackedByteArray()
	var length=roundi(1.35*wav.mix_rate)
	pcm.resize(length*2)
	var delay=_moment()*.16
	var gain=_level()
	var rng=RandomNumberGenerator.new()
	rng.seed=173
	for j in length:
		var t=float(j)/wav.mix_rate
		var grain=rng.randf_range(-1.0,1.0)
		var sample=0.0
		for track in 2:
			var u=t-(.96 if not track else delay)
			if u>=0 and u<.18:
				var amp=.13 if not track else gain*.13
				sample+=amp*exp(-25*u)*(.73*sin(TAU*(123-145*u)*u)+.27*grain)
		if t>1.02:
			var v=t-1.02
			sample+=sin(PI*v/.33)*(.039*sin(TAU*v*(950+v*330))+.013*grain)
		pcm.encode_s16(j*2,int(sample*32767))
	wav.data=pcm
	return wav
