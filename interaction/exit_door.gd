class_name ExitDoor
extends Interactable
## The exit door of the factory run. It is locked until the required number
## of fuses has been collected. Interacting (pressing "interact") while
## unlocked ends the run as WON.

@export var required_fuses: int = 2

var locked: bool = true


func refresh_lock() -> void:
	var total := _get_total_fuses()
	locked = total < required_fuses


func get_interact_prompt() -> String:
	if locked:
		var total := _get_total_fuses()
		return "Fuses required: %d/%d" % [total, required_fuses]
	return "Press E to open ExitDoor"


func interact() -> void:
	if locked:
		return
	# End the run as WON.
	GameState.set_phase("WON")


func _get_total_fuses() -> int:
	for node in get_tree().get_nodes_in_group("players"):
		if node is Node2D and is_instance_valid(node):
			var p := node as Node2D
			var inv := p.get_node_or_null("Inventory")
			if inv is Inventory:
				return (inv as Inventory).total_count()
	return 0
