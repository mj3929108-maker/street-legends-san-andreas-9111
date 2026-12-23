extends Node3D
class_name GangTurfSystem

var territories: Dictionary = {
	"Grove_District": "player_gang",
	"Downtown_West": "rival_gang_a",
	"Harbor_East": "rival_gang_b"
}

var active_war: bool = false
var wave_count: int = 0

signal territory_captured(territory_name: String, owner: String)
signal turf_war_started(territory_name: String)

func start_turf_war(territory_name: String) -> void:
	if active_war or not territories.has(territory_name):
		return
	if territories[territory_name] == "player_gang":
		return
	active_war = true
	wave_count = 1
	turf_war_started.emit(territory_name)

func complete_wave(territory_name: String) -> void:
	if not active_war:
		return
	if wave_count < 3:
		wave_count += 1
	else:
		active_war = false
		territories[territory_name] = "player_gang"
		territory_captured.emit(territory_name, "player_gang")
