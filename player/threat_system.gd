class_name ThreatSystem
extends Node

signal threat_changed(value: float, max_value: float)
signal intensity_changed(value: float, max_value: float)

const MAX_THREAT: float = 100.0

@export var config: ThreatConfig
@export var flashlight_path: NodePath = NodePath("../Flashlight")
@export var los_mask: int = 32  # layer 6 Light Block

var threat: float = 0.0
var intensity: float = 0.0

var _player: Node
var _flashlight: Node


func _ready() -> void:
	if config == null:
		config = ThreatConfig.new()
	_player = get_parent() as Node
	if _player != null and not _player.is_in_group("players"):
		_player.add_to_group("players")
	if not flashlight_path.is_empty():
		_flashlight = get_node_or_null(flashlight_path)
	elif _player != null:
		_flashlight = _player.get_node_or_null("Flashlight")

	threat_changed.emit(threat, MAX_THREAT)
	intensity_changed.emit(intensity, MAX_THREAT)


func _physics_process(delta: float) -> void:
	if _player == null:
		return

	var delta_threat := _calc_threat_rate() * delta
	var next_threat := clampf(threat + delta_threat, 0.0, MAX_THREAT)
	if not is_equal_approx(next_threat, threat):
		threat = next_threat
		threat_changed.emit(threat, MAX_THREAT)

	var target_intensity := _get_team_max_threat()
	var smooth_speed := config.intensity_rise_speed if target_intensity > intensity else config.intensity_fall_speed
	var next_intensity := move_toward(intensity, target_intensity, smooth_speed * MAX_THREAT * delta * 0.1)
	if not is_equal_approx(next_intensity, intensity):
		intensity = next_intensity
		intensity_changed.emit(intensity, MAX_THREAT)


func add_spike(amount: float) -> void:
	threat = clampf(threat + amount, 0.0, MAX_THREAT)
	threat_changed.emit(threat, MAX_THREAT)


func _calc_threat_rate() -> float:
	var rate := -config.passive_decay

	var light_on := false
	var low_battery := false
	if _flashlight != null:
		if "is_on" in _flashlight:
			light_on = bool(_flashlight.is_on)
		if "battery" in _flashlight and "max_battery" in _flashlight and float(_flashlight.max_battery) > 0.0:
			low_battery = (float(_flashlight.battery) / float(_flashlight.max_battery)) <= 0.2

	if light_on:
		rate -= config.lit_area_decay
	else:
		rate += config.light_off_gain
		rate += config.dark_gain

	if low_battery:
		rate += config.low_battery_gain

	if _is_player_idle():
		rate += config.idle_gain

	if _has_visible_monster_nearby():
		rate += config.monster_near_gain

	if _has_ally_nearby():
		rate -= config.near_ally_decay

	return rate


func _is_player_idle() -> bool:
	if _player is CharacterBody2D:
		return (_player as CharacterBody2D).velocity.length() <= config.idle_speed_threshold
	return false


func _has_visible_monster_nearby() -> bool:
	if _player == null:
		return false
	var world: World2D = _player.get_world_2d()
	if world == null:
		return false
	var space: PhysicsDirectSpaceState2D = world.direct_space_state
	for node in get_tree().get_nodes_in_group("monsters"):
		var m := node as Node2D
		if m == null or not is_instance_valid(m):
			continue
		var dist: float = _player.global_position.distance_to(m.global_position)
		if dist > config.monster_detect_radius:
			continue
		var query := PhysicsRayQueryParameters2D.create(m.global_position, _player.global_position, los_mask)
		var hit: Dictionary = space.intersect_ray(query)
		if hit.is_empty():
			return true
	return false


func _has_ally_nearby() -> bool:
	for node in get_tree().get_nodes_in_group("players"):
		var ally := node as Node2D
		if ally == null or ally == _player or not is_instance_valid(ally):
			continue
		if _player.global_position.distance_to(ally.global_position) <= config.ally_radius:
			return true
	return false


func _get_team_max_threat() -> float:
	var max_val := threat
	for node in get_tree().get_nodes_in_group("players"):
		var p := node as Node2D
		if p == null or not is_instance_valid(p):
			continue
		var ts := p.get_node_or_null("ThreatSystem") as ThreatSystem
		if ts != null:
			max_val = maxf(max_val, ts.threat)
	return max_val
