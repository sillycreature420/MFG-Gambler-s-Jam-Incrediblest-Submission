extends RigidBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite_2d.play()
	body_entered.connect(kill_player)
	pass # Replace with function body.


func kill_player(body : Node2D):
	
	print("body")
	
	if body is PlayerCharacter:
		TimerEventBus.game_restarted.emit()
	
	else:
		queue_free()
