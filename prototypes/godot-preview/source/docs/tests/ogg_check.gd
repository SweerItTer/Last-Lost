extends SceneTree
var rate=AudioServer.get_mix_rate()
var bytes=PackedByteArray()
var fails=0
func _initialize():
	run.call_deferred()
func check(v,s):
	print("PASS " if v else "FAIL ",s)
	if not v:fails+=1
func run():
	var d=load("res://audio_director.gd").new()
	root.add_child(d)
	print("rate ",rate)
	for name in ["theme","work","rush"]:
		var track=d._track(name)
		var p=track.instantiate_playback()
		p.start(0.0)
		var n=roundi(track.get_length()*rate)
		var a=p.mix_audio(1.0,int(n*3.1))
		check(p.get_loop_count()==3 and a.size()>=n*3 and track.loop,name+" three wraps")
		p.stop()
		bytes=PackedByteArray()
		for j in range(n*3+int(rate/2)):
			if j%4:continue
			var sum=0.0
			for k in 4:
				var z=a[j+k]
				sum+=z.x+z.y
			var start=bytes.size()
			bytes.resize(start+2)
			var fade=clampf(minf(j,n*3+int(rate/2)-j)/(rate*.03),0.,1.)
			bytes.encode_s16(start,int(clampf(sum*.11,-1.,1.)*32000*fade))
		var recording=AudioStreamWAV.new()
		recording.data=bytes
		recording.format=AudioStreamWAV.FORMAT_16_BITS
		recording.mix_rate=int(rate/4)
		recording.save_to_wav(ProjectSettings.globalize_path("res://../../work/listen_"+name+".wav"))
		var mx=0.
		var energy=0.
		var silence=0
		var longest=0
		var exact=0
		var longestzero=0
		var step=0.
		var clip=0
		var peakdiff=0.
		for j in range(1,n+1):
			var z=a[j]
			var amp=maxf(absf(z.x),absf(z.y))
			if amp>1:clip+=1
			mx=maxf(mx,amp)
			energy+=z.length_squared()
			silence=silence+1 if amp<0.001 else 0
			longest=maxi(longest,silence)
			exact=exact+1 if amp==0.0 else 0
			longestzero=maxi(longestzero,exact)
			var diff=(z-a[j-1]).abs()
			step=maxf(step,maxf(diff.x,diff.y))
		print(name,"  duration ",n/rate," peak ",mx," RMS ",sqrt(energy/n*.5)," quiet ms ",1000.*longest/rate," step ",step," over ",clip," zero_frames ",longestzero," tail_quiet ",silence)
		for loop in range(1,4):
			var i=n*loop
			var least=1000.
			var shift=0
			for delta in range(-500,501):
				var err=0.
				for m in range(35,385,3):
					err+=(a[i+m+delta]-a[m]).length_squared()
				if err<least:
					least=err
					shift=delta
			var jump=0.
			var zeros=0
			var longestgap=0
			var rms=0.
			var error=0.
			for j in range(-441,441):
				var diff=(a[i+j]-a[i+j-1]).abs()
				jump=maxf(jump,maxf(diff.x,diff.y))
				rms+=a[i+j].length_squared()
				zeros=zeros+1 if a[i+j].length_squared()<1e-6 else 0
				longestgap=maxi(zeros,longestgap)
				if j>20:error=maxf(error,(a[i+j]-a[j]).length())
			print("wrap ",loop," step20ms ",jump," RMS ",sqrt(rms/1764.)," shift ",shift," residual ",least," quiet_frames ",longestgap)
	d.levels(88,0,38)
	check(AudioServer.is_bus_mute(AudioServer.get_bus_index("Music")) and not AudioServer.is_bus_mute(AudioServer.get_bus_index("SFX")),"music mute independent")
	d.levels(80,50,0)
	check(AudioServer.is_bus_mute(AudioServer.get_bus_index("SFX")) and not AudioServer.is_bus_mute(AudioServer.get_bus_index("Music")),"sfx mute independent")
	d.cue("theme")
	d._process(.7)
	check(d._gain[d._active]==1 and d._decks[d._active].playing,"theme")
	d.cue("work")
	d._process(.35)
	check(absf(d._gain[0]-.5)<.001 and absf(d._gain[1]-.5)<.001,"crossfade")
	d.cue("theme")
	d._process(.7)
	check(d._gain[d._active]==1 and not d._decks[1-d._active].playing,"reversal")
	d.cue("theme",true)
	d._process(.3)
	check(absf(d._bed-.35)<.001,"duck")
	d.cue("theme",false)
	d._process(.3)
	check(d._bed==1,"restore")
	for k in ["idle","night","rush"]:
		d.cue(k)
		d._process(.7)
		check(d._decks[d._active].stream==d._clips[k],k)
	d.cue("")
	d._process(.7)
	check(not d._decks[0].playing and not d._decks[1].playing,"stop")
	d.queue_free()
	await create_timer(.85).timeout
	quit(fails)
