class_name BehaviorComponent extends Component


enum Temperament {

	PASSIVE,

	AGGRESSIVE,

	DEFENSIVE,

}

@export var behaviors: Array[Behavior]

@export var temperament: Temperament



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