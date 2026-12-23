extends Node2D

var stars_collected : int = 0
var max_stars : int = 3
var stars : Array
var doors : Array
var keys : Array

@export var door : Door

@export var LevelName : String
@export var CurrentLevel:  String
@export var NextLevel: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if LevelStats.current_level.length() < 1:
		LevelStats.current_level = CurrentLevel
	if LevelStats.next_level.length() < 1:
		LevelStats.next_level = NextLevel
	if LevelStats.level_name.length() < 1:
		LevelStats.level_name = LevelName
	
	for i in get_all_children(self):
		if i is Star:
			stars.append(i)
			LevelStats.overall_stars += 1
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


func change_scene() -> void:
	pass
