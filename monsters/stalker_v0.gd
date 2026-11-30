class_name StalkerV0
extends CharacterBody2D

enum State {
	LURK,
	STALK,
	ATTACK,
	DAZZLED,
	RETREAT,
}

signal state_changed(state_name: String)
signal attack_finished(hit: bool)
signal driven_off

@export_group("Màu test trực quan")
@export var base_color: Color = Color(0.0, 1.0, 1.0)
@export var lit_color: Color = Color(1.0, 0.0, 0.0)
@export var dazzled_color: Color = Color(1.0, 0.65, 0.0)

@export_group("Di chuyển & Mép sàn")
@export var gravity: float = 980.0
@export var lurk_speed: float = 45.0
@export var stalk_speed: float = 80.0
@export var attack_speed: float = 260.0
@export var attack_duration: float = 0.9
@export var retreat_speed: float = 135.0
@export var retreat_duration: float = 1.4
@export var edge_offset_x: float = 16.0
@export var allow_debug_hotkeys: bool = true

@export_group("AI & Tấn công (Tuần 3)")
@export var lurk_min_dist: float = 220.0
@export var lurk_max_dist: float = 350.0
@export var attack_range: float = 145.0
@export var graze_radius: float = 60.0
@export var min_state_time: float = 3.0
@export var unlit_required_time: float = 1.5
@export var attack_cooldown: float = 8.0
@export var stalk_stop_dist: float = 115.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var light_reaction: LightReaction = $LightReaction
@onready var edge_check: RayCast2D = get_node_or_null("EdgeCheck")
@onready var hit_box: Area2D = get_node_or_null("HitBox")

var state: State = State.LURK
var facing: int = -1  # -1 trái, 1 phải

var _player: Node2D
var _director: Node
var _retreat_timer: float = 0.0
var _attack_timer: float = 0.0
var _state_timer: float = 0.0
var _unlit_clear_timer: float = 0.0
var _attack_cooldown_timer: float = 0.0
var _attack_hit: bool = false
var _in_attack_session: bool = false


func _ready() -> void:
	add_to_group("monsters")
	_player = _find_nearest_player()
	_director = _find_director()
	_apply_facing(facing)

	if hit_box != null:
		hit_box.monitoring = false
		if not hit_box.body_entered.is_connected(_on_hit_box_body_entered):
			hit_box.body_entered.connect(_on_hit_box_body_entered)

	if sprite != null:
		sprite.modulate = base_color

	if light_reaction != null:
		light_reaction.exposure_changed.connect(_on_exposure_changed)
		light_reaction.dazzled.connect(_on_dazzled)
		light_reaction.recovered.connect(_on_recovered)

	state_changed.emit.call_deferred(get_state_name())


func _unhandled_input(event: InputEvent) -> void:
	if not allow_debug_hotkeys:
		return
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_1:
				change_state(State.LURK)
			KEY_2:
				change_state(State.STALK)
			KEY_3:
				change_state(State.ATTACK)
			KEY_4:
				if light_reaction != null:
					light_reaction.force_dazzle()
				else:
					change_state(State.DAZZLED)
			KEY_5:
				change_state(State.RETREAT)


func _physics_process(delta: float) -> void:
	_state_timer += delta
	if _attack_cooldown_timer > 0.0:
		_attack_cooldown_timer = maxf(_attack_cooldown_timer - delta, 0.0)

	if _player == null or not is_instance_valid(_player) or Engine.get_physics_frames() % 15 == 0:
		var nearest := _find_nearest_player()
		if nearest != null:
			_player = nearest

	if _director == null or not is_instance_valid(_director):
		_director = _find_director()

	_update_unlit_timer(delta)
	_evaluate_ai_transitions()

	if not is_on_floor():
		velocity.y += gravity * delta
	elif velocity.y > 0.0:
		velocity.y = 0.0

	match state:
		State.LURK:
			_process_lurk()
		State.STALK:
			_process_stalk()
		State.ATTACK:
			_process_attack(delta)
		State.DAZZLED:
			velocity.x = move_toward(velocity.x, 0.0, 600.0 * delta)
		State.RETREAT:
			_process_retreat(delta)

	move_and_slide()


func set_lit(lit: bool) -> void:
	if light_reaction != null:
		light_reaction.set_lit(lit)


