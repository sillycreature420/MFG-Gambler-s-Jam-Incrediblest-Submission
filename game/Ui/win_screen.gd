extends Control

@onready var color_rect: ColorRect = $ColorRect

@onready var starting_alpha : float = color_rect.color.a
@onready var rich_text_label_5: RichTextLabel = $RichTextLabel5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	TimerEventBus.player_won.connect(slowly_appear)
	color_rect.color.a = 0
	pass # Replace with function body.

func slowly_appear():
	var new_tween = create_tween()
	
	rich_text_label_5.text = "in " + str(int(TimerEventBus.timer.max_time - TimerEventBus.timer.remaining_time)) + " seconds" 
	new_tween.tween_property(color_rect, "color:a", starting_alpha, 3)
	
	visible = true
