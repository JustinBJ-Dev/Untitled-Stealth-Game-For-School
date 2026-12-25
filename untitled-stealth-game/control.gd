extends Control

@export var name_label : Label
@export var score_label : Label
@export var extra_label : Label


func _ready() -> void:
	name_label.text = LevelStats.level_name
	score_label.text = str(LevelStats.current_stars) + "/" + str(LevelStats.overall_stars)
	extra_label.text = LevelStats.extra
	pass # Replace with function body.


func _on_again_button_pressed() -> void:
	SceneLoader.load_scene(LevelStats.current_level)
	clear()
	pass # Replace with function body.


func _on_next_level_pressed() -> void:
	SceneLoader.load_scene(LevelStats.next_level)
	clear()
	pass # Replace with function body.

func clear() -> void:
	LevelStats.overall_stars = 0
	LevelStats.current_stars = 0
	LevelStats.current_level = ""
	LevelStats.next_level = ""
	LevelStats.deaths = 0
