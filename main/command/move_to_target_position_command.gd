class_name MoveToTargetPositionCommand extends Command



@export var target_position: Vector2

@export var exact:= false





func execute(_data:= {}) -> Result:

	super(_data)

	var movement_component = actor.get_component(MovementComponent)

	movement_component.target_reached.connect(_on_target_reached, CONNECT_ONE_SHOT)

	movement_component.set_nav_target(target_position, exact)

	result = Result.PENDING

	return result




func cancel() -> void:

	var movement_component = actor.get_component(MovementComponent)

	movement_component.halt()

	super()




func pull_command_data() -> void:

	super()

	if data.has("target_position"):

		target_position = data.target_position

	if data.has("exact"):

		exact = data.exact




func _on_target_reached() -> void:

	data.erase("target_position")

	result = Result.SUCCESS

	executed.emit()




static func run(_data:= {}) -> Command:

	var command = MoveToTargetPositionCommand.new()

	command.execute(_data)

	return command