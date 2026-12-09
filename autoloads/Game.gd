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





func change_state(new_state: GameState) -> void:

	state = new_state

	state_changed.emit(new_state)