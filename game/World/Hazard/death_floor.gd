extends Area2D
class_name DeathFloor

func body_entered(body) -> void:
	if body is PlayerCharacter:
		print("Die")
		
		TimerEventBus.game_restarted.emit()
