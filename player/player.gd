extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -500.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		$Sprite2D.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	if Input.is_action_just_pressed("attack"):
		attack()
func attack():
	if Input.is_action_pressed("up"):
		$Attack/Area2D.rotation_degrees = 90
	elif Input.is_action_pressed("down"):
		$Attack/Area2D.rotation_degrees = -90
	else:
		if $Sprite2D.flip_h == true:
			$Attack/Area2D.rotation_degrees = 0
		elif $Sprite2D.flip_h == false:
			$Attack/Area2D.rotation_degrees = 180
	$Attack.attack()
func launch():
		velocity.y = JUMP_VELOCITY
		move_and_slide()
