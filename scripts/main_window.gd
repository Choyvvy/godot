extends ColorRect

@onready var top_score_label1: Label = $Level1Button/TopScoreLabel
@onready var top_score_label2: Label = $Level2Button/TopScoreLabel


func _ready() -> void:
	top_score_label1.text = str(Save.get_int("level-1-score"))
	top_score_label1.visible = Save.get_int("level-1-score") > 0
		
	top_score_label2.text = str(Save.get_int("level-2-score"))
	top_score_label2.visible = Save.get_int("level-2-score") > 0


func load_level(level_num: int) -> void:
	print("Load Level " + str(level_num))
	
	get_tree().change_scene_to_file("res://scenes/level_" + str(level_num) + ".tscn")


func _on_level_1_button_pressed() -> void:
	load_level(1)


func _on_level_2_button_pressed() -> void:
	load_level(2)


func _on_exit_game_button_pressed() -> void:
	get_tree().quit()
