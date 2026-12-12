class_name InteractionComponent extends Component



## The entity that owns this component interacts with the interaction_target
var interaction_target: Entity


## The entity that owns this component is interacted with by the interacting_source
var interacting_source: Entity







func is_interaction_valid(target: Entity, source: Entity) -> bool:

	if not target.is_interactable() or not source.is_interactable():

		return false

	return true