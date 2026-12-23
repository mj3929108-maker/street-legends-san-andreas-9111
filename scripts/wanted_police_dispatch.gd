extends Node3D
class_name WantedPoliceDispatch

signal wanted_level_changed(stars: int)

var wanted_stars: int = 0
var cooldown_timer: float = 0.0
var gang_respect: int = 25

func add_heat(stars_delta: int) -> void:
	wanted_stars = clampi(wanted_stars + stars_delta, 0, 5)
	cooldown_timer = 45.0
	wanted_level_changed.emit(wanted_stars)

func _process(delta: float) -> void:
	if wanted_stars > 0:
		cooldown_timer -= delta
		if cooldown_timer <= 0.0:
			wanted_stars = maxi(0, wanted_stars - 1)
			cooldown_timer = 20.0
			wanted_level_changed.emit(wanted_stars)
