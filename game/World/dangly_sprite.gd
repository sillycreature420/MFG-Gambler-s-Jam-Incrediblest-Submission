extends Node2D

@onready var anchor: StaticBody2D = $Anchor
@onready var push_area: Area2D = $End/PushArea
@onready var end: RigidBody2D = $End

@export var color_of_connection : Color = Color.BLACK

func _ready() -> void:
	push_area.body_entered.connect(_on_body_push)
	
func _physics_process(delta: float) -> void:
	queue_redraw()

func _on_body_push(body : Node2D):
	
	if body is PlayerCharacter:
		end.linear_velocity = body.velocity


func _draw() -> void:
	draw_line(anchor.global_position, end.global_position, color_of_connection)
