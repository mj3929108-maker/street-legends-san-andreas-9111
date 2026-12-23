extends Node3D
class_name Sector_16_07_Logic

const SECTOR_ID := "16_07"
const BIOME := "GlacierPeak"
const REGION_PACK_ID := 8
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
