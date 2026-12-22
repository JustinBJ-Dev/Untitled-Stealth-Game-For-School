extends PlayerState

@export var Run_State : PlayerState
@export var Dashing : State

@export var FRICTION : float = 0.75


func enter_state() -> void:
	player_.camera_can_move = true

func update(_delta: float) -> void:
	if player_.dirX != 0 or player_.dirY != 0:
		switch_state.emit(Run_State)
	
	if Input.is_action_just_pressed("input_dash"):
		if player_.player_energy >= 100:
			switch_state.emit(Dashing)

func physics_update(_delta: float) -> void:
	player_.velocity.x = lerp(player_.velocity.x, 0.0, FRICTION)
	player_.velocity.y = lerp(player_.velocity.y, 0.0, FRICTION)

func exit_state() -> void:
	player_.camera_can_move = false
