extends Node2D
class_name BigRedButton

@export var max_push : float = 1000

@onready var push_area: Area2D = $RigidBody2D/PushArea
@onready var rigid_body_2d: RigidBody2D = $RigidBody2D
@onready var starting_position : Vector2 = global_position
var pressed : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	push_area.body_entered.connect(_push)
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	
	#if rigid_body_2d.linear_velocity.x <= 0:
		#rigid_body_2d.linear_velocity.x = 0
	
	#rigid_body_2d.linear_velocity.y = 0
	
	#if rigid_body_2d.global_position.x >= max_push + starting_position.x and !pressed:
		#rigid_body_2d.freeze = true
		#pressed = true
		#print("Wow it is like totally pressed")
		#TimerEventBus.player_won.emit()
	pass

func _push(body : Node2D):
	
	if body is PlayerCharacter or body is BigHand:
		
		print("pushing")
		print(body.previous_velocity)
		rigid_body_2d.apply_impulse(ItemsObtained.player_character.previous_velocity)
		rigid_body_2d.angular_velocity = 15
		await get_tree().create_timer(1.0).timeout
		if !TimerEventBus.player_has_won:
			TimerEventBus.player_won.emit()
			print("fail safe")
		
	
