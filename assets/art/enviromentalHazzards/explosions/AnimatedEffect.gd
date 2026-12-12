extends AnimatedSprite2D
class_name AnimatedEffect

@export var sound_effects : Array[AudioStreamWAV]


func _ready() -> void:
	print("effect spawned")
	
	if sound_effects.size() > 0:
		EffectSpawner.audio_player._play_sound(sound_effects.pick_random())
	
	animation_finished.connect(queue_free)
	pass
