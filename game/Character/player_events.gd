extends Node

signal started_walking #
signal stopped_walking #
var walking : bool = false
var running : bool = false
signal started_running #
signal stopped_running #
signal jumped #
signal double_jumped #
signal wall_jumped #

signal cast_grapple #
signal started_grappling_in #
signal stopped_grappling_in #
signal started_drilling #
signal stopped_drilling #

func _ready() -> void:
	started_walking.connect(_change_walking.bind(true))
	stopped_walking.connect(_change_walking.bind(false))
	started_running.connect(_change_running.bind(true))
	stopped_running.connect(_change_running.bind(false))
	
	pass


func _change_walking(walk_state):
	walking = walk_state

func _change_running(run_state):
	running = run_state