func change_state(next_state: State) -> void:
	if state == next_state:
		return

	var prev_state := state
	if prev_state == State.ATTACK and _in_attack_session:
		_finish_attack_session()

	state = next_state
	_state_timer = 0.0

	if light_reaction != null:
		light_reaction.enabled = (state != State.ATTACK)

	if hit_box != null:
		hit_box.set_deferred("monitoring", state == State.ATTACK)

	if state == State.ATTACK:
		_attack_timer = attack_duration
		_attack_hit = false
		_in_attack_session = true
		_face_player()
	elif state == State.RETREAT:
		_retreat_timer = retreat_duration
		_face_away_from_player()
	elif state in [State.LURK, State.STALK]:
		_face_player()

	if sprite != null:
		if state == State.DAZZLED:
			sprite.modulate = dazzled_color
		else:
			var exp_val: float = light_reaction.exposure if light_reaction != null else 0.0
			sprite.modulate = base_color.lerp(lit_color, clampf(exp_val, 0.0, 1.0))

	state_changed.emit(get_state_name())


func get_state_name() -> String:
	match state:
		State.LURK:
			return "LURK"
		State.STALK:
			return "STALK"
		State.ATTACK:
			return "ATTACK"
		State.DAZZLED:
			return "DAZZLED"
		State.RETREAT:
			return "RETREAT"
		_:
			return "UNKNOWN"


func _update_unlit_timer(delta: float) -> void:
	var clear := false
	if light_reaction != null:
		clear = (light_reaction.state == LightReaction.State.NORMAL and light_reaction.exposure < 0.05)
	else:
		clear = true

	if clear:
		_unlit_clear_timer += delta
	else:
		_unlit_clear_timer = 0.0


func _evaluate_ai_transitions() -> void:
	if state in [State.ATTACK, State.DAZZLED, State.RETREAT]:
		return

	if state == State.LURK:
		if _state_timer >= min_state_time and _director_allows_stalk():
			change_state(State.STALK)
	elif state == State.STALK:
		if _state_timer >= min_state_time and _director_is_calm():
			change_state(State.LURK)
			return
		if _can_start_attack():
			change_state(State.ATTACK)


func _can_start_attack() -> bool:
	if not _director_is_peak():
		return false
	if _attack_cooldown_timer > 0.0:
		return false
	if _unlit_clear_timer < unlit_required_time:
		return false
	if _player == null or not is_instance_valid(_player):
		return false
	return global_position.distance_to(_player.global_position) <= attack_range


func _process_lurk() -> void:
	_face_player()
	if _player == null or not is_instance_valid(_player):
		velocity.x = 0.0
		return

	var dist := global_position.distance_to(_player.global_position)
	if dist > lurk_max_dist:
		if _can_step_forward():
			velocity.x = facing * lurk_speed
		else:
			velocity.x = 0.0
	elif dist < lurk_min_dist:
		if _can_step_backward():
			velocity.x = -facing * (lurk_speed * 0.65)
		else:
			velocity.x = 0.0
	else:
		velocity.x = 0.0


func _can_step_backward() -> bool:
	if not is_on_floor():
		return false
	if edge_check == null:
		return true
	var space := get_world_2d().direct_space_state
	var back_origin := Vector2(global_position.x - facing * absf(edge_offset_x), global_position.y)
	var query := PhysicsRayQueryParameters2D.create(
		back_origin,
		back_origin + edge_check.target_position,
		edge_check.collision_mask
	)
	return not space.intersect_ray(query).is_empty()


func _process_stalk() -> void:
	_face_player()
	if _player == null or not is_instance_valid(_player):
		velocity.x = 0.0
		return

	var stop_dist := 85.0 if (_director_is_peak() and _attack_cooldown_timer <= 0.0) else stalk_stop_dist
	var dist := global_position.distance_to(_player.global_position)
	if dist <= stop_dist:
		velocity.x = 0.0
		return

	if not _can_step_forward():
		velocity.x = 0.0
		return
	velocity.x = facing * stalk_speed


func _process_attack(delta: float) -> void:
	_attack_timer -= delta
	if not _can_step_forward() or _attack_timer <= 0.0:
		velocity.x = 0.0
		change_state(State.RETREAT)
		return
	velocity.x = facing * attack_speed


func _process_retreat(delta: float) -> void:
	_retreat_timer -= delta
	if _can_step_forward():
		velocity.x = facing * retreat_speed
	else:
		velocity.x = 0.0

	if _retreat_timer <= 0.0:
		change_state(State.LURK)


