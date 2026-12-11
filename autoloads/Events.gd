extends Node


var subs:= {}







func subscribe(script: Script, callback: Callable) -> void:

	if not subs.has(script):

		subs[script] = []

	if not subs[script].has(callback):

		subs[script].append(callback)




func unsubscribe(script: Script, callback: Callable) -> void:

	if subs.has(script) and subs[script].has(callback):

		subs[script].erase(callback)

		if subs[script].is_empty():

			subs.erase(script)





func fire(script: Script, data:={}) -> Event:

	var event = script.new()

	event.fire(data)

	if subs.has(script):

		for callback in subs[script]:

			callback.call(event)

	return event