extends Node3D
class_name Sector_15_13_Logic

const SECTOR_ID := "15_13"
const BIOME := "AlpineCanyon"
const REGION_PACK_ID := 7
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
