extends Node

@export var enemy_scene: PackedScene

@onready var viewport: Viewport = get_viewport()
@onready var player: CharacterBody3D = $Player
@onready var enemy_timer: Timer = $EnemyTimer
@onready var virtual_joystick: VirtualJoystick = $HUD/VirtualJoystick
@onready var jump_button: Button = $HUD/JumpButton
@onready var jump_action = InputEventAction.new()
@onready var score_label: Label = $HUD/Control/ScoreLabel

func _ready() -> void:
	viewport.set_size(Vector2i(1280, 720))
	viewport.set_content_scale_size(Vector2i(1280, 720))
	
	jump_action.action = "jump"
	jump_action.pressed = true
	
	
	player.got_hit.connect(_on_player_got_hit)
	enemy_timer.timeout.connect(_on_enemy_timer_timeout)
	virtual_joystick.show()
	jump_button.button_down.connect(_on_jump_button_button_down)
	jump_button.button_up.connect(_on_jump_button_button_up)

func _on_enemy_timer_timeout():
	var enemy = enemy_scene.instantiate()
	var enemy_spawn_location = $SpawnPath/SpawnLocation
	enemy_spawn_location.progress_ratio = randf()
	var player_position = player.position
	enemy.initialize(enemy_spawn_location.position, player_position)
	add_child(enemy)
	enemy.squashed.connect(score_label._on_enemy_squashed.bind())

func _on_player_got_hit():
	enemy_timer.stop()
	virtual_joystick.hide()
	jump_button.hide()

func _on_jump_button_button_down():
	Input.parse_input_event(jump_action)
	
func _on_jump_button_button_up():
	Input.action_release("jump")
