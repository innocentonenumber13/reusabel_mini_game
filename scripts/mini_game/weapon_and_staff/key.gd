extends Node3D




#func _on_area_3d_area_entered(area: Area3D) -> void:
	#if area.is_in_group("gay"):
	#	MiniGameGloball.key_found = true
	#	queue_free()


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("gay"):
		MiniGameGloball.key_found = true
		queue_free()
		get_tree().change_scene_to_file(MiniGameGloball.change_scene)
