class_name ShootingState
extends EnemyState

var enemy_point : Vector2
var target_point : Marker2D

var cooldownTimer : Timer


var timer: int = 0
var shotsLeft: int = 0
var canShoot : bool = false

var direction : Vector2
@export_category("Shooting")
@export_subgroup("Properties")
@export var on_enter_shoot : bool = false
@export var numberOf_Shots: int = 1 ## How many shots there are
@export var timeBetween_Shots: int ## Time between each shot
@export var cooldown_timer_wait_time : float = 2 ## Amount of time between each volly of shots
@export var shotDamage: float ## The damage of shot does

@export_subgroup("Nodes")
@export var Bullet: PackedScene


func _ready() -> void:
	cooldownTimer = Timer.new()
	cooldownTimer.set_wait_time(cooldown_timer_wait_time)
	add_child(cooldownTimer)
	cooldownTimer.timeout.connect(cooldownTimeout)
	
	target_point = Marker2D.new()
	add_child(target_point)
	

func enter_state() -> void:
	enemy_.set_target(enemy_)
	target_point.global_position = enemy_.player_node.global_position
	
	shotsLeft = 0
	canShoot = false
	
	cooldownTimer.start()
	
	if on_enter_shoot: # When the state is entered shoot immediately
		_enter_shoot()
	pass

func _enter_shoot() -> void:
	shotsLeft = numberOf_Shots
	timer = timeBetween_Shots + 1
	canShoot = true
	pass


func update(_delta: float) -> void:
	enemy_.visual.look_at(target_point.global_position)
	
	target_point.global_position = enemy_.player_node.global_position
	
	timer += 1
	
	enemy_.reset_velocity()
		
	

func physics_update(_delta: float) -> void:
	direction = (target_point.global_position - enemy_.global_position).normalized()
	
	if shotsLeft > 0 && canShoot == true:
		if timer >= timeBetween_Shots:
			shoot()
	elif shotsLeft <= 0:
		canShoot = false
	
	pass

func shoot() -> void:
	var temp = Bullet.instantiate()
	timer = 0
	shotsLeft -= 1
	temp.set("attackDamage", shotDamage)
	temp.set("timer_Waittime", 100)
	temp.set("global_position", enemy_.global_position)
	temp.set("area_direction", direction)
	enemy_.call_deferred("add_sibling", temp)

func cooldownTimeout() -> void:
	shotsLeft = numberOf_Shots
	canShoot = true
	pass


func exit_state() -> void:
	timer = 0
	shotsLeft = 0
	pass
