extends EnemyState

@export var Shoot : State

func update(_delta: float) -> void:
	if enemy_.is_detecting_player == true:
		switch_to(Shoot)
	pass
