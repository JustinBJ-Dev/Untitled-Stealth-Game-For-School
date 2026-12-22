class_name Star extends Area2D

signal star_collected

func _on_body_entered(body: Node2D) -> void:
	if body is player:
		Sfx.play_sound("Star")
		star_collected.emit()
		LevelStats.current_stars += 1
		queue_free()
		pass # Replace with function body.
