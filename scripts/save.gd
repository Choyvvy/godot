extends Node

const SAVE_PATH := "user://save.json"

var save_data: Dictionary = {}
#{
#	"level_1_score": 100,
#	"level_1_stars": 2,
#	"level_2_score": 200,
#	"level_2_stars": 3
#}

func _ready() -> void:
	load_game()

func save_game() -> void:
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(save_data))
	
func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		save_data = {}
		return

	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var json = file.get_as_text()

	save_data = JSON.parse_string(json)

	if save_data == null:
		save_data = {}
	
func set_int(key: String, value: int) -> void:
	save_data[key] = value

func get_int(key: String, default_value: int = 0) -> int:
	return int(save_data.get(key, default_value))
	
	
