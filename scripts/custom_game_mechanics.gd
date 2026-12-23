extends Node3D
class_name CustomGameMechanics

@export var max_wanted_stars: int = 6
var current_wanted_stars: int = 0
var heat_level: float = 0.0
var is_in_vehicle: bool = false
var current_vehicle: Node3D = null

signal wanted_level_changed(stars: int)
signal vehicle_stolen(vehicle_name: String)
signal gang_turf_alert(district_name: String)

func _ready() -> void:
	set_process(true)

func _process(delta: float) -> void:
	if heat_level > 0.0:
		heat_level = max(0.0, heat_level - delta * 2.5)
		var calculated_stars: int = clampi(int(heat_level / 100.0), 0, max_wanted_stars)
		if calculated_stars != current_wanted_stars:
			current_wanted_stars = calculated_stars
			wanted_level_changed.emit(current_wanted_stars)

func add_crime_heat(amount: float) -> void:
	heat_level = clampf(heat_level + amount, 0.0, float(max_wanted_stars) * 100.0)
	var calculated_stars: int = clampi(int(heat_level / 100.0), 0, max_wanted_stars)
	if calculated_stars != current_wanted_stars:
		current_wanted_stars = calculated_stars
		wanted_level_changed.emit(current_wanted_stars)

func steal_vehicle(vehicle: Node3D, is_aircraft: bool = false) -> void:
	current_vehicle = vehicle
	is_in_vehicle = true
	vehicle_stolen.emit(vehicle.name)
	add_crime_heat(250.0 if is_aircraft else 120.0)

func exit_vehicle() -> void:
	current_vehicle = null
	is_in_vehicle = false
