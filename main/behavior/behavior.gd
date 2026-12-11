class_name Behavior extends Resource




@export var target_blacklist: Array[EntityDef]

@export var target_whitelist: Array[EntityDef]

@export var phases: Array[BehaviorPhase]


var phase_index:= -1

var actor: Entity



func initialize(_actor: Entity) -> void:

	actor = _actor

	for phase in phases:

		phase.phase_index_requested.connect(_on_phase_index_requested)

	





func start_phase(index: int, data:= {}) -> void:

	if not is_index_valid(index):

		return

	phase_index = index

	var phase = phases[index]

	phase.command_data.assign(data)

	phase.execute_command_index(0)




func end() -> void:

	if is_index_valid(phase_index):

		var phase = phases[phase_index]

		phase.end()





func is_target_valid(target: Entity) -> bool:

	if target_blacklist.has(target.def):

		return false

	if not target_whitelist.is_empty() and not target_whitelist.has(target):

		return false

	return true




func is_index_valid(index: int) -> bool:

	return phases.size() - 1 >= index and index != -1





func _on_phase_index_requested(index: int) -> void:

	if is_index_valid(index):
		
		start_phase(index)




	