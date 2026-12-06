extends Control
class_name GameTimer

@onready var timer = $Timer
@onready var timer_text = $TimerText
var remaining_time = 60

func _ready() -> void:
	start_timer()

func start_timer() -> void:
	timer.start()

func timer_second_passed() -> void:
	remaining_time -= 1
	if remaining_time < 0:
		timer_text.text = "Times Up!"
		timer.stop()
		return
	timer_text.text = str(remaining_time)
