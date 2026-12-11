class_name BehaviorComponent extends Component



@export var default_behavior: Behavior

@export var combat_behavior: Behavior



var current_behavior: Behavior

var current_target: Entity



func initialize(_entity: Entity) -> void:

	super(_entity)

	entity.vision_sensor.entity_entered.connect(_on_entity_entered_vision_sensor)

	entity.melee_sensor.entity_entered.connect(_on_entity_entered_melee_sensor)

	if default_behavior:

		default_behavior = default_behavior.duplicate(true)

		default_behavior.initialize(entity)

	if combat_behavior:

		combat_behavior = combat_behavior.duplicate(true)

		combat_behavior.initialize(entity)



func activate() -> void:

	change_behavior(default_behavior)




func change_behavior(new_behavior: Behavior) -> void:

	if current_behavior:

		current_behavior.end()

	current_behavior = new_behavior

	current_behavior.start_phase(0, {"actor": entity, "target": current_target})




# PERCEPTION
#
# 1: VisionSensor
#	> Visible entities/sensors, nearest entity/sensor
#
# 2: Entity condition/info
#	> Health, effects, other conditions
#	
# 3: Self condition/info
#	> Health, effects, other conditions
#

# INTENT
#
# 1: Aggression
#	> Attack, target weakest enemy, tactics
#
# 2: Self-preservation
#	> Retreat, defend, heal, recover
#
# 3: Task/chore
#	> No threats, no danger
#
# 4: Choose target
#	> Evaluate possible targets, choose
#
# 5: Priorities
#	> Choose between aggression, self-preservation, tasks

# ACTION (Behavior)
#
# 1: Choose a behavior to fulfill the INTENT







func _on_entity_entered_vision_sensor(_entity: Entity) -> void:

	if combat_behavior and combat_behavior.is_target_valid(_entity):

		current_target = _entity

		change_behavior(combat_behavior)



func _on_entity_entered_melee_sensor(_entity: Entity) -> void:

	pass