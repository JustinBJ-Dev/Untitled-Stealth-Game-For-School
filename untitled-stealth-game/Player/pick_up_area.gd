extends Area2D

@onready var pickUp_Point: Marker2D
var itemPickedUp : bool = false

var item : Item

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("input_interact"):
		if itemPickedUp == false:
			pick_up()
		else:
			throw()
	if Input.is_action_just_pressed("input_drop"):
		if itemPickedUp:
			drop()
	pass

func pick_up() -> void:
	if itemPickedUp:
		return
		
	var bodies_count: int = 0
	var bodies: Dictionary
	
	for i in get_overlapping_bodies():
		bodies_count += 1
		bodies[i] = self.global_position.distance_to(i.global_position)
	
	if len(bodies) < 1:
		return
	bodies.sort()
	
	var selected = bodies.keys()[0]
	
	if selected is Item:
		selected.pickUp_Point = pickUp_Point
		selected.pickedUp = true
		item = selected
		itemPickedUp = true
	

func drop() -> void:
	item.drop()
	itemPickedUp = false

func throw() -> void:
	item.throw()
	itemPickedUp = false
	pass
