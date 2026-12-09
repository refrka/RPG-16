extends Node






func get_cardinal_vector(vector: Vector2) -> Vector2:

	var cardinal_vector = Vector2.RIGHT.rotated(round(vector.angle() / TAU * 4) * TAU / 4)

	if cardinal_vector.is_equal_approx(Vector2.RIGHT):

		cardinal_vector = Vector2.RIGHT

	if cardinal_vector.is_equal_approx(Vector2.LEFT):

		cardinal_vector = Vector2.LEFT

	if cardinal_vector.is_equal_approx(Vector2.UP):

		cardinal_vector = Vector2.UP

	if cardinal_vector.is_equal_approx(Vector2.DOWN):

		cardinal_vector = Vector2.DOWN

	return cardinal_vector