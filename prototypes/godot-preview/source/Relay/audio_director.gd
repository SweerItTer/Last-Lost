extends Node
## Global scene music. Load only named in-game assets, never a user-supplied path.
const TRACKS := ["theme", "work", "rush", "idle", "night"]
const FADE := 0.7
const QUIET := 0.35
var _decks: Array[AudioStreamPlayer] = []
var _clips: Dictionary = {}
var _active := -1
var _wanted := ""
var _gain: Array[float] = [0.0, 0.0]
var _from: Array[float] = [0.0, 0.0]
var _elapsed := FADE
var _duck := false
var _bed := 1.0
var lp=AudioEffectLowPassFilter.new()
var trims=[1.0,1.0]
var warmth=1.0
var blend=1.0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	for bus in [&"Music", &"SFX"]:
		if AudioServer.get_bus_index(bus) < 0:
			AudioServer.add_bus()
			var idx := AudioServer.bus_count-1
			AudioServer.set_bus_name(idx, bus)
			AudioServer.set_bus_send(idx, &"Master")
	lp.cutoff_hz=18000
	lp.resonance=.1
	AudioServer.add_bus_effect(AudioServer.get_bus_index("Music"),lp)
	for i in 2:
		var deck := AudioStreamPlayer.new()
		deck.bus = &"Music"
		deck.volume_db = -80
		add_child(deck)
		_decks.append(deck)
	set_process(false)

func levels(master:int, music:int, sfx:int) -> void:
	var gains := {&"Master":master, &"Music":music, &"SFX":sfx}
	for bus in gains:
		var idx := AudioServer.get_bus_index(bus)
		if idx == -1: continue
		var value := clampi(gains[bus],0,100)
		AudioServer.set_bus_mute(idx,value == 0)
		AudioServer.set_bus_volume_db(idx,linear_to_db(maxf(.0001, value * .01)))

func _track(id:String) -> AudioStream:
	if id not in TRACKS: return null
	if id in ["idle","night"]:
		_clips[id]=_track("theme")
		return _clips[id]
	if not _clips.has(id):
		var path := "res://music/%s.ogg" % id
		if not ResourceLoader.exists(path): return null
		var ogg := ResourceLoader.load(path) as AudioStreamOggVorbis
		if not ogg: return null
		ogg.loop = true
		_clips[id] = ogg
	return _clips[id]

func cue(id:String, duck:bool=false) -> void:
	if _duck != duck:
		_duck = duck
		set_process(true)
	if _wanted == id: return
	_wanted = id
	var clip := _track(id)
	_active = -1
	if clip:
		# Reversing a fade reuses the still-playing deck.
		for i in 2:
			if _decks[i].playing and _decks[i].stream == clip:
				_active = i
				break
		if _active == -1:
			_active = 0 if _gain[0] <= _gain[1] else 1
			var deck := _decks[_active]
			deck.stop()
			deck.volume_db = -80
			_gain[_active] = 0.0
			trims[_active]={"rush":.36,"work":1.12}.get(id,.83)
			deck.stream = clip
			deck.play()
	_from.assign(_gain)
	_elapsed = 0.0
	set_process(true)

func _process(delta:float) -> void:
	var shade=0.045 if _wanted=="night" else (.24 if _wanted=="idle" else 1.0)
	blend=move_toward(blend,.39 if _wanted=="night" else .72 if _wanted=="idle" else 1.0,delta*1.5)
	warmth=move_toward(warmth,shade,delta*1.6)
	lp.cutoff_hz=warmth*18000
	var target := QUIET if _duck else 1.0
	_bed = move_toward(_bed, target, delta * 4)
	_elapsed = minf(FADE,_elapsed + delta)
	var t := smoothstep(0.0, FADE, _elapsed)
	for i in 2:
		_gain[i] = lerpf(_from[i], 1.0 if i == _active else 0.0, t)
		_decks[i].volume_db = linear_to_db(maxf(.0001, _gain[i] * _bed * trims[i] * blend))
		if _elapsed >= FADE and i != _active:
			_decks[i].stop()
	if _elapsed >= FADE and _bed == target:
		set_process(false)

func _exit_tree() -> void:
	for deck in _decks: deck.stop()
