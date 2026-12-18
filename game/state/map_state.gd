extends RefCounted
class_name MapState

enum Flag {
	
}


var map_data: MapData

var occupying_units: PackedInt32Array

var flags: PackedByteArray


func _init(data: MapData) -> void:
	map_data = data
	
	var size: int = data.width * data.height
	
	occupying_units.resize(size)
	
	flags.resize(size)
