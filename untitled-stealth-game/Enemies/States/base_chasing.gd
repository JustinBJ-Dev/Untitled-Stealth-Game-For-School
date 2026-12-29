class_name ChasingState
extends EnemyState

var set_sound_timer : Timer
var chase_wait_time : int
var can_chase : bool = false

var can_dash : bool = false
var sound : Sound

@export_category("Properties")
@export var chaseTime : int = 150
@export var enemy_speed : int = 100

@export var naviagation_timer_wait_time : float = 0.1
@export var sound_timer_wait_time : float = 0.25

func enter_state() -> void:
	play_sound()
	Sfx.play_sound("Alert")
	
	enemy_.SPEED = enemy_speed
	enemy_.set_target(enemy_.player_node)
	enemy_.set_navigation_time(naviagation_timer_wait_time)
	enemy_.navigating = true
	
	can_chase = true
	chase_wait_time = chaseTime
	
	handle_path()

func physics_update(_delta: float) -> void:
	enemy_.visual.look_at(enemy_.global_position + enemy_.velocity)

func update(_delta: float) -> void:
	if enemy_.is_detecting_player != true:
		chase_wait_time -= 1
	else :
		chase_wait_time = chaseTime
		can_chase = true
	
	if chase_wait_time <= 0:
		can_chase = false

func play_sound() -> void:
	Sfx.play_sound("Step")
	sound = Sound.new()
	sound.global_position = enemy_.global_position
	add_sibling(sound)

func handle_path() -> void:
	enemy_.set_target(enemy_.player_node)

func sound_timeout() -> void:
	play_sound()

func exit_state() -> void:
	chase_wait_time = 0
	
