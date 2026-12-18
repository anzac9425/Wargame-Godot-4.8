extends RefCounted
class_name Pathfinder


var map_data: MapData
var astar: AStar2D = AStar2D.new()


func _init(data: MapData) -> void:
	map_data = data
	
	astar.clear()
	
	var width: int = data.width
	var height: int = data.height
	
	for x in range(width):
		for y in range(height):
			var axial: Vector2i = (Vector2i(x, y))
			
			if !map_data.is_reachable(axial):
				continue
			
			astar.add_point(axial_to_id(axial), axial)
	
	for x in range(width):
		for y in range(height):
			var axial: Vector2i = (Vector2i(x, y))
			
			if !map_data.is_reachable(axial):
				continue
			
			for direction in map_data.DIRECTIONS:
				var neighbor: Vector2i = axial + direction
				
				if !map_data.is_reachable(neighbor):
					continue
				
				astar.connect_points(axial_to_id(axial), axial_to_id(neighbor), false)


func axial_to_id(axial: Vector2i) -> int:
	return axial.x * map_data.height + axial.y


func id_to_axial(id: int) -> Vector2i:
	var height: int = map_data.height
	return Vector2i(int(float(id) / height), id % height)


func find_path(start: Vector2i, end: Vector2i) -> Array[Vector2i]:
	var result: Array[Vector2i]
	
	if !map_data.is_reachable(start) or map_data.is_reachable(end):
		return result
	
	for id in astar.get_id_path(axial_to_id(start), axial_to_id(end)):
		result.append(id_to_axial(id))
	
	return result
