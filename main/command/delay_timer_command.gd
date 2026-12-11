class_name DelayTimerCommand extends Command


@export var duration:= 1.0


var timer: SceneTreeTimer



func execute(_data:= {}) -> Result:

	super(_data)

	timer = Game.get_tree().create_timer(duration)

	timer.timeout.connect(_on_timeout, CONNECT_ONE_SHOT)

	result = Result.PENDING

	return result




func cancel() -> void:

	if timer:

		timer.timeout.disconnect(_on_timeout)

		timer = null

	super()




func pull_command_data() -> void:

	super()

	if data.has("duration"):

		duration = data.duration




func _on_timeout() -> void:

	timer = null

	result = Result.SUCCESS

	executed.emit()
