class_name State extends Node

signal switch_state(state : State)

var possible_states : Array[State]
var current : bool = false

@export var parent : Node2D

func enter_state() -> void:
	pass

func exit_state() -> void:
	pass

func switch_to(state : State) -> void:
	if state in possible_states:
		switch_state.emit(state)
		return
	else:
		return
	
	

func update(_delta: float) -> void:
	pass

func physics_update(_delta: float) -> void:
	pass
