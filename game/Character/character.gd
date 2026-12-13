extends CharacterBody2D
class_name PlayerCharacter

@export var base_speed : float = 350.0 
@export var base_jump_speed : float = -500

@export var pre_speed_acceleration : float = 5
@export var post_speed_acceleration : float = 2

@export var fast_fall_multiplier : float = 2

@onready var actual_speed : float = base_speed
@onready var actual_jump_speed : float = base_jump_speed

@onready var coyote_time : Timer = $CoyoteTime
@onready var walljump_timer: Timer = $WalljumpTimer
@onready var walljump_right_cast: RayCast2D = $WalljumpRightCast
@onready var walljump_left_cast: RayCast2D = $WalljumpLeftCast

@onready var collision_shape: CollisionShape2D = $CollisionShape
@onready var big_hand: Sprite2D = $CharacterSprite/BigHand
@onready var big_hand_collision: RigidBody2D = $CharacterSprite/BigHand/RigidBody2D

@onready var face_animated: AnimatedSprite2D = $CharacterSprite/PcHead/AnimatedSprite2D

@onready var spawn_location : Vector2 = global_position

var acceleration
var using_grappling_hook : bool = false
var gravity_enabled = false
var can_move = false
var can_grapple = false
var can_jump = false
var previous_velocity : Vector2
const GRAVITY = 300
const WALLJUMP_KICKBACK = 250

func _ready() -> void:
	TimerEventBus.player_died.connect(_on_timer_end)
	TimerEventBus.game_restarted.connect(_on_restart)
	ItemsObtained.player_character = self
	TimerEventBus.start_game.connect(start_game)
	TimerEventBus.player_won.connect(_on_timer_end)
	TimerEventBus.less_than_10_seconds.connect(panic_animation)

func panic_animation():
	face_animated.play("panic")

func start_game():
	gravity_enabled = true
	can_move = true
	can_grapple = true
	can_jump = true

func _on_timer_end():
	set_physics_process(false)
	EffectSpawner._spawn_effect(EffectSpawner.explosion_effect, global_position)
	visible = false
	velocity = Vector2.ZERO

func _on_restart():
	global_position = spawn_location
	velocity = Vector2.ZERO
	visible = true
	using_grappling_hook = false
	set_physics_process(true)
	face_animated.play("default")

func get_character_gravity() -> Vector2:
	if not gravity_enabled:
		return Vector2(0,0)
	if velocity.y < 0:
		return get_gravity()
	else:
		return get_gravity() * 1.5

func check_for_walljump() -> bool:
	var wall_direction = cast_rays()
	if wall_direction != 0 or is_on_wall():
		
		if wall_direction == -1:
			velocity.x = WALLJUMP_KICKBACK + actual_speed
		elif wall_direction == 1:
			velocity.x = -WALLJUMP_KICKBACK + -actual_speed
		else:
			return false
		velocity.y = actual_jump_speed
		walljump_timer.start()
		return true
	return false

##Cast rays both left and right to find a wall to wall jump on, this allows us to tweak the
##forgiveness of the wall jump
func cast_rays() -> int:
	
	##BUG the raycast does not ask if the body it finds is a wall, this means an enemy could in theory
	##be wall jumped off, could be fun but also could be unwanted
	
	walljump_left_cast.enabled = true
	walljump_left_cast.force_raycast_update()
	
	if walljump_left_cast.get_collider():
		print("left wall")
		##BUG if there are two walls close too close to each other and the player inbetween, the left
		##wall takes priority, this should never come or nor be a problem, but is a thing
		return -1
	
	walljump_left_cast.enabled = false
	
	walljump_right_cast.enabled = true
	walljump_right_cast.force_raycast_update()
	
	if walljump_right_cast.get_collider():
		print("right wall")
		return 1
	
	print("no wall")
	return 0
	

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("LeftClick") and \
	 !using_grappling_hook and \
	 ItemsObtained.has_item(ItemsObtained.AVAILABLE_ITEMS.GRAPPLING_HOOK) and \
	 is_physics_processing() and \
	 can_grapple == true:
		##create a grappling hook
		##cast it
		print("cast")
		using_grappling_hook = true
		
		ItemsObtained.create_new_grappling_hook(global_position)
		
		pass
	pass


