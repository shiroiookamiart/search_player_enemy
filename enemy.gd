extends CharacterBody3D

@export var speed = 5.0
@onready var player = $"../Player"
@export var min_distance = 3.0


func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta	
	
	if is_on_floor():
		var to_player = player.global_transform.origin - global_transform.origin
		var distance = to_player.length()

		if distance > min_distance:
			look_at(player.global_transform.origin, Vector3.UP)
			var direction = to_player.normalized()
			velocity = direction * speed
		else:
			velocity = Vector3.ZERO
			
	move_and_slide()
	pass
