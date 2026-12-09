class_name State extends Node



@export var allow_reenter:= false

var active:= false

var entity: Entity


var animation_component: AnimationComponent




func initialize(_entity: Entity) -> void:

	entity = _entity

	animation_component = entity.get_component(AnimationComponent)




func enter() -> void:

	active = true



func exit() -> void:

	active = false




func tick(_delta: float) -> void:

	pass



func physics_tick(_delta: float) -> void:

	pass