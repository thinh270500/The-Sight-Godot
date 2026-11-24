extends Node

signal player_list_changed

var players: Dictionary = {}  # peer_id -> {name, role}

func add_player(peer_id: int, player_name: String, role: String) -> void:
	players[peer_id] = {"name": player_name, "role": role}
	player_list_changed.emit()

func remove_player(peer_id: int) -> void:
	players.erase(peer_id)
	player_list_changed.emit()
