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

@export_group("Màu test trực quan")
@export var base_color: Color = Color(0.0, 1.0, 1.0)
@export var lit_color: Color = Color(1.0, 0.0, 0.0)
@export var dazzled_color: Color = Color(1.0, 0.65, 0.0)

@export_group("Di chuyển & Mép sàn")
@export var gravity: float = 980.0
@export var lurk_speed: float = 45.0
@export var stalk_speed: float = 80.0
@export var attack_speed: float = 210.0
@export var attack_duration: float = 0.75
@export var retreat_speed: float = 135.0
@export var retreat_duration: float = 1.4
@export var edge_offset_x: float = 16.0
@export var allow_debug_hotkeys: bool = true

@onready var sprite: Sprite2D = $Sprite2D
@onready var light_reaction: LightReaction = $LightReaction
@onready var edge_check: RayCast2D = get_node_or_null("EdgeCheck")

var state: State = State.LURK
var facing: int = -1  # -1 trái, 1 phải

var _player: Node2D
var _retreat_timer: float = 0.0
var _attack_timer: float = 0.0


func _ready() -> void:
	add_to_group("monsters")
	_player = _find_player()
	_apply_facing(facing)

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
				change_state(State.DAZZLED)
			KEY_5:
				change_state(State.RETREAT)


func _physics_process(delta: float) -> void:
	if _player == null or not is_instance_valid(_player):
		_player = _find_player()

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


# Được Flashlight gọi qua monster.set_lit(lit)
func set_lit(lit: bool) -> void:
	if light_reaction != null:
		light_reaction.set_lit(lit)


func change_state(next_state: State) -> void:
	if state == next_state:
		return
	state = next_state

	if light_reaction != null:
		light_reaction.enabled = (state != State.ATTACK)

	if state == State.ATTACK:
		_attack_timer = attack_duration
		_face_player()
	elif state == State.RETREAT:
		_retreat_timer = retreat_duration
		_face_away_from_player()
	elif state in [State.LURK, State.STALK]:
		_face_player()

	if sprite != null:
		if state == State.DAZZLED:
			sprite.modulate = dazzled_color
			print("DAZZLED color set: ", sprite.modulate)
		else:
			var exp_val: float = light_reaction.exposure if light_reaction != null else 0.0
			sprite.modulate = base_color.lerp(lit_color, clampf(exp_val, 0.0, 1.0))

	state_changed.emit(get_state_name())


func _on_dazzled() -> void:
	change_state(State.DAZZLED)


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


func _process_lurk() -> void:
	_face_player()
	if not _can_step_forward():
		velocity.x = 0.0
		return
	velocity.x = facing * lurk_speed


func _process_stalk() -> void:
	_face_player()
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


func _on_exposure_changed(ratio: float) -> void:
	if state == State.DAZZLED or sprite == null:
		return
	sprite.modulate = base_color.lerp(lit_color, clampf(ratio, 0.0, 1.0))


func _on_recovered() -> void:
	if sprite != null:
		sprite.modulate = base_color
	change_state(State.RETREAT)


func _find_player() -> Node2D:
	var nodes: Array[Node] = get_tree().get_nodes_in_group("players")
	for node in nodes:
		if node is Node2D and is_instance_valid(node):
			return node as Node2D
	return null
