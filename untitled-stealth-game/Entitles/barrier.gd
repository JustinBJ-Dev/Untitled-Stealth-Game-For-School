extends StaticBody2D


@export var nav: NavigationRegion2D


func _on_hurt_box_took_hit(hit: Attack) -> void:
	
	turn_off()

func turn_off() -> void:
	set_collision_layer_value(4, false)
	set_collision_mask_value(1, false)
	set_collision_mask_value(2, false)
	visible = false
	
	nav.enabled = true
