class_name Command extends Resource


@warning_ignore_start("unused_signal")

signal executed


enum Result {

	PENDING,

	SUCCESS,

	FAILURE,

	CANCELLED,

}



var actor: Entity

var target_entity: Entity

var data:= {}

var result: Result




func execute(_data:= {}) -> Result:

	data = _data

	if data.has("actor"):

		actor = data.actor

	if data.has("target_entity"):

		target_entity = data.target_entity

	result = Result.SUCCESS

	return result




static func run(_data:= {}) -> Command:

	return null