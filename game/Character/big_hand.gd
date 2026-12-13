extends RigidBody2D
class_name BigHand

var previous_velocity : Vector2

func _physics_process(delta: float) -> void:
	previous_velocity = linear_velocity
