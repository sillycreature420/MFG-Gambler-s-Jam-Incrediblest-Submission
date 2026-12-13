extends Area2D

var normal_scale : Vector2
var normal_position : Vector2
@export var extended_position : Vector2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(enlarge_hand)
	TimerEventBus.game_restarted.connect(reset_hand)
	
	await get_tree().create_timer(0.1).timeout
	ItemsObtained.player_character.big_hand_collision.set_physics_process(false)
	normal_scale = ItemsObtained.player_character.big_hand.scale
	normal_position = ItemsObtained.player_character.big_hand.position
	pass # Replace with function body.

func reset_hand():
	ItemsObtained.player_character.big_hand.scale = normal_scale
	ItemsObtained.player_character.big_hand_collision.set_physics_process(false)
	ItemsObtained.player_character.big_hand.position = normal_position
	ItemsObtained.player_character.big_hand.rotation_degrees = 0

func enlarge_hand(body):
	
	if body is PlayerCharacter:
		ItemsObtained.player_character.big_hand.scale = 10 * normal_scale
		ItemsObtained.player_character.big_hand.rotation_degrees = 290
		ItemsObtained.player_character.big_hand.position = extended_position
		ItemsObtained.player_character.big_hand_collision.set_physics_process(true)
