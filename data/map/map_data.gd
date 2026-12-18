@tool
extends Resource
class_name MapData


enum Terrain {
	CLEAR,
	FOREST,
	MOUNTAINS,
	URBAN,
	TOWN,
	SEA
}
# Start at E, CCW
const DIRECTIONS: Array[Vector2i] = [
	Vector2i(1, 0), Vector2i(1, -1), Vector2i(0, -1),
	Vector2i(-1, 0), Vector2i(-1, 1), Vector2i(0, 1)
]


@export var width: int:
	set(value):
		assert(value >= 0)
		
		width = value
		
		_resize()

@export var height: int:
	set(value):
		assert(value >= 0)
		
		height = value
		
		_resize()

@export var terrains: PackedByteArray
@export var elevations: PackedByteArray
@export var height_offset: PackedByteArray
# Edge of Cell
@export var roads: PackedByteArray
@export var rivers: PackedByteArray


func _resize() -> void:
	var size: int = width * height
	
	terrains.resize(size)
	elevations.resize(size)
	height_offset.resize(size)
	
	roads.resize(size * 6)
	rivers.resize(size * 6)


func is_valid(axial: Vector2i) -> bool:
	return (
		axial.x >= 0 and axial.x < width
		and axial.y >= 0 and axial.y < height
	)


func axial_to_id(axial: Vector2i) -> int:
	return axial.x * height + axial.y


func id_to_axial(id: int) -> Vector2i:
	return Vector2i(int(float(id) / height), id % height)


func axial_neighbor(axial: Vector2i, direction: int) -> Vector2i:
	assert(direction >= 0 and direction < 6)
	
	return axial + DIRECTIONS[direction]


func axial_neighbors(axial: Vector2i) -> Array[Vector2i]:
	var results: Array[Vector2i]
	
	for direction in DIRECTIONS:
		var result: Vector2i = axial + direction
		
		if is_valid(result):
			results.append(result)
	
	return results


func axial_distance(a: Vector2i, b: Vector2i) -> int:
	return (abs(a.x - b.x) + abs(a.x + a.y - b.x - b.y) + abs(a.y - b.y)) / 2


func axial_ranges(axial: Vector2i, distance: int) -> Array[Vector2i]:
	var results: Array[Vector2i]
	
	for x in range(-distance, distance + 1):
		for y in range(max(-distance, -x - distance), min(distance, -x + distance) + 1):
			var result: Vector2i = axial + Vector2i(x, y)
			
			if is_valid(result):
				results.append(result)
	
	return results
