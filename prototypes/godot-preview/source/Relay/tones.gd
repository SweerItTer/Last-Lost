extends Node
## Local 8-bit sound bank. One independent voice per group.
const RATE := 22050
# Each note holds starting Hz, ending Hz, milliseconds, peak and noise mix.
const SCORE := {
	"char": [[690, 590, 28, .062, 0]],
	"menu": [[900, 1174, 44, .12, 0]],
	"door": [[290, 148, 55, .17, .23], [0, 0, 45, 0, 0], [131, 63, 170, .24, .08]],
	"item": [[659, 659, 68, .16, 0], [988, 988, 122, .14, 0]],
	"finish": [[392, 392, 92, .16, 0], [494, 494, 92, .16, 0], [587, 587, 92, .16, 0], [784, 784, 112, .16, 0], [988, 988, 340, .15, 0]],
	"error": [[233, 196, 85, .15, .02], [185, 147, 135, .15, .02]],
	"unlock": [[587, 587, 65, .15, 0], [880, 880, 80, .14, 0], [1175, 1175, 198, .13, 0]],
	"step": [[184, 86, 66, .115, .30]]
}
const GROUP := {"char":0, "step":1, "menu":2, "error":2, "item":3, "door":4, "unlock":5, "finish":5}
var _voices: Array[AudioStreamPlayer] = []
var _bank := {}
var _syllable := 0
var _foot := false
var volume: int = 100:
	set(value):
		volume = clampi(value, 0, 100)
		for voice in _voices:
			voice.volume_db = linear_to_db(maxf(.0001, volume * .01))
			if volume == 0:
				voice.stop()

func _ready() -> void:
	for i in 6:
		var voice := AudioStreamPlayer.new()
		voice.bus = &"SFX"
		add_child(voice)
		_voices.append(voice)
	volume = volume
	for id in SCORE:
		_bank[id] = _bake(SCORE[id])

func _bake(notes: Array) -> AudioStreamWAV:
	var wave := AudioStreamWAV.new()
	wave.format = AudioStreamWAV.FORMAT_8_BITS
	wave.mix_rate = RATE
	var data := PackedByteArray()
	var rng := RandomNumberGenerator.new()
	rng.seed = 71811
	for note in notes:
		var count := roundi(note[2] * RATE / 1000.0)
		var phase := 0.0
		var grain := 0.0
		for i in count:
			var u := float(i) / (count - 1)
			phase = fmod(phase + lerpf(note[0], note[1], u) / RATE, 1.0)
			var tri := 4.0 * absf(phase - .5) - 1.0
			var pulse := 1.0 if phase < .22 or phase > .78 else -1.0
			grain = .55 * grain + .45 * rng.randf_range(-1, 1)
			var tone := lerpf(.8 * tri + .2 * pulse, grain, note[4])
			var envelope := minf(i / 35.0, 1.0) * (1.0 - u) * (1.0 - .5 * u)
			data.append(roundi(127 * note[3] * envelope * tone) & 255)
	wave.data = data
	return wave

func play(id: String) -> void:
	if volume == 0 or not _bank.has(id):
		return
	var voice := _voices[GROUP[id]]
	var pitch := 1.0
	if id == "char":
		pitch = [1.0, .91, 1.04, .96, 1.09, .93][_syllable % 6]
		_syllable += 1
	elif id == "step":
		_foot = not _foot
		pitch = 1.0 if _foot else .88
	voice.pitch_scale = pitch
	if voice.stream != _bank[id]:
		voice.stream = _bank[id]
	voice.play()

func hush() -> void:
	if not _voices.is_empty():
		_voices[0].stop()
	_syllable = 0

func _exit_tree() -> void:
	for voice in _voices:
		voice.stop()

