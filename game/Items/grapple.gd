extends RigidBody2D
class_name GrapplingHook

@export var grapple_speed : float = 100
@export var grapple_launch_speed : float = 1000
@export var grapple_flight_time : float = 1
@onready var area_2d: Area2D = $Area2D
@onready var sprite_2d: Sprite2D = $Sprite2D


var locked_position : Vector2 = Vector2.ZERO
var returning : bool = false
var locked_onto_body : bool = false
var player_character : PlayerCharacter

var restarted = false

func _ready() -> void:
	area_2d.body_entered.connect(on_grapple_grab)
	TimerEventBus.timer_ended.connect(restart)
	TimerEventBus.game_restarted.connect(restart)

func restart() -> void:
	queue_free()

func _physics_process(_delta: float) -> void:
	
	if locked_onto_body and Input.is_action_pressed("LeftClick") and !returning:
		##FIXME holy freaking zoom goes so fast
		#print("attempting velocity change")
		#print(player_character.global_position.direction_to(locked_position) * grapple_speed)
		player_character.velocity += player_character.global_position.direction_to(locked_position) * grapple_speed
	
	
	if Input.is_action_just_released("LeftClick") and !returning:
		return_to_player()
	
	if returning:
		fly_towards_player()
	
	queue_redraw()
	pass

func cast_grapple(direction : Vector2, player: PlayerCharacter):
	PlayerEvents.cast_grapple.emit()
	
	player_character = player
	apply_impulse(direction * grapple_speed * 10)
	sprite_2d.rotation = direction.angle()
	
	await get_tree().create_timer(grapple_flight_time).timeout
	if !locked_onto_body:
		return_to_player()
	
	pass

func return_to_player():
	print("returning to player")
	returning = true
	freeze = false
	linear_velocity = Vector2.ZERO
	PlayerEvents.stopped_grappling_in.emit()
	pass

func fly_towards_player():
	linear_velocity = global_position.direction_to(player_character.global_position) * grapple_launch_speed * 2
	gravity_scale = 0

func on_grapple_grab(body : Node2D):
	print(body)
	if body is PlayerCharacter and returning:
		player_character.using_grappling_hook = false
		queue_free()
	if returning or body is PlayerCharacter: return
	
	linear_velocity = Vector2.ZERO
	set_deferred("freeze", true)
	locked_position = global_position
	print("locked onto body")
	locked_onto_body = true
	queue_redraw()
	PlayerEvents.started_grappling_in.emit()
	pass

func _draw() -> void:
	
	if player_character:
		#print("drawing")
		
		var vector_between : Vector2 = player_character.global_position - global_position
		#print(vector_between)
		draw_line(Vector2.ZERO, vector_between, Color.BLACK)
		
	
