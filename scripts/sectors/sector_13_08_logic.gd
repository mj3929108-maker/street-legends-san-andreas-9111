extends Node3D
class_name Sector_13_08_Logic

const SECTOR_ID := "13_08"
const BIOME := "OvergrownCauldron"
const REGION_PACK_ID := 4
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
