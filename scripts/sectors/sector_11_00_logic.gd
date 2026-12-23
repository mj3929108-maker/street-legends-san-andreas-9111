extends Node3D
class_name Sector_11_00_Logic

const SECTOR_ID := "11_00"
const BIOME := "GlacierPeak"
const REGION_PACK_ID := 6
var sector_active: bool = false

func _ready() -> void:
	sector_active = true

func get_sector_metadata() -> Dictionary:
	return { "id": SECTOR_ID, "biome": BIOME, "pack": REGION_PACK_ID }
