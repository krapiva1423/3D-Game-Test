extends AudioStreamPlayer

@onready var music_toggle_button: Button = $Control/MusicToggleButton
@onready var music_player: AudioStreamPlayer = $"."

func _ready() -> void:
	music_toggle_button.toggled.connect(_on_music_toggle_button_toggled)
	
func _on_music_toggle_button_toggled(toggled_on: bool):
	if toggled_on:
		music_player.stream_paused = true
		music_toggle_button.icon = load("res://art/sound_off_icon.png")
	elif not toggled_on:
		music_player.stream_paused = false
		music_toggle_button.icon = load("res://art/sound_on_icon.png")
