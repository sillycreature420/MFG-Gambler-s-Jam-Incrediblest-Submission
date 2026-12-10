extends Node

var jump_sound : AudioStreamWAV = preload("uid://bh1u8k5664nnx")
#var walk_sound : AudioStreamWAV = preload("uid://brwi6vt8kewnn")

var walking_sounds : Array[AudioStreamWAV] = [
	preload("uid://brwi6vt8kewnn"),
	preload("uid://qxlxvmhwsedq"),
	preload("uid://c38dsvqrno432"),
	preload("uid://40537622bffl"),
	preload("uid://bw01uaawgbgvk"),
	preload("uid://cst00u0feouna"),
]

var walking_timer : Timer = Timer.new()

func _ready() -> void:
	PlayerEvents.jumped.connect(_play_sound.bind(jump_sound))
	
	walking_timer.wait_time = 0.5 #seconds
	add_child(walking_timer)
	walking_timer.start()
	##When the timer times out, it will play a random sound from the walking list
	walking_timer.timeout.connect(func(): 
		if PlayerEvents.walking: _play_sound(walking_sounds.pick_random(), 1, -20)
		elif PlayerEvents.running: _play_sound(walking_sounds.pick_random(), 2, -10)
	)


func _play_sound(sound : AudioStreamWAV, speed : float = 1, volume : float = 0):
	
	var new_audio_instance : AudioStreamPlayer2D = AudioStreamPlayer2D.new()
	
	new_audio_instance.stream = sound
	new_audio_instance.volume_db = volume
	new_audio_instance.pitch_scale = speed
	add_child(new_audio_instance)
	new_audio_instance.finished.connect(new_audio_instance.queue_free)
	new_audio_instance.play()
	
	
