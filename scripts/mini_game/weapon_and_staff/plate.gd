extends Node3D

@export var target_thing : Node
@export var function_name : StringName
@export var function_name2 : StringName





#
#func _on_area_3d_area_entered(area: Area3D) -> void:
#	print(1)
#	target_thing.call(function_name)
#
#
#func _on_area_3d_area_exited(area: Area3D) -> void:
#	target_thing.call(function_name2)


func _on_area_3d_body_entered(body: Node3D) -> void:
	target_thing.call(function_name)


func _on_area_3d_body_exited(body: Node3D) -> void:
	target_thing.call(function_name2)
