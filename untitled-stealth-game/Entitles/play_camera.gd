@tool
class_name PlayCamera
extends Node2D

var target : player

var line_color : Color = Color.RED
@export var play_visible: bool = true:
	set(value):
		play_visible = value
		_set_line_positions()
		if value == true:
			line_color = Color.RED
		else:
			line_color = Color.TRANSPARENT
		queue_redraw()

@export_category("Limits")
@export var left_limit: int = 0:
	set(value):
		left_limit = value
		_set_line_positions()
		queue_redraw()

@export var top_limit: int = 0:
	set(value):
		top_limit = value
		_set_line_positions()
		queue_redraw()

@export var right_limit: int = 1152:
	set(value):
		right_limit = value
		_set_line_positions()
		queue_redraw()

@export var bottom_limit: int = 648:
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
	target = get_tree().get_first_node_in_group("player")
	_set_camera_limits()

func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		_in_engine(delta)
	if not Engine.is_editor_hint():
		_runtime(delta)

func _in_engine(_delta):
	#if global_position.x != left_limit:
		#var left_right_distance = right_limit - left_limit
		#left_limit = global_position.x
		#right_limit = global_position.x + left_right_distance
	#if global_position.y != top_limit:
		#var top_bottom_distance = bottom_limit - top_limit
		#top_limit = global_position.y
		#bottom_limit = global_position.y + top_bottom_distance
	pass

func _runtime(_delta: float) -> void:
	if target == null:
		return
	
	if _target_in_limits():
		current = true
		_set_camera_limits()
		target.camera.enabled = true
	else:
		current = false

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

func _set_line_positions() -> void:
	left_line_pos =  self.global_position.x + left_limit
	top_line_pos =  self.global_position.y + top_limit
	right_line_pos =  self.global_position.x + right_limit
	bottom_line_pos =  self.global_position.y + bottom_limit

func _set_camera_limits() -> void:
	target.camera.limit_left = left_line_pos
	target.camera.limit_top = top_line_pos
	target.camera.limit_right = right_line_pos
	target.camera.limit_bottom = bottom_line_pos
	
