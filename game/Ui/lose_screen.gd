extends Control
class_name LoseScreen

@onready var camera = get_parent()
@onready var character : PlayerCharacter = camera.get_parent()
@onready var game_timer : GameTimer = camera.get_node("GameTimer")

func start_loss_sequence() -> void:
	visible = true
	character.set_physics_process(false)
	character.velocity = Vector2(0,0)

func retry_button_clicked() -> void:
	game_timer.restart()
	character.position = Vector2(0,0) # Change if starting location is changed
	character.set_physics_process(true)
	visible = false

func quit_button_clicked() -> void:
	get_tree().quit()
