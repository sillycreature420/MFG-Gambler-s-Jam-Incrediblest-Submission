extends Node2D

@onready var kill_area: Area2D = $KillArea
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	kill_area.body_entered.connect(kill_player)
	animated_sprite_2d.play()
	pass # Replace with function body.


func kill_player(body : Node2D):
	
	if body is PlayerCharacter:
		TimerEventBus.game_restarted.emit()
	
