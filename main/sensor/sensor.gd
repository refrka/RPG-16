class_name Sensor extends Area2D


signal entity_entered(entity: Entity)

signal entity_exited(entity: Entity)

signal sensor_entered(sensor: Sensor)

signal sensor_exited(sensor: Sensor)


@export var collision_shape: CollisionShape2D



var active:= false

var entity: Entity


var entities: Array[Entity]

var sensors: Array[Sensor]




func initialize(_entity: Entity = null) -> void:

	entity = _entity

	body_entered.connect(_on_body_entered)

	body_exited.connect(_on_body_exited)

	area_entered.connect(_on_area_entered)

	area_exited.connect(_on_area_exited)




func activate() -> void:

	active = true



func deactivate() -> void:

	active = false

	entities.clear()

	sensors.clear()



func get_nearest_entity() -> Entity:

	var nearest_entity: Entity = null

	var nearest_distance:= INF

	for _entity in entities:

		var distance = global_position.distance_squared_to(_entity.global_position)

		if not nearest_entity or distance < nearest_distance:

			nearest_entity = _entity

			nearest_distance = distance

	return nearest_entity





func get_nearest_sensor() -> Sensor:

	var nearest_sensor: Sensor = null

	var nearest_distance:= INF

	for sensor in sensors:

		var distance = global_position.distance_squared_to(sensor.global_position)

		if not nearest_sensor or distance < nearest_distance:

			nearest_sensor = sensor

			nearest_distance = distance

	return nearest_sensor





func _on_body_entered(body: Variant) -> void:

	if not active:

		return

	if body is Entity and not body == entity and not entities.has(body):

		entities.append(body)

		entity_entered.emit(body)



func _on_body_exited(body: Variant) -> void:

	if not active:

		return

	if body is Entity and entities.has(body):

		entities.erase(body)

		entity_exited.emit(body)



func _on_area_entered(area: Area2D) -> void:

	if not active:

		return

	if area is Sensor and not sensors.has(area):

		sensors.append(area)

		sensor_entered.emit(area)



func _on_area_exited(area: Area2D) -> void:

	if not active:

		return

	if area is Sensor and sensors.has(area):

		sensors.erase(area)

		sensor_exited.emit(area)