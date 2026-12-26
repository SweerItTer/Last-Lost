extends SceneTree
var frames=PackedByteArray()
var capture=AudioEffectCapture.new()
func _initialize():
	run.call_deferred()
func _process(_dt):
	if capture.get_frames_available()>0:
		var block=capture.get_buffer(capture.get_frames_available())
		for i in range(0,block.size()-3,4):
			var mix=Vector2.ZERO
			for j in 4:mix+=block[i+j]
			var n=frames.size()
			frames.resize(n+2)
			frames.encode_s16(n,int(clampf((mix.x+mix.y)/8.,-1,1)*32767))
	return false
func run():
	var a=load("res://main.tscn").instantiate()
	root.add_child(a)
	AudioServer.add_bus_effect(0,capture)
	await create_timer(2).timeout
	a.act("new")
	if a.panel=="confirm":a.act("confirm")
	a.act("begin")
	await create_timer(1.0).timeout
	a.speak("天快亮了。预约时间是四点十七分。")
	await create_timer(3).timeout
	a.fx.play("finish")
	await create_timer(1.5).timeout
	a.set_process(false)
	a.director.cue("work")
	await create_timer(3).timeout
	a.director.cue("rush")
	await create_timer(3).timeout
	a.director.cue("silent")
	await create_timer(1.5).timeout
	a.director.cue("night")
	await create_timer(3).timeout
	var wav=AudioStreamWAV.new()
	wav.data=frames
	wav.mix_rate=int(AudioServer.get_mix_rate()/4)
	wav.format=AudioStreamWAV.FORMAT_16_BITS
	wav.save_to_wav(OS.get_executable_path().get_base_dir().path_join("../work/mix.wav"))
	print("MASTER BUS captured ",wav.get_length())
	AudioServer.remove_bus_effect(0,0)
	a.shutdown()
