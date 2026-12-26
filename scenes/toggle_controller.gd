extends Control

@onready var joystick_off: bool = false
@onready var toggle_controller_button: Button = $ToggleControllerButton
@onready var is_on_mobile: bool = OS.get_name() == "Android"

func _init() -> void:
	if is_on_mobile:
		hide()

func _ready() -> void:
	toggle_controller_button.toggled.connect(_on_toggle_controller_button_toggle)
	
func _on_toggle_controller_button_toggle(toggled_on: bool):
	if toggled_on:
		joystick_off = true
		toggle_controller_button.icon = load("res://art/controller_off.png")
	else:
		joystick_off = false
		toggle_controller_button.icon = load("res://art/controller_on.png")
		
