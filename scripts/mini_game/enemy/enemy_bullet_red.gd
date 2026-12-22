extends Node3D

@export var speed: float = 5.0
@export var homing_speed: float = 7.0
@export var detection_distance: float = 0.15

var direction: Vector3 = Vector3.ZERO
var target_position: Vector3
var player: Node3D

enum ProjectileState {
	MOVING_TO_TARGET,
	HOMING
}

var current_state = ProjectileState.MOVING_TO_TARGET


func set_target(new_target: Vector3, target_player: Node3D) -> void:
	target_position = new_target
	player = target_player

	direction = (target_position - global_position).normalized()


func _physics_process(delta: float) -> void:
	match current_state:

		ProjectileState.MOVING_TO_TARGET:
			move_toward_target(delta)

		ProjectileState.HOMING:
			follow_player(delta)


func move_toward_target(delta: float) -> void:
	var distance = global_position.distance_to(target_position)

	if distance <= detection_distance:
		current_state = ProjectileState.HOMING
		return

	global_position += direction * speed * delta


func follow_player(delta: float) -> void:
	if not is_instance_valid(player):
		return

	var target_direction = player.global_position - global_position
	target_direction.y = 0.0

	if target_direction.length_squared() < 0.0001:
		return

	direction = target_direction.normalized()

	global_position += direction * homing_speed * delta

func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("gay"):
		queue_free()
		area.queue_free()
	


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("gay"):
		queue_free()
		body.call("dead")
	
