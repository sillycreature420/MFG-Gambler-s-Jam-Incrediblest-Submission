extends RigidBody2D
class_name ClownHazard

@onready var area_2d: Area2D = $Area2D
var lifetime : float = 1

@export var clown_pics : Array[CompressedTexture2D]
@onready var sprite_2d: Sprite2D = $Sprite2D

func _ready() -> void:
	
	sprite_2d.texture = clown_pics.pick_random()
	
	area_2d.body_entered.connect(TimerEventBus.game_restarted.emit.unbind(1))
	TimerEventBus.game_restarted.connect(queue_free)
	await get_tree().create_timer(lifetime).timeout
	queue_free()
	pass
