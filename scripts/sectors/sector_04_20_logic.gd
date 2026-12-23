extends Node3D
class_name Sector_04_20_Logic

const SECTOR_ID := "04_20"
const BIOME := "AlpineCanyon"
const REGION_PACK_ID := 1
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
