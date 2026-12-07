extends Area2D


func _ready() -> void:
	##when entered, emit the start timer signal
	body_entered.connect(_start_timer)
	TimerEventBus.game_restarted.connect(func(): set_deferred("monitoring", true))

func _start_timer(body):
	if body is PlayerCharacter:
		TimerEventBus.restart_game_timer.emit()
		set_deferred("monitoring", false)
		
