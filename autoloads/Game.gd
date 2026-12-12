extends Node


signal state_changed



enum GameMode {

	DEFAULT,

	DEBUG,

}



enum GameState {

	MAIN_MENU,

	ACTIVE,

}



var state: GameState


var pause_count:= 0


func change_state(new_state: GameState) -> void:

	state = new_state

	state_changed.emit(new_state)




func add_pause_count() -> void:

	pause_count += 1

	if not is_paused():

		pause()



func remove_pause_count() -> void:

	pause_count = max(0, pause_count - 1)

	if pause_count == 0:

		unpause()



func pause() -> void:

	get_tree().paused = true



func unpause() -> void:

	get_tree().paused = false




func is_paused() -> bool:

	return get_tree().paused
