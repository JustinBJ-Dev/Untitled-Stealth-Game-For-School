class_name Projectile
extends HitBox

const SPEED: float = 1100.0
var area_direction = Vector2(0, 0)

@export var timer_Waittime: float = 100

var timer: int = 0
var sound : Sound

func _ready():
	attack.attack_damage  = attackDamage

func _process(delta):
	timer += 1
	self.translate(area_direction * SPEED * delta)
	self.rotation = area_direction.angle()
	
	if timer > timer_Waittime:
		queue_free()

func _on_body_entered(_body):
	Sfx.play_sound("Shothit")
	play_sound()
	queue_free()

func _on_area_entered(area):
	if area.has_method("damage"):
		area.damage(attack)
		queue_free()

func play_sound() -> void:
	sound = Sound.new()
	sound.global_position = self.global_position
	add_sibling(sound)
