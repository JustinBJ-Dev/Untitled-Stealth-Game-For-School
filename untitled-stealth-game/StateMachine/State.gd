class_name State extends Node

signal switch_state(state : State)
@export var parent : Node2D

var possible_states : Array[State]

func enter_state() -> void:
	pass

func exit_state() -> void:
	pass

func switch_to(state : State) -> void:
	if state in possible_states:
		switch_state.emit(state)
		print(state)
		return
	else:
		print("RETURN NIGGA")
		return
	
	

func update(delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	pass
