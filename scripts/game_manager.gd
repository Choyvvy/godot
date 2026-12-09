extends Node

@onready var best_score_label: Label = %BestScoreLabel
@onready var game_over_label: Label = %GameOverLabel
@onready var score_label: Label = %ScoreLabel
@onready var level_timer: Timer = $LevelTimer
@onready var timer_label: Label = %TimerLabel
@onready var ui: CanvasLayer = %UI
@onready var cross_hair_control: Control = %CrossHairControl

@export var level_number: int = -1

var victory_reached = false
var last_projectile = false
const win_treshold = 0.5
var best_score = 0 

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	
	var best_score = int(save.save_data.get("level_1_score", ""))
	update_best_score_label()
	
	victory_reached = false
	last_projectile = false;
	level_timer.start()

func _on_level_timer_timeout() -> void:
	if victory_reached:
		return
	finish_level()

func _process(_delta: float) -> void:
	cross_hair_control.global_position = get_viewport().get_mouse_position()
	
	if last_projectile:
		return
	if victory_reached:
		return
	
	var time_left = level_timer.time_left;
	var seconds = int(time_left)
	var millis = int((time_left - seconds) * 100)
	
	var time_formatted = "%02d.%02d" % [seconds, millis]
	
	timer_label.text = "Timer: " + time_formatted + " s"

func _physics_process(_delta: float) -> void:
	
	if get_tree() == null:
		return
		
	var blocks = get_tree().get_nodes_in_group("tower_blocks")
	var total_block_amount : float = blocks.size()
	
	var current_score : int = 0;
	var max_possible_score: int = 0;
	
	# calculate fallen blocks and score
	var num_blocks_fallen : float = 0;
	for b in blocks:
		max_possible_score += b.score
		if b.has_fallen():
			num_blocks_fallen += 1
			current_score += b.score
			
	# set score label
	score_label.text = "Score: " + str(current_score)


func last_projectile_fired() -> void:
	last_projectile = true
	level_timer.stop()
	level_timer.wait_time = 5.0
	level_timer.start()


func game_over() -> void:
	game_over_label.visible = true


func victory(max_possible_score: float, current_score: float) -> void:
	if victory_reached:
		return
	
	victory_reached = true
	
	if best_score < current_score:
		best_score = current_score
		save.save_data["level_1_score"] = best_score
		save.save_game()
		update_best_score_label()
	
	var score_factor : float = float(current_score) / float(max_possible_score);
	print("Current score: ", current_score)
	print("Max possible score: ", max_possible_score)
	print("Score factor: ", score_factor)
	if score_factor >= 0.9:
		ui.show_victory_screen(3)
	elif score_factor >= 0.75:
		ui.show_victory_screen(2)
	elif score_factor >= 0.5:
		ui.show_victory_screen(1)
	else:
		game_over()


func finish_level() -> void:
	var blocks = get_tree().get_nodes_in_group("tower_blocks")

	var current_score: int = 0
	var max_possible_score: int = 0

	for b in blocks:
		max_possible_score += b.score

		if b.has_fallen():
			current_score += b.score
	victory(max_possible_score, current_score)


func update_best_score_label() -> void:
	best_score_label.text = "Best Score: " + str(best_score)
