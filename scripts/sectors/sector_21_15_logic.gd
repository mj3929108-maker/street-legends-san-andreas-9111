extends Node3D
class_name Sector_21_15_Logic

const SECTOR_ID := "21_15"
const BIOME := "AlpineCanyon"
const REGION_PACK_ID := 3
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
