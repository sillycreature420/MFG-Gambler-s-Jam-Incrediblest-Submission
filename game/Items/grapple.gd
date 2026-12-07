extends RigidBody2D
class_name GrapplingHook

@export var grapple_speed : float = 100
@export var grapple_launch_speed : float = 1000
@onready var area_2d: Area2D = $Area2D
var locked_position : Vector2 = Vector2.ZERO
var returning : bool = false
var locked_onto_body : bool = false
var player_character : PlayerCharacter

func _ready() -> void:
	area_2d.body_entered.connect(on_grapple_grab)


func _physics_process(delta: float) -> void:
	
	if locked_onto_body and Input.is_action_pressed("LeftClick") and !returning:
		##FIXME holy freaking zoom goes so fast
		#print("attempting velocity change")
		#print(player_character.global_position.direction_to(locked_position) * grapple_speed)
		player_character.velocity += player_character.global_position.direction_to(locked_position) * grapple_speed
	
	
	if locked_onto_body and Input.is_action_just_released("LeftClick"):
		return_to_player()
	
	pass

func cast_grapple(direction : Vector2, player: PlayerCharacter):
	player_character = player
	apply_impulse(direction * grapple_speed * 10)
	
	await get_tree().create_timer(3.0).timeout
	player_character.using_grappling_hook = false
	queue_free()
	pass

func return_to_player():
	returning = true
	linear_velocity = Vector2.ZERO
	freeze = false
	##begin velocitying towards the player until you reach the player collider and then queue free
	linear_velocity = global_position.direction_to(player_character.global_position * grapple_launch_speed)
	gravity_scale = 0
	
	await get_tree().create_timer(1.0).timeout
	player_character.using_grappling_hook = false
	queue_free()
	
	
	pass

func on_grapple_grab(body : Node2D):
	if returning: return
	
	linear_velocity = Vector2.ZERO
	set_deferred("freeze", true)
	locked_position = global_position
	print("locked onto body")
	locked_onto_body = true
	pass

func _draw() -> void:
	
	if player_character:
		
		draw_line(player_character.global_position, global_position, Color.BLACK)
		
	
