extends Node3D
class_name BowRopecasterCombat

enum AmmoType { HUNTER_ARROW, FIRE_ARROW, FROST_ARROW, SHOCK_ARROW, TEARBLAST_ARROW, ROPECASTER }
var active_ammo: AmmoType = AmmoType.HUNTER_ARROW
var concentration_active: bool = false
var draw_tension: float = 0.0

func cycle_ammo_wheel() -> String:
	active_ammo = ((int(active_ammo) + 1) % AmmoType.size()) as AmmoType
	return get_ammo_label()

func toggle_concentration() -> void:
	concentration_active = not concentration_active
	Engine.time_scale = 0.35 if concentration_active else 1.0
	var physics_bridge := get_tree().current_scene.get_node_or_null("CombatIKPhysicsBridge")
	if physics_bridge and physics_bridge.has_method("set_concentration_dilation"):
		physics_bridge.set_concentration_dilation(Engine.time_scale)

func fire_drawn_shot() -> void:
	draw_tension = 1.0
	var boss := get_tree().current_scene.get_node_or_null("ApexMachineBoss")
	if boss:
		if active_ammo == AmmoType.ROPECASTER and boss.has_method("attach_ropecaster_tether"):
			boss.attach_ropecaster_tether()
		elif boss.has_method("apply_tear_damage"):
			boss.apply_tear_damage(420.0, Vector3(0.2, 0.8, 0.4))

func get_ammo_label() -> String:
	match active_ammo:
		AmmoType.HUNTER_ARROW: return "HUNTER"
		AmmoType.FIRE_ARROW: return "FIRE"
		AmmoType.FROST_ARROW: return "FROST"
		AmmoType.SHOCK_ARROW: return "SHOCK"
		AmmoType.TEARBLAST_ARROW: return "TEARBLAST"
		AmmoType.ROPECASTER: return "ROPECASTER"
	return "HUNTER"
