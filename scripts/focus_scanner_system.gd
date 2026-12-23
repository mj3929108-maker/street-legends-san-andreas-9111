extends Node3D
class_name FocusScannerSystem

## Horizon-Style AR Focus Scanner: Reveals weak points, machine armor plates & patrol tracks

signal scan_pulse_completed(detected_targets: int)

var focus_active: bool = false
var scan_radius_m: float = 115.0
var highlighted_targets: Array[String] = []

func toggle_focus_scan() -> void:
	focus_active = not focus_active
	Engine.time_scale = 0.55 if focus_active else 1.0
	if focus_active:
		run_weakpoint_sweep()

func run_weakpoint_sweep() -> void:
	highlighted_targets.clear()
	var boss := get_tree().current_scene.get_node_or_null("ApexMachineBoss")
	if boss and boss.has_method("reveal_weak_points"):
		boss.reveal_weak_points(true)
		highlighted_targets.append("ApexMachineBoss:PlasmaCore[FIRE/TEAR]")
	scan_pulse_completed.emit(highlighted_targets.size())
