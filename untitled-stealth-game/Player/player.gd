class_name  player extends CharacterBody2D

var dirX: float
var dirY: float
var playerInput  : Vector2
var playerDirection : Vector2

var playerHealth : float = 10.0: set = take_damage
var playerEnergy : float = 100

var hasItems : bool = true

@export var healthBar : ProgressBar
@export var energyBar : ProgressBar

func _process(_delta):
	dirX = Input.get_axis("input_left", "input_right")
	dirY = Input.get_axis("input_up", "input_down")
	playerInput.x = round(dirX)
	playerInput.y = round(dirY)
	playerInput = playerInput.normalized()
	playerDirection = Vector2(cos(rotation),sin(rotation)).normalized()
	
	if playerEnergy < 100:
		playerEnergy += 1.25
	
	manage_ui()

func manage_ui() -> void:
	healthBar.value = playerHealth
	energyBar.value = playerEnergy
	pass

func _physics_process(_delta: float) -> void:
	self.look_at(global_position + velocity)
	
	move_and_slide()

func take_damage(damage) -> void:
	playerHealth -= damage
	

func die() -> void:
	print("Death")
	#get_tree().reload_current_scene()
	get_tree().call_deferred("reload_current_scene")
