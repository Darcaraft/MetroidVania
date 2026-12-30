extends CanvasLayer

signal fade

func _ready() -> void:
	update_size()
	$Sprite2D.modulate.a = 0.0  # invisible au départ

func update_size() -> void:
	var taille_ecran = get_viewport().get_visible_rect().size
	var taille_sprite = $Sprite2D.get_rect().size
	$Sprite2D.scale = taille_ecran / taille_sprite
	$Sprite2D.position = taille_ecran / 2

func fade_out() -> void:
	update_size()
	get_tree().paused = true
	var tween = create_tween()
	tween.tween_property($Sprite2D, "modulate:a", 1.0, 1.0)
	await tween.finished

	fade.emit() 
	fade_in()
func fade_in() -> void:
	await get_tree().create_timer(0.7).timeout
	var tween = create_tween()
	tween.tween_property($Sprite2D, "modulate:a", 0.0, 1.0)
	await get_tree().create_timer(0.2).timeout
	get_tree().paused = false
