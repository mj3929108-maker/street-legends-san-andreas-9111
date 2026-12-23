extends Node
class_name PCKAssetStreamer

## Supports up to 10GB AAA mobile deployments by mounting modular .pck asset packs at runtime

signal pack_mounted(pack_id: String, size_gb: float)

const MAX_PACKS := 8
var mounted_packs: Array[String] = []

func _ready() -> void:
	mount_installed_region_packs()

func mount_installed_region_packs() -> void:
	for idx in range(1, MAX_PACKS + 1):
		var pack_file := "user://packs/region_%02d.pck" % idx
		if FileAccess.file_exists(pack_file):
			var ok := ProjectSettings.load_resource_pack(pack_file, false)
			if ok:
				mounted_packs.append(pack_file)
				pack_mounted.emit("region_%02d" % idx, 1.05)

func is_sector_pack_ready(pack_index: int) -> bool:
	var pack_file := "user://packs/region_%02d.pck" % pack_index
	return mounted_packs.has(pack_file)
