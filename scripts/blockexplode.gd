extends "res://scripts/block.gd"

@export var explosion_radius: float = 5.0
@export var explosion_force: float = 200;

func _on_body_entered(body: Node) -> void:
	print("Hit!")
	explode()

func _ready() -> void:
	print("Explosion script ready")

func explode() ->void:
	print("EXPLODE CALLED")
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
			# give force to rigitbody
			var dir = target_body.global_position - global_position
			var dist = max(dir.length(), 0.1)
			
			var strenght = explosion_force * (1.0 - dist / explosion_radius)
			strenght = max(strenght, 0.0)
			
			target_body.apply_central_impulse(
				dir.normalized() * strenght
			)
	
