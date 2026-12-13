extends Node
class_name TimerEventBusClass

signal start_game
##Call to begin the game timer
signal begin_game_timer
##Call to restart the game timer
signal restart_game_timer
signal less_than_10_seconds
##Called when the timer reaches 0
signal timer_ended
##Called when the "retry" button has been pressed on the lose screen
signal game_restarted
##Called when an item is added to the list
signal item_obtained

signal player_died

signal player_won
var player_has_won : bool = false
var timer : GameTimer
