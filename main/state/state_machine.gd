class_name StateMachine extends Node

signal state_changed(new_state: State)


@export var body_states: Array[BodyState]

@export var initial_body_state: BodyState



var active:= false

var current_body_state: BodyState





func initialize(entity: Entity) -> void:

	for state in body_states:

		state.initialize(entity)

	if initial_body_state:

		current_body_state = initial_body_state




func activate() -> void:

	active = true

	if current_body_state:

		current_body_state.enter()




func deactivate() -> void:

	active = false

	if current_body_state:

		current_body_state.exit()




func change_body_state(new_body_state: BodyState) -> void:

	if current_body_state:

		if new_body_state == current_body_state and current_body_state.allow_reenter:

			current_body_state.enter()

			return
		
		current_body_state.exit()

	current_body_state = new_body_state

	current_body_state.enter()

	state_changed.emit(current_body_state)





func request_state(script: Script) -> void:

	var state = get_state(script)

	if state is BodyState:

		change_body_state(state)





func get_state(script: Script) -> State:

	for state in body_states:

		if state.get_script() == script:

			return state

	return null





func _process(delta: float) -> void:

	if current_body_state and active:

		current_body_state.tick(delta)




func _physics_process(delta: float) -> void:

	if current_body_state and active:

		current_body_state.physics_tick(delta)