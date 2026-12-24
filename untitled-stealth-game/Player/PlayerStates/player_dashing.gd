extends PlayerState

@export var wait_time : float = 1
@export var dashing_speed : int = 750 

var dashingTimer : Timer
var direction : Vector2

@export_category("States")
@export var Idle : State

var sound : Sound


func enter_state() -> void:
	Sfx.play_sound("Dash")
	
	dashingTimer = Timer.new()
	dashingTimer.set_wait_time(wait_time)
	add_child(dashingTimer)
	dashingTimer.timeout.connect(timeout)
	dashingTimer.start()
	
	play_sound()
	
	direction = player_.playerDirection
	player_.player_energy = 0
	
	player_.hurtbox.disabled = true
	pass

func physics_update(_delta: float) -> void:
	player_.velocity = direction * dashing_speed

func timeout() -> void:
	switch_state.emit(Idle)
	pass

func play_sound() -> void:
	sound = Sound.new()
	sound.global_position = player_.global_position
	add_sibling(sound)

func exit_state() -> void:
	player_.hurtbox.disabled = false
	dashingTimer.queue_free()
