extends "res://scripts/block.gd"

@export var explosion_radius: float = 5.0
@export var explosion_force: float = 200;

@onready var cpu_particles_3d: CPUParticles3D = $RigidBody3D/CPUParticles3D
@onready var collision_shape_3d: CollisionShape3D = $RigidBody3D/CollisionShape3D
@onready var mesh_instance_3d: MeshInstance3D = $RigidBody3D/MeshInstance3D

var exploded = false

func _on_rigid_body_3d_body_entered(target_body: Node) -> void:
	if target_body.get_parent().is_in_group("projectiles"):
		print("Hit!")
		explode()

func explode() ->void:
	
	if exploded:
		return
	exploded = false
	
	print("EXPLODE CALLED")
	cpu_particles_3d.restart()
	var space_state = get_world_3d().direct_space_state
	
	var query = PhysicsShapeQueryParameters3D.new()
	query.shape = SphereShape3D.new()
	query.shape.radius = explosion_radius
	query.transform.origin = global_position
	
	var results = space_state.intersect_shape(query)
	
	for result in results:
		var target_body = result.collider
		
		if target_body == self:
			continue
			
		if target_body is RigidBody3D:
			var dir = target_body.global_position - global_position
			var dist = max(dir.length(), 0.1)
			
			var strenght = explosion_force * (1.0 - dist / explosion_radius)
			strenght = max(strenght, 0.0)
			
			target_body.apply_central_impulse(
				dir.normalized() * strenght)
			
			mesh_instance_3d.hide()
			collision_shape_3d.hide()
