class_name Behavior extends Resource




@export var phases: Array[BehaviorPhase]


var phase_index:= -1





func initialize(actor: Entity) -> void:

	var command_data = { "actor": actor }

	for phase in phases:

		phase.command_data = command_data

		phase.phase_index_requested.connect(_on_phase_index_requested)





func start_phase(index: int) -> void:

	phase_index = index

	var phase = phases[index]

	phase.execute_command_index(0)





func is_index_valid(index: int) -> bool:

	return phases.size() - 1 >= index





func _on_phase_index_requested(index: int) -> void:

	if is_index_valid(index):
		
		start_phase(index)