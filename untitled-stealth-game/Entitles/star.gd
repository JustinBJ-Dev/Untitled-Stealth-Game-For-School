class_name Star extends Area2D

signal star_collected

var sound : Sound


func _on_body_entered(body: Node2D) -> void:
	if body is player:
		Sfx.play_sound("Star")
		play_sound()
		star_collected.emit()
		LevelStats.current_stars += 1
		queue_free()
		pass # Replace with function body.

func play_sound() -> void:
	sound = Sound.new()
	sound.global_position = self.global_position
	add_sibling(sound)
