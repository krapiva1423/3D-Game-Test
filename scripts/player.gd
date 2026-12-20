extends CharacterBody3D

@export var speed: float = 14
@export var fall_acceleration: float = 75

@onready var player: CharacterBody3D = $"."
@onready var pivot: Node3D = $Pivot

var target_velocity: Vector3 = Vector3.ZERO

#if input_mode_joystick:
#		var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
#		velocity = direction * speed

func _physics_process(delta: float) -> void:
	var direction: Vector3 = Vector3.ZERO
	
	direction.x += Input.get_axis("move_left", "move_right")
	direction.z += Input.get_axis("move_forward", "move_back")
	
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		# Setting the basis property will affect the rotation of the node.
		pivot.basis = Basis.looking_at(direction)
		
	target_velocity.x = direction.x * speed
	target_velocity.z = direction.z * speed
	
	if not is_on_floor(): # If in the air, fall towards the floor. Literally gravity
		target_velocity.y = target_velocity.y - (fall_acceleration * delta)
	
	player.velocity = target_velocity
	move_and_slide()
