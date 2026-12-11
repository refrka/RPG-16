class_name CommandSet extends Resource


signal commands_executed(commands: Array[Command])


@export var commands: Array[Command]



var command_data:= {}

var command_index:= 0



func execute_all(_command_data:= {}) -> void:

	command_data = _command_data

	execute_command(0)




func execute_command(_command_index: int) -> void:

	command_index = _command_index

	var command = commands[command_index]
	
	match command.execute(command_data):

		Command.Result.SUCCESS:

			next_command()

		Command.Result.PENDING:

			command.executed.connect(_on_command_executed.bind(command), CONNECT_ONE_SHOT)

	



func next_command() -> void:

	var next_index = command_index + 1

	if is_index_valid(next_index):

		execute_command(next_index)

	else:

		commands_executed.emit()




func is_index_valid(index: int) -> bool:

	return commands.size() - 1 >= index







func _on_command_executed(command: Command) -> void:

	command_data.assign(command.data)

	if command.result_command_indices.has(command.result):

		var next_index = command.result_command_indices[command.result]

		if is_index_valid(next_index):

			execute_command(next_index)

			return

	next_command()