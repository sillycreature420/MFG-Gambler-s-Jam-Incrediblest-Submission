extends CharacterBody2D
class_name PlayerCharacter

@export var base_speed : float = 300.0 
@export var base_jump_speed : float = -400

@onready var actual_speed : float = base_speed
@onready var actual_jump_speed : float = base_jump_speed

@onready var coyote_time : Timer = $CoyoteTime

const ACCELERATION = 5

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("up") and (is_on_floor() or not coyote_time.is_stopped()):
		velocity.y = actual_jump_speed
	
	
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = move_toward(velocity.x, direction * actual_speed, actual_speed * ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, actual_speed * ACCELERATION * 2 * delta)
	
	var was_on_floor = is_on_floor()
	
	move_and_slide()
	
	if was_on_floor != is_on_floor():
		coyote_time.start()
	
	if Input.is_action_pressed("Sprint") and ItemsObtained.has_item(ItemsObtained.AVAILABLE_ITEMS.SPRINT_BOOTS):
		print("started sprinting")
		#replace magic number with sprint speed variable in item autoload
		actual_speed = base_speed + 200.0
	else:
		actual_speed = base_speed
	
	
	
