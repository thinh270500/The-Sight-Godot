class_name InteractSensor
extends Area2D
## Sensor on the Player. Detects overlapping Interactable areas (via physics
## overlap) and, when the player presses "interact", triggers the closest
## one. Blocked while the player is fainted, dead or grabbed.
## Prompts are shown on the HUD CanvasLayer (not in world space).

var player: Node
var current_targets: Array[Interactable] = []


func _ready() -> void:
	player = get_parent()


func _physics_process(_delta: float) -> void:
	var overlaps: Array[Area2D] = get_overlapping_areas()
	current_targets.clear()
	for area in overlaps:
		if area is Interactable and is_instance_valid(area):
			current_targets.append(area as Interactable)
	_update_prompt()
	if Input.is_action_just_pressed("interact"):
		_try_interact()


func _try_interact() -> void:
	if not _can_interact():
		return
	if current_targets.is_empty():
		return
	var target := _pick_closest()
	if target == null:
		return
	target.interact()


func _pick_closest() -> Interactable:
	var best: Interactable = null
	var best_dist := INF
	for t in current_targets:
		var d := global_position.distance_to(t.global_position)
		if d < best_dist:
			best_dist = d
			best = t
	return best


func _can_interact() -> bool:
	if player == null:
		return false
	if player is Player:
		var p := player as Player
		if p.is_fainted or p.is_dead or p.is_grabbed:
			return false
	return true


func _update_prompt() -> void:
	var target := _pick_closest()
	var prompt := ""
	if target != null:
		prompt = target.get_interact_prompt()
	var hud := _find_hud()
	if hud != null and hud.has_method("set_interact_prompt"):
		hud.set_interact_prompt(prompt)


func _find_hud() -> Node:
	for node in get_tree().get_nodes_in_group("hud"):
		if node is CanvasLayer:
			return node
	return null
