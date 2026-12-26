extends Node2D
const Logic=preload("res://campaign.gd")
const TASKS=Logic.JOBS
const ROOMS=["书房","印刷室","档案室","传输室","玄关","储藏间","维护室","收件室","旧钟","旧缓存","居住记录","旧语音","回执室"]
const CH=["初次上班","原件和副本","归档","维护","交付","收工"]
const TREE=[
 ["读写","read / write","读纸件，把核对过的内容写进交接单。"],
 ["复制","cp","携带副本，原件仍在原处。"],
 ["移动","mv","取出原件。再次操作可放回原位。"],
 ["加速","boost","按住加速键传输。困难模式需在 3.5 秒内送到。"],
 ["比对","diff","逐项核对两版记录中的差异。"],
 ["索引","find","在地图上快速返回已经到访的工作间。"],
 ["回声","echo","在闲暇时重新检查旧物，辨认更多细节。"]]
var details=preload("res://details.gd").new()
const SIDE=[Vector2(101,312),Vector2(94,249),Vector2(496,310),Vector2(97,310),Vector2(542,256),Vector2(540,254),Vector2(110,284),Vector2(533,312),Vector2(310,142),Vector2(291,165),Vector2(531,252),Vector2(120,310),Vector2(352,148)]
var echoes=preload("res://echoes.gd").new()
var puzzle=preload("res://puzzle.gd").new()
var selected="A1"
var page_no=0
var journal=[]
var reward=0
var director
var silence=0.0
const INK=Color("453446")
const RED=Color("aa3c4c")
const FADE=Color("8f756d")
const CREAM=Color("fff1d5")
const JADE=Color("246b67")
const KEYSET=[KEY_W,KEY_S,KEY_A,KEY_D,KEY_E,KEY_J,KEY_P,KEY_M,KEY_SHIFT]
const PAD=[11,12,13,14,0,3,2,4,10]
const ACTION=["上","下","左","右","交互","委托","权限","地图","加速"]
var g=Logic.new()
var art=preload("res://art.gd").new()
var profile=preload("res://profile.gd").new()
var loader=preload("res://skins.gd").new()
var fx=preload("res://tones.gd").new()
var cfg
var skins=[]
var skin=0
var pos=Vector2(312,221)
var visited=[0]
var panel="title"
var active=false
var replay=false
var pending=false
var index=0
var focus=0
var links=[]
var font=SystemFont.new()
var msg=""
var shown=0.0
var life=0.0
var prize=0.0
var muted=-1
var clock=0.0
var walktime=0.0
var direction=0
var motion=0
var bind=-1
var padmode=false
var mask
var flash=0.0
var notice=""
var issue=""
var section=""
var gallery_tex
var saved_at=0.0
func _ready():
	font.font_names=PackedStringArray(["Microsoft YaHei UI","Microsoft YaHei"])
	add_child(art)
	art.show_behind_parent=true
	add_child(fx)
	profile.load_data()
	cfg=profile.data
	skins=loader.scan()
	select_skin(cfg.skin)
	director=get_node_or_null("/root/AudioDirector")
	if not director:
		director=preload("res://audio_director.gd").new()
		add_child(director)
	apply()
	get_tree().auto_accept_quit=false
	var shade=Image.create(320,320,false,Image.FORMAT_RGBA8)
	for y in 320:
		for x in 320:
			shade.set_pixel(x,y,Color(.02,.02,.07,.96*smoothstep(59,157,Vector2(x-160,y-160).length())))
	mask=ImageTexture.create_from_image(shade)
	refresh()

func select_skin(id):
	skin=0
	for i in skins.size():
		if skins[i].id==id:skin=i

func apply():
	director.levels(cfg.volume,cfg.music,cfg.sfx)
	if DisplayServer.get_name()!="headless":
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if cfg.fullscreen else DisplayServer.WINDOW_MODE_WINDOWED)

func refresh():
	art.room=g.room if active else 0
	art.preview=true
	art.variant=g.branches.get('C5','') if active else ''
	art.unlocked=active and g.can_right()
	art.queue_redraw()
	queue_redraw()

