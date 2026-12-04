extends Node

signal player_list_changed
signal phase_changed(phase_name: String)

const LOBBY: String = "LOBBY"
const PLAYING: String = "PLAYING"
const WON: String = "WON"
const LOST: String = "LOST"

var phase: String = LOBBY
var players: Dictionary = {}  # peer_id -> {name, role}


func add_player(peer_id: int, player_name: String, role: String) -> void:
	players[peer_id] = {"name": player_name, "role": role}
	player_list_changed.emit()


func remove_player(peer_id: int) -> void:
	players.erase(peer_id)
	player_list_changed.emit()


func set_phase(new_phase: String) -> void:
	if phase == new_phase:
		return
	phase = new_phase
	phase_changed.emit(phase)
	# The run is over (WON/LOST): pause the tree so GameDirector and
	# gameplay systems stop. The HUD Restart button unpauses and reloads.
	if is_run_over():
		get_tree().paused = true


func get_phase() -> String:
	return phase


func is_run_over() -> bool:
	return phase == WON or phase == LOST
