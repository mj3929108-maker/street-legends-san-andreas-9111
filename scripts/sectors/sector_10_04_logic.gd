extends Node3D
class_name Sector_10_04_Logic

const SECTOR_ID := "10_04"
const BIOME := "SunscorchedMesa"
const REGION_PACK_ID := 3
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
