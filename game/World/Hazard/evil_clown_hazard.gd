extends Hazard
class_name ClownHazard


@export var clown_pics : Array[CompressedTexture2D]
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var area_2d: Area2D = $Area2D
func _ready() -> void:
	super._ready()
	sprite_2d.texture = clown_pics.pick_random()
	
	area_2d.body_entered.connect(TimerEventBus.player_died.emit.unbind(1))
	
	pass
