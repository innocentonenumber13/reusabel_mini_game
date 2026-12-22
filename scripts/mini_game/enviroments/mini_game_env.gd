extends Node3D

@export var target_camera: Node3D

func _ready() -> void:
	$".".target_camera = $"../CharacterBody3D"
