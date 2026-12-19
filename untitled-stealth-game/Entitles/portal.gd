class_name Door extends Area2D

signal levelFinished

func open() -> void:
	self.modulate = Color("7f7f7fff")
	self.set_collision_mask_value(1, true)
	pass



func _on_body_entered(_body: Node2D) -> void:
	emit_signal("levelFinished")
