extends Node3D

@export var speed: float = 8.0
@export var damage: float = 10.0
@export var lifetime: float = 5.0

var direction: Vector3 = Vector3.ZERO
func _ready() -> void:
	await get_tree().create_timer(lifetime).timeout

	if is_instance_valid(self):
		queue_free()

func set_direction(new_direction: Vector3) -> void:
	direction = new_direction.normalized()

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("gay"):
		body.call("dead")
