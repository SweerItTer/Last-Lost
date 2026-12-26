extends SceneTree
const Campaign=preload("res://campaign.gd")
var n=0
var errors=0
var covered={}
var g
func check(cond,note):
	n+=1
	if not cond:
		errors+=1
		if errors<15: printerr("FAIL ",note," ",g.current," ",g.room," ",g.available())
func go(r):
	var limit=8
	while g.room!=r and limit>0:
		var d=signi(g.PATH.find(r)-g.PATH.find(g.room))
		var p=g.place(d)
		check(p>=0,"unreachable room "+str(r))
		if p<0:return false
		g.room=p
		limit-=1
	return g.room==r
func secret(path):
	var before=g.done.duplicate()
	go(2)
	g.equip(1)
	g.act(1)
	if path:
		go(6)
		g.equip(4)
	else:g.equip(2)
	g.act(2)
	check(g.room==8,"entry")
	if g.room!=8:return
	var dl=g.deadline
	g.tick(200,false)
	check(g.deadline==dl and g.todo()=="" and not g.equip(1) and not g.accept("E6"),"hidden suspended")
	for i in range(8,13):
		if i!=8:g.room=g.place(1)
		check(g.room==i and g.todo()=="" and not g.timed_out(),"hidden space")
		for j in 3:
			var text=g.act(j)
			check(text!="","evidence")
			if i==12 and j==1:check(g.ask,"evidence gate")
	check(g.done==before,"no progression")
	g.room=g.origin_room
func play(mask,hard,seedval,extras):
	g=Campaign.new()
	g.hard=hard
	g.seed_value=seedval
	check(g.available()==["A1"] and not g.can_right() and not g.unlock(1),"start")
	for i in range(1,5):check(not g.equip(i),"early equip")
	for t in 42:
		var a=g.available()
		if a.is_empty():break
		if g.stage==35 and not extras:break
		if g.stage==2 and not g.done.has("A3") and not g.done.has("A4"):
			check(a[0]==("A3" if seedval%2==0 else "A4"),"seed parity")
		var k=a[0]
		if extras and g.JOBS[a.back()].optional:k=a.back()
		if k in ["E3a","E3b"]:k="E3b" if mask&4 else "E3a"
		var j=g.JOBS[k]
		check(g.accept(k) and not g.accept(k),"accept once")
		if not go(j.room):return
		check(g.equip(j.required_tools[0]),"equip")
		if hard and j.difficulty_deadline>0:
			g.act(0)
			g.tick(j.difficulty_deadline+0.1,false)
			check(g.timed_out() and g.seen.is_empty() and g.buffer=="" and not g.finish(0),"timeout")
			if g.tool==2:check(g.files.has(k+".源"),"return moved item")
			check(g.accept(k),"timeout retry")
		else:
			g.tick(999,false)
			check(not g.timed_out(),"untimed")
		g.act(1)
		check(not g.ask and not g.finish(0),"skip denied")
		g.act(0)
		if g.tool==3:
			g.act(1)
			check(not g.ask,"boost required")
			g.tick(4,false)
			if hard:
				check(g.expired and not g.seen.has(0),"transfer expired")
				g.act(0)
			g.tick(.5,true)
		g.act(2)
		g.act(1)
		check(g.ask,"submission")
		var ans=j.answer
		if ans==-1:ans=(mask>>{"B3":0,"C4":1,"F4":3}[k])&1
		else:check(not g.finish((ans+1)%3),"reject wrong")
		var p=g.points
		check(g.finish(ans),"correct answer")
		check(g.points==p+j.reward and not g.finish(ans) and not g.allowed(k),"reward once")
		covered[k]=true
		for i in range(1,7):
			if g.can_buy(i):check(g.unlock(i) and not g.unlock(i),"skill once")
		if k=="E4":
			go(2)
			g.equip(1)
			g.act(1)
			g.equip(2)
			g.act(2)
			check(g.room==2,"early secret")
		if k=="E5":secret(mask%2)
		g.tick(16,false)
		check(g.rest<=0,"rest")
	check(g.stage==35 and g.done.size()==(40 if extras else 35) and g.done.has("F6"),"end")
	check(g.learned.size()==7 and g.points==0,"point balance")
	for pair in [["B4",0],["C5",1],["E3",2],["F5",3]]:
		var tag=pair[0]+("b" if mask&(1<<pair[1]) else "a")
		check(g.done.has(tag) and g.branches[pair[0]]==tag,"branch "+tag)
func _initialize():
	for mask in 16:
		for hard in [false,true]:
			for extras in [false,true]:play(mask,hard,mask+int(extras),extras)
	print("campaign scenarios=64, covered=",covered.size()," checks=",n," errors=",errors)
	quit(1 if errors or covered.size()!=44 else 0)
