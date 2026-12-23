extends CharacterBody3D
class_name AircraftController

@export var max_thrust: float = 120.0
@export var lift_factor: float = 1.4
@export var turn_speed: float = 1.8

var current_thrust: float = 0.0
var is_piloted: bool = false

func _physics_process(delta: float) -> void:
	if not is_piloted:
		return
	var throttle: float = Input.get_axis("ui_down", "ui_up")
	var yaw: float = Input.get_axis("ui_right", "ui_left")
	current_thrust = clampf(current_thrust + throttle * 45.0 * delta, 0.0, max_thrust)
	rotate_y(yaw * turn_speed * delta)
	var forward: Vector3 = -global_transform.basis.z
	var lift: float = max(0.0, (current_thrust - 25.0) * lift_factor * 0.25)
	velocity = forward * current_thrust + Vector3.UP * lift
	move_and_slide()
