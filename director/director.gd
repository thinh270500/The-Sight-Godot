class_name GameDirector
extends Node

enum Phase {
	RELAX,
	BUILD,
	PEAK,
	COOLDOWN,
}

signal phase_changed(phase_name: String)

@export var min_relax_time: float = 8.0
@export var relax_to_build_intensity: float = 30.0

@export var build_to_peak_intensity: float = 65.0
@export var build_to_peak_hold_time: float = 2.5

@export var build_to_relax_intensity: float = 20.0
@export var build_to_relax_hold_time: float = 3.0

@export var max_peak_time: float = 20.0
@export var cooldown_duration: float = 12.0
@export var cooldown_threat_drop: float = 30.0
@export var driven_off_threat_drop: float = 15.0

var phase: Phase = Phase.RELAX

var _phase_timer: float = 0.0
var _peak_cond_timer: float = 0.0
var _relax_cond_timer: float = 0.0
var _connected_stalkers: Dictionary = {}


func _ready() -> void:
	add_to_group("director")
	phase_changed.emit.call_deferred(get_phase_name())


func _physics_process(delta: float) -> void:
	var pause_peak_timer := (phase == Phase.PEAK and _is_any_monster_grabbing())
	if not pause_peak_timer:
		_phase_timer += delta

	_hook_stalkers()

	var intensity := _get_current_intensity()

	match phase:
		Phase.RELAX:
			if _phase_timer >= min_relax_time and intensity >= relax_to_build_intensity:
				_set_phase(Phase.BUILD)
		Phase.BUILD:
			if intensity >= build_to_peak_intensity:
				_peak_cond_timer += delta
				_relax_cond_timer = 0.0
				if _peak_cond_timer >= build_to_peak_hold_time:
					_set_phase(Phase.PEAK)
			elif intensity < build_to_relax_intensity:
				_relax_cond_timer += delta
				_peak_cond_timer = 0.0
				if _relax_cond_timer >= build_to_relax_hold_time:
					_set_phase(Phase.RELAX)
			else:
				_peak_cond_timer = maxf(_peak_cond_timer - delta * 0.5, 0.0)
				_relax_cond_timer = maxf(_relax_cond_timer - delta * 0.5, 0.0)
		Phase.PEAK:
			if _phase_timer >= max_peak_time:
				_set_phase(Phase.COOLDOWN)
		Phase.COOLDOWN:
			if _phase_timer >= cooldown_duration:
				_set_phase(Phase.RELAX)


func get_phase_name() -> String:
	match phase:
		Phase.RELAX:
			return "RELAX"
		Phase.BUILD:
			return "BUILD"
		Phase.PEAK:
			return "PEAK"
		Phase.COOLDOWN:
			return "COOLDOWN"
		_:
			return "UNKNOWN"


func _is_any_monster_grabbing() -> bool:
	for node in get_tree().get_nodes_in_group("monsters"):
		if node == null or not is_instance_valid(node):
			continue
		if "state" in node and int(node.state) == StalkerV0.State.GRAB:
			return true
		if node.has_method("get_state_name") and str(node.call("get_state_name")) == "GRAB":
			return true
	return false


func _set_phase(next_phase: Phase) -> void:
	if phase == next_phase:
		return
	phase = next_phase
	_phase_timer = 0.0
	_peak_cond_timer = 0.0
	_relax_cond_timer = 0.0

	if phase == Phase.COOLDOWN:
		_apply_cooldown_relief()

	phase_changed.emit(get_phase_name())


func _on_stalker_attack_finished(_hit: bool) -> void:
	if phase == Phase.PEAK:
		_set_phase(Phase.COOLDOWN)


func _on_stalker_driven_off() -> void:
	if phase == Phase.PEAK:
		if driven_off_threat_drop > 0.0:
			for node in get_tree().get_nodes_in_group("players"):
				if node == null or not is_instance_valid(node):
					continue
				var ts := node.get_node_or_null("ThreatSystem") as ThreatSystem
				if ts != null:
					ts.add_spike(-driven_off_threat_drop)
		_set_phase(Phase.COOLDOWN)


func _hook_stalkers() -> void:
	for node in get_tree().get_nodes_in_group("monsters"):
		if node == null or not is_instance_valid(node):
			continue
		var id := node.get_instance_id()
		if _connected_stalkers.has(id):
			continue
		if node.has_signal("attack_finished") and not node.attack_finished.is_connected(_on_stalker_attack_finished):
			node.attack_finished.connect(_on_stalker_attack_finished)
		if node.has_signal("driven_off") and not node.driven_off.is_connected(_on_stalker_driven_off):
			node.driven_off.connect(_on_stalker_driven_off)
		_connected_stalkers[id] = true


func _get_current_intensity() -> float:
	var best := 0.0
	for node in get_tree().get_nodes_in_group("players"):
		if node == null or not is_instance_valid(node):
			continue
		var ts := node.get_node_or_null("ThreatSystem") as ThreatSystem
		if ts != null:
			best = maxf(best, ts.intensity)
	return best


func _apply_cooldown_relief() -> void:
	if cooldown_threat_drop <= 0.0:
		return
	for node in get_tree().get_nodes_in_group("players"):
		if node == null or not is_instance_valid(node):
			continue
		var ts := node.get_node_or_null("ThreatSystem") as ThreatSystem
		if ts != null:
			ts.add_spike(-cooldown_threat_drop)
