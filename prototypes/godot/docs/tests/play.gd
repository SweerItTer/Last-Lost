extends SceneTree
# Run the release EXE twice with --script <path>/play.gd --fixed-fps 60 --disable-vsync -- --qa first
# and then -- --qa second. No game-state assignments or direct gameplay calls.
var a
var checks=0
var alt=false
var out
func _initialize():
	run.call_deferred()

func check(ok:bool, desc:String):
	checks+=1
	if ok:
		print("PASS ",desc)
	else:
		printerr("FAIL ",desc," panel=",a.panel," links=",a.links," pos=",a.pos," stage=",a.g.stage," msg=",a.msg)
		quit(1)

func frames(n=2):
	for i in n: await process_frame

func key(k,on):
	var e=InputEventKey.new()
	e.keycode=k
	e.pressed=on
	Input.parse_input_event(e)
	Input.flush_buffered_events()

func tap(k):
	key(k,true)
	key(k,false)
	await frames()

func has_action(action):
	for l in a.links:
		if l[1]==action: return true
	return false

func click(action):
	for l in a.links:
		if l[1]!=action: continue
		var pt=l[0].get_center()
		var motion=InputEventMouseMotion.new()
		motion.position=pt
		motion.global_position=pt
		root.push_input(motion,true)
		for down in [true,false]:
			var e=InputEventMouseButton.new()
			e.button_index=MOUSE_BUTTON_LEFT
			e.pressed=down
			e.position=pt
			e.global_position=pt
			root.push_input(e,true)
		await frames()
		return
	check(false,"missing action "+action)
	await frames()

func snap(name):
	if alt:return
	await RenderingServer.frame_post_draw
	var shot=root.get_texture().get_image()
	check(shot.save_png(out.path_join(name+".png"))==OK,"screenshot "+name)

func go(x,y):
	for i in 2:
		var dest=[x,y][i]
		var signum=sign(dest-a.pos[i])
		if abs(dest-a.pos[i])<3: continue
		var k=([KEY_D,KEY_S] if signum>0 else [KEY_A,KEY_W])[i]
		key(k,true)
		for frame in 500:
			if (dest-a.pos[i])*signum<=2: break
			await process_frame
		key(k,false)
		if abs(a.pos[i]-dest)>9:
			check(false,"blocked en route to "+str(Vector2(x,y)))
			await frames()
			return
	await frames()

func close_panel():
	if a.panel!="": await tap(KEY_ESCAPE)
	check(a.panel=="","back to world")


func travel(room):
	await go(a.pos.x,222)
	while a.g.room!=room:
		var old=a.g.room
		var right=a.g.PATH.find(room)>a.g.PATH.find(old) if room<8 else room>old
		await go(605 if right else 29,222)
		await tap(KEY_E)
		check(a.g.room!=old and a.near()==-1,"door "+str(a.g.room))
		if old==a.g.room:return
func kit(i):
	await tap(KEY_P)
	await click("skill"+str(i))
	await click("equip")
	await close_panel()
func read(i):
	await go(a.pos.x,221)
	await go(a.art.X[a.g.room][i],295 if i==2 else 187)
	await tap(KEY_E)
