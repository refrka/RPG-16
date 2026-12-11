class_name BehaviorPhase extends Resource


signal phase_index_requested(index: int)


@export var commands: Array[Command]

@export var next_phase_index:= -1


var command_index:= -1

var command_data:= {}




func start() -> void:

	execute_command_index(0)





func end() -> void:

	if is_index_valid(command_index):

		var command = commands[command_index]

		if command.result == Command.Result.PENDING:

			command.executed.disconnect(_on_command_executed)

			command.cancel()

	command_data.clear()

			



func execute_command_index(index: int) -> void:

	command_index = index

	var command = commands[index]

	command.executed.connect(_on_command_executed.bind(command), CONNECT_ONE_SHOT)

	command.execute(command_data)




func next_command() -> void:

	var next_index = command_index + 1

	# Increment the index by default, but check for explicit command indices after

	if is_index_valid(command_index):

		var command = commands[command_index]

		if command.result_command_indices.has(command.result):

			next_index = command.result_command_indices[command.result]

	if not is_index_valid(next_index):

		phase_index_requested.emit(next_phase_index)

	else:

		execute_command_index(next_index)




func is_index_valid(index: int) -> bool:

	return commands.size() - 1 >= index








func _on_command_executed(command: Command) -> void:

	if command.result_phase_indices.has(command.result):

		var phase_index = command.result_phase_indices[command.result]

		phase_index_requested.emit(phase_index)

		return

	next_command()