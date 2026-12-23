extends CharacterBody3D
class_name MachineCreatureAI

## Autonomous Machine Beast AI with Tearable Armor Components, Elemental States & Override Taming

@export var max_hp: float = 2800.0
@export var armor_plate_hp: float = 650.0
var current_hp: float = 2800.0
var state: String = "PATROL" # PATROL | ALERT | CHARGE | TIED_DOWN | OVERRIDDEN
var weak_points_revealed: bool = false
var ropecaster_tethers: int = 0

@onready var armor_plate: RigidBody3D = get_node_or_null("MachineGLB/Skeleton3D/WeakPointArmorMount/DetachableArmorPlate")

func _physics_process(delta: float) -> void:
	if state == "TIED_DOWN":
		velocity = velocity.move_toward(Vector3.ZERO, delta * 18.0)
		move_and_slide()
		return
	var target := get_tree().current_scene.get_node_or_null("PlayerOperator")
	if target and state == "CHARGE":
		var dir := (target.global_position - global_position)
		dir.y = 0.0
		velocity = dir.normalized() * 14.5
		move_and_slide()

func apply_tear_damage(amount: float, hit_normal: Vector3) -> void:
	armor_plate_hp = maxf(0.0, armor_plate_hp - amount)
	current_hp = maxf(0.0, current_hp - amount * 0.45)
	if armor_plate_hp == 0.0 and armor_plate and armor_plate.freeze:
		armor_plate.freeze = false
		armor_plate.apply_impulse((hit_normal + Vector3.UP * 0.5).normalized() * 340.0)

func attach_ropecaster_tether() -> void:
	ropecaster_tethers += 1
	if ropecaster_tethers >= 3:
		state = "TIED_DOWN"

func apply_override_tame() -> void:
	state = "OVERRIDDEN"
	ropecaster_tethers = 0

func reveal_weak_points(active: bool) -> void:
	weak_points_revealed = active
