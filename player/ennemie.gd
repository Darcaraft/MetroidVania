extends Node2D

@export var vitesse : float

var cible: Marker2D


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
		
