class_name Command extends Resource


@warning_ignore_start("unused_signal")

signal executed


enum Result {

	PENDING,

	SUCCESS,

	FAILURE,

	CANCELLED,

}



## Execute a specific [Command] in a [CommandSet]
@export var result_command_indices: Dictionary[Result, int]

## Change to a specific [BehaviorPhase] on a given Result
@export var result_phase_indices: Dictionary[Result, int]


var actor: Entity

var target: Entity

var data:= {}

var result: Result




func execute(_data:= {}) -> Result:

	data = _data

	pull_command_data()

	result = Result.SUCCESS

	return result




func cancel() -> void:

	result = Result.CANCELLED

	executed.emit()




func pull_command_data() -> void:

	if data.has("actor"):

		actor = data.actor

	if data.has("target"):

		target = data.target






static func run(_data:= {}) -> Command:

	return null