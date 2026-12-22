
extends Node3D

@export var projectile_scene: PackedScene
@export var fire_rate: float = 5.0

@onready var muzzle: Marker3D = $Marker3D

var can_shoot: bool = true


func shoot() -> void:
	if not can_shoot:
		return

	if projectile_scene == null:
		return

	can_shoot = false

	var projectile = projectile_scene.instantiate()

	get_tree().current_scene.add_child(projectile)

	projectile.global_position = muzzle.global_position
	projectile.set_direction(-global_basis.z)

	await get_tree().create_timer(.5 / fire_rate).timeout

	can_shoot = true
