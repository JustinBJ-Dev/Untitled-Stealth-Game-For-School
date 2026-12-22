extends Node


func play_sound(soundname : StringName) -> void:
	for i in get_children():
		if i is AudioStreamPlayer:
			if i.name == soundname:
				i.play()
		pass