func movement(delta: float):
	
	
	if Input.is_action_just_pressed("Sprint") and ItemsObtained.has_item(ItemsObtained.AVAILABLE_ITEMS.SPRINT_BOOTS) and can_move:
		PlayerEvents.started_running.emit()
		PlayerEvents.stopped_walking.emit()
	
	##Check if sprinting, if yes increase actual speed
	if Input.is_action_pressed("Sprint") and ItemsObtained.has_item(ItemsObtained.AVAILABLE_ITEMS.SPRINT_BOOTS) and can_move:
		#replace magic number with sprint speed variable in item autoload
		actual_speed = base_speed + ItemsObtained.sprint_boot_speed
		PlayerEvents.started_running.emit()
	else:
		actual_speed = base_speed
		PlayerEvents.stopped_running.emit()
	
	
	if not is_on_floor():
		PlayerEvents.stopped_walking.emit()
		PlayerEvents.stopped_running.emit()
		if Input.is_action_pressed("down"):
			velocity.y = clampf(velocity.y, 0, 99999)
			velocity += get_character_gravity() * fast_fall_multiplier * delta
		else:
			velocity += get_character_gravity() * delta
	else:
		ItemsObtained.set_extra_jumps()
	
	if Input.is_action_just_pressed("up") and can_jump:
		if is_on_floor() or not coyote_time.is_stopped():
			velocity.y = actual_jump_speed
			PlayerEvents.jumped.emit()
		elif check_for_walljump():
			PlayerEvents.wall_jumped.emit()
			pass
		elif ItemsObtained.has_item(ItemsObtained.AVAILABLE_ITEMS.SPRING_BOOTS) and \
		ItemsObtained.spring_boot_available_extra_jumps > 0:
			velocity.y = actual_jump_speed
			print("double jump")
			PlayerEvents.double_jumped.emit()
			EffectSpawner._spawn_effect(EffectSpawner.explosion_effect, global_position + Vector2(0, 80), 180)
			ItemsObtained.remove_extra_jumps()
		
	if velocity.y < 0:
		if Input.is_action_just_released("up"):
			velocity.y *= 0.5
	
	
	
	
	
	var direction := Input.get_axis("left", "right")
	
	if direction:
		
		
		if !PlayerEvents.walking and is_on_floor() and !Input.is_action_pressed("Sprint"):
			PlayerEvents.started_walking.emit()
		
		## If you the speed you are currently at is higher than the actual speed *and* you are holding in the
		## direction of the speed, then make deacceleration and acceleration 0, so you can retain your speed
		if abs(velocity.x) >= actual_speed and sign(velocity.x) == direction or !walljump_timer.is_stopped():
			acceleration = 0
		else:
			## otherwise if you are below the speed or holding the other way, accelerate/deaccelerate quickly 
			acceleration = pre_speed_acceleration
	
		velocity.x = move_toward(velocity.x, direction * actual_speed, actual_speed * acceleration * delta)
	else:
		##if no direction, come to a stop quickly
		velocity.x = move_toward(velocity.x, 0, actual_speed * pre_speed_acceleration * 2 * delta)
		PlayerEvents.stopped_walking.emit()
		PlayerEvents.stopped_running.emit()
	



func _physics_process(delta: float) -> void:
	
	if can_move: 
		movement(delta)
	
	
	var was_on_floor = is_on_floor()
	
	move_and_slide()
	
	if was_on_floor != is_on_floor():
		coyote_time.start()
	
	previous_velocity = velocity
	
	
	
