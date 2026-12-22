extends Node3D

@export var projectile_scene: PackedScene
@export var target_radius: float = 2.0
@export var player: Node3D
@export var enemy_helth : int = 10
@onready var muzzle: Marker3D = $Marker3D
@onready var shoot_timer: Timer = $Timer
@onready var shoot_timer2: Timer = $Timer2
@onready var shoot_timer3: Timer = $Timer3

func _ready() -> void:
	shoot_timer.timeout.connect(shoot)
	shoot_timer.start()
	shoot_timer2.timeout.connect(shoot)
	shoot_timer2.start()
	shoot_timer3.timeout.connect(shoot)
	shoot_timer3.start()

func shoot() -> void:
	if projectile_scene == null:
		return
	var angle := randf_range(0.0, TAU)
	var distance := sqrt(randf()) * target_radius

	var target_position := player.global_position + Vector3(
		cos(angle) * distance,
		0.0,
		sin(angle) * distance
	)

	var direction := target_position - muzzle.global_position
	direction.y = 0.0
	if direction.length_squared() < 0.0001:
		return

	direction = direction.normalized()

	var projectile = projectile_scene.instantiate()
	get_tree().current_scene.add_child(projectile)

	projectile.global_position = muzzle.global_position
	projectile.set_direction(direction)


func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("gay"):
		if enemy_helth == 0 :
			queue_free()
		else:
			enemy_helth -= 1
			print(enemy_helth)
		area.queue_free()