func checkpoint():
	if not active or replay:return
	cfg.skin=skins[skin].id
	cfg.save=profile.capture(g,pos,visited,cfg.skin)
	var key=str(g.chapter())
	if g.room<8 and (not cfg.chapters.has(key) or cfg.chapters[key].seed_value!=g.seed_value):
		cfg.chapters[key]=cfg.save.duplicate(true)
	if not profile.flush():issue="写入失败，请检查游戏存档目录"
	saved_at=clock

func load_game(snap,review=false):
	active=true
	replay=review
	g=Logic.new()
	profile.restore(g,snap)
	pos=Vector2(snap.pos[0],snap.pos[1])
	visited=snap.visited.duplicate()
	select_skin(snap.skin)
	reset_scene()

func reset_scene():
	muted=-1
	prize=0
	direction=0
	motion=0
	flash=.22
	go("")
	refresh()

func go(s):
	if panel=="puzzle" and puzzle.has_method("_stop_tape"):puzzle._stop_tape()
	if panel=='echo':echoes.stop()
	panel=s
	focus=0
	links=[]
	bind=-1
	notice=""
	clear_text()
	if s=="tasks":
		journal=g.available()+g.done.keys()
		selected=g.current if g.current!="" else journal[-1]
		page_no=int(journal.find(selected)/6)
	if s=="tools":index=g.tool
	if s=="tools" and g.current!="":index=TASKS[g.current].required_tools[0]
	if s=="tools":focus=index
	queue_redraw()

func clear_text():
	msg=""
	life=0
	fx.hush()

func speak(s):
	msg=s
	shown=0
	life=3.2

func target():
	if panel!="" or not active:return -1
	if pos.y>=170 and pos.y<=256:
		if pos.x<48 and g.room not in [0,8]:return 3
		if pos.x>582 and g.room not in [7,12]:return 4
	for i in 3:
		if absf(pos.x-art.X[g.room][i])<(72 if i<2 else 53) and (pos.y<207 if i<2 else pos.y>=284):return i
	if pos.distance_to(SIDE[g.room])<31:return 5
	return -1

func near():
	var t=target()
	if muted!=t:
		if muted!=-1:clear_text()
		muted=-1
	return t if t!=muted else -1

func use():
	if shown<msg.length():
		shown=msg.length()
		fx.hush()
		return
	var id=target()
	if id<0:return
	muted=id
	clear_text()
	var old=g.room
	if id==5:
		speak(details.look(g))
		fx.play("item")
		return
	if id<3:
		if not g.accepted and g.room<8 and g.current!="" and TASKS[g.current].room==g.room and id<2 and g.rest<=0 and g.room==g.PATH[0] and g.stage==0:
			go("tasks")
			return
		var words=g.act(id)
		if (g.room==9 and id==2) or (g.room==11 and id==1) or (g.room==12 and id==1 and g.checked.has(9) and g.checked.has(11)):
			echoes.start(g.room,g)
			go("echo")
		elif g.ask:
			if g.room==12:speak("旧联和听写都还没拼好。")
			elif g.current in puzzle.IDS and not g.solved.has(g.current):
				puzzle.start(g.current)
				go("puzzle")
			else:go("write")
		else:speak(words)
		if g.room==11 and id==1:silence=4.
	elif g.place(1 if id==4 else -1)<0:speak("锁舌没有动。")
	else:g.room=g.place(1 if id==4 else -1)
	if g.room!=old:
		pos=Vector2(320 if id<3 else (76 if id==4 else 554),222)
		if not visited.has(g.room):visited.append(g.room)
		flash=.28
		muted=-1
		prize=0
		fx.play("door")
	else:fx.play("item")
	checkpoint()
	refresh()

func submit(n):
	var k=g.current
	var c=g.chapter()
	if not g.finish(n):
		notice="核对未通过，可以重选或返回查看原件。"
		fx.play("error")
		return
	go("")
	reward=TASKS[k].reward
	prize=2.6
	speak(TASKS[k].after)
	fx.play("finish")
	if not replay and (g.chapter()!=c or k=="F6"):collect(c)
	if k=="F6":go("end")
	checkpoint()
	refresh()

func collect(i):
	await RenderingServer.frame_post_draw
	if not active or replay:return
	var path=profile.path+"."+str(i)+".png"
	if get_viewport().get_texture().get_image().save_png(path)==OK:
		cfg.gallery[str(i)]=path
		profile.flush()

