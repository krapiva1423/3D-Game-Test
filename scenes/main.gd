extends Node

@export var enemy_scene: PackedScene

@onready var viewport: Viewport = get_viewport()
@onready var player: CharacterBody3D = $Player
@onready var enemy_timer: Timer = $EnemyTimer

func _ready() -> void:
	viewport.set_size(Vector2i(1280, 720))
	viewport.set_content_scale_size(Vector2i(1280, 720))
	
	enemy_timer.timeout.connect(_on_enemy_timer_timeout)

func _on_enemy_timer_timeout():
	var enemy = enemy_scene.instantiate()
	var enemy_spawn_location = $SpawnPath/SpawnLocation
	enemy_spawn_location.progress_ratio = randf()
	var player_position = player.position
	enemy.initialize(enemy_spawn_location.position, player_position)
	add_child(enemy)
