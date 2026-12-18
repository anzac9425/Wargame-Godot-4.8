extends RefCounted
class_name FactionState


enum Visibility {
	UNEXPLORED,
	SHROUDED,
	VISIBLE
}


var names: PackedStringArray
var colors: PackedColorArray
var affiliations: PackedByteArray

var is_player_controlled: PackedByteArray

var visibilities: PackedByteArray # * count
# CACHE
var count: int

var cell_size: int


func _init(size: int) -> void:
	cell_size = size


func add_faction(faction: FactionData, is_player: bool) -> void:
	count += 1
	
	names.append(faction.name)
	colors.append(faction.color)
	affiliations.append(faction.affiliation)
	
	is_player_controlled.append(is_player)
	
	visibilities.resize(cell_size * count)
