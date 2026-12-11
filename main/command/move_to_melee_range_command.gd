class_name MoveToMeleeRangeCommand extends Command



var timer: SceneTreeTimer



func execute(_data:= {}) -> Result:

	super(_data)

	if not actor.melee_sensor.entity_entered.is_connected(_on_entity_entered_melee_sensor):

		actor.melee_sensor.entity_entered.connect(_on_entity_entered_melee_sensor)

	var movement_component = actor.get_component(MovementComponent)

	movement_component.set_nav_target(target.global_position)

	set_timer()

	result = Result.PENDING

	return result





func cancel() -> void:

	var movement_component = actor.get_component(MovementComponent)

	movement_component.halt()

	cancel_timer()

	super()





func set_timer() -> void:

	if timer:

		cancel_timer()

	timer = Game.get_tree().create_timer(0.5)

	timer.timeout.connect(_on_timeout)

	


func cancel_timer() -> void:

	if timer:

		timer.timeout.disconnect(_on_timeout)

		timer = null





func _on_timeout() -> void:

	if not is_instance_valid(target):

		result = Result.FAILURE

		executed.emit()

		return

	var movement_component = actor.get_component(MovementComponent)

	movement_component.set_nav_target(target.global_position)

	set_timer()





func _on_entity_entered_melee_sensor(entity: Entity) -> void:

	if entity == target:

		var movement_component = actor.get_component(MovementComponent)

		movement_component.halt()

		cancel_timer()

		result = Result.SUCCESS

		executed.emit()