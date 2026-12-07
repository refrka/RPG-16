class_name AnimationComponent extends Component



@export var anim_player: AnimationPlayer

@export var initial_face_dir:= Vector2.RIGHT



var dir_strings:= {

	Vector2.UP: "up", Vector2.DOWN: "down", Vector2.LEFT: "left", Vector2.RIGHT: "right"

}







func play_animation(anim_name: StringName) -> void:

	if anim_player.has_animation(anim_name):

		anim_player.play(anim_name)