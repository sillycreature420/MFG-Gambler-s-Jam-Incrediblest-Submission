extends Area2D


func _ready() -> void:
	##when entered, emit the start timer signal
	body_entered.connect(_start_timer)
	TimerEventBus.game_restarted.connect(func(): set_deferred("monitoring", true))

func _start_timer(body):
	if body is PlayerCharacter:
		TimerEventBus.restart_game_timer.emit()
		set_deferred("monitoring", false)
		EffectSpawner._spawn_effect(EffectSpawner.explosion_effect, global_position + Vector2(0, -100), 0, Vector2(2,2))
		EffectSpawner.world_map_tiles._set_zone(1)
		EffectSpawner.audio_player._play_music(EffectSpawner.audio_player.GAMBLERS_JAM_MAIN_THEME_V_03__COMPRESSED_, 0)
