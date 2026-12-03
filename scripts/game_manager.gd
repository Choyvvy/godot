extends Node

@onready var score_label: Label = %ScoreLabel

@export var win_treshold = 0.8 # the amount of block that need to fall
var victory_reached = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	victory_reached = false
	score_label.text = "Score: 0"

func _physics_process(_delta: float) -> void:
	
	var blocks = get_tree().get_nodes_in_group("tower_blocks")
	var total_block_amount : float = blocks.size()
	
	var current_score: int = 0;
	
	# calculate fallen blocks
	var num_blocks_fallen : float = 0;
	for b in blocks:
		if b.has_fallen():
			num_blocks_fallen += 1
			current_score += b.score
	
	# update score
	score_label.text = "Score: " + str(current_score)
	
	# end game if a set amount of blocks have fallen
	if num_blocks_fallen / total_block_amount > win_treshold:
		if victory_reached:
			return
		victory_reached = true
		print("VICTORY!")
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
