extends CharacterBody2D

const SPEED = 130.0
const JUMP_VELOCITY = -320.0

@onready var sprite = $AnimatedSprite2D

func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta

	var left = Input.is_physical_key_pressed(KEY_A) or Input.is_physical_key_pressed(KEY_LEFT)
	var right = Input.is_physical_key_pressed(KEY_D) or Input.is_physical_key_pressed(KEY_RIGHT)
	var direction = int(right) - int(left)
	velocity.x = direction * SPEED

	if Input.is_physical_key_pressed(KEY_SPACE) and is_on_floor():
		velocity.y = JUMP_VELOCITY

	if direction != 0:
		sprite.flip_h = direction < 0

	if direction != 0:
		sprite.play("run")
	else:
		sprite.play("idle")

	move_and_slide()
