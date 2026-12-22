extends Node3D

@export var rotation_speed: float = 45.0
@export var state_delay: float = 1.0
@onready var col = $visual/Area3D
@onready var state_timer: Timer = $Timer
@onready var mesh: MeshInstance3D = $visual/MeshInstance3D

var is_active: bool = false


func _ready() -> void:
	state_timer.wait_time = state_delay
	state_timer.timeout.connect(switch_state)
	state_timer.start()


func _process(delta: float) -> void:
	rotate_y(deg_to_rad(rotation_speed * delta))


func switch_state() -> void:
	is_active = not is_active

	if is_active:
		col.collision_layer = 4
		col.collision_mask = 4
		mesh.mesh.top_radius = 0.5
		mesh.mesh.bottom_radius = 0.5
		
	else:
		col.collision_layer = 2
		col.collision_mask =2
		mesh.mesh.top_radius = 0.2
		mesh.mesh.bottom_radius = 0.2


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("gay"):
		body.call("dead")