func free_at(q):
	if q.x<18 or q.x>622 or q.y<135 or q.y>385:return false
	for i in 2:
		if g.room in [5,9] and q.y<161 and absf(q.x-291)<64:return false
		if q.y<171 and absf(q.x-art.X[g.room][i])<70:return false
	if q.y>307 and q.y<367 and absf(q.x-art.X[g.room][2])<47:return false
	if g.room in [0,3,10] and q.x<193 and q.y>317:return false
	if g.room in [0,5,10] and q.x>486 and q.y>259:return false
	if g.room==1 and q.x<152 and q.y>252:return false
	if g.room==2 and absf(q.x-496)<55 and q.y>317:return false
	if g.room==6 and q.x<167 and q.y>291:return false
	if g.room==7 and q.x>469 and q.y>318:return false
	if g.room==11 and q.x<216 and q.y>315:return false
	if g.room==4 and q.x>506 and q.y>265:return false
	if q.y<166 or q.y>252:return q.x>=50 and q.x<=582
	return true

func held(i):
	return Input.is_key_pressed(cfg.keys.get(i,KEYSET[i])) or Input.is_joy_button_pressed(0,cfg.pads.get(i,PAD[i]))

func _process(dt):
	clock+=dt
	silence=maxf(0,silence-dt)
	var cue="theme"
	if active:
		if g.room>=8:cue="silent" if panel=="echo" or g.room==8 or silence>0 else "night"
		elif g.rest>0:cue="idle"
		elif g.chapter()==4 and g.accepted and ((g.hard and g.deadline<14) or g.time_left>0) and panel=="" and msg=="":cue="rush"
		elif g.chapter() in [2,3,4]:cue="work"
	director.cue(cue,msg!="" or panel in ["tasks","write","puzzle"])
	queue_redraw()
	if active and not replay and panel not in ["pause","keys","skin"]:
		var part="阅读与操作" if panel!="" else ("暗层" if g.room>=8 else "委托移动" if g.accepted and motion!=0 else "委托停留" if g.accepted else "自由移动" if motion!=0 else "自由停留")
		g.timing[part]=g.timing.get(part,0.)+dt
	if not active or panel!="":return
	var v=Vector2(int(held(3))-int(held(2)),int(held(1))-int(held(0)))
	var axis=Vector2(Input.get_joy_axis(0,0),Input.get_joy_axis(0,1))
	if axis.length()>.35:v=axis
	var fast=held(8) and g.learned.has(3) and g.tool==3 and g.room<8 and v!=Vector2.ZERO
	var expired=g.timed_out()
	g.tick(dt,fast)
	if not expired and g.timed_out():
		fx.play("error")
		checkpoint()
	motion=0
	if v!=Vector2.ZERO:
		direction=(2 if v.x>0 else 3) if absf(v.x)>absf(v.y) else (0 if v.y>0 else 1)
		var move=v.normalized()*dt*(235 if fast else 108)
		var n=maxi(1,ceili(move.length()/3))
		var old=pos
		for step in n:
			for i in 2:
				var q=pos
				q[i]+=move[i]/n
				if free_at(q):pos=q
		if old!=pos:
			motion=2 if fast else 1
			walktime-=dt
			if walktime<=0:
				walktime=.19 if fast else .32
				fx.play("step")
	near()
	prize=maxf(0,prize-dt)
	flash=maxf(0,flash-dt)
	if shown<msg.length():
		var last=int(shown)
		shown=minf(msg.length(),shown+cfg.speed*dt)
		if int(shown)>last and msg[last] not in [" ","。","·","，"]:fx.play("char")
	else:
		life-=dt
		if life<=0:msg=""
	if clock-saved_at>6 and not replay:checkpoint()

func _notification(what):
	if what==NOTIFICATION_WM_CLOSE_REQUEST:shutdown()

var closing=false
func shutdown():
	if closing:return
	closing=true
	checkpoint()
	set_process(false)
	set_process_input(false)
	director.set_process(false)
	for voice in director.get_children()+fx.get_children():
		if voice is AudioStreamPlayer:
			voice.stop()
			voice.stream=null
	var wait_until=Time.get_ticks_msec()+230
	while Time.get_ticks_msec()<wait_until:await get_tree().process_frame
	get_tree().quit()


