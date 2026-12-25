class_name  player 
extends CharacterBody2D

@export var healthBar : ProgressBar
@export var energyBar : ProgressBar

var dirX: float
var dirY: float

var camera_input_vector : Vector2
var camera_can_move : bool = false

var playerDirection : Vector2
var player_input  : Vector2

var player_health : float = 1: set = take_damage
var player_energy : float = 100

var has_items : bool = true

@onready var camera : Camera2D = $Camera_Point/Camera2D
@onready var camera_point : Marker2D = $Camera_Point

@onready var hurtbox : CollisionShape2D = $Player_HurtBox/CollisionShape2D

signal death

func _process(_delta):
	camera_input_vector = Input.get_vector("input_camera_left", "input_camera_right", "input_camera_up", "input_camera_down")
	
	dirX = Input.get_axis("input_left", "input_right")
	dirY = Input.get_axis("input_up", "input_down")
	
	player_input.x = round(dirX)
	player_input.y = round(dirY)
	
	player_input = player_input.normalized()
	playerDirection = Vector2(cos(rotation),sin(rotation)).normalized()
	
	if player_energy < 100:
		player_energy += 2
	
	_handle_camera_movement()
	_manage_ui()

func _manage_ui() -> void:
	healthBar.value = player_health
	energyBar.value = player_energy

func _physics_process(_delta: float) -> void:
	self.look_at(global_position + velocity)
	
	move_and_slide()

func _handle_camera_movement() -> void:
	
	if !camera_can_move:
		camera_point.top_level = false
		camera_point.position = Vector2(0, 0)
		return
	camera_point.top_level = true
	
	if abs(camera_input_vector.normalized().x) > 0.25:
		camera_point.position.x += (camera_input_vector.x) * 3
	else:
		camera_point.position.x = self.global_position.x
		
	if abs(camera_input_vector.normalized().y) > 0.25:
		camera_point.position.y += camera_input_vector.y * 3
	else:
		camera_point.position.y = self.global_position.y

func take_damage(damage) -> void:
	player_health -= damage
	

func die() -> void:
	print("Death")
	emit_signal("death")
	get_tree().call_deferred("reload_current_scene")
	LevelStats.deaths += 1
