extends Node3D
class_name Sector_08_01_Logic

const SECTOR_ID := "08_01"
const BIOME := "OvergrownCauldron"
const REGION_PACK_ID := 2
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
