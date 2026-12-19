extends Node

@export var player_node : player

func _on_hurt_box_took_hit(hit: Attack) -> void:
	player_node.take_damage(hit.attack_damage)
	if player_node.player_health <= 0:
		player_node.die()
	pass # Replace with function body.
