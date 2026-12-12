extends TileMapLayer
class_name ModulatableTileMapLayer
@export var zone_one_color : Color

func _ready() -> void:
	EffectSpawner.world_map_tiles = self

func _set_zone(zone_number : int):
	
	match zone_number:
		1: modulate = zone_one_color
		_: modulate = Color.WHITE
	
