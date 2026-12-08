extends StaticBody2D
class_name DeathFloor


@onready var death_detector = $DeathDetector

func _process(_delta: float) -> void:
	if death_detector.get_overlapping_bodies():
		var bodies = death_detector.get_overlapping_bodies()
		for body in bodies:
			if body is PlayerCharacter:
				body._on_restart()
