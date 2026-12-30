extends CharacterBody2D


const MAX_SPEED = 350.0
const JUMP_VELOCITY = -550.0
const WALL_JUMP = 400

var jump_cut = 0.5
var jump_queuing = false
var coyote_jump = false
var coyote_time = 0.2
var speed = 0
var life = 100
var recule = false
var power = 1
var temps_wall_jump := 0.4
var slide_speed = 0.2


func _ready() -> void:
	update_life()


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		if is_on_wall() and not is_on_floor() and velocity.y > 0:
			velocity += get_gravity() * slide_speed * delta
		else:
			velocity += get_gravity() * delta

	var was_on_ground = is_on_floor()
	var fall_speed = velocity.y

	
	if Input.is_action_just_pressed("jump"):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
		elif is_on_wall() and not is_on_floor():
			velocity.y = JUMP_VELOCITY
			velocity.x = get_wall_normal().x * WALL_JUMP
			temps_wall_jump = 0.15
		else:
			if velocity.y > 0:
				jump_queuing = true
				await get_tree().create_timer(0.1).timeout
				jump_queuing = false
				if coyote_jump == true:
					launch()
			
			
	if Input.is_action_just_released("jump"):
		if velocity.y < 0:
			velocity.y *= jump_cut

	
	
	if temps_wall_jump > 0:
		temps_wall_jump -= delta
	else:
		var direction := Input.get_axis("left", "right")
		if direction:
			velocity.x = direction * speed
			if speed < MAX_SPEED:
				speed += 20
			$Sprite2D.flip_h = direction < 0
		else:
			velocity.x *= 0.9
			speed = 0

	move_and_slide()
	
	if not was_on_ground and is_on_floor() and fall_speed  > 100:
		_on_landing()
	if was_on_ground and not is_on_floor():
		_on_leaving_ground()
	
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
		

func launching(ennemie_position: Vector2) -> void:
	var direction := ennemie_position.direction_to(global_position)
	velocity = direction * 400
	velocity.y -= 250 
	move_and_slide()
	

func _on_landing():
	if jump_queuing == true:
		velocity.y = JUMP_VELOCITY
		move_and_slide()
func _on_leaving_ground():
	coyote_jump = true
	await get_tree().create_timer(coyote_time).timeout
	coyote_jump = false

func update_life():
	$HUD/TextureProgressBar.value = life
func hurt(value):
	life -= value
	update_life()
