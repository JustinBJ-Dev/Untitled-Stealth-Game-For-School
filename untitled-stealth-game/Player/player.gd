class_name  player 
extends CharacterBody2D

var dirX: float
var dirY: float

var playerDirection : Vector2
var player_input  : Vector2

var player_health : float = 10.0: set = take_damage
var player_energy : float = 100

var has_items : bool = true

@export var healthBar : ProgressBar
@export var energyBar : ProgressBar

func _process(_delta):
	dirX = Input.get_axis("input_left", "input_right")
	dirY = Input.get_axis("input_up", "input_down")
	player_input.x = round(dirX)
	player_input.y = round(dirY)
	player_input = player_input.normalized()
	playerDirection = Vector2(cos(rotation),sin(rotation)).normalized()
	
	if player_energy < 100:
		player_energy += 2
	
	_manage_ui()

func _manage_ui() -> void:
	healthBar.value = player_health
	energyBar.value = player_energy

func _physics_process(_delta: float) -> void:
	self.look_at(global_position + velocity)
	
	move_and_slide()

func take_damage(damage) -> void:
	player_health -= damage
	

func die() -> void:
	print("Death")
	get_tree().call_deferred("reload_current_scene")
