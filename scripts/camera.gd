extends Camera3D

@onready var projectile_label: Label = %ProjectileLabel
@onready var game_manager: Node = %GameManager
@onready var cross_hair_control: Control = %CrossHairControl

@export var rotation_speed := 0.01
@export var min_pitch := -80.0
@export var max_pitch := 80
@export var zoom_speed := 1
@export var min_zoom := 3
@export var max_zoom := 15

var pitch := 0.0

var projectile_scene = preload("res://scenes/projectile.tscn")

const max_projectiles = 3;
const force = 700
var current_projectiles = max_projectiles;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_projectiles = max_projectiles;
	update_projectile_label()

func update_projectile_label() -> void:
	projectile_label.text = "Projectiles: " + str(current_projectiles)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("fire"):
		print("fire")
		fire()
		
func fire():
	
	# end game if there are no projectiles left
	if current_projectiles <= 0:
		return
	# substract one from projectiles 
	current_projectiles -= 1
	update_projectile_label()
	
	if current_projectiles <= 0:
		game_manager.last_projectile_fired()
	
	# Instantiate proejctile
	var projectile = projectile_scene.instantiate()
	projectile.add_to_group("projectiles")
	
	# Add to scene
	get_tree().current_scene.add_child(projectile)
	
	# Spawn from camera pos
	projectile.global_position = global_position
	var body = projectile.get_node("RigidBody3D") as RigidBody3D
	
	# Get direction and apply impulse
	var mousepos = get_viewport().get_mouse_position()
	var direction = project_ray_normal(mousepos)
	
	body.apply_central_impulse(direction * force)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.is_action_pressed("camera_rotation"):
		
		var camera_pivot = get_parent()
		
		var rotation_x = -event.relative.x * rotation_speed
		camera_pivot.rotate_y(rotation_x)
		
		pitch -= event.relative.y * rotation_speed
		pitch = clamp(pitch, deg_to_rad(min_pitch), deg_to_rad(max_pitch))
		camera_pivot.rotation.x = pitch
		
	elif event.is_action_pressed("camera_zoom_in"):
		zoom(-zoom_speed)
	elif event.is_action_pressed("camera_zoom_out"):
		zoom(zoom_speed)
		
func zoom(amount: float):
	position.z = clamp(
		position.z + amount, min_zoom, max_zoom)
