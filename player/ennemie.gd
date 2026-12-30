extends Node2D

@export var vitesse : float
@export var strongess : float

var cible: Marker2D 
var life: float = 3


func _ready() -> void:
	cible = $right


func _physics_process(delta: float) -> void:
		
	var distance = cible.global_position.x - $The_ennemie.global_position.x
	$The_ennemie.velocity.x = sign(distance) * vitesse
	
	if abs(distance) <= vitesse * delta:
		cible = $left if cible == $right else $right

	if not $The_ennemie.is_on_floor():
		$The_ennemie.velocity += $The_ennemie.get_gravity() * delta
		
	$The_ennemie.move_and_slide()

func launch(vecter: Vector2):
	$The_ennemie.velocity += vecter * 5
	$The_ennemie.move_and_slide()
		

func hurt(power):
	if life > 0:
		life -= power
		if life <= 0:
			die()



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.launching(global_position)
		body.hurt(strongess)

func die():
	queue_free()