func run():
	var args=OS.get_cmdline_user_args()
	alt=args.has("hard")
	if not args.has("--qa"):quit(1);return
	out=OS.get_executable_path().get_base_dir()
	a=load("res://main.tscn").instantiate()
	root.add_child(a)
	await frames(24)
	check(a.panel=="title" and a.profile.path=="user://lastlost-campaign-qa.dat","isolated")
	if args.has("first"):
		await snap("Title")
		await click("new")
		if has_action("confirm"):await click("confirm")
		for i in 5:
			if a.skins[a.skin].id=="custom/example":break
			await click("nextskin")
		check(a.skins[a.skin].id=="custom/example","external")
		if a.cfg.hard!=alt:await click("hard")
		await snap("Skins")
		await click("begin")
		await frames(22)
		await tap(KEY_ESCAPE)
		await click("music-")
		await click("music+")
		await snap("Settings")
		await click("change")
		for i in 6:
			if a.skins[a.skin].id=="lady":break
			await click("nextskin")
		await click("begin")
		await snap("Study")
		await kit(3)
		check(a.g.tool==0,"boost locked")
		await tap(KEY_J)
		await click("taskA1")
		await snap("Tasks")
		await click("accept")
		await read(0)
		await frames(94)
		await snap("Read")
		check(a.near()==-1 and a.cfg.save.seen.has(0),"inspect saved")
	else:
		await click("continue")
		await frames(25)
		check(a.g.seen.has(0) and a.g.accepted and a.skins[a.skin].id=="lady" and a.pos.distance_to(Vector2(148,187))<7,"restart")
		check(a.g.hard==alt,"difficulty retained")
		if alt:
			await tap(KEY_ESCAPE)
			var left=a.g.deadline
			await frames(32)
			check(a.g.deadline==left,"pause timer")
			await tap(KEY_ESCAPE)
		for seq in (40 if alt else 35):
			var k=a.g.current
			if alt:
				for candidate in a.g.available():
					if candidate.begins_with("O"):k=candidate;break
			if k.begins_with("E3"):k="E3b" if alt else "E3a"
			var j=a.TASKS[k]
			print("NODE ",k)
			if not a.g.accepted:
				await tap(KEY_J)
				await click("task"+k)
				await click("accept")
			var need=j.required_tools[0]
			if a.g.tool!=need:
				await kit(need)
				check(a.g.tool==need,"permission "+str(need))
			if k=="B1":
				await tap(KEY_P)
				await snap("Tools")
				await close_panel()
			await travel(j.room)
			if k in ["B1","C1","D1","E2"]:
				await go(320,221)
				await snap({"B1":"Print","C1":"Archive","D1":"Workshop","E2":"Delivery"}[k])
			if k in ["A2","C3","D4","F4"]:await read(2)
			if k!="A1":await read(0)
			await go(a.pos.x,220)
			check(a.near()==-1 and a.msg=="","prompt cleared")
			if need==3:key(KEY_SHIFT,true)
			await go(a.art.X[j.room][1],186)
			key(KEY_SHIFT,false)
			await tap(KEY_E)
			if a.panel=="puzzle":
				if k=="D4":await snap("Wires")
				for cmd in a.puzzle.SOLUTIONS[k]:await click(cmd)
			check(a.panel=="write","submit page")
			if k=="A1":
				await click("write0")
				check(a.g.stage==0,"wrong time")
			await click("write"+str(j.answer if j.answer>=0 else int(alt)))
			check(a.g.done.has(k),"completed "+k)
			if k=="F6":await snap("Ending")
		check(a.g.stage==35 and a.g.room==0,"normal")
		await click("home")
		await click("gallery")
		await click("photo0")
		await tap(KEY_ESCAPE)
		await tap(KEY_ESCAPE)
		await click("chapters")
		await click("chapter0")
		check(a.replay and a.g.stage==0,"replay")
		await tap(KEY_ESCAPE)
		await click("home")
		await click("continue")
		check(a.g.stage==35,"replay safe")
		await travel(2)
		await kit(1)
		await read(1)
		if alt:
			await travel(6)
			await kit(4)
		else:await kit(2)
		await read(2)
		check(a.g.room==8,"entry")
		await tap(KEY_J)
		check(a.panel=="" and a.g.todo()=="","no guidance")
		await travel(9)
		await read(2)
		for cmd in a.echoes.SOLUTIONS[9]:await click(cmd)
		await travel(10)
		await read(1)
		await frames(89)
		await snap("Hidden")
		await travel(11)
		await read(1)
		for cmd in a.echoes.SOLUTIONS[11]:await click(cmd)
		await travel(12)
		await read(1)
		for cmd in a.echoes.SOLUTIONS[12]:await click(cmd)
		await click("record" if alt else "leave")
		check(a.g.room==(6 if alt else 2) and a.g.stage==35,"return")
	print("CHECKS ",checks)
	a.notification(Node.NOTIFICATION_WM_CLOSE_REQUEST)
