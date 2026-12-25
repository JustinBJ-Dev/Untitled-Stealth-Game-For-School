extends EnemyState

var navTimer : Timer
var sound_timer : Timer
var dash_timer : Timer

var chase_wait_time : int
var can_not_chase : bool = false

var start_count : int = 0

var can_dash : bool = false

var sound : Sound

@export_category("Properties")
@export var chaseTime : int = 150
@export var enemy_speed : int = 100

@export var naviagation_timer_wait_time : float = 0.1
@export var dashing_timer_wait_time : float = 5
@export var sound_timer_wait_time : float = 0.25

@export_subgroup("Nodes")
@export var detectionCast : RayCast2D
@export var closeTo_Area : Area2D
@export var closeTo_Distance : int = 192

@export_category("States")
@export var Idle : State
@export var Dashing : State



func _ready() -> void:
	navTimer = Timer.new()
	navTimer.set_wait_time(naviagation_timer_wait_time)
	add_child(navTimer)
	navTimer.timeout.connect(nav_timeout)

func enter_state() -> void:
	
	
	dash_timer = Timer.new()
	dash_timer.set_wait_time(dashing_timer_wait_time)
	add_child(dash_timer)
	dash_timer.timeout.connect(dash_timeout)
	dash_timer.start()
	
	play_sound()
	Sfx.play_sound("Alert")
	enemy_.reset_velocity()
	enemy_.navigating = false
	await get_tree().create_timer(0.25).timeout
	
	enemy_.SPEED = enemy_speed
	enemy_.target = enemy_.player_node
	enemy_.navigating = true
	navTimer.start()
	
	can_not_chase = false
	chase_wait_time = chaseTime

func physics_update(_delta: float) -> void:
	enemy_.visual.look_at(enemy_.global_position + enemy_.velocity)
	is_detecting_player()
	handle_dash()
	starting_chasing()

func update(_delta: float) -> void:
	if enemy_.is_detecting_player != true:
		chase_wait_time -= 1
	else :
		chase_wait_time = chaseTime
		can_not_chase = false
	
	if chase_wait_time <= 0:
		can_not_chase = true

func play_sound() -> void:
	Sfx.play_sound("Step")
	
	sound = Sound.new()
	sound.global_position = enemy_.global_position
	add_sibling(sound)

func handle_dash() -> void:
	if can_dash == true:
		if enemy_.is_detecting_player == true:
			for i in closeTo_Area.get_overlapping_areas():
				if i.is_in_group("player") == true:
					switch_to(Dashing)

func is_detecting_player() -> void:
	if enemy_.is_detecting_player != true:
		print("LA")
		if can_not_chase == true:
			print("AA")
			switch_to(Idle)
	else:
		return

func handle_path() -> void:
	enemy_.target = enemy_.player_node

func starting_chasing() -> void:
	start_count += 1
	if start_count > 50:
		print(start_count)
		return
	else:
		enemy_.reset_velocity()

func nav_timeout() -> void:
	enemy_.set_target()

func sound_timeout() -> void:
	return
	play_sound()

func dash_timeout() -> void:
	can_dash = true
	pass

func exit_state() -> void:
	start_count = 0
	chase_wait_time = 0
	can_dash = false
	navTimer.stop()
	
	dash_timer.queue_free()
