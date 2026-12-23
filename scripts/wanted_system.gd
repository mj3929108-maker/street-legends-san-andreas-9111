extends Node
class_name WantedSystem

@export var max_stars: int = 6
var stars: int = 0
var police_units_active: int = 0
var cooldown_timer: float = 0.0

signal stars_updated(new_stars: int)
signal dispatch_unit(unit_type: String)

func report_crime(severity: int) -> void:
	stars = clampi(stars + severity, 0, max_stars)
	cooldown_timer = 15.0 * float(stars)
	stars_updated.emit(stars)
	_trigger_dispatch()

func _trigger_dispatch() -> void:
	if stars >= 1 and stars <= 2:
		dispatch_unit.emit("patrol_car")
	elif stars >= 3 and stars <= 4:
		dispatch_unit.emit("swat_van")
		dispatch_unit.emit("police_helicopter")
	elif stars >= 5:
		dispatch_unit.emit("military_tank")
		dispatch_unit.emit("fighter_jet")

func _process(delta: float) -> void:
	if stars > 0 and cooldown_timer > 0.0:
		cooldown_timer -= delta
		if cooldown_timer <= 0.0:
			stars = 0
			stars_updated.emit(stars)
