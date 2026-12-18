extends Node2D


@export var map_data: MapData
@export var faction_datas: Array[FactionData]
@export var unit_datas: Array[UnitData]

var world_state: WorldState

var map_view: MapView = MapView.new()
var unit_view: UnitView = UnitView.new()


func _ready() -> void:
	var map_state: MapState = MapState.new(map_data)
	var faction_state: FactionState = FactionState.new(map_data.width * map_data.height)
	
	for i in range(faction_datas.size()):
		faction_state.add_faction(faction_datas[i], true)
	
	var unit_state: UnitState = UnitState.new()
	
	for i in range(unit_datas.size()):
		unit_state.add_unit(unit_datas[i], 0, 0)
	
	world_state = WorldState.new(map_state, faction_state, unit_state)
	
	map_view.map_data = map_data
	
	add_child(map_view)
	
	unit_view.map_data = map_data
	unit_view.unit_state = unit_state
	unit_view.faction_state = faction_state
	
	add_child(unit_view)
