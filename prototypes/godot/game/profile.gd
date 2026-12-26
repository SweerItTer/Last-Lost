extends RefCounted

const FIELDS=preload("res://campaign.gd").KEYS
var data: Dictionary = {
	"save": {}, "chapters": {}, "skin": "", "volume": 70,
	"fullscreen": false, "keys": {}, "pads": {},
	"hard": false, "speed": 24, "music": 26,"sfx": 70, "gallery": {}
}
var path := "user://lastlost-v3.dat"
var recovered := false

func _init():
	var args := OS.get_cmdline_user_args()
	if args.has("--qa"):
		path = "user://lastlost-campaign-qa.dat"
		if args.has("--save-test"):
			path = "user://lastlost-save-test.dat"

func capture(g, pos: Vector2, visited: Array, skin: String) -> Dictionary:
	var snap := {"pos":[pos.x,pos.y], "visited":visited, "skin":skin}
	for field in FIELDS:
		if field in g: snap[field] = g.get(field)
	return snap.duplicate(true)

func restore(g, snapshot: Dictionary) -> void:
	# Changing room can cancel transfers. Restore room before any ephemeral state.
	var copy := snapshot.duplicate(true)
	for field in FIELDS:
		if copy.has(field) and field in g:
			g.set(field, copy[field])

func _read(file_path: String) -> Dictionary:
	if not FileAccess.file_exists(file_path): return {}
	var f := FileAccess.open(file_path, FileAccess.READ)
	if not f or f.get_length() < 40 or f.get_length() > 4194304: return {}
	if f.get_32()!=0x524C5902: return {}
	var digest := f.get_buffer(32)
	var payload := f.get_buffer(f.get_length()-36)
	if digest != _hash(payload): return {}
	# Object deserialization stays disabled.
	var value = bytes_to_var(payload)
	if not value is Dictionary: return {}
	for name in ["save","chapters","keys","pads"]:
		if not value.get(name) is Dictionary: return {}
	if not value.get("skin") is String or not value.get("fullscreen") is bool: return {}
	if typeof(value.get("volume")) not in [TYPE_INT,TYPE_FLOAT]: return {}
	return value

func _hash(payload: PackedByteArray) -> PackedByteArray:
	var h := HashingContext.new()
	h.start(HashingContext.HASH_SHA256)
	h.update(payload)
	return h.finish()

func load_data() -> bool:
	for suffix in ["",".tmp",".bak"]:
		var loaded := _read(path+suffix)
		if not loaded.is_empty():
			loaded.merge({"hard":false,"speed":24,"sfx":70,"gallery":{}})
			# Builds with automatic unlocks had no rank field. Preserve those grants.
			for snap in [loaded.save]+loaded.chapters.values():
				if snap is Dictionary and snap.has("stage") and not snap.has("rank"):
					snap.merge({"rank":mini(3,snap.stage),"points":maxi(0,snap.stage-3),
						"hard":false,"accepted":snap.stage<4 and snap.room<4,
						"rest":0.0,"deadline":0.0})
			data = loaded
			recovered = suffix != ""
			return true
	return false

func _write(file_path: String) -> bool:
	var f := FileAccess.open(file_path,FileAccess.WRITE)
	if not f: return false
	var payload := var_to_bytes(data)
	f.store_32(0x524C5902)
	f.store_buffer(_hash(payload))
	f.store_buffer(payload)
	f.flush()
	f.close()
	return not _read(file_path).is_empty()

func archive() -> bool:
	if data.save.is_empty(): return true
	var stamp := Time.get_datetime_string_from_system().replace(":","-")
	return _write(path+"."+stamp+"-"+str(Time.get_ticks_usec())+".previous")

func flush() -> bool:
	var d := DirAccess.open("user://")
	if not d: return false
	var name := path.get_file()
	# Leave any recovered .tmp untouched until its replacement validates.
	if not _write(path+".pending"): return false
	if d.rename(name+".pending",name+".tmp") != OK: return false
	if not _read(path).is_empty():
		if d.rename(name,name+".bak") != OK: return false
	if d.rename(name+".tmp",name) != OK: return false
	recovered = false
	return true
