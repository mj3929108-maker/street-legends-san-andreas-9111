extends CharacterBody3D
class_name NpcSquadAI

@export var move_speed: float = 5.4
var patrol_timer: float = 0.0
var alert_state: String = "PATROL"

func _physics_process(delta: float) -> void:
	patrol_timer += delta
	var dir := Vector3(cos(patrol_timer * 0.45), 0.0, sin(patrol_timer * 0.45))
	velocity.x = dir.x * move_speed
	velocity.z = dir.z * move_speed
	if not is_on_floor():
		velocity.y -= 9.81 * delta
	move_and_slide()
