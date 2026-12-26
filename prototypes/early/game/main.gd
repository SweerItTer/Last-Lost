extends Node2D
var mask=ImageTexture.new()
var g = preload("res://logic.gd").new()
var art = preload("res://art.gd").new()
var pos := Vector2(320,237)
var panel := ""
var visited := [0]
var muted := -1
var msg := ""
var origin := -1
var life := 0.0
var clock := 0.0
var stride := 0.0
var face := 0
var back := false
var font := SystemFont.new()
var hum := AudioStreamPlayer.new()
var sound := AudioStreamPlayer.new()
const BOX = [Rect2(110,142,92,38), Rect2(427,142,96,38), Rect2(266,280,108,40)]
const ROOMS = ["书房","印刷室","档案室","传输室","登录缓存","回收站"]
const KIT = ["read / write","cp","mv","Shift 加速"]
const INK = Color("191929")
const PAPER = Color("fff1d6")
const MINT = Color("8ee2cf")
const GOLD = Color("ffbc83")

func _ready():
	font.font_names = PackedStringArray(["Microsoft YaHei UI","Microsoft YaHei","SimHei"])
	var shade=Image.create(320,320,false,Image.FORMAT_RGBA8)
	for y in 320:
		for x in 320:
			var distance=Vector2(x-160,y-160).length()
			shade.set_pixel(x,y,Color(0.025,0.026,0.07,0.94*smoothstep(66,157,distance)))
	mask=ImageTexture.create_from_image(shade)
	add_child(art)
	art.show_behind_parent = true
	if DisplayServer.get_name() != "headless": get_tree().auto_accept_quit = false
	add_child(sound)
	add_child(hum)
	var air = AudioStreamWAV.new()
	air.format = AudioStreamWAV.FORMAT_16_BITS
	air.mix_rate = 11025
	var samples = PackedByteArray()
	samples.resize(88200)
	for i in 44100:
		var t = TAU*i/11025.0
		var tone = 165*sin(55*t)+120*sin(110*t)+80*sin(110.5*t)+55*sin(165*t)
		samples.encode_s16(i*2,int(tone+randf_range(-17,17)))
	air.data = samples
	air.loop_end = 44100
	air.loop_mode = AudioStreamWAV.LOOP_FORWARD
	hum.stream = air
	if DisplayServer.get_name() != "headless": hum.play()
	refresh()

func refresh():
	hum.pitch_scale = [1.0,1.12,0.94,1.05,0.72,0.66][g.room]
	art.room = g.room
	art.unlocked = g.can_right()
	art.queue_redraw()
	queue_redraw()

func beep(hz):
	if DisplayServer.get_name() == "headless": return
	var wav = AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_8_BITS
	wav.mix_rate = 22050
	var bytes = PackedByteArray()
	for i in 4200:
		var t = i/22050.0
		bytes.append(int(29*sin(TAU*hz*t)*exp(-22*t)) & 255)
	wav.data = bytes
	sound.stream = wav
	sound.play()

func target():
	if panel != "": return -1
	if abs(pos.y-232)<30:
		if pos.x<=85 and g.room in [1,2,3,5]: return 3
		if pos.x>=555 and g.room in [0,1,2,4]: return 4
	for i in 3:
		var r = BOX[i]
		if g.room==2 and i==0: r.position.x=63
		if g.room==2 and i==1: r.position.x=484
		if g.room==1 and i<2: r.position.y+=18
		if g.room in [3,4] and i<2: r.position.y+=11
		if i<2:
			if pos.y<=[229,242,236,240,242,229][g.room] and absf(pos.x-r.get_center().x)<70: return i
		elif pos.distance_to(pos.clamp(r.position,r.end)) <= 32: return i
	return -1

func nearby():
	var id = target()
	if id != muted: muted = -1
	return -1 if muted == id else id

func _input(e):
	if e is InputEventKey and e.pressed and not e.echo: press(e.keycode)

