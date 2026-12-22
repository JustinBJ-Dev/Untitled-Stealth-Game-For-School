extends Node2D

var stars_collected : int = 0
var max_stars : int = 3
var stars : Array
var doors : Array
var keys : Array

@export var door : Door

@export var NextScene: StringName = &"FILL ME"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	LevelStats.current_stars = 0
	
	door.levelFinished.connect(change_scene)
	
	for i in get_all_children(self):
		if i is Star:
			stars.append(i)
			i.star_collected.connect(new_star_collected)
		if i is Door:
			doors.append(i)
		if i is Key:
			keys.append(i)
	
	for i in keys:
		for j in doors:
			if i is Key and j is Door:
				i.trigged.connect(j.trigger_recieved)

func get_all_children(in_node, array := []):
	array.push_back(in_node)
	for child in in_node.get_children():
		array = get_all_children(child, array)
	return array

func new_star_collected() ->void:
	stars_collected += 1
	LevelStats.overall_stars += 1
	LevelStats.current_stars = stars_collected

func change_scene() -> void:
	print("Level")
	SceneLoader.load_scene(NextScene)
	pass
