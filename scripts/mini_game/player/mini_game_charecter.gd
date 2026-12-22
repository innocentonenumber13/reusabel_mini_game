extends CharacterBody3D

@export var weapon : Node3D
@export var move_speed: float = 5.0
@onready var charect = $"."
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
@onready var col = $"."
@export var helth : int = 5
var is_active: bool = false
@onready var death_timer = $deathtimer
@onready var main_death_timer = $main_death_timer



func _ready() -> void:
	death_timer.timeout.connect(after_death_efect)
	main_death_timer.timeout.connect(main_after_death_efect)
	

func _physics_process(delta: float) -> void:
	handle_movement(delta)
	handle_aiming()

func handle_movement(delta: float) -> void:
	var input_direction := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_backward"
	)
	
	velocity.x = input_direction.x * move_speed
	velocity.z = input_direction.y * move_speed
	
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0
		
	move_and_slide()
	


func handle_aiming() -> void:
	var camera := get_viewport().get_camera_3d()

	if camera == null:
		return

	var mouse_pos := get_viewport().get_mouse_position()

	var ray_origin := camera.project_ray_origin(mouse_pos)
	var ray_direction := camera.project_ray_normal(mouse_pos)

# Ground plane at Y = 0.
	var ground := Plane(Vector3.UP, 0.0)

	var mouse_world_position = ground.intersects_ray(
		ray_origin,
		ray_direction
	)

	if mouse_world_position == null:
		return

	var direction = mouse_world_position - global_position
	direction.y = 0.0

	if direction.length_squared() < 0.0001:
		return
	charect.look_at(
		charect.global_position + direction,
		Vector3.UP
	)
func _process(delta: float) -> void:
	if Input.is_action_pressed("shoot_minigame"):
		weapon.shoot()
func dead() -> void:
	if helth == 0 :
		get_tree().change_scene_to_file("res://scene/minigame/enviroment/game_over.tscn")
	else :
		helth -= 1
		col.collision_layer = 2
		col.collision_mask = 2
		death_timer.start()
		main_death_timer.start()

func after_death_efect() -> void:
	is_active = not is_active
	if is_active:
		$visual.visible = false
	else:
		$visual.visible = true
func main_after_death_efect() -> void:
	col.collision_layer = 5
	col.collision_mask = 5
	death_timer.stop()
	main_death_timer.stop()
