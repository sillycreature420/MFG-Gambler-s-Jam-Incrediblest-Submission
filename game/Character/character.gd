extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var coyote_time : Timer = $CoyoteTime

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("up") and (is_on_floor() or not coyote_time.is_stopped()):
		velocity.y = JUMP_VELOCITY
	
	
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	var was_on_floor = is_on_floor()
	
	move_and_slide()
	
	if was_on_floor != is_on_floor():
		print("coyote time started")
		coyote_time.start()
