extends Node3D
class_name Sector_15_18_Logic

const SECTOR_ID := "15_18"
const BIOME := "OvergrownCauldron"
const REGION_PACK_ID := 4
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
