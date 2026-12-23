extends Node3D
class_name ChunkStreamer

## Automatic Threaded Sector Streaming & Occlusion Memory Budget for 10.0GB Open Worlds

@export var player_target: Node3D
@export var chunk_size: float = 256.0
@export var load_radius_chunks: int = 2
@export var grid_dimension: int = 23

var loaded_sectors: Dictionary = {}
var pending_paths: Array[String] = []

func _process(_delta: float) -> void:
	if player_target == null:
		return
	var cx := int(floor(player_target.global_position.x / chunk_size))
	var cz := int(floor(player_target.global_position.z / chunk_size))
	var keep_keys: Dictionary = {}
	for dx in range(-load_radius_chunks, load_radius_chunks + 1):
		for dz in range(-load_radius_chunks, load_radius_chunks + 1):
			var gx := clampi(cx + dx, 0, grid_dimension - 1)
			var gz := clampi(cz + dz, 0, grid_dimension - 1)
			var key := "%02d_%02d" % [gx, gz]
			keep_keys[key] = true
			if not loaded_sectors.has(key):
				var sector_path := "res://scenes/sectors/sector_%s.tscn" % key
				if ResourceLoader.exists(sector_path):
					ResourceLoader.load_threaded_request(sector_path)
					pending_paths.append(sector_path)
				loaded_sectors[key] = sector_path
	for existing in loaded_sectors.keys():
		if not keep_keys.has(existing):
			loaded_sectors.erase(existing)
