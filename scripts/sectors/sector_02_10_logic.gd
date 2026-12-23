extends Node3D
class_name Sector_02_10_Logic

const SECTOR_ID := "02_10"
const BIOME := "AlpineCanyon"
const REGION_PACK_ID := 1
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
