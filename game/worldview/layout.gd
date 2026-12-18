class_name Layout


const HEX_SIZE: float = 24.0


static func axial_to_pixel(axial: Vector2i) -> Vector2:
	return Vector2(
		HEX_SIZE * sqrt(3.0) * (axial.x + axial.y * 0.5),
		HEX_SIZE * 1.5 * axial.y
	)
