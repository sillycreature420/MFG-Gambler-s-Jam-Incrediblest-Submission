extends RigidBody2D
class_name Hazard


var lifetime : float = 1


func _ready() -> void:
	TimerEventBus.game_restarted.connect(queue_free)
	await get_tree().create_timer(lifetime).timeout
	_finish_lifetime()

func _finish_lifetime():
	queue_free()
