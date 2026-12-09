class_name BehaviorPhase extends Resource


signal phase_index_requested(index: int)


@export var commands: Array[BehaviorPhase]

@export var next_phase_index:= -1


var command_index:= -1

var command_data:= {}




func start() -> void:

	execute_command_index(0)



func execute_command_index(index: int) -> void:

	command_index = index

	var command = commands[index]

	command.executed.connect(_on_command_executed.bind(command))




func next_command() -> void:

	var next_command_index = command_index + 1

	if not is_index_valid(next_command_index):

		phase_index_requested.emit(next_phase_index)




func is_index_valid(index: int) -> bool:

	return commands.size() - 1 >= index








func _on_command_executed(command: BehaviorCommand) -> void:

	if command.result_phase_indices.has(command.result):

		var phase_index = command.result_phase_indices[command.result]

		phase_index_requested.emit(phase_index)