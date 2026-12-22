class_name Key
extends Area2D

@export var ID : int = 0

signal trigged(trigger_id)

func _on_body_entered(_body: Node2D) -> void:
	trigged.emit(ID)
	queue_free()
