class_name MovementComponent extends Component


signal target_reached

signal move_started

signal move_ended

signal move_velocity_applied(velocity: Vector2)


enum MovementMode {

	NAV,

	DIR,

	INPUT,

	NONE,

}

@export var nav_agent: NavigationAgent2D

@export var mode: MovementMode



var move_dir:= Vector2.ZERO



var move_left_pressed:= false

var move_right_pressed:= false

var move_up_pressed:= false

var move_down_pressed:= false



var input_update_timer:= 0.0




func initialize(_entity: Entity) -> void:
	
	super(_entity)

	nav_agent.velocity_computed.connect(_on_velocity_computed)

	nav_agent.navigation_finished.connect(_on_navigation_finished)





func halt() -> void:

	set_move_dir(Vector2.ZERO)

	entity.velocity = Vector2.ZERO

	nav_agent.set_velocity(Vector2.ZERO)

	set_nav_target(entity.global_position, true)




func get_move_velocity() -> Vector2:

	var velocity = move_dir * get_move_speed()

	return velocity



func get_move_speed() -> float:

	return entity.def.move_speed




func get_input_dir() -> Vector2:

	var input_dir:= Vector2.ZERO

	if move_left_pressed:

		input_dir += Vector2.LEFT

	if move_right_pressed:

		input_dir += Vector2.RIGHT

	if move_up_pressed:

		input_dir += Vector2.UP

	if move_down_pressed:

		input_dir += Vector2.DOWN

	return input_dir




func get_nav_dir() -> Vector2:

	var nav_dir:= Vector2.ZERO

	if not nav_agent.is_navigation_finished():

		var next_path_position = nav_agent.get_next_path_position()

		nav_dir = entity.global_position.direction_to(next_path_position)

	return nav_dir




func set_nav_target(target_position: Vector2, exact:= false) -> void:

	nav_agent.target_desired_distance = 1.0 if exact else 8.0

	nav_agent.target_position = target_position




func set_move_dir(dir: Vector2) -> void:

	move_dir = dir



func set_movement_mode(new_mode: MovementMode) -> void:

	mode = new_mode



func apply_velocity(velocity: Vector2) -> void:

	var current_velocity = entity.velocity

	entity.velocity = velocity

	entity.move_and_slide()

	if current_velocity == Vector2.ZERO and velocity != Vector2.ZERO:

		move_started.emit()

	if current_velocity != Vector2.ZERO and velocity == Vector2.ZERO:

		move_ended.emit()

	if velocity != current_velocity:

		move_velocity_applied.emit(velocity)




func update_inputs() -> void:

	move_left_pressed = Input.is_action_pressed("move_left")

	move_right_pressed = Input.is_action_pressed("move_right")

	move_up_pressed = Input.is_action_pressed("move_up")

	move_down_pressed = Input.is_action_pressed("move_down")





func _on_velocity_computed(velocity: Vector2) -> void:

	if not mode == MovementMode.NAV:

		return

	apply_velocity(velocity)





func _on_navigation_finished() -> void:

	nav_agent.target_desired_distance = 8.0

	target_reached.emit()





func _unhandled_input(event: InputEvent) -> void:

	if not active or mode != MovementMode.INPUT:

		return

	if event.is_action("move_left") and Inputs.is_action_allowed("move_left"):

		move_left_pressed = event.is_pressed()

	if event.is_action("move_right") and Inputs.is_action_allowed("move_right"):

		move_right_pressed = event.is_pressed()

	if event.is_action("move_up") and Inputs.is_action_allowed("move_up"):

		move_up_pressed = event.is_pressed()

	if event.is_action("move_down") and Inputs.is_action_allowed("move_down"):

		move_down_pressed = event.is_pressed()




func _physics_process(delta: float) -> void:

	if not active or mode == MovementMode.NONE:

		return

	match mode:

		MovementMode.INPUT:

			input_update_timer -= delta

			if input_update_timer <= 0.0:

				update_inputs()

				input_update_timer = 0.5

			move_dir = get_input_dir()

		MovementMode.NAV:

			move_dir = get_nav_dir()

	var velocity = get_move_velocity()

	if mode == MovementMode.NAV:

		nav_agent.set_velocity(velocity)

	else:

		apply_velocity(velocity)