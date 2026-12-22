extends Area3D

@export var speed: float = 15.0
@export var damage: float = 10.0

var direction: Vector3 = Vector3.ZERO


func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta


func set_direction(new_direction: Vector3) -> void:
	direction = new_direction.normalized()

func _on_body_entered(body: Node3D) -> void:
	queue_free()



func _on_area_entered(area: Area3D) -> void:
	queue_free()
