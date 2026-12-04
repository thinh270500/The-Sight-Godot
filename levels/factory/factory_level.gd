class_name FactoryLevel
extends Node2D
## Root script for the factory level. Starts the run (phase PLAYING) and
## switches to LOST if the player dies.

func _ready() -> void:
	var gs: Node = get_node("/root/GameState")
	if gs.get_phase() == "LOBBY":
		gs.set_phase("PLAYING")
	# Player death -> LOST
	for node in get_tree().get_nodes_in_group("players"):
		if node is Player and is_instance_valid(node):
			var p := node as Player
			p.player_died.connect(_on_player_died)
			break


func _on_player_died(_reason: String) -> void:
	var gs: Node = get_node("/root/GameState")
	if gs.get_phase() == "PLAYING":
		gs.set_phase("LOST")
