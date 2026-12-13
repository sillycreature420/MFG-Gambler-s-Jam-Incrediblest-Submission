extends Node

var map_visuals_container : Node2D

var explosion_effect : PackedScene = preload("uid://ttj1d1bujc0r")
var world_map_tiles : ModulatableTileMapLayer
var audio_player : AudioPlayer
func _spawn_effect(effect : PackedScene, global_pos : Vector2, rotation_deg : float = 0, scale : Vector2 = Vector2(1,1) , parent  : Node2D = map_visuals_container):
	
	#print("spawning new effect")
	
	var new_effect : AnimatedEffect = effect.instantiate()
	
	new_effect.global_position = global_pos
	new_effect.rotation_degrees = rotation_deg
	new_effect.scale *= scale
	
	parent.add_child(new_effect)
	new_effect.play()
	
	pass
	
