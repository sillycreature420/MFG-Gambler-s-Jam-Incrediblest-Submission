extends RichTextLabel
class_name TalkativeText

signal finished_sentence
signal sentence_cancelled
var cancel_sentence : bool = false
var writing : bool = false
func _ready() -> void:
	_start_sentence("hello there")

func _start_sentence(text_to_write : String, text_speed : float = 0.1, voice : AudioStreamWAV = null):
	
	writing = true
	
	for i in text_to_write.length() + 1:
		if cancel_sentence:
			sentence_cancelled.emit()
			text = ""
			print("cancelling")
			break
		
		text = text_to_write.substr(0, i)
		if voice:
			EffectSpawner.audio_player._play_sound(voice)
		await get_tree().create_timer(text_speed).timeout
	
	if cancel_sentence:
		cancel_sentence = false
		
	else:
		finished_sentence.emit()
	writing = false
		
func stop_sentence():
	if writing:
		cancel_sentence = true
