extends Node
class_name AudioPlayer

@onready var music_player: AudioStreamPlayer2D = $AudioStreamPlayer2D
var jump_sound : AudioStreamWAV = preload("uid://bh1u8k5664nnx")


var walking_sounds : Array[AudioStreamWAV] = [
	preload("uid://brwi6vt8kewnn"),
	preload("uid://qxlxvmhwsedq"),
	preload("uid://c38dsvqrno432"),
	preload("uid://40537622bffl"),
	preload("uid://bw01uaawgbgvk"),
	preload("uid://cst00u0feouna"),
]

var running_sounds : Array[AudioStreamWAV] = [
	preload("uid://b1bd6hq0pa740"),
	preload("uid://bn2qw0ytx7itw"),
	preload("uid://drfa1ngthqi6q"),
	preload("uid://b4d1acwwmtcd8"),
	preload("uid://bq6qklilbclo5"),
	preload("uid://dan0tydcsx740"),
	preload("uid://863h5qvgb3bv"),
	preload("uid://u5f7fsf4mobm"),
]
const HOUSE_THEME_COMPRESSED = preload("uid://dmt1y16v3wf5j")
const GAMBLERS_JAM_MAIN_THEME_V_03__COMPRESSED_ = preload("uid://m2md32utd268")

var walking_timer : Timer = Timer.new()
var running_timer : Timer = Timer.new()
func _ready() -> void:
	
	PlayerEvents.jumped.connect(_play_sound.bind(jump_sound))
	EffectSpawner.audio_player = self
	TimerEventBus.start_game.connect(_play_music.bind(HOUSE_THEME_COMPRESSED))
	TimerEventBus.game_restarted.connect(_play_music.bind(HOUSE_THEME_COMPRESSED))
	walking_timer.wait_time = 0.5 #seconds
	running_timer.wait_time = 0.25 #seconds
	add_child(walking_timer)
	add_child(running_timer)
	walking_timer.start()
	running_timer.start()
	
	#_play_music(HOUSE_THEME_COMPRESSED)
	
	##When the timer times out, it will play a random sound from the walking list
	walking_timer.timeout.connect(func(): 
		if PlayerEvents.walking: _play_sound(walking_sounds.pick_random(), 1, -20)
	)
	running_timer.timeout.connect(func():
		if PlayerEvents.running: _play_sound(running_sounds.pick_random(), 1, -10))
	
	


func _play_music(sound : AudioStream, fade_time : float = 0.1):
	
	if !music_player.playing:
		music_player.stream = sound
		music_player.play()
	else:
		
		
		var new_tween : Tween = music_player.create_tween()
		new_tween.tween_property(music_player, "volume_db", -20, fade_time)
		await get_tree().create_timer(fade_time + 0.1).timeout
		new_tween.stop()
		new_tween = music_player.create_tween()
		music_player.stop()
		music_player.stream = sound
		music_player.play()
		new_tween.tween_property(music_player, "volume_db", 0, fade_time)
		
		
	pass
	
	

func _play_sound(sound : AudioStreamWAV, speed : float = 1, volume : float = 0):
	
	var new_audio_instance : AudioStreamPlayer2D = AudioStreamPlayer2D.new()
	
	new_audio_instance.stream = sound
	new_audio_instance.volume_db = volume
	new_audio_instance.pitch_scale = speed
	add_child(new_audio_instance)
	new_audio_instance.finished.connect(new_audio_instance.queue_free)
	new_audio_instance.play()
	
	
