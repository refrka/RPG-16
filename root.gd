extends Node


@export var launch_mode: Game.GameMode

@export var input_configs: Array[InputConfig]


@export var thief: Entity



func _ready() -> void:

	Inputs.input_configs.assign(input_configs)

	Game.change_state(Game.GameState.ACTIVE)
	
	for child in get_child(0).get_children():
		
		if child is Entity:

			child.initialize()

			child.activate()









func _unhandled_input(event: InputEvent) -> void:

	var movement_component = thief.get_component(MovementComponent)

	if event is InputEventMouseButton and event.is_pressed() and event.button_index == 1:

		var target_position = thief.get_global_mouse_position()

		var dir = Utility.get_cardinal_vector(thief.global_position.direction_to(thief.get_global_mouse_position()))

		movement_component.set_nav_target(target_position)

	if event is InputEventMouseButton and event.is_pressed() and event.button_index == 2:

		if movement_component.mode != MovementComponent.MovementMode.NONE:

			movement_component.set_movement_mode(MovementComponent.MovementMode.NONE)

		else:

			movement_component.set_movement_mode(MovementComponent.MovementMode.NAV)