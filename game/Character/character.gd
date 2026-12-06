extends CharacterBody2D
class_name PlayerCharacter

@export var base_speed : float = 350.0 
@export var base_jump_speed : float = -500

@onready var actual_speed : float = base_speed
@onready var actual_jump_speed : float = base_jump_speed

@onready var coyote_time : Timer = $CoyoteTime

const ACCELERATION = 5
const GRAVITY = 300
const WALLJUMP_KICKBACK = 200

func get_character_gravity() -> Vector2:
	if velocity.y < 0:
		return get_gravity()
	else:
		return get_gravity() * 1.5

func check_for_walljump() -> void:
	if is_on_wall():
		
		if Input.is_action_pressed("left"):
			velocity.x = WALLJUMP_KICKBACK + actual_speed
		elif Input.is_action_pressed("right"):
			velocity.x = -WALLJUMP_KICKBACK + -actual_speed
		else:
			return
		velocity.y = actual_jump_speed / 2

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_character_gravity() * delta
	
	if is_on_floor() or not coyote_time.is_stopped():
		if Input.is_action_just_pressed("up"):
			velocity.y = actual_jump_speed
	elif Input.is_action_just_pressed("up"):
		check_for_walljump()
	if velocity.y < 0:
		if Input.is_action_just_released("up"):
			velocity.y *= 0.5
	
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
	
	
	
