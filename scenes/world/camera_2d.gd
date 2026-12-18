extends Camera2D


@export var move_speed: float = 500.0


func _process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector("camera_left", "camera_right", "camera_up", "camera_down")
	
	if direction != Vector2.ZERO:
		position += direction * (move_speed / zoom.x) * delta
	
	var zoom_dir: float = Input.get_axis("camera_zoom_out", "camera_zoom_in")
	
	if zoom_dir != 0.0:
		zoom = clamp(zoom + zoom * Vector2.ONE * zoom_dir * 2.0 * delta, Vector2(0.1, 0.1), Vector2(10.0, 10.0))
