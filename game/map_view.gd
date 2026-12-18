@tool
extends MultiMeshInstance2D
class_name MapView


const HEX_SIZE: float = 24.0 # radius
const GAP: float = 0.94 # < 1.0

const TERRAIN_COLORS: Dictionary = {
	MapData.Terrain.CLEAR: Color("b7d58a"),
	MapData.Terrain.FOREST: Color("3f7d3a"),
	MapData.Terrain.MOUNTAINS: Color("8a7f77"),
	MapData.Terrain.URBAN: Color("9aa0a6"),
	MapData.Terrain.TOWN: Color("d9a86c"),
	MapData.Terrain.SEA: Color("3f7fbf"),
}


@export var map_data: MapData:
	set(value):
		map_data = value
		if is_node_ready():
			rebuild()


func _ready() -> void:
	if map_data == null:
		map_data = _make_test_map()
	
	rebuild()


func rebuild() -> void:
	if map_data == null:
		return
	
	var count: int = map_data.width * map_data.height
	
	var mm: MultiMesh = MultiMesh.new()
	
	mm.transform_format = MultiMesh.TRANSFORM_2D
	mm.use_colors = true
	mm.mesh = _make_hex_mesh()
	mm.instance_count = count
	
	for q in map_data.width:
		for r in map_data.height:
			var axial: Vector2i = Vector2i(q, r)
			var id: int = map_data.axial_to_id(axial)
			
			mm.set_instance_transform_2d(id, Transform2D(0.0, _axial_to_pixel(axial)))
			mm.set_instance_color(id, TERRAIN_COLORS.get(map_data.terrains[id], Color.MAGENTA))

	multimesh = mm


# pointy-top axial -> pixel
func _axial_to_pixel(axial: Vector2i) -> Vector2:
	return Vector2(
		HEX_SIZE * sqrt(3.0) * (axial.x + axial.y * 0.5),
		HEX_SIZE * 1.5 * axial.y
	)


func _make_hex_mesh() -> ArrayMesh:
	var verts: PackedVector2Array = PackedVector2Array()
	
	verts.append(Vector2.ZERO)
	
	for i in 7:
		var angle: float = deg_to_rad(60.0 * i - 30.0)  # pointy-top
		
		verts.append(Vector2(cos(angle), sin(angle)) * HEX_SIZE * GAP)
	
	var indices: PackedInt32Array = PackedInt32Array()
	
	for i in 6:
		indices.append_array([0, i + 1, i + 2])
	
	var arrays: Array = []
	
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = verts
	arrays[Mesh.ARRAY_INDEX] = indices
	
	var mesh: ArrayMesh = ArrayMesh.new()
	
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	
	return mesh


func _make_test_map() -> MapData:
	var data: MapData = MapData.new()
	
	data.width = 20
	data.height = 12
	
	for i in data.width * data.height:
		data.terrains[i] = randi() % 6
	
	return data
