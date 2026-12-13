extends Sprite2D

@export var wiggle_curve : Curve
var time : float = 0


func _physics_process(delta: float) -> void:
	time += delta
	rotation_degrees = wiggle_curve.sample(fmod(time, wiggle_curve.max_domain))
	
