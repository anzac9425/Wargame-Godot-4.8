extends RefCounted
class_name WorldState


var map_state: MapState
var faction_state: FactionState
var unit_state: UnitState

var pathfinder: Pathfinder

var turn: int
var faction_turn: int


func _init(map: MapState, faction: FactionState, unit: UnitState) -> void:
	map_state = map
	faction_state = faction
	unit_state = unit
	
	pathfinder = Pathfinder.new(map_state.map_data)


func advance() -> void:
	if faction_turn < faction_state.count:
		faction_turn += 1
	
	else:
		turn += 1
		
		faction_turn = 1
