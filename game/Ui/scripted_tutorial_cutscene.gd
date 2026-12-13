extends Control

@onready var talkative_text_box: TalkativeText = $TalkativeTextBox
@onready var military_man: Sprite2D = $MilitaryMan
@onready var button: Button = $Button


const GENERAL_MILITANT_MAN_V_1 = preload("uid://bgbxvv0xbtq0r")
const GENERAL_MILITANT_MAN_V_3 = preload("uid://cssbji4cci5d7")
const GENERAL_MILITANT_MAN_V_2 = preload("uid://cbol84eycmegr")


var stage_counter : int = 0

func _ready() -> void:
	button.pressed.connect(progress_scene)
	talkative_text_box._start_sentence("*grumble grumble* General Military Man here")
	pass # Replace with function body.


func progress_scene():
	if talkative_text_box.writing:
		talkative_text_box.stop_sentence()
		await talkative_text_box.sentence_cancelled
	print("after cancel")
	print("Stage:" + str(stage_counter))
	
	match stage_counter:
		0: stage_0()
		1: stage_1()
		2: stage_2()
	stage_counter += 1

func stage_0():
	talkative_text_box._start_sentence("We need you to stop the apocolypse")
	military_man.texture = GENERAL_MILITANT_MAN_V_3
	pass

func stage_1():
	talkative_text_box._start_sentence("... WHY?")
	military_man.texture = GENERAL_MILITANT_MAN_V_2

func stage_2():
	talkative_text_box._start_sentence("... WHY?")
	TimerEventBus.start_game.emit()
	queue_free()
