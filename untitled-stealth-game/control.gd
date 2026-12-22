extends Control

@export var label : Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = str(LevelStats.overall_stars) + "/9 " 
	pass # Replace with function body.
