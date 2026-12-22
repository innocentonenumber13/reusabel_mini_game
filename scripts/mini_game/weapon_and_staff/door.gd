extends Node3D


func open_door() -> void:
	rotation_degrees.y = 90
	
func close_door() -> void:
	rotation_degrees.y = 0
	
func none() -> void:
	pass
