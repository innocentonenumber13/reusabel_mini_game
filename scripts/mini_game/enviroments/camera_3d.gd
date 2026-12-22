extends Camera3D


@onready var target = get_parent().target_camera
@export var smooth_speed: float = 8.0
@export var use_smoothing: bool = true
@export var offset: Vector3


func _ready() -> void:
	pass
	
func _physics_process(delta: float) -> void:
	if not target:
		return

	var desired_position: Vector3 = target.global_position + offset

	if use_smoothing:
		var weight: float = 1.0 - exp(-smooth_speed * delta)
		global_position = global_position.lerp(desired_position, weight)
	else:
		global_position = desired_position
