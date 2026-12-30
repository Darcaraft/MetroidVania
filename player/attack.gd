extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Area2D.monitoring = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func attack():
	$Area2D.monitoring = true
	await get_tree().create_timer(0.1).timeout
	$Area2D.monitoring = false



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ennemie"):
		if $Area2D.rotation_degrees == -90:
			get_parent().launch()
		var coord_y = body.global_position.y - $Area2D.global_position.y
		var coord_x = body.global_position.x - $Area2D.global_position.x
		body.get_parent().launch(Vector2(coord_x,coord_y))
		body.get_parent().hurt(get_parent().power)
		print("attack")
