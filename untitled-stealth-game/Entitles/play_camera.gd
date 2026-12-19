@tool
extends Camera2D

@onready var play_area = $CameraCollision_Area
@export var play_visible: bool = true:
	set(value):
		play_visible = value
		_set_area_invisible(value)

func _ready() -> void:
	for i in play_area.get_overlapping_bodies():
		if i is player:
			make_current()

func _set_area_invisible(setting : bool):
	play_area.visible = setting

func _on_camera_collision_area_body_entered(body: Node2D) -> void:
	make_current()
