class_name enemy
extends CharacterBody2D

var is_detecting_player : bool = false
var navTimer : Timer
var player_node : player
var navigating : bool = true

var player_last_seen : int = 0

@export_category("Set Up Nodes")
@export var nav2d : NavigationAgent2D
@export var partol_path : Partol
@export var target : Node2D
@export var detection_cast : RayCast2D
@export var detection_area : Area2D
@export var visual : Node2D
@export var visual_container : Node2D
@export var state_machine : StateMachine
@export var tookhit_state : State
@export var hitBox : HitBox
@export var emote : Sprite2D
@export_category("Propertires")
@export var visualRotation : float = 0
@export var SPEED : int = 100

func _ready() -> void:
	navTimer = Timer.new()
	add_child(navTimer)
	navTimer.timeout.connect(navTimeout)
	navTimer.start()
	
	visual_container.global_rotation = deg_to_rad(visualRotation)
	player_node = get_tree().get_first_node_in_group("player")
	set_target(player_node)
	

func _physics_process(delta: float) -> void:
	if $StateMachine.active_state is EnemyState:
		var state: EnemyState = $StateMachine.active_state
		if state != null:
			emote.texture = state.emote_texture
	
	detection_cast.target_position = player_node.global_position - self.global_position
	detect_player()
	navigation(delta)
	move_and_slide()

func _process(delta: float) -> void:
	if detecting_player():
		player_last_seen = 0
	else:
		player_last_seen += 1

func detect_player() -> void:
	var colliding = []
	if detection_cast.is_colliding() == true:
		var collider = detection_cast.get_collider()
		colliding.append(collider)
		if detection_cast.get_collider() == player_node:
			for i in detection_area.get_overlapping_areas():
				if i.is_in_group("player") == true:
					is_detecting_player = true
				else: 
					is_detecting_player = false
		else:
			is_detecting_player = false
			#detection_cast.add_exception(collider)
			#detection_cast.force_raycast_update()

func set_target(node : Node2D) -> void:
	target = node

func detecting_player() -> bool:
	return is_detecting_player

func navigation(_delta) -> void:
	if navigating == true:
		if nav2d.is_navigation_finished():
			return
		var next_path_position: Vector2 = nav2d.get_next_path_position()
		velocity = (
			global_position.direction_to(next_path_position) * SPEED
		)
	else:
		return

func set_navigation_time(time : float) -> void:
	navTimer.wait_time = time

func reset_velocity() -> void:
	velocity = velocity * 0
	pass

func navTimeout() -> void:
	print(nav2d.target_position == target.global_position)
	nav2d.target_position = target.global_position

func _on_hurt_box_took_hit(_hit: Attack) -> void:
	state_machine.change_state(tookhit_state)
	pass # Replace with function body.
