extends Node2D

@onready var grappling_hook_container: Node2D = $GrapplingHookContainer

func _ready() -> void:
	ItemsObtained.grappling_hook_container = grappling_hook_container
