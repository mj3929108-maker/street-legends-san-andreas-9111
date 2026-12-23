extends Node3D
class_name Sector_22_02_Logic

const SECTOR_ID := "22_02"
const BIOME := "AlpineCanyon"
const REGION_PACK_ID := 5
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
