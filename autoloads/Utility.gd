extends Node






func get_cardinal_vector(vector: Vector2) -> Vector2:

	return Vector2.RIGHT.rotated(round(vector.angle() / TAU * 4) * TAU / 4)