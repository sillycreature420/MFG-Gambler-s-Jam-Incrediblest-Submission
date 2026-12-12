extends Control
class_name LoseScreen


func _ready() -> void:
	TimerEventBus.timer_ended.connect(start_loss_sequence)
	TimerEventBus.player_died.connect(start_loss_sequence)

func start_loss_sequence() -> void:
	visible = true
	
func retry_button_clicked() -> void:
	TimerEventBus.game_restarted.emit()
	visible = false
