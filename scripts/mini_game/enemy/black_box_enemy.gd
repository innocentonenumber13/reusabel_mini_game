extends Node3D

@export var helth : int


func _on_area_3d_area_entered(area: Area3D) -> void:
	if helth == 0:
		queue_free()
	else :
		helth -= 1


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("gay"):
		body.call("dead")
