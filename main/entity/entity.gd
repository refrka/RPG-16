class_name Entity extends PhysicsBody2D


@export var def: EntityDef


@export_group("Child nodes")

@export var body_sprite: Sprite2D

@export var body_collision: CollisionShape2D

@export var vision_sensor: Sensor

@export var components: Array[Component]

@export var state_machine: StateMachine




var initialized:= false

var active:= false


var component_registry: Dictionary[Script, Component]



func initialize() -> void:

	if initialized:

		return
	
	initialized = true

	if vision_sensor:

		vision_sensor.initialize(self)

	for component in components:

		component.initialize(self)

		component_registry[component.get_script()] = component

	state_machine.initialize(self)





func activate() -> void:

	if active:

		return

	active = true

	components.map(func(c): c.activate())

	state_machine.activate()




func deactivate() -> void:

	if not active:

		return

	active = false

	components.map(func(c): c.deactivate())

	state_machine.deactivate()





func get_component(script: Script) -> Component:

	if component_registry.has(script):

		return component_registry[script]

	for component in components:

		if component.get_script() == script:

			return component

	return null