class_name ItemPickup
extends Interactable
## An item that can be picked up by interacting (pressing "interact").
## On pickup it is added to the Player's Inventory counter (a simple counter
## dictionary on the Player, no weight/slot limits).

@export var item_def: ItemDef

var picked_up: bool = false


func interact() -> void:
	if picked_up or item_def == null:
		return
	var player := _find_player()
	if player == null:
		return
	var inv := player.get_node_or_null("Inventory")
	if inv is Inventory:
		(inv as Inventory).add_item(item_def.item_id)
	else:
		return
	# Pickup successful: detach from the interactables group and stop monitoring.
	picked_up = true
	remove_from_group("interactables")
	monitoring = false
	_hide_visual()
	# Let the ExitDoor re-check whether it is now unlocked.
	_notify_exit_doors()


func _find_player() -> Node:
	for node in get_tree().get_nodes_in_group("players"):
		if node is Node2D and is_instance_valid(node):
			return node as Node
	return null


func _notify_exit_doors() -> void:
	for node in get_tree().get_nodes_in_group("interactables"):
		if node is ExitDoor and is_instance_valid(node):
			var d := node as ExitDoor
			d.refresh_lock()


func _hide_visual() -> void:
	visible = false
	for child in get_children():
		if child is Sprite2D or child is PointLight2D:
			child.visible = false