func _finish_attack_session() -> void:
	_in_attack_session = false
	if hit_box != null:
		hit_box.set_deferred("monitoring", false)

	if not _attack_hit and _player != null and is_instance_valid(_player):
		if global_position.distance_to(_player.global_position) <= graze_radius:
			_apply_threat_spike(_get_graze_spike())

	_attack_cooldown_timer = maxf(_attack_cooldown_timer, attack_cooldown)
	attack_finished.emit(_attack_hit)


func _on_hit_box_body_entered(body: Node2D) -> void:
	if state != State.ATTACK or _attack_hit:
		return
	if body is Player:
		_attack_hit = true
		_apply_threat_spike(_get_damage_spike(), body)
		if body.has_method("take_sanity_damage"):
			body.call("take_sanity_damage", -1.0, "hit")
		change_state(State.RETREAT)


func _apply_threat_spike(amount: float, target_player: Node2D = null) -> void:
	if is_zero_approx(amount):
		return
	var p := target_player if target_player != null else _player
	if p == null or not is_instance_valid(p):
		return
	var ts := p.get_node_or_null("ThreatSystem") as ThreatSystem
	if ts != null:
		ts.add_spike(amount)


func _get_damage_spike() -> float:
	var ts := _get_target_threat_system()
	if ts != null and ts.config != null:
		return ts.config.damage_spike
	return 25.0


func _get_graze_spike() -> float:
	var ts := _get_target_threat_system()
	if ts != null and ts.config != null:
		return ts.config.graze_spike
	return 15.0


func _get_target_threat_system() -> ThreatSystem:
	if _player == null or not is_instance_valid(_player):
		return null
	return _player.get_node_or_null("ThreatSystem") as ThreatSystem


func _get_director_phase() -> int:
	if _director == null or not is_instance_valid(_director):
		_director = _find_director()
	if _director != null and "phase" in _director:
		return int(_director.phase)
	return GameDirector.Phase.BUILD 


func _director_allows_stalk() -> bool:
	var p := _get_director_phase()
	return p == GameDirector.Phase.BUILD or p == GameDirector.Phase.PEAK
	
func _director_is_peak() -> bool:
	return _get_director_phase() == GameDirector.Phase.PEAK  # PEAK


func _director_is_calm() -> bool:
	var p := _get_director_phase()
	return p == GameDirector.Phase.RELAX or p == GameDirector.Phase.COOLDOWN


func _can_step_forward() -> bool:
	if not is_on_floor():
		return false
	if edge_check == null:
		return true
	return edge_check.is_colliding()


func _face_player() -> void:
	if _player == null:
		return
	var dx: float = _player.global_position.x - global_position.x
	if absf(dx) > 4.0:
		_apply_facing(1 if dx > 0.0 else -1)


func _face_away_from_player() -> void:
	if _player == null:
		_apply_facing(-facing)
		return
	var dx: float = _player.global_position.x - global_position.x
	if absf(dx) > 4.0:
		_apply_facing(-1 if dx > 0.0 else 1)
	else:
		_apply_facing(-facing)


func _apply_facing(dir: int) -> void:
	facing = 1 if dir >= 0 else -1
	if sprite != null:
		sprite.flip_h = (facing < 0)
	if edge_check != null:
		edge_check.position.x = absf(edge_offset_x) * facing
	if hit_box != null:
		hit_box.position.x = absf(hit_box.position.x) * facing


func _on_exposure_changed(ratio: float) -> void:
	if state == State.DAZZLED or sprite == null:
		return
	sprite.modulate = base_color.lerp(lit_color, clampf(ratio, 0.0, 1.0))


func _on_dazzled() -> void:
	var was_peak := _director_is_peak() or state == State.ATTACK
	_attack_cooldown_timer = maxf(_attack_cooldown_timer, attack_cooldown)
	change_state(State.DAZZLED)
	if was_peak:
		driven_off.emit()


func _on_recovered() -> void:
	if sprite != null:
		sprite.modulate = base_color
	change_state(State.RETREAT)


func _find_nearest_player() -> Node2D:
	var best: Node2D = null
	var best_dist := INF
	for node in get_tree().get_nodes_in_group("players"):
		if node is Node2D and is_instance_valid(node):
			var d := global_position.distance_to((node as Node2D).global_position)
			if d < best_dist:
				best_dist = d
				best = node as Node2D
	return best


func _find_director() -> Node:
	var nodes := get_tree().get_nodes_in_group("director")
	if not nodes.is_empty():
		return nodes[0]
	return null
