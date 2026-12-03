extends Node

@export var win_treshold = 0.8 # the amount of block that need to fall

var victory_reached = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	victory_reached = false

func _physics_process(_delta: float) -> void:
	
	var blocks = get_tree().get_nodes_in_group("tower_blocks")
	var total_block_amount : float = blocks.size()
	
	# calculate fallen blocks
	var num_blocks_fallen : float = 0;
	for b in blocks:
		if b.has_fallen():
			num_blocks_fallen += 1
	
	# end game if a set amount of blocks have fallen
	if num_blocks_fallen / total_block_amount > win_treshold:
		if victory_reached:
			return
		victory_reached = true
		print("VICTORY!")
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
