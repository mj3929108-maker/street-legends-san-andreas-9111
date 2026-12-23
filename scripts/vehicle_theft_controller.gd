extends Node
class_name VehicleTheftController

signal entered_vehicle(vehicle: Node3D)
signal exited_vehicle(vehicle: Node3D)

var current_vehicle: Node3D = null

func interact_with_vehicle(player: Node3D, nearby_vehicle: Node3D) -> void:
	if current_vehicle != null:
		exit_current_vehicle(player)
	elif nearby_vehicle != null:
		steal_and_enter(player, nearby_vehicle)

func steal_and_enter(player: Node3D, vehicle: Node3D) -> void:
	current_vehicle = vehicle
	player.visible = false
	player.set_physics_process(false)
	entered_vehicle.emit(vehicle)

func exit_current_vehicle(player: Node3D) -> void:
	if current_vehicle == null:
		return
	var exiting: Node3D = current_vehicle
	player.global_position = exiting.global_position + Vector3(2.2, 0.5, 0.0)
	player.visible = true
	player.set_physics_process(true)
	current_vehicle = null
	exited_vehicle.emit(exiting)
