extends CharacterBody3D

signal got_hit

@export var speed: float = 14
@export var fall_acceleration: float = 75
@export var jump_force: float = 20
@export var bounce_force: float = 16
@export var moving_animation_speed: float = 3

@onready var player: CharacterBody3D = $"."
@onready var pivot: Node3D = $Pivot
@onready var enemy_detector: Area3D = $EnemyDetector
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var target_velocity: Vector3 = Vector3.ZERO

func _ready():
	enemy_detector.body_entered.connect(_on_enemy_detector_body_entered)

func _physics_process(delta: float) -> void:
	var direction: Vector3 = Vector3.ZERO
	
	direction.x += Input.get_axis("move_left", "move_right")
	direction.z += Input.get_axis("move_forward", "move_back")
	
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		target_velocity.y = jump_force
		
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		if collision.get_collider() == null:
			continue
		
		if collision.get_collider().is_in_group("enemies"):
			var enemy = collision.get_collider()
			if Vector3.UP.dot(collision.get_normal()) > 0.1:
				enemy.squash()
				target_velocity.y = bounce_force
				break
	
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		# Setting the basis property will affect the rotation of the node.
		pivot.basis = Basis.looking_at(direction)
		animation_player.speed_scale = moving_animation_speed
	else:
		animation_player.speed_scale = 1
		
	target_velocity.x = direction.x * speed
	target_velocity.z = direction.z * speed
	
	if not is_on_floor(): # If in the air, fall towards the floor. Literally gravity
		target_velocity.y = target_velocity.y - (fall_acceleration * delta)
	
	player.velocity = target_velocity
	move_and_slide()
	pivot.rotation.x = PI / 6 * velocity.y / jump_force
	
func die():
	got_hit.emit()
	queue_free()
	
func _on_enemy_detector_body_entered(_body):
	if not Global.debug_mode:
		die()
	
