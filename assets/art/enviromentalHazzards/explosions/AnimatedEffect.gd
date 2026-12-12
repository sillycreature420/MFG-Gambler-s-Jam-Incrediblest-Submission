extends AnimatedSprite2D
class_name AnimatedEffect




func _ready() -> void:
	print("effect spawned")
	animation_finished.connect(queue_free)
	pass
