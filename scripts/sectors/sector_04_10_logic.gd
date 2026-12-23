extends Node3D
class_name Sector_04_10_Logic

const SECTOR_ID := "04_10"
const BIOME := "SunscorchedMesa"
const REGION_PACK_ID := 7
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
