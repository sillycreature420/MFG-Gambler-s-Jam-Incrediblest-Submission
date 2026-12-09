extends Node2D
class_name Drill_Item

var drill_active = false
var is_drilling = false
const DRILLING_SPEED_BUFFER: int = 2 # How much velocity is lost when drilling
@onready var character : PlayerCharacter = get_parent()
@onready var in_object_detector : Area2D = $InObjectDetector

@onready var drill_left_cast: RayCast2D = $Casts/DrillLeftCast
@onready var drill_right_cast: RayCast2D = $Casts/DrillRightCast

var drill_speed : float = 800
var drill_kick_strength : float

var casts : Array[RayCast2D]

func _ready() -> void:
	casts.append(drill_left_cast)
	casts.append(drill_right_cast)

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

func check_rays_for_walls(_casts : Array[RayCast2D]) -> bool:
	
	for cast in _casts:
		cast.force_raycast_update()
		if cast.get_collider():
			return true

	return false
	

func _process(delta: float) -> void:
	
	print(delta)
	
	if drill_active:
		
		if !is_drilling and !character.using_grappling_hook:
			if check_rays_for_walls(casts):
				##entering wall
				
				##set the strength of the kick out the wall based off the velocity of the player while entering
				drill_kick_strength = abs(character.velocity).length() / DRILLING_SPEED_BUFFER
				drill_kick_strength = clampf(drill_kick_strength, 300, 9999999)
				
				
				##reduce the hitbox of the detector while drilling so leaving feels snappier and faster
				#FIXME using get kinda sucks here but getting it to work first
				var collision_shape : CollisionShape2D = in_object_detector.get_child(0) as CollisionShape2D
				
				#collision_shape.shape
				
				
				change_drilling_mode(true)
				print("I'm drill drill drilling")
		
		elif is_drilling:
			
			move_player_towards_mouse(delta)
			
			if check_rays_for_walls(casts):
				return
			if in_object_detector.has_overlapping_bodies():
				return
			##exiting wall
			
			print("exiting wall")
			character.velocity += find_angle_vector_between_player_and_mouse() * drill_kick_strength
			
			change_drilling_mode(false)
	

func move_player_towards_mouse(delta : float):
	character.velocity = find_angle_vector_between_player_and_mouse() * drill_speed * delta * 100
	pass

func find_angle_vector_between_player_and_mouse() -> Vector2:
	return (get_global_mouse_position() - character.global_position).normalized()

func change_drilling_mode(mode: bool) -> void:
	is_drilling = mode

	character.collision_shape.set_deferred("disabled", mode)
	character.gravity_enabled = not mode
	character.can_move = not mode
	character.can_jump = not mode
	character.can_grapple = not mode
	if mode == true:
		
		pass
	elif not Input.is_action_pressed("Drill"):
		drill_active = false
		
