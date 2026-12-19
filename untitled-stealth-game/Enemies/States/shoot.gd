extends EnemyState

var line : Line2D

var enemyPoint : Vector2
var targetPoint : Vector2

var cooldownTimer : Timer


var blinks : int = 0
var start_visuals : bool = true
var visualTimer : Timer


var timer: int
var shotsLeft: int = 0
var canShoot : bool = false

var direction
@export_category("Shooting")
@export_subgroup("Properties")
@export var numberOf_Shots: int
@export var timeBetween_Shots: int
@export var cooldown_timer_wait_time : float = 2
@export var shotDamage: float
@export var on_enter_shoot : bool = false

@export_subgroup("Blinking")
@export var numberOf_blinks : int = 4
@export var visual_timer_wait_time : float = 0.25

@export_subgroup("Nodes")
@export var Bullet: PackedScene
@export var shootingArea : Area2D

@export_category("States")
@export var Search : State

var sound : Sound

func _ready() -> void:
	line = Line2D.new()
	add_child(line)
	line.z_index = -1
	line.modulate = Color(0.0, 0.431, 1.0)
	line.width = 3
	
	cooldownTimer = Timer.new()
	cooldownTimer.set_wait_time(cooldown_timer_wait_time)
	add_child(cooldownTimer)
	cooldownTimer.timeout.connect(cooldownTimeout)
	
	visualTimer = Timer.new()
	visualTimer.set_wait_time(visual_timer_wait_time)
	add_child(visualTimer)
	visualTimer.timeout.connect(visualTimer_Timeout)

func enter_state() -> void:
	enemy_.nav2d.target_position = enemy_.global_position
	
	line.modulate = Color(0.0, 0.431, 1.0)
	enemy_.target = enemy_.player_node
	
	enemyPoint = enemy_.global_position
	targetPoint = enemy_.target.global_position
	
	line.add_point(enemyPoint)
	
	blinks = 0
	shotsLeft = 0
	canShoot = false
	start_visuals = true
	
	if on_enter_shoot:
		_enter_shoot()
	pass

func _enter_shoot() -> void:
	shotsLeft = numberOf_Shots
	canShoot = true
	pass


func update(_delta: float) -> void:
	enemy_.visual.look_at(targetPoint)
	line.clear_points()
	
	
	line.add_point(enemyPoint)
	line.add_point(targetPoint)
	
	enemyPoint = enemy_.global_position
	targetPoint = enemy_.target.global_position
	
	timer += 1
	
	enemy_.reset_velocity()
	
	
	if enemy_.detection_cast.get_collider() != enemy_.player_node:
		switch_to(Search)
	
	if shootingArea != null:
		for i in shootingArea.get_overlapping_areas():
			if i.is_in_group("player"):
				return
		
		if enemy_.is_detecting_player == false:
			if shootingArea != null:
				for i in shootingArea.get_overlapping_areas():
					if i.is_in_group("player"):
						return
					else:
						switch_to(Search)
	
	if enemy_.is_detecting_player == false && shootingArea == null:
		switch_to(Search)
		return
		
	

func physics_update(_delta: float) -> void:
	direction = (targetPoint - enemyPoint).normalized()
	
	if shotsLeft > 0 && canShoot == true:
		if timer >= timeBetween_Shots:
			shoot()
			start_visuals = true
	elif shotsLeft <= 0:
		if start_visuals == true:
			blinks = 0
			visualTimer.start()
			canShoot = false
			start_visuals = false
	
	pass

func shoot() -> void:
	var temp = Bullet.instantiate()
	timer = 0
	shotsLeft -= 1
	temp.set("attackDamage", shotDamage)
	temp.set("timer_Waittime", 100)
	temp.set("global_position", enemy_.global_position)
	temp.set("area_direction", direction)
	temp.set("rotation", enemy_.visual.rotation + deg_to_rad(enemy_.visualRotation))
	enemy_.add_sibling(temp)
	
	play_sound()

func play_sound() -> void:
	sound = Sound.new()
	sound.global_position = enemy_.global_position
	add_sibling(sound)

func cooldownTimeout() -> void:
	shotsLeft = numberOf_Shots
	pass

func visualTimer_Timeout() -> void:
	if blinks < numberOf_blinks:
		line.modulate = Color(0.0, 0.431, 1.0)
		if line.visible == true:
			line.visible = false
		elif line.visible == false:
			line.visible = true
		start_visuals = false
		blinks += 1
	else:
		line.modulate = Color(1.0, 0.0, 0.0, 1.0)
		cooldownTimer.start()
		line.visible = true
		canShoot = true
		visualTimer.stop()
	pass

func exit_state() -> void:
	timer = 0
	shotsLeft = 0
	line.clear_points()
	pass
