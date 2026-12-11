class_name AnimationComponent extends Component



@export var anim_player: AnimationPlayer

@export var face_dir_ray: RayCast2D

@export var initial_face_dir:= Vector2.RIGHT




var face_dir: Vector2

var dir_strings:= {

	Vector2.UP: "up", Vector2.DOWN: "down", Vector2.LEFT: "left", Vector2.RIGHT: "right"

}




func initialize(_entity: Entity) -> void:

	super(_entity)

	var movement_component = entity.get_component(MovementComponent)

	movement_component.move_velocity_applied.connect(_on_move_velocity_applied)

	set_face_dir(initial_face_dir)




func set_face_dir(dir: Vector2) -> void:

	face_dir = dir

	_on_face_dir_updated(face_dir)




func get_face_dir_string() -> StringName:

	var string = &"right"

	if dir_strings.has(face_dir):

		string = dir_strings[face_dir]

	return string




func play_animation(anim_name: StringName) -> void:

	var entity_anim_name = "%s/%s" % [entity.def.entity_id, anim_name]

	if anim_player.has_animation(entity_anim_name):

		anim_player.play(entity_anim_name)

	elif anim_player.has_animation(anim_name):

		anim_player.play(anim_name)







func _on_face_dir_updated(dir: Vector2) -> void:

	entity.body_sprite.flip_h = dir.x < 0.0

	if entity.melee_sensor:

		entity.melee_sensor.rotation = dir.angle()

	face_dir_ray.target_position = dir * 20.0




func _on_move_velocity_applied(velocity: Vector2) -> void:

	if velocity == Vector2.ZERO:

		return

	var new_face_dir = Utility.get_cardinal_vector(velocity)

	set_face_dir(new_face_dir)
