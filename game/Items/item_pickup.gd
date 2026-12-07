extends Node2D
class_name ItemPickup

@export var item_type : ItemsObtainedList.AVAILABLE_ITEMS
@onready var item_sprite: Sprite2D = $ItemSprite
@onready var pickup_area: Area2D = $PickupArea


func _ready() -> void:

	pickup_area.body_entered.connect(attempt_pickup)

	set_item_sprite()
	
	
	pass

func set_item_sprite():
	
	if ItemsObtained.item_pickup_sprite.has(item_type):
		item_sprite.texture = ItemsObtained.item_pickup_sprite[item_type]
	else:
		push_error("Item " + ItemsObtained.AVAILABLE_ITEMS.keys()[item_type] + " has no sprite assigned in ItemsObtainedList")
	
	
	pass

func attempt_pickup(body : Node2D):
	
	if body is PlayerCharacter:
		ItemsObtained.add_item(item_type)
		queue_free()
	else:
		pass
	pass
