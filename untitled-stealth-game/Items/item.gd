class_name Item extends CharacterBody2D

@export var friction : float
@export var speed : float

@onready var hitbox : HitBox = $HitBox

@export var health : int = 3

var _player : player

var pickedUp : bool = false
var pickUp_Point : Marker2D
var direction : Vector2

var sound : Sound


func _process(_delta: float) -> void:
	if pickUp_Point == null:
		pickUp_Point = get_tree().get_first_node_in_group("pick_up_point")
	if _player == null:
		_player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	var collision = move_and_collide(velocity * delta)
	
	
	pickUp_logic()
	
	velocity = velocity.lerp(Vector2(0,0), friction)
	
	collision_logic(collision)

func pickUp_logic():
	if pickedUp:
		if pickUp_Point != null:
			self.global_transform = pickUp_Point.global_transform
			hitbox.disabled = true
	else:
		if velocity.length() <= 150:
			hitbox.disabled = true
			if health == 0:
				queue_free()
				
		else:
			hitbox.disabled = false
			pass

func collision_logic(collision):
	if collision:
		if !pickedUp && velocity.length() >= 150:
			if collision is not enemy:
				sound = Sound.new()
				Sfx.play_sound('Wallhit')
				sound.global_position = self.global_position
				add_sibling(sound)
		
		if health < 0:
			queue_free()
		
		velocity = velocity.bounce(collision.get_normal())
		return
	return

func drop():
	
	direction = Vector2(cos(rotation),sin(rotation)).normalized()
	velocity = 100 * direction
	
	
	pickedUp = false
	

func throw():
	direction = Vector2(cos(rotation),sin(rotation)).normalized()
	velocity = speed * direction
	
	health -= 1
	
	pickedUp = false
