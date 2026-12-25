extends StaticBody2D

var lock_pickable : bool = false

@export var nav: NavigationRegion2D

@onready var lock_area = $LockPick_Area
@onready var lock_bar = $ProgressBar

var sound : Sound

var lockPicked

func _process(_delta: float) -> void:
	if lock_bar.value >= 95 && !lockPicked:
		Sfx.play_sound("Lockpick")
		lockPicked = true
		turn_off()
	
	
	if Input.is_action_pressed("input_lockpick"):
		if _determine_pickable():
			lock_bar.value += 0.35
			lock_bar.visible = true
	else:
		lock_bar.value = 0
		lock_bar.visible = false

func _on_hurt_box_took_hit(_hit: Attack) -> void:
	Sfx.play_sound('doorBreak')
	play_sound()
	turn_off()
	

func play_sound() -> void:
	sound = Sound.new()
	sound.global_position = self.global_position
	add_sibling(sound)

func _determine_pickable() -> bool:
	for i in lock_area.get_overlapping_bodies():
		if i is player:
			return true
	return false

func turn_off() -> void:
	set_collision_layer_value(4, false)
	set_collision_mask_value(1, false)
	set_collision_mask_value(2, false)
	visible = false
	
	nav.enabled = true
