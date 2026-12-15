extends EnemyState

var navTimer : Timer

var chaseTime : int = 150
var chaseWaitTime : int
var canNotChase : bool = false

var dashTimer : Timer
var can_dash : bool = false

@export_category("Properties")
@export var enemy_speed : int = 100
@export var naviagation_timer_wait_time : float = 0.1
@export var dashing_timer_wait_time : float = 5

@export var detectionCast : RayCast2D
@export var dashingArea : Area2D
@export_category("States")
@export var Idle : State
@export var Dashing : State

func _ready() -> void:
	navTimer = Timer.new()
	navTimer.set_wait_time(naviagation_timer_wait_time)
	add_child(navTimer)
	navTimer.timeout.connect(navTimeout)

func enter_state() -> void:
	canNotChase = false
	chaseWaitTime = chaseTime
	
	enemy_.SPEED = enemy_speed
	enemy_.target = enemy_.player_node
	enemy_.navigating = true
	navTimer.start()
	
	dashTimer = Timer.new()
	dashTimer.set_wait_time(dashing_timer_wait_time)
	add_child(dashTimer)
	dashTimer.timeout.connect(dashTimeout)
	dashTimer.start()
	
	pass

func physics_update(_delta: float) -> void:
	enemy_.visual.look_at(enemy_.global_position + enemy_.velocity)
	is_detecting_player()
	handle_dash()

func update(delta: float) -> void:
	if enemy_.is_detecting_player != true:
		chaseWaitTime -= 1
	else :
		chaseWaitTime = chaseTime
	
	if chaseWaitTime <= 0:
		canNotChase = true
		

func handle_dash() -> void:
	if can_dash == true:
		if enemy_.is_detecting_player == true:
			for i in dashingArea.get_overlapping_areas():
				if i.is_in_group("player") == true:
					switch_to(Dashing)

func is_detecting_player() -> void:
	if enemy_.is_detecting_player != true:
		if canNotChase == true:
			switch_to(Idle)
	else:
		return

func handle_path() -> void:
	enemy_.target = enemy_.player_node

func navTimeout() -> void:
	if enemy_.is_detecting_player:
		enemy_.set_target()

func dashTimeout() -> void:
	can_dash = true
	pass

func exit_state() -> void:
	chaseWaitTime = 0
	can_dash = false
	navTimer.stop()
	
	dashTimer.queue_free()
