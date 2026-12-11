class_name SetFaceDirCommand extends Command



enum Direction {

	LEFT,

	RIGHT,

	UP,

	DOWN

}

@export var face_dir: Direction


var dir_vectors:= {

	Direction.LEFT: Vector2.LEFT,

	Direction.RIGHT: Vector2.RIGHT,

	Direction.UP: Vector2.UP,

	Direction.DOWN: Vector2.DOWN,

}




func execute(_data:= {}) -> Result:

	super(_data)

	var animation_component = actor.get_component(AnimationComponent)

	animation_component.set_face_dir(dir_vectors[face_dir])

	result = Result.SUCCESS

	return result



func pull_command_data() -> void:

	super()

	if data.has("face_dir"):

		face_dir = data.face_dir