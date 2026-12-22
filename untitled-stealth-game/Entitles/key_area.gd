class_name Key
extends Area2D

@export var ID : String = "Enter ID"

signal trigged(trigger_id)

func _on_body_entered(body: Node2D) -> void:
	trigged.emit(ID)
	queue_free()
