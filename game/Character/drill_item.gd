extends Node
class_name Drill_Item

var drill_active = false
var is_drilling = false
const DRILLING_SPEED_BUFFER: int = 2 # How much velocity is lost when drilling
@onready var character : PlayerCharacter = get_parent()
@onready var in_object_detector : Area2D = $InObjectDetector
@onready var casts : Node2D = $Casts

func _input(_event: InputEvent) -> void:
	if ItemsObtained.has_item(ItemsObtained.AVAILABLE_ITEMS.DRILL):
		if Input.is_action_just_pressed("Drill"):
			drill_active = true
			print("Drill started")
		if Input.is_action_just_released("Drill"):
			if in_object_detector.get_overlapping_bodies() == []:
				print(in_object_detector.get_overlapping_bodies())
				print("Drill ended")
				drill_active = false
				if is_drilling:
					change_drilling_mode(false)

func _process(_delta: float) -> void:
	if drill_active == true and is_drilling == false and character.using_grappling_hook == false:
		for cast: RayCast2D in casts.get_children():
			cast.force_raycast_update()
			if cast.get_collider():
				change_drilling_mode(true)
				print("I'm drill drill drilling")
	elif drill_active == true and is_drilling == true:
		for cast: RayCast2D in casts.get_children():
			cast.force_raycast_update()
			if cast.get_collider():
				return
		if in_object_detector.has_overlapping_bodies():
			return
		change_drilling_mode(false)

func change_drilling_mode(mode: bool) -> void:
	is_drilling = mode
	character.actual_speed = 350
	character.get_node("CollisionShape").set_deferred("disabled", mode)
	character.gravity_enabled = not mode
	character.can_sprint = not mode
	character.can_jump = not mode
	character.can_grapple = not mode
	if mode == true:
		character.velocity = character.velocity/DRILLING_SPEED_BUFFER
		character.velocity.y = 0
	elif not Input.is_action_pressed("Drill"):
		drill_active = false
		
