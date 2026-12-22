extends Node3D

@export var homing_projectile_scene: PackedScene
@export var shoot_radius: float = 2.0
@export var player: Node3D
@export var enemy_helth : int = 10
@onready var muzzle: Marker3D = $Marker3D
@onready var shoot_timer: Timer = $Timer
@onready var shoot_timer2: Timer = $Timer2
@onready var shoot_timer3: Timer = $Timer3


func _ready() -> void:

	shoot_timer.timeout.connect(shoot)
	shoot_timer2.timeout.connect(shoot)
	shoot_timer3.timeout.connect(shoot)
	
	
	shoot_timer.start()


func shoot() -> void:

	if homing_projectile_scene == null:
		return

	if not is_instance_valid(player):
		return

	var angle = randf_range(0.0, TAU)
	var distance = sqrt(randf()) * shoot_radius

	var random_point = global_position + Vector3(
		cos(angle) * distance,
		0.0,
		sin(angle) * distance
	)

	var projectile = homing_projectile_scene.instantiate()

	get_tree().current_scene.add_child(projectile)
	projectile.global_position = muzzle.global_position
	projectile.set_target(random_point, player)


func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("gay"):
		if enemy_helth == 0 :
			queue_free()
		else:
			enemy_helth -= 1
		area.queue_free()
