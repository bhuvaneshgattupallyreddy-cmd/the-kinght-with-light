extends Node2D

@export var speed = 40.0

var direction = 1

@onready var sprite = $AnimatedSprite2D
@onready var ray_right = $RayCastRight
@onready var ray_left = $RayCastLeft

func _process(delta):
	if ray_right.is_colliding():
		direction = -1
		sprite.flip_h = true
	if ray_left.is_colliding():
		direction = 1
		sprite.flip_h = false
	position.x += direction * speed * delta
