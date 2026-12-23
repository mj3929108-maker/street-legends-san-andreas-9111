extends CharacterBody3D
class_name AerialPatrolAI

@export var orbit_radius: float = 95.0
@export var flight_speed: float = 0.25
var orbit_angle: float = 0.0

func _physics_process(delta: float) -> void:
	orbit_angle += delta * flight_speed
	var target_vel := Vector3(-sin(orbit_angle), 0.0, cos(orbit_angle)) * 22.0
	velocity = target_vel
	move_and_slide()
