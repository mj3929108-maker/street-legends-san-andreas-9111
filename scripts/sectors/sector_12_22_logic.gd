extends Node3D
class_name Sector_12_22_Logic

const SECTOR_ID := "12_22"
const BIOME := "SunscorchedMesa"
const REGION_PACK_ID := 3
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
