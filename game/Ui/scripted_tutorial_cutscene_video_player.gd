extends Control

@onready var video_stream_player: VideoStreamPlayer = $VideoStreamPlayer
@onready var button: Button = $Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button.pressed.connect(video_stream_player.play)
	button.pressed.connect(button.queue_free)
	video_stream_player.finished.connect(TimerEventBus.start_game.emit)
	video_stream_player.finished.connect(queue_free)
	pass # Replace with function body.
