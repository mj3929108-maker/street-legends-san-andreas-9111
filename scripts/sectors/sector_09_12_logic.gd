extends Node3D
class_name Sector_09_12_Logic

const SECTOR_ID := "09_12"
const BIOME := "OvergrownCauldron"
const REGION_PACK_ID := 4
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
