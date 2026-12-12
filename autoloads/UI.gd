extends Node




var active_overlays:= []

var overlay_registry:= {}




func add_overlay(overlay: Overlay) -> void:

	if not active_overlays.has(overlay):

		active_overlays.append(overlay)

		overlay.activate()



func remove_overlay(overlay: Overlay) -> void:

	if active_overlays.has(overlay):

		overlay.deactivate()

		active_overlays.erase(overlay)
		



func request_overlay(script: Script) -> void:

	var overlay = get_overlay(script)

	if overlay:

		add_overlay(overlay)




func register_overlay(overlay: Overlay) -> void:

	overlay_registry[overlay.get_script()] = overlay



func get_overlay(script: Script) -> Overlay:

	if overlay_registry.has(script):

		return overlay_registry[script]
	
	return null


