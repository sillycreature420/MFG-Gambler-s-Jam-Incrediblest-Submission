extends Area2D


func _ready() -> void:
	##when entered, emit the start timer signal
	body_entered.connect(_start_timer)

func _start_timer(body):
	if body is PlayerCharacter:
		TimerEventBus.begin_game_timer.emit()
		queue_free()
