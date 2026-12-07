extends Control
class_name GameTimer

@onready var timer = $Timer
@onready var timer_text = $TimerText


var remaining_time = 60
var max_time = 10

func _ready() -> void:
	TimerEventBus.begin_game_timer.connect(start_timer)
	TimerEventBus.restart_game_timer.connect(restart)
	TimerEventBus.item_obtained.connect(increase_max_time)
	TimerEventBus.game_restarted.connect(on_game_restart)

func on_game_restart():
	timer.stop()
	pass

func increase_max_time(time_increase : float = 10):
	max_time += time_increase

func restart() -> void:
	remaining_time = max_time
	timer_text.text = str(max_time)
	start_timer()

func start_timer() -> void:
	timer.start()

func timer_second_passed() -> void:
	remaining_time -= 1
	if remaining_time < 0:
		timer_text.text = "Times Up!"
		TimerEventBus.timer_ended.emit()
		timer.stop()
		return
	timer_text.text = str(remaining_time)
