class_name MovementComponent extends Component



enum Mode {

	INPUT,

	NAV,

	DIR,

}


@export var mode: Mode



var move_dir:= Vector2.ZERO

