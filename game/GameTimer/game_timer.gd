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
	TimerEventBus.player_died.connect(on_game_restart)
	TimerEventBus.player_won.connect(on_game_restart)
	timer_text.add_theme_font_size_override("normal_font_size", 10)
	TimerEventBus.timer = self

func on_game_restart():
	timer.stop()
	timer_text.add_theme_font_size_override("normal_font_size", 10) 
	timer_text.text = ""
	pass

func increase_max_time(time_increase : float = 10):
	max_time += time_increase

func restart() -> void:
	remaining_time = max_time
	timer_text.text = str(int(max_time))
	timer_text.add_theme_font_size_override("normal_font_size", 10) 
	start_timer()

func start_timer() -> void:
	timer.start()

func timer_second_passed() -> void:
	remaining_time -= 1
	
	if remaining_time < 10:
		TimerEventBus.less_than_10_seconds.emit()
	
	if remaining_time < 0:
		timer_text.text = "0"
		TimerEventBus.player_died.emit()
		timer.stop()
		return
	print(   int( (max_time / remaining_time) * 10) )
	
	if !sign(int( (max_time / remaining_time) * 10)):
		timer_text.text = ""
		return
	
	timer_text.add_theme_font_size_override("normal_font_size", int((max_time / remaining_time) * 10 )+ 10) 
	timer_text.text = str(int(remaining_time))
