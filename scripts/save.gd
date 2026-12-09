class_name save

extends Node

const SAVE_PATH := "user://save.json"

static var save_data: Dictionary = {}
#{
#	"level_1_score": 100,
#	"level_2_score": 200,
#}

func _ready() -> void:
	load_game()


static func save_game() -> void:
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(save_data))


func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		save_data = {}
		return
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var json_string = file.get_as_text()
	save_data = JSON.parse_string(json_string)
	
	if save_data == null:
		save_data = {}