func _input(e):
	if active and panel=="" and g.room<8 and e is InputEventMouseButton and e.pressed and e.button_index==1 and e.position.x<185 and e.position.y<42 and g.todo()!="":go("tasks");return
	if e is InputEventMouseMotion or (e is InputEventMouseButton and e.pressed and e.button_index==1):
		for i in links.size():
			if links[i][0].has_point(e.position):
				focus=i
				if e is InputEventMouseButton:act(links[i][1])
				break
		return
	var pad=e is InputEventJoypadButton
	if not pad and not e is InputEventKey:return
	if not e.pressed or (not pad and e.echo):return
	var k=e.button_index if pad else e.keycode
	if not pad and k==KEY_ESCAPE or pad and k in [1,6]:
		if bind!=-1:bind=-1
		else:close_page()
		return
	if bind!=-1:
		if pad!=padmode:return
		var map=cfg.pads if pad else cfg.keys
		var base=PAD if pad else KEYSET
		for i in base.size():
			if map.get(i,base[i])==k:map[i]=map.get(bind,base[bind])
		map[bind]=k
		bind=-1
		profile.flush()
		return
	var action=-1
	for i in ACTION.size():
		if k==(cfg.pads.get(i,PAD[i]) if pad else cfg.keys.get(i,KEYSET[i])):action=i
	if not pad and k==KEY_TAB:action=5
	if not pad and k==KEY_I:action=6
	if active and panel in ["","tasks","tools","map"] and action in [5,6,7]:
		if g.room>=8:return
		var s=["tasks","tools","map"][action-5]
		go("" if panel==s else s)
		return
	if panel=="":
		if action==4:use()
		elif not pad and k>=KEY_1 and k<=KEY_4 and g.room<8:
			if g.equip(k-KEY_1):speak("已装备  "+TREE[g.tool][0])
			else:speak("尚未获得权限。")
		return
	if links.is_empty():return
	if (not pad and k==KEY_ENTER) or action==4:act(links[focus%links.size()][1])
	elif action in [0,1,2,3] or (not pad and k in [KEY_UP,KEY_DOWN,KEY_LEFT,KEY_RIGHT]):
		focus=posmod(focus+(-1 if action in [0,2] or k in [KEY_UP,KEY_LEFT] else 1),links.size())
		fx.play("menu")

func close_page():
	match panel:
		"title":return
		"":go("pause");checkpoint()
		"history":go("pause")
		"keys":go("pause" if active else "settings")
		"photo":go("gallery")
		"skin":go("pause" if active else "title")
		_:go("" if active else "title")

