extends Node
class_name ItemsObtainedList

enum AVAILABLE_ITEMS{
		SPRINT_BOOTS,
		DRILL,
	}

var item_pickup_sprite : Dictionary[AVAILABLE_ITEMS, CompressedTexture2D] = {
	AVAILABLE_ITEMS.SPRINT_BOOTS : preload("uid://c7jcp18fjaaum")
}

var items_obtained : Array[AVAILABLE_ITEMS]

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
		return true
	
	push_error("You should never be seeing this")
	
	pass

func has_item(item_to_check : AVAILABLE_ITEMS) -> bool:
	
	if items_obtained.has(item_to_check):
		#item is found in item list
		return true
	
	else:
		#item was NOT found in item list :(
		return false
