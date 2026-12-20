@tool
class_name New_PlayCamera
extends Node2D

@export var target : player

var line_color : Color
@export var play_visible: bool = true:
	set(value):
		play_visible = value
		_set_line_positions()
		if value == true:
			line_color = Color.RED
		else:
			line_color = Color.TRANSPARENT
		queue_redraw()

@export_category("Camera Settings")
@export_group("Limits")
@export var left_limit: float = 0:
	set(value):
		left_limit = value
		_set_line_positions()
		queue_redraw()

@export var top_limit: float = 0:
	set(value):
		top_limit = value
		_set_line_positions()
		queue_redraw()
		
@export var right_limit: float = 1152:
	set(value):
		right_limit = value
		_set_line_positions()
		queue_redraw()

@export var bottom_limit: float = 648:
	set(value):
		bottom_limit = value
		_set_line_positions()
		queue_redraw()


var left_line_pos := left_limit
var top_line_pos := top_limit
var right_line_pos := right_limit
var bottom_line_pos := bottom_limit
var center_pos : Vector2

var current : bool = false

@onready var camera = $playCamera


func _ready() -> void:
	if not Engine.is_editor_hint():
		_game_start()

func _game_start() -> void:
	get_center()
	
	_set_camera_limits()
	if _target_in_limits():
		camera.make_current()

func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		_in_engine(delta)
	if not Engine.is_editor_hint():
		_runtime(delta)

func _in_engine(_delta):
	pass

func _runtime(_delta: float) -> void:
	if target == null:
		return
	
	camera.global_position = target.global_position
	if _target_in_limits():
		current = true
		if !camera.is_current():
			camera.make_current()
	else:
		current = false
	pass

func _draw() -> void:
	if Engine.is_editor_hint():
		draw_line(Vector2(left_limit, top_limit), Vector2(right_limit, top_limit), line_color, 5, false)
		draw_line(Vector2(left_limit, bottom_limit), Vector2(right_limit, bottom_limit), line_color, 5, false)
		draw_line(Vector2(right_limit, bottom_limit), Vector2(right_limit, top_limit), line_color, 5, false)
		draw_line(Vector2(left_limit, bottom_limit), Vector2(left_limit, top_limit), line_color, 5, false)

func _target_in_limits() -> bool:
	if left_line_pos < target.global_position.x && target.global_position.x < right_line_pos:
		if top_line_pos < target.global_position.y && target.global_position.y < bottom_line_pos:
			return true
	return false

func get_center() -> void:
	center_pos = Vector2(((top_line_pos + bottom_limit)/2), ((right_line_pos + left_line_pos)/2))
	print(center_pos)

func _set_line_positions() -> void:
	left_line_pos =  self.global_position.x + left_limit
	top_line_pos =  self.global_position.y + top_limit
	right_line_pos =  self.global_position.x + right_limit
	bottom_line_pos =  self.global_position.y + bottom_limit


func _set_camera_limits() -> void:
	print(self, ": LeftRight: ", left_line_pos, ",  ", right_line_pos, ", ",
	 ": TopBottom: ", top_line_pos, ", ", bottom_line_pos)
	
	
	camera.limit_left = left_line_pos
	camera.limit_top = top_line_pos
	camera.limit_right = right_line_pos
	camera.limit_bottom = bottom_line_pos
	pass
