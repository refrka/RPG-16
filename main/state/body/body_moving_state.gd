class_name BodyMovingState extends BodyState






func enter() -> void:

	super()

	var anim_name = "moving_%s" % animation_component.get_face_dir_string()

	animation_component.play_animation(anim_name)