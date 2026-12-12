class_name Overlay extends MarginContainer



@export var pause:= false

var active:= false





func activate() -> void:

	active = true

	show()



func deactivate() -> void:

	active = false

	hide()

