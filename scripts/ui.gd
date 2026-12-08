extends CanvasLayer

@onready var victory_screen: ColorRect = %VictoryScreen

@export var stars: Array[Node]

func _ready() -> void:        
	victory_screen.visible = false
	for i in range(stars.size()):
		stars[i].visible = false

func show_victory_screen(num_stars: int) -> void:
	print("Show Victory Screen")

	victory_screen.visible = true
	for i in range(num_stars):
		stars[i].visible = true

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()


func _on_retry_button_pressed() -> void:
	get_tree().reload_current_scene()


func _on_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/mainmenu.tscn")
