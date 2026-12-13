extends Node2D

@export var launch_velocity : Vector2 = Vector2.ZERO
@export var launch_angular_velocity : float = 0
@export var lifetime : float = 1
@export var spawntime : float = 1
@export var spawn_angle : float = 0
@export var spawn_points : Array[Vector2]
@export var spawn_timing_offset : float = 0
var point_counter : int = 0
@export var clown_instance : PackedScene
@onready var clown_timer: Timer = $ClownTimer



func _ready() -> void:
	clown_timer.timeout.connect(_spawn_clown)
	TimerEventBus.game_restarted.connect(restart)
	clown_timer.wait_time = spawntime
	_spawn_clown()
	restart()
	

func restart():
	
	point_counter = 0
	await get_tree().create_timer(spawn_timing_offset).timeout
	clown_timer.start()
	
	pass

func get_next_point() -> Vector2:
	
	var new_spawn_point : Vector2 = spawn_points[point_counter]
	point_counter += 1
	if point_counter >= spawn_points.size():
		point_counter = 0
	return new_spawn_point
	
	

func _spawn_clown():
	#print("spawning clown")
	var new_clown : Hazard = clown_instance.instantiate()
	#print(new_clown)
	new_clown.linear_velocity = launch_velocity
	new_clown.angular_velocity = launch_angular_velocity
	new_clown.lifetime = lifetime
	new_clown.rotation_degrees = spawn_angle
	new_clown.position = get_next_point()
	#print(new_clown.position)
	add_child(new_clown)
	
	new_clown.apply_impulse(launch_velocity)
	
	pass