func press(key):
	if panel=="write":
		if key==KEY_ESCAPE: panel=""
		elif key in [KEY_1,KEY_2,KEY_3]:
			panel=""
			msg=g.act(1) if key==KEY_2 else "时间不符，请核对来信。"
			life=2.6
			beep(792 if key==KEY_2 else 156)
			refresh()
		return
	if key == KEY_ESCAPE:
		panel = ""
	elif key in [KEY_J,KEY_TAB,KEY_P,KEY_I,KEY_M]:
		if g.room>=4: return
		var p = "map" if key==KEY_M else ("tools" if key in [KEY_P,KEY_I] else "todo")
		panel = "" if panel==p else p
		life = 0
	elif key>=KEY_1 and key<=KEY_4 and g.room<4:
		if g.equip(key-KEY_1):
			panel = ""
			msg = "已装备  "+KIT[g.tool]
			beep(594)
		else: msg = "尚未授权"
		origin=-1
		life = 1.4
	elif key==KEY_E:
		var id = target()
		if id<0: return
		var old = g.room
		var before = g.stage
		origin = id
		muted = id
		msg = ""
		if id==1 and g.stage==0 and not g.buffer.is_empty():
			panel="write"
		elif id<3: msg = g.act(id)
		elif id==4 and not g.can_right(): msg = "门禁灯仍是红色。"
		else: g.room += 1 if id==4 else -1
		if old!=g.room:
			origin=-1
			pos = Vector2(320 if id<3 else (104 if id==4 else 536),246)
			if not visited.has(g.room): visited.append(g.room)
			muted = -1
			panel = ""
		life = 2.6 if msg else 0.0
		beep(87 if g.room>=4 else (792 if g.stage>before else (174 if old!=g.room else 396)))
		refresh()
	queue_redraw()

func walk(dir:Vector2,delta:float,shift:bool):
	if panel!="": return
	var sprint = shift and g.stage>=3 and g.tool==3 and g.room<4 and dir!=Vector2.ZERO
	g.tick(delta,sprint)
	if dir==Vector2.ZERO:
		stride = 0
		return
	face = int(sign(dir.x))
	back = dir.y < 0 and face == 0
	var move = dir.normalized()*delta*(230 if sprint else 110)
	stride += move.length()/6
	var n = maxi(1,ceili(move.length()/4))
	for step in n:
		for axis in 2:
			var q = pos
			q[axis] += move[axis]/n
			q = q.clamp(Vector2(60,[195,221,201,211,215,195][g.room]),Vector2(580,346))
			var free = true
			
			if q.y>259 and (q.x<210 or q.x>429): free=false
			if q.y>[296,308,279,308,310,289][g.room] and absf(q.x-320)<[68,38,46,72,105,86][g.room]: free=false
			if free: pos = q
		nearby()

func _process(dt):
	clock += dt
	if panel=="": life -= dt
	if origin>=0 and target()!=origin and panel=="": life=0
	var v = Vector2.ZERO
	for pair in [[KEY_W,KEY_UP,Vector2.UP],[KEY_A,KEY_LEFT,Vector2.LEFT],[KEY_S,KEY_DOWN,Vector2.DOWN],[KEY_D,KEY_RIGHT,Vector2.RIGHT]]:
		if Input.is_key_pressed(pair[0]) or Input.is_key_pressed(pair[1]): v += pair[2]
	walk(v,dt,Input.is_key_pressed(KEY_SHIFT))
	queue_redraw()

func box(x,y,w,h,c):
	draw_rect(Rect2(x,y,w,h),c)

func txt(x,y,s,c=PAPER,size=13):
	draw_string(font,Vector2(x,y),s,HORIZONTAL_ALIGNMENT_LEFT,-1,size,c)

const SPRITE=preload("res://agent.png")
func bot():
	var row=1 if back else (0 if face==0 else (2 if face>0 else 3))
	draw_set_transform(pos.round())
	box(-16,-5,32,6,Color("28182666"))
	box(-12,-7,24,10,Color("28182655"))
	draw_texture_rect_region(SPRITE,Rect2(-20,-54,40,56),Rect2(int(stride*0.7)%4*40,row*56,40,56))
	if g.buffer!="" or g.carbon!="":
		box(10,-18,16,13,INK)
		box(12,-16,12,9,PAPER)
		box(14,-14,8,2,Color("c57557"))
	draw_set_transform(Vector2.ZERO)

