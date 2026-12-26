extends Node

@export var enemy_scene: PackedScene

@onready var virtual_joystick: VirtualJoystick = $HUD/VirtualJoystick
@onready var jump_button: Button = $HUD/JumpButton
@onready var score_label: Label = $HUD/Control/ScoreLabel
@onready var retry_rect: ColorRect = $HUD/Retry
#@onready var is_on_mobile: bool = OS.get_name() == "Android"
@onready var viewport: Viewport = get_viewport()
@onready var player: CharacterBody3D = $Player
@onready var enemy_timer: Timer = $EnemyTimer
@onready var jump_action = InputEventAction.new()
@onready var music_player: AudioStreamPlayer = MusicPlayer

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and retry_rect.visible:
		get_tree().reload_current_scene()

func _ready() -> void:
	viewport.set_size(Vector2i(1280, 720))
	viewport.set_content_scale_size(Vector2i(1280, 720))
	retry_rect.hide()
	
	#if is_on_mobile:
	#	virtual_joystick.hide()
	#	jump_button.hide()
	
	jump_action.action = "jump"
	jump_action.pressed = true
	
	player.got_hit.connect(_on_player_got_hit)
	enemy_timer.timeout.connect(_on_enemy_timer_timeout)
	jump_button.button_down.connect(_on_jump_button_button_down)
	jump_button.button_up.connect(_on_jump_button_button_up)
	
func _process(_delta: float) -> void:
	if ToggleController.joystick_off:
		virtual_joystick.hide()
		jump_button.hide()
	else:
		virtual_joystick.show()
		jump_button.show()

func _on_enemy_timer_timeout():
	var enemy = enemy_scene.instantiate()
	var enemy_spawn_location = $SpawnPath/SpawnLocation
	enemy_spawn_location.progress_ratio = randf()
	var player_position = player.position
	enemy.initialize(enemy_spawn_location.position, player_position)
	add_child(enemy)
	enemy.squashed.connect(score_label._on_enemy_squashed.bind())

func _on_player_got_hit():
	if not Global.debug_mode:
		enemy_timer.stop()
		virtual_joystick.hide()
		jump_button.hide()
		retry_rect.show()

func _on_jump_button_button_down():
	Input.parse_input_event(jump_action)
	
func _on_jump_button_button_up():
	Input.action_release("jump")
