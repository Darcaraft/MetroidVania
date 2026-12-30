extends Node2D

@export_file("*.tscn") var next_scene: String

@export var Numéro : int

signal change_scene(scene : String, num : int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		change_scene.emit(next_scene, Numéro)