func act(id):
	fx.play("menu")
	var n=int(id.right(1))
	match id:
		"back":close_page()
		"exit":shutdown()
		"continue":load_game(cfg.save)
		"new","confirm","change":
			if id=="new" and not cfg.save.is_empty():go("confirm");return
			pending=id!="change"
			skins=loader.scan()
			select_skin(cfg.skin)
			go("skin")
		"nextskin","prevskin":skin=posmod(skin+(1 if id=="nextskin" else -1),skins.size())
		"reload":
			skins=loader.scan()
			skin=0
			notice="已载入 %d 套外观"%skins.size()
		"begin":
			if pending:
				if not profile.archive():notice="无法备份原档，未开启新游戏";return
				g=Logic.new()
				g.hard=cfg.hard
				active=true
				replay=false
				visited=[0]
				pos=Vector2(312,221)
				reset_scene()
			else:go("")
			checkpoint()
		"settings","chapters","gallery","keys","credits","history":go(id)
		"older","newer":
			page_no+=1 if id=="older" else -1
			selected=journal[page_no*6]
			focus=0
		"leave","record":
			g.route=id
			if id=="record":g.files["公共记录"]="04 待确认"
			g.room=g.origin_room
			pos=Vector2(313,221)
			reset_scene()
			fx.play("finish")
			checkpoint()
		"music-","music+":
			cfg.music=clampi(cfg.music+(5 if id=="music+" else -5),0,100)
			apply()
			profile.flush()
		"home":
			checkpoint()
			active=false
			replay=false
			select_skin(cfg.skin)
			go("title")
			refresh()
		"accept":
			if g.accept(selected):go("")
			checkpoint()
		"equip":
			if not g.learned.has(index):
				if g.unlock(index):fx.play("unlock")
				else:notice="需要前置权限和 1 点技能点";fx.play("error");return
			elif index<5:g.equip(index)
			checkpoint()
		"hard":
			cfg.hard=not cfg.hard
			if active and not replay:
				g.hard=cfg.hard
				if g.accepted:g.deadline=g.limit() if g.hard else 0
				checkpoint()
			profile.flush()
		"full","vol-","vol+","fx-","fx+","speed":
			if id=="full":cfg.fullscreen=not cfg.fullscreen
			elif id=="speed":cfg.speed={12:24,24:42,42:12}.get(cfg.speed,24)
			else:
				var key="sfx" if id.begins_with("fx") else "volume"
				cfg[key]=clampi(cfg[key]+(10 if id.ends_with("+") else -10),0,100)
			apply()
			profile.flush()
		"pad":padmode=not padmode
		"reset":cfg.keys={};cfg.pads={};profile.flush()
		_:
			if id.begins_with("eh"):
				if echoes.click(id):
					if not g.checked.has(g.room):g.checked.append(g.room)
					go("witness" if g.room==12 else "")
					if g.room!=12:speak("纸上的痕迹终于接在一起。")
					checkpoint()
			elif id.begins_with("task"):selected=id.substr(4);notice=""
			elif id.begins_with("skill"):index=n;notice=""
			elif id.begins_with("pz"):
				if puzzle.click(id):
					g.solved.append(g.current)
					go("write")
			elif id.begins_with("jump"):
				g.room=n
				pos=Vector2(320,222)
				reset_scene()
				checkpoint()
			elif id.begins_with("write"):submit(n)
			elif id.begins_with("key"):bind=n
			elif id.begins_with("chapter"):load_game(cfg.chapters[str(n)],true)
			elif id.begins_with("photo"):
				var path=profile.path+"."+str(n)+".png"
				var pic=Image.load_from_file(path)
				if pic:
					gallery_tex=ImageTexture.create_from_image(pic)
					go("photo")
				else:notice="留影未找到"
	queue_redraw()

func box(x,y,w,h,c):
	draw_rect(Rect2(x,y,w,h),c)
func txt(x,y,s,c=INK,size=14):
	for line in str(s).split("\n"):
		draw_string(font,Vector2(x,y),line,HORIZONTAL_ALIGNMENT_LEFT,-1,size,c)
		y+=size+6
func button(x,y,w,label,id,enabled=true,c=INK,size=15):
	if enabled:
		if focus==links.size():txt(x-15,y,"›",RED if c!=CREAM else CREAM,size+4);c=RED if c!=CREAM else Color("ffce8f")
		links.append([Rect2(x-10,y-19,w+10,26),id])
	txt(x,y,label,c if enabled else Color("988889"),size)

func actor(at,scale=1.0,actn=0,dir=0):
	var frame=int(clock*[4,8,12][actn])%4
	var a=Vector2(24,62)*scale
	draw_texture_rect_region(skins[skin].texture,Rect2(at.round()-a,Vector2(48,64)*scale),Rect2(frame*48,(actn*4+dir)*64,48,64))

func _draw():
	links=[]
	if not active:
		pass
		actor(Vector2(432,242),1.25)
		for i in 160:box(i*4,0,4,400,Color(.13,.07,.17,.88-.76*smoothstep(20,130,i)))
		if panel=="title":

			txt(74,100,"LastLost",CREAM,49)
			txt(79,128,"L A S T L O S T     /     04 : 17",Color("f3bd98"),13)
			var actions=["new","continue","chapters","gallery","settings","exit"]
			for i in 6:
				button(83,183+31*i,150,["新游戏","继续游戏","章节回访","留影册","设置","退出"][i],actions[i],not ((i==1 and cfg.save.is_empty()) or (i==2 and cfg.chapters.is_empty())),CREAM,17)
			button(76,380,156,"音乐与制作","credits",true,CREAM,13)
			if cfg.save.get("route","")!="":txt(193,214,"04:17",CREAM,12)
			if cfg.save.get("done",{}).has("F5a"):txt(398,285,"欢迎回来。",CREAM)
			return
	else:world()
	if panel!="":page()
	if issue!="":txt(35,390,issue,RED)

