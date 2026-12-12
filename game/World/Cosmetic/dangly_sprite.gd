extends Node2D

@onready var anchor: StaticBody2D = $Anchor
@onready var push_area: Area2D = $End/PushArea
@onready var end: RigidBody2D = $End

@export var color_of_connection : Color = Color.BLACK
@export var show_connection : bool = false

@export var self_aligning : bool = false
@onready var target_upright_angle = rotation_degrees
@export var uprightness_strength = 1
func _ready() -> void:
	push_area.body_entered.connect(_on_body_push)
	
func _physics_process(delta: float) -> void:
	queue_redraw()
	
	if self_aligning:
		end.rotation_degrees = move_toward(end.rotation_degrees, target_upright_angle, uprightness_strength)

func _on_body_push(body : Node2D):
	print("body found")
	if body is PlayerCharacter:
		print("hit by character")
		end.linear_velocity = body.velocity
		
		end.angular_velocity = (body.velocity.length() / 100) * sign(body.velocity.x)


func _draw() -> void:
	if show_connection:
		draw_line(anchor.position, end.position, color_of_connection)
