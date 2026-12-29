extends Node2D



var all_scene: Array[Node] = []
	
var actual_scene

var new_scene

var nume

func _ready() -> void:
	update_actual_scene()
	actual_scene.get_node("Transition").change_scene.connect(begin_transaction, CONNECT_DEFERRED)
	$TransitionFade.fade.connect(change_scene)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
func begin_transaction(scene: String, num: int) -> void:
	new_scene = scene
	nume = num
	$TransitionFade.fade_out()

func change_scene() -> void:
	actual_scene.queue_free()
	actual_scene = load(new_scene).instantiate()
	add_child(actual_scene)
	connect_transition()
	$Player.global_position = get_spawn_position(nume)

func connect_transition() -> void:
	for transition in get_tree().get_nodes_in_group("transition"):
		if actual_scene.is_ancestor_of(transition):
			transition.change_scene.connect(begin_transaction, CONNECT_DEFERRED)

func get_spawn_position(num: int) -> Vector2:
	for spawn in get_tree().get_nodes_in_group("spawn"):

		if actual_scene.is_ancestor_of(spawn) and spawn.numero == num:
			return spawn.global_position
	push_warning("Aucun spawn avec le numéro %d" % num)
	return Vector2.ZERO

func update_actual_scene():
	all_scene = get_tree().get_nodes_in_group("Scene")
	actual_scene = all_scene[0]
	
