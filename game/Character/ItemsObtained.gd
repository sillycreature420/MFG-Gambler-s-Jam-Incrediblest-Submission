extends Node2D
class_name ItemsObtainedList

enum AVAILABLE_ITEMS{
		SPRINT_BOOTS,
		SPRING_BOOTS,
		DRILL,
		GRAPPLING_HOOK,
	}

var item_pickup_sprite : Dictionary[AVAILABLE_ITEMS, CompressedTexture2D] = {
	AVAILABLE_ITEMS.SPRINT_BOOTS : preload("uid://brm71wjd1xphy"),
	AVAILABLE_ITEMS.SPRING_BOOTS : preload("uid://bk3sb0l1cc83u"),
	AVAILABLE_ITEMS.GRAPPLING_HOOK : preload("uid://bhyh6r2msfb3s"),
	AVAILABLE_ITEMS.DRILL : preload("uid://b0qy5wj8t7j8p")
}

var items_obtained : Array[AVAILABLE_ITEMS]
var player_character : PlayerCharacter
#region Sprint Boot values

var sprint_boot_speed : float = 300

#endregion

#region Spring Boot values

var spring_boot_base_extra_jumps : int = 1
var spring_boot_available_extra_jumps : int = 0

func add_extra_jumps(new_jumps : int):
	spring_boot_available_extra_jumps += new_jumps
	pass

func set_extra_jumps(new_jumps : int = spring_boot_base_extra_jumps):
	spring_boot_available_extra_jumps = new_jumps
	pass

func remove_extra_jumps(delta_jumps : int = 1):
	spring_boot_available_extra_jumps -= delta_jumps
	pass

#endregion

#region Grappling Hook values

var grappling_hook_container : Node2D
var grappling_hook_scene : PackedScene = preload("uid://iu8m8iax0mbq")
#endregion

func create_new_grappling_hook(player_position : Vector2, ):
	
	var direction_to_fire_hook : Vector2 = player_position.direction_to(get_global_mouse_position())
	var new_grappling_hook : GrapplingHook = grappling_hook_scene.instantiate()
	
	new_grappling_hook.global_position = player_character.global_position
	grappling_hook_container.add_child(new_grappling_hook)
	new_grappling_hook.cast_grapple(direction_to_fire_hook, player_character)
	
	
	pass
	


func load_player_resource():
	#eventually make a player resource that holds a list of keys 
	pass


func add_item(new_item_gained : AVAILABLE_ITEMS) -> bool:
	
	if items_obtained.has(new_item_gained):
		push_warning("Attempted to add an item you already have " + str(new_item_gained))
		return false
	else:
		items_obtained.append(new_item_gained)
		print(str(new_item_gained) + " added to list of obtained items")
		TimerEventBus.item_obtained.emit()
		return true

func has_item(item_to_check : AVAILABLE_ITEMS) -> bool:
	
	if items_obtained.has(item_to_check):
		#item is found in item list
		return true
	
	else:
		#item was NOT found in item list :(
		return false


func _unhandled_input(_event: InputEvent) -> void:
	##this is to try fix the right click bug on the web
	pass
