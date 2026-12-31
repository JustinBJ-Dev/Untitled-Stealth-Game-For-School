class_name ShootingState
extends EnemyState

@export_category("Shooting")
@export_subgroup("Properties")
@export var on_enter_shoot : bool = false
@export var number_of_shots: int = 1 ## How many shots there are
@export var time_between_shots: int ## Time between each shot
@export var cooldown_timer_wait_time : float = 2 ## Amount of time between each volly of shots
@export var shot_damage: float ## The damage of shot does

@export_subgroup("Nodes")
@export var Bullet: PackedScene

## Variables about where shots should go
var enemy_point : Vector2
var target_point : Marker2D
var direction : Vector2

## Variables surrounding when it can shots
var time_since_last_shot: int = 0
var shots_left: int = 0
var can_shoot : bool = false

## Cooldown timer
var cooldown_timer : Timer


func _ready() -> void:
	cooldown_timer = Timer.new()
	cooldown_timer.set_wait_time(cooldown_timer_wait_time)
	add_child(cooldown_timer)
	cooldown_timer.timeout.connect(cooldownTimeout)
	
	target_point = Marker2D.new()
	add_child(target_point)
	

func enter_state() -> void:
	enemy_.set_target(enemy_)
	target_point.global_position = enemy_.player_node.global_position
	
	shots_left = 0
	can_shoot = false
	
	if on_enter_shoot:
		_enter_shoot()
	
	cooldown_timer.start()

func _enter_shoot() -> void:
	shots_left = number_of_shots
	time_since_last_shot = time_between_shots + 1
	can_shoot = true

func update(_delta: float) -> void:
	enemy_.visual.look_at(target_point.global_position)
	target_point.global_position = enemy_.player_node.global_position
	time_since_last_shot += 1
	enemy_.reset_velocity()

func physics_update(_delta: float) -> void:
	direction = (target_point.global_position - enemy_.global_position).normalized()
	
	if shots_left > 0 && can_shoot == true:
		_handle_shooting()
	elif shots_left <= 0:
		can_shoot = false

## Handles the logic behind when a projectile should be shot
func _handle_shooting() -> void:
	if time_since_last_shot < time_between_shots:
		return
	
	for i in range(shots_left):
		if time_since_last_shot >= time_between_shots:
			time_since_last_shot = 0
			shots_left -= 1
			_instance_shot()

## Instances the projectile
func _instance_shot() -> void:
	var temp = Bullet.instantiate()
	temp.set("attackDamage", shot_damage)
	temp.set("timer_Waittime", 100)
	temp.set("global_position", enemy_.global_position)
	temp.set("area_direction", direction)
	enemy_.call_deferred("add_sibling", temp)

func cooldownTimeout() -> void:
	shots_left = number_of_shots
	can_shoot = true

func exit_state() -> void:
	time_since_last_shot = 0
	shots_left = 0
	pass
