extends Node3D
class_name ClimbingGliderTraversal

var shieldwing_deployed: bool = false
var stealth_concealed: bool = false
var stamina: float = 100.0

func toggle_shieldwing_glider() -> void:
	shieldwing_deployed = not shieldwing_deployed
	var player := get_tree().current_scene.get_node_or_null("PlayerOperator")
	if player:
		player.set("stance", "glide" if shieldwing_deployed else "stand")
		if shieldwing_deployed:
			player.velocity.y = maxf(player.velocity.y, -2.2)

func set_stealth_grass_state(inside_grass: bool) -> void:
	stealth_concealed = inside_grass
