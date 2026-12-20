extends Node

@onready var viewport: Viewport = get_viewport()

func _ready() -> void:
	viewport.set_size(Vector2i(1280, 720))
	viewport.set_content_scale_size(Vector2i(1280, 720))
