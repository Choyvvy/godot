extends Camera3D

@export var rotation_speed := 0.01
@export var min_pitch := -80.0
@export var max_pitch := 80
@export var zoom_speed := 1
@export var min_zoom := 3
@export var max_zoom := 15
@export var force = 600;
var pitch := 0.0

var projectile = preload("res://scenes/projectile.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("fire"):
		fire()
		
func fire():
	var p = projectile.instantiate()
	
	# Add to scene
	get_tree().current_scene.add_child(p)
	
	# Spawn from camera pos
	p.global_position = global_position
	
	# Get direction and apply impulse
	var mousepos = get_viewport().get_mouse_position()
	var direction = project_ray_normal(mousepos)
	
	p.apply_central_impulse(direction * force)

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
