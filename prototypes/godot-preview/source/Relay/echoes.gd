extends RefCounted

const SOLUTIONS = {
	9: ["eh_old", "eh_note", "eh_torn", "eh_join"],
	11: ["eh_play", "eh_slow", "eh_back", "eh_keep"],
	12: ["eh_time", "eh_form", "eh_stamp", "eh_trace"]
}
const INK = Color("453446")
const JADE = Color("246b67")
const RUST = Color("aa3c4c")
const DUST = Color("876b65")
const RATE = 22050
var place := 0
var history := {}
var track: AudioStreamPlayer
var waves := {}
var progress := 0
var message := ""
var speed := 1.0
var backward := false
var heard := 0
var slips := []
var submitted := false

func start(room:int, g):
	stop()
	place = room
	history = g.done.duplicate()
	progress = 0
	message = ""
	speed = 1.0
	backward = false
	heard = 0
	submitted = false
	var field = "未填写"
	if history.has("C5a"):
		field = "待确认"
	elif history.has("C5b"):
		field = "已迁出"
	if room==9:
		slips = [
			["eh_note","蓝联","右折角　／　显示栏 · "+field],
			["eh_torn","残片","缺角　／　本人拒绝"],
			["eh_old","旧联","左折角　／　仍在 · 无签名"]
		]
	elif room==12:
		slips = [
			["eh_stamp","接收章","到站、应答 · "+str(history.get("E4","未送达"))],
			["eh_time","预约单","第一张便签 · "+str(history.get("A1","无记录"))],
			["eh_form","登记联","04 · "+field+" · "+str(history.get("C4","无备注"))]
		]
	elif room==11 and waves.is_empty():
		_bake()

func stop():
	if is_instance_valid(track):
		track.stop()
		track.queue_free()
	track = null
	place = 0

func draw(ui):
	if place==11:
		if not is_instance_valid(track):
			track = AudioStreamPlayer.new()
			ui.add_child(track)
			track.bus = &"SFX"
			if heard!=0: _play()
		ui.txt(83,113,"旧录音带    /    四月八日",JADE,18)
		ui.txt(377,112,("倒放" if backward else "正放")+"   × %.1f"%speed,DUST,13)
		var cursor = 0.0
		if track.playing:
			cursor = track.get_playback_position()/waves[false].get_length()
			if backward: cursor = 1.0-cursor
		for i in 116:
			var height = waves["peaks"][i]
			ui.box(83+4*i,157-height,2,height*2,JADE if float(i)/116<cursor else Color("c8ad91"))
		ui.button(84,212,95,"正放","eh_play")
		ui.button(199,212,93,"倒放","eh_back")
		ui.button(310,212,89,"半速","eh_slow")
		ui.button(414,212,94,"原速","eh_normal")
		var subtitle = "盒盖内侧有两行听写，用铅笔写的。"
		if heard!=0: subtitle = "门闩弹响。水声渐小。／ 听写字迹太密。" if backward else "水开了。门闩轻轻弹响。"
		if heard==3: subtitle = "听写　「我没有同意离开。」"
		ui.txt(84,252,subtitle,RUST if heard==3 else INK,16)
		ui.txt(84,282,message if message!="" else "标签　正面听水声，倒回半速读背面的字。",DUST,13)
		ui.button(84,319,178,"收起听写纸","eh_keep")
		return
	if not SOLUTIONS.has(place): return
	var cache = place==9
	ui.txt(83,111,"04    /    复写联" if cache else "交接簿    /    04",JADE,18)
	ui.txt(421,110,"%d  /  3"%progress,DUST,14)
	ui.txt(83,139,"装订次序　左折角、右折角、最后补上的缺角" if cache else "按工作先后排回原位　先记时，再归档，最后交付。",INK,14)
	for i in 3:
		var strip = slips[i]
		var y = 174+32*i
		var order = SOLUTIONS[place].find(strip[0])
		ui.button(84,y,117,("%d   "%(order+1) if order<progress else "·   ")+strip[1],strip[0])
		ui.txt(218,y,strip[2],JADE if order<progress else INK,14)
	var note = "原批注　"+str(history.get("C4","未留下批注")) if cache else "到站并不表示有人回答。"
	if progress==3: note = "签名空着。谁勾了「本人拒绝」？" if cache else "04 的袋子到了。收件人那格一直空着。"
	ui.txt(83,278,message if message!="" else note,RUST if message!="" or progress==3 else DUST,14)
	ui.button(84,317,166,"合上复写联" if cache else "核对三联","eh_join" if cache else "eh_trace")
	ui.button(388,317,123,"重新排列","eh_reset")

func click(id:String) -> bool:
	if submitted or not SOLUTIONS.has(place): return false
	message = ""
	if place==11:
		match id:
			"eh_play","eh_back":
				backward = id=="eh_back"
				if not backward: heard |= 1
				elif speed<1.0: heard |= 2
				_play()
			"eh_slow","eh_normal":
				speed = 0.5 if id=="eh_slow" else 1.0
				if is_instance_valid(track): track.pitch_scale = speed
			"eh_keep":
				if heard==3: submitted=true
				else: message="先正放，再调到半速倒放。"
		return submitted
	if id=="eh_reset": progress=0
	elif id==SOLUTIONS[place][progress]:
		if progress==3: submitted=true
		else: progress+=1
	elif id in SOLUTIONS[place]:
		message = "折痕没对齐。" if place==9 else "这张的前一联还没放好。"
	return submitted

func _play():
	if not is_instance_valid(track): return
	track.stop()
	track.stream = waves[backward]
	track.pitch_scale = speed
	track.play()

func _bake():
	# Filtered steam, bubbling and a double latch impact. The words are captions only.
	var rng = RandomNumberGenerator.new()
	rng.seed = 417
	var count = RATE*3
	var a = PackedByteArray()
	var b = PackedByteArray()
	a.resize(count*2)
	b.resize(count*2)
	var peaks = PackedInt32Array()
	peaks.resize(116)
	peaks.fill(2)
	var low = 0.0
	var hiss = 0.0
	var bubble = 0.0
	for i in count:
		var t = float(i)/RATE
		var white = rng.randf_range(-1,1)
		low += (white-low)*0.046
		hiss += (white-hiss)*0.43
		if rng.randf()<0.003: bubble = rng.randf_range(0.08,0.23)
		bubble *= 0.995
		var env = smoothstep(0,1.15,t)*(1.0-smoothstep(1.66,2.3,t))
		var v = env*(low*0.53+(hiss-low)*0.15+bubble*sin(t*TAU*324.0))
		var dt = t-2.16
		if dt>=0:
			v += exp(-dt*39.0)*(0.18*white+0.26*sin(dt*TAU*1573))
		dt = t-2.34
		if dt>=0:
			v += exp(-dt*19.0)*(0.13*white+0.34*sin(dt*TAU*128)+0.08*sin(dt*TAU*840))
		var sample = int(clampf(v,-1,1)*32767)
		a.encode_s16(i*2,sample)
		b.encode_s16((count-i-1)*2,sample)
		var index = int(float(i)*116/count)
		peaks[index]=maxi(peaks[index],mini(22,int(absf(v)*56)))
	waves["peaks"]=peaks
	for rev in [true,false]:
		var wav = AudioStreamWAV.new()
		wav.format = AudioStreamWAV.FORMAT_16_BITS
		wav.mix_rate = RATE
		wav.data = b if rev else a
		waves[rev]=wav
