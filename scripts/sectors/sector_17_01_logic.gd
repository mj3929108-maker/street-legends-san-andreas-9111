extends Node3D
class_name Sector_17_01_Logic

const SECTOR_ID := "17_01"
const BIOME := "SunscorchedMesa"
const REGION_PACK_ID := 1
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