func world():
	draw_set_transform(pos.round(),0,Vector2(1,.28))
	draw_circle(Vector2.ZERO,19,Color("542d4d55"))
	draw_set_transform(Vector2.ZERO)
	actor(pos,1.0,motion,direction)
	if pos.y<358:
		var item=art.tex[art.ITEMS[g.room][2]]
		draw_texture_rect(item,Rect2(Vector2(art.X[g.room][2]-item.get_width(),358-item.get_height()*2),item.get_size()*2),false,art.self_modulate)
	if g.room>=8:
		var corner=pos.round()-Vector2(160,182)
		var fog=Color(.02,.02,.07,.96)
		draw_texture(mask,corner)
		if corner.y>0:box(0,0,640,corner.y,fog)
		box(0,corner.y+320,640,400,fog)
		if corner.x>0:box(0,corner.y,corner.x,320,fog)
		box(corner.x+320,corner.y,640,320,fog)
	if panel!="":return
	if g.room<8 and g.buffer!="":
		draw_texture_rect(art.tex["draft"],Rect2(pos.x+9,pos.y-24,23,17),false)
	if g.room<8:
		var hud=g.todo()
		if hud!="":
			if g.accepted and g.hard and g.limit()>0:hud+="   %ds"%ceili(g.deadline)
			box(12,12,font.get_string_size(hud,HORIZONTAL_ALIGNMENT_LEFT,-1,13).x+36,27,Color("fff2d9e5"))
			box(12,12,3,27,RED)
			txt(24,30,"◇  "+hud,INK,13)
		if g.time_left>0 or g.buffer!="" or g.carbon!="" or g.expired:
			txt(19,57,g.status(),INK,13)
		if replay:txt(540,29,"章节回访",RED)
		if prize>0:
			var y=66+int(maxf(0,prize-2.25)*40)
			box(211,y-22,218,32,JADE)
			txt(226,y,"✓  委托已交付"+("   技能点 +1" if reward else ""),CREAM,15)
	var id=near()
	if id>=0:
		var title=details.DETAILS[g.room].name if id==5 else g.label(id) if id<3 else ("返回" if id==3 else ("进入" if g.can_right() else "门锁"))
		var x=clampf(pos.x-41,5,523)
		box(x,pos.y-89,108,23,INK)
		txt(x+7,pos.y-72,OS.get_keycode_string(cfg.keys.get(4,KEY_E))+"  "+title,CREAM,13)
	if msg!="":
		box(83,326,474,62,Color("372b40f5"))
		txt(103,350,msg.left(int(shown)),CREAM,15)
	if flash>0:box(0,0,640,400,Color(.12,.06,.13,flash*2.7))


