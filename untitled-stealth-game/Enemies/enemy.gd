class_name enemy
extends CharacterBody2D

var is_detecting_player : bool = false
var navTimer : Timer
var player_node : player
var navigating : bool = true

@export_category("Set Up Nodes")
@export var nav2d : NavigationAgent2D
@export var partol_path : Partol_Path
@export var target : Node2D
@export var detectionCast : RayCast2D
@export var detectionArea : Area2D
@export var visual : Node2D
@export var visualContainer : Node2D
@export var stateMachine : StateMachine
@export var tookHit_State : State
@export var hitBox : HitBox
@export_category("Propertires")
@export var visualRotation : float = 0
@export var SPEED : int = 100

func _ready() -> void:
	visualContainer.global_rotation = deg_to_rad(visualRotation)
	player_node = get_tree().get_first_node_in_group("player")
	

func _physics_process(delta: float) -> void:
	$Label.text = str($StateMachine.active_state)
	
	detectionCast.target_position = player_node.global_position - self.global_position
	detect_player()
	navigation(delta)
	move_and_slide()

func detect_player() -> void:
	var colliding = []
	if detectionCast.is_colliding() == true:
		var collider = detectionCast.get_collider()
		colliding.append(collider)
		if detectionCast.get_collider() == player_node:
			for i in detectionArea.get_overlapping_areas():
				if i.is_in_group("player") == true:
					is_detecting_player = true
				else: 
					is_detecting_player = false
		else:
			is_detecting_player = false
			#detectionCast.add_exception(collider)
			#detectionCast.force_raycast_update()

func set_target() -> void:
		nav2d.target_position = target.global_position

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

func navTimeout() -> void:
	set_target()

func reset_velocity() -> void:
	velocity = velocity * 0
	pass

func _on_hurt_box_took_hit(_hit: Attack) -> void:
	stateMachine.change_state(tookHit_State)
	pass # Replace with function body.