func _draw():
	bot()
	if g.room==0 and pos.y<300 and absf(pos.x-320)<55:
		var points=PackedVector2Array([Vector2(297,287),Vector2(283,278),Vector2(291,267),Vector2(308,262),Vector2(302,251),Vector2(325,246),Vector2(335,259),Vector2(346,259),Vector2(355,278),Vector2(342,281),Vector2(340,297),Vector2(299,297)])
		var uv=PackedVector2Array()
		for point in points: uv.append((point-Vector2(39,32))/Vector2(562,336))
		draw_colored_polygon(points,Color.WHITE,uv,preload("res://study.png"))
	if g.room>=4:
		var corner=pos.round()-Vector2(160,182)
		var fog=Color(0.025,0.026,0.07,0.94)
		draw_texture(mask,corner)
		box(0,0,640,corner.y,fog)
		box(0,corner.y+320,640,400,fog)
		if corner.x>0: box(0,corner.y,corner.x,320,fog)
		box(corner.x+320,corner.y,640,320,fog)
	box(0,0,640,32,INK)
	box(0,368,640,32,INK)
	if g.room<4:
		txt(14,21,"0%d   /   %s"%[g.room+1,ROOMS[g.room]],GOLD)
		txt(138,21,g.todo())
		txt(537,21,"%d / 4   已交付"%g.stage,MINT)
		if g.time_left>0:
			box(0,363,640,5,INK)
			box(0,363,640*g.time_left/2.4,5,GOLD)
			txt(476,389,g.status(),MINT,12)
		if life<=0 and g.time_left<=0:
			txt(14,389,"WASD 移动    J 清单    P 工具    M 地图",PAPER,12)
			txt(290,389,KIT[g.tool],GOLD)
			txt(398,389,g.status(),MINT)
	if life>0 and panel=="": txt(18,389,msg,GOLD,14)
	var id = nearby()
	if id>=0:
		var title = g.label(id) if id<3 else ("返回" if id==3 else ("进入" if g.can_right() else "门禁"))
		var x = clampf(pos.x-47,5,520)
		box(x,pos.y-86,114,24,INK)
		txt(x+8,pos.y-69,"E   "+title,MINT)
	if panel!="": overlay()

func overlay():
	box(0,0,640,400,Color("101020aa"))
	box(115,78,410,244,INK)
	box(115,78,410,3,MINT)
	if panel=="write":
		txt(140,114,"写入便签    /    选择来信中的时间",GOLD,16)
		for i in 3: txt(155,162+i*43,["1      03:16","2      03:17","3      03:18"][i],PAPER,16)
		return
	txt(140,114,{"todo":"用户委托","map":"已探索区域","tools":"工具授权   /   数字键装备"}[panel],GOLD,16)
	txt(447,113,"Esc 关闭",PAPER,12)
	
	if panel=="map":
		for i in visited:
			if i>=4: continue
			if i: box(120+i*92,203,22,2,PAPER)
			box(139+i*92,177,74,54,MINT if i==g.room else Color("48465c"))
			txt(148+i*92,209,ROOMS[i],INK if i==g.room else PAPER)
	else:
		for i in 4:
			var y = 150+34*i
			if panel=="tools":
				txt(143,y,str(i+1)+"    "+KIT[i])
				txt(355,y,"已装备" if i==g.tool else ("已授权" if i<=g.stage else "未授权"),MINT if i<=g.stage else Color.GRAY)
			elif i<=g.stage:
				txt(140,y,("[√]   " if i<g.stage else "[  ]   ")+["记录时间","复印原稿","封存登记","传送回执"][i],MINT if i<g.stage else PAPER)
		txt(137,298,g.todo() if panel=="todo" else g.status()+("    铜钥匙" if g.brass else "")+("    标签 "+g.mark if g.mark else ""),GOLD)


func _exit_tree():
	hum.stop()
	sound.stop()

func _notification(what):
	if what==NOTIFICATION_WM_CLOSE_REQUEST:
		hum.stop()
		sound.stop()
		await get_tree().create_timer(0.15).timeout
		get_tree().quit()








