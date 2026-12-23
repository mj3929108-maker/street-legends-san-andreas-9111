extends Node3D
class_name Sector_10_11_Logic

const SECTOR_ID := "10_11"
const BIOME := "OvergrownCauldron"
const REGION_PACK_ID := 2
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
