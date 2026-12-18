extends RefCounted
class_name UnitState


enum Flag {
	ACTIVE,
	ELIMINATED
}


var names: PackedStringArray
var branches: PackedByteArray
var echelons: PackedByteArray
var factions: PackedInt32Array

var is_hqs: PackedByteArray

var positions: PackedInt32Array

var base_attacks: PackedInt32Array
var base_defenses: PackedInt32Array
var base_movement_points: PackedInt32Array
var base_attack_ranges: PackedInt32Array

var strengths: PackedByteArray # 0 - 8
var fatigues: PackedByteArray # 0 - 8
var supplies: PackedByteArray # 0 - 8

var flags: PackedByteArray


func add_unit(unit: UnitData, faction: int, position: int) -> void:
	names.append(unit.name)
	branches.append(unit.branch)
	echelons.append(unit.echelon)
	factions.append(faction)
	
	is_hqs.append(unit.is_hq)
	
	positions.append(position)
	
	base_attacks.append(unit.attack)
	base_defenses.append(unit.defense)
	base_movement_points.append(unit.movement_point)
	base_attack_ranges.append(unit.attack_range)
	
	strengths.append(8)
	fatigues.append(0)
	supplies.append(8)
	
	flags.append(1 << Flag.ACTIVE)