func page():
	if panel=="end":
		draw_texture_rect(preload("res://pixels/dawn.png"),Rect2(0,0,640,400),false)
		actor(Vector2(398,324),1.7,0,1)
		txt(46,65,"收  工",CREAM,30)
		txt(46,96,"04 : 17    /    迁移完成",CREAM,14)
		txt(45,350,"用户「辛苦了，下次还找你。」",CREAM,16)
		button(535,367,112,"回到标题","home",true,CREAM)
		return
	if panel=="photo":
		draw_texture_rect(gallery_tex,Rect2(0,0,640,400),false)
		button(545,34,67,"返回","back",true,JADE)
		return
	box(0,0,640,400,Color("27172a99"))
	box(36,26,568,348,CREAM)
	var titles={"history":"本轮记录","tasks":"来信与委托","tools":"工作权限","pause":"暂停","settings":"设置","keys":"操作设置","map":"房间索引","gallery":"留影册","chapters":"章节回访","skin":"选择外观","confirm":"新游戏","write":"核对与提交","puzzle":"工作台","credits":"制作与许可","end":"收工","witness":"公共记录"}
	txt(62,66,titles.get(panel,"记录"),INK,21)
	box(62,78,515,1,Color("d8bda1"))
	match panel:
		"confirm":
			txt(80,154,"现有进度将另存备份。新进度会替换「继续游戏」。\n已获得的留影和回访记录会保留。",INK,16)
			button(82,270,202,"备份并开始新游戏","confirm")
		"skin":
			actor(Vector2(319,221),2.0,int(clock/2)%3,int(clock*0.5)%4)
			button(135,180,65,"上一套","prevskin")
			button(443,180,68,"下一套","nextskin")
			txt(270,251,skins[skin].name,JADE,18)
			if pending:button(83,301,160,"难度　"+("困难" if cfg.hard else "简单"),"hard")
			button(259,301,118,"重扫目录","reload")
			button(431,301,122,"开始工作" if pending else "应用外观","begin")
			if loader.errors.size():txt(70,330,loader.errors[0].left(35),RED,12)
		"pause","settings":
			for i in 2:
				var tag=["vol","fx"][i]
				txt(75,117+i*37,["总音量","音效"][i])
				button(200,117+i*37,20,"−",tag+"-")
				txt(230,117+i*37,str([cfg.volume,cfg.sfx][i]))
				button(281,117+i*37,24,"+",tag+"+")
			button(75,194,207,"文字速度　%d 字 / 秒"%cfg.speed,"speed")
			button(75,233,189,"显示　"+("全屏" if cfg.fullscreen else "窗口"),"full")
			if not replay:button(75,271,175,"难度　"+("困难" if cfg.hard else "简单"),"hard")
			txt(75,298,"接单后倒计时，超时可重试" if cfg.hard else "委托和传输均无期限",FADE,13)
			button(381,288,22,"−","music-")
			txt(402,288,"音乐   "+str(cfg.music))
			button(489,288,20,"+","music+")
			button(381,117,152,"键盘与手柄","keys")
			if active:
				button(381,160,146,"更换外观","change")
				button(381,203,165,"结束回访" if replay else "保存并返回标题","home")
				button(381,246,116,"继续游戏","back")
				button(381,333,171,"本轮记录","history")
		"keys":
			for i in 9:
				var x=78+173*(i%3)
				var y=119+53*int(i/3)
				var k=cfg.pads.get(i,PAD[i]) if padmode else cfg.keys.get(i,KEYSET[i])
				var val="按下按钮" if bind==i else ("按钮 "+str(k) if padmode else OS.get_keycode_string(k))
				button(x,y,147,ACTION[i]+"    "+val,"key"+str(i),true,INK,14)
			button(78,280,160,"切换至键盘" if padmode else "切换至手柄","pad")
			button(260,280,160,"恢复默认","reset")
			txt(78,323,"点击动作再按键。Esc / 手柄 B 返回。Tab 委托　I 权限",FADE,13)
		"chapters","gallery":
			var chapters=panel=="chapters"
			var source=cfg.chapters if chapters else cfg.gallery
			txt(62,108,"回访进度与正式存档隔离" if chapters else "交付时留下的画面",FADE)
			var n=0
			for i in 6:
				if source.has(str(i)):
					button(82,142+33*n,307,CH[i],("chapter" if chapters else "photo")+str(i))
					n+=1
			if n==0:txt(85,205,"还没有留影。",FADE)
		"history":
			var i=0
			for key in g.timing:
				var seconds=int(g.timing[key])
				txt(86,115+29*i,key,INK)
				txt(282,115+29*i,"%02d 分 %02d 秒"%[seconds/60,seconds%60],JADE)
				i+=1
			txt(84,305,"已交付 %d 份主线委托　·　%d 份选做"%( [g.stage,g.done.size()-g.stage] ),RED)
			txt(84,337,"不计暂停、设置和章节回访。停留时间可能包含离开键盘的时间。",FADE,12)
		"credits":
			txt(78,123,"像素绘制与程序     LastLost 制作组",INK,16)
			txt(78,173,"音乐    Not Jam   /   Not Jam Music Pack",JADE,16)
			txt(78,212,"ChillMenu   ·   KleptoLindaCavernsA   ·   BreakbeatChips")
			txt(78,254,"CC0 1.0    /    not-jam.itch.io/not-jam-music-pack",FADE)
			txt(78,305,"Godot Engine 4.5.1     ·     MIT License",FADE)
		"map":
			for j in 8:
				var i=g.PATH[j]
				if not visited.has(i):continue
				var x=85+133*(j%4 if j<4 else 7-j)
				var y=144 if j<4 else 242
				if j==4:box(510,160,2,54,FADE)
				elif j>0:box(x-52 if j<4 else x+81,y-6,35,2,FADE)
				if (g.learned.has(5) or g.keyring.size()>0) and i!=g.room and g.time_left<=0:button(x,y,75,ROOMS[i],"jump"+str(i))
				else:txt(x,y,ROOMS[i],RED if g.room==i else INK)
			txt(81,322,"当前   "+ROOMS[g.room]+("    ·    点击已探索房间返回" if g.learned.has(5) or g.keyring.size()>0 else ""),JADE)
		"witness":
			txt(82,133,"04     "+str(g.done.get("C4","")))
			txt(82,179,"已接收   /   目标无应答")
			txt(82,229,"签名栏依旧空着。",RED)
			button(82,294,210,"留下待确认记录","record")
			button(354,294,130,"原样归还","leave")
		"puzzle":puzzle.draw(self)
		"echo":echoes.draw(self)
		"write":
			var j=TASKS[g.current]
			txt(73,108,j.clues[0],JADE)
			txt(73,156,j.clues[1])
			txt(73,211,j.question,RED,16)
			for i in j.options.size():button(91,251+39*i,427,j.options[i],"write"+str(i))
		"tasks":tasks()
		"tools":tools()
	button(522,61,60,"关闭","back",true,FADE,13)
	if notice!="":txt(70,358,notice,RED,13)


