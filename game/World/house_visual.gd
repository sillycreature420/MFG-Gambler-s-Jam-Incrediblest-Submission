extends Node2D

@onready var house_closed: Sprite2D = $HouseClosed
@onready var fade_out_point: Node2D = $FadeOutPoint

@export var max_distance_till_fade : float
@export var fade_curve : Curve

var fading : bool = false 

func _ready() -> void:
	fading = true
	print("fading true")
	

func _process(delta: float) -> void:
	if !fading: return
	
	var distance : float = get_distance_between_player_and_point()
	var fade_value : float = fade_value_from_distance(distance)
	set_fade_on_house_closed(fade_value)
	print(fade_value)

func get_distance_between_player_and_point() -> float:
	return ItemsObtained.player_character.global_position.distance_to(fade_out_point.global_position)

func fade_value_from_distance(distance : float) -> float:
	var fade_percen = distance / max_distance_till_fade
	fade_percen = clampf(fade_percen, 0, 1)
	return fade_percen
	

func set_fade_on_house_closed(fade_value):
	
	##Sets the alpha (transparency) of the sprite relative to the point on the curve
	house_closed.modulate = Color(1,1,1,fade_curve.sample(fade_value))
	
	pass
	
