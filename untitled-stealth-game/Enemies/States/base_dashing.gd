class_name DashingState
extends EnemyState

var direction : Vector2
var dashingTimer : Timer

@export var wait_time : float = 1
@export var dashing_speed : int = 500 

func enter_state() -> void:
	_set_dashing_collision()
	
	dashingTimer = Timer.new()
	dashingTimer.set_wait_time(wait_time)
	add_child(dashingTimer)
	dashingTimer.timeout.connect(timeout)
	dashingTimer.start()
	
	enemy_.navigating = false
	direction = enemy_.global_position.direction_to(enemy_.target.global_position)
	enemy_.SPEED = dashing_speed

func physics_update(_delta: float) -> void:
	enemy_.velocity = direction * dashing_speed

func  _set_dashing_collision() -> void:
	enemy_.set_collision_mask_value(1, false)
	pass

func timeout() -> void:
	pass

func exit_state() -> void:
	enemy_.navigating = true
	dashingTimer.queue_free()
	enemy_.set_collision_mask_value(1, true)
