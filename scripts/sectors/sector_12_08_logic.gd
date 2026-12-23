extends Node3D
class_name Sector_12_08_Logic

const SECTOR_ID := "12_08"
const BIOME := "AlpineCanyon"
const REGION_PACK_ID := 5
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
