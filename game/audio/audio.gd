extends AudioStreamPlayer2D

var jump_sound : AudioStreamWAV = preload("uid://bh1u8k5664nnx")
var walk_sound : AudioStreamWAV = preload("uid://brwi6vt8kewnn")

func _ready() -> void:
	PlayerEvents.jumped.connect(play_sound.bind("Jump"))
	PlayerEvents.started_walking.connect(play_sound.bind(walk_sound))

func play_sound(sound : AudioStreamWAV) -> void:
	
	play()
	
	#self["stream/initial_clip"] = sound
	#self["parameters/switch_to_clip"] = sound

func stop_sound(sound) -> void:
	#self["parameters/switch_to_clip"] = sound
	stop()