func tasks():
	for n in 6:
		var offset=n+page_no*6
		if offset>=journal.size():break
		var k=journal[offset]
		var name=("✓ " if g.done.has(k) else ("☆ " if TASKS[k].optional else "○ "))+TASKS[k].title
		button(65,112+n*34,157,name.left(12),"task"+k,true,JADE if k==selected else INK,13)
	if page_no>0:button(67,326,64,"上页","newer")
	if (page_no+1)*6<journal.size():button(157,326,64,"下页","older")
	var j=TASKS[selected]
	txt(236,111,j.title,JADE,17)
	txt(459,110,ROOMS[j.room],FADE,13)
	txt(236,139,j.body)
	txt(236,185,j.need)
	txt(236,231,j.record,FADE,13)
	txt(236,272,j.red,RED,13)
	if selected=="F3":txt(236,293,("待确认" if g.done.has("C5a") else "已迁出")+(" · 全部校验" if g.done.has("E3a") else " · 上次确认"),RED,12)
	if g.done.has(selected):txt(236,319,j.after,JADE,13)
	elif not g.accepted or g.timed_out():
		button(237,331,125,"重新接取" if g.timed_out() else ("提前接取" if g.rest>0 else "接取委托"),"accept")
		txt(395,331,"需要  "+g.NAMES[j.required_tools[0]],FADE,13)
	else:txt(236,329,("进行中" if selected==g.current else "先完成手头的委托")+"    /    "+g.NAMES[j.required_tools[0]],JADE)

func tools():
	txt(354,61,"剩余技能点   %d"%g.points,RED)
	var xy=[Vector2(91,147),Vector2(189,147),Vector2(287,147),Vector2(500,147),Vector2(399,147),Vector2(91,215),Vector2(399,215)]
	for i in range(1,7):
		var start=xy[g.BASE[i]]-Vector2(0,29)
		var end=xy[i]-Vector2(0,29)
		if i>=5:draw_polyline(PackedVector2Array([start,start+Vector2(-39,0),end+Vector2(-39,0),end]),FADE,2)
		else:draw_line(start,end,JADE if g.learned.has(i) else FADE,2)
	for i in 7:
		var p=xy[i]
		draw_circle(p-Vector2(0,29),8,JADE if g.learned.has(i) else FADE)
		if i==index:draw_arc(p-Vector2(0,29),13,0,TAU,32,RED,2)
		button(p.x-14,p.y,68,TREE[i][0],"skill"+str(i),true,INK,14)
		txt(p.x-19,p.y+16,"已装备" if i==g.tool else ("已授权" if g.learned.has(i) else "未解锁"),JADE if g.learned.has(i) else FADE,11)
	txt(78,259,TREE[index][1]+("   /   "+TASKS[g.NEED[index]].title if index>0 else ""),RED,15)
	txt(78,285,TREE[index][2])
	button(81,327,230,"消耗 1 点解锁" if not g.learned.has(index) else ("被动生效" if index>4 else "装备"),"equip",index<5 or not g.learned.has(index))
