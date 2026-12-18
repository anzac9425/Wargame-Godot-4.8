extends Node2D


func _ready() -> void:
	Scene.initialization($ActiveScene)
	
	Scene.change("res://scenes/world/world.gd")
