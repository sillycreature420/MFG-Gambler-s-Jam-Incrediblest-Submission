extends Control
class_name GameTimer

@onready var timer = $Timer
@onready var timer_text = $TimerText
@onready var camera = get_parent()
@onready var lose_screen : LoseScreen = camera.get_node("LoseScreen")
var remaining_time = 60
var max_time = 60

func _ready() -> void:
	TimerEventBus.begin_game_timer.connect(start_timer)
	TimerEventBus.restart_game_timer.connect(restart)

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
		lose_screen.start_loss_sequence()
		timer.stop()
		return
	timer_text.text = str(remaining_time)
