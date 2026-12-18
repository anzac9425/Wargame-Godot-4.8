extends Node2D


var map_view: MapView = MapView.new()


func _ready() -> void:
	add_child(map_view)
