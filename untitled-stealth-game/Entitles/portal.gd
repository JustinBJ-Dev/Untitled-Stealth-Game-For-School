class_name Door extends Area2D

signal levelFinished

@export var ID : int = 0
@export var next_level : StringName = &"FILL ME"
@export var extra_text : String = ""

func open() -> void:
	self.modulate = Color("007f7fff")
	self.set_collision_mask_value(1, true)
	pass

func trigger_recieved(recieved) -> void:
	if recieved == ID:
		open()

func _on_body_entered(_body: Node2D) -> void:
	change_scene()
	emit_signal("levelFinished")

func change_scene() -> void:
	print("Level")
	if len(extra_text) > 0:
		LevelStats.extra = extra_text
	SceneLoader.load_scene(next_level)
	pass
