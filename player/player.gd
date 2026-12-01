class_name Player
extends CharacterBody2D

signal sanity_changed(value: float, max_value: float)
signal fainted(reason: String)
signal faint_countdown_changed(remaining: float, duration: float)
signal revived
signal player_died(reason: String)

@export var move_speed: float = 110.0
@export var acceleration: float = 900.0
@export var friction: float = 1100.0
@export var jump_velocity: float = -300.0

@export_group("Sanity & Ngất (Tuần 4)")
@export var max_sanity: float = 100.0
@export var sanity_damage_per_hit: float = 35.0
@export var faint_duration: float = 5.0
@export var game_over_restart_delay: float = 2.0
@export var auto_restart_solo: bool = true

var facing: int = 1  # 1 = phải, -1 = trái
var sanity: float = 100.0
var is_fainted: bool = false
var is_dead: bool = false

var is_grabbed: bool = false
var grabber: Node2D = null

var _gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
var _faint_timer: float = 0.0
var _faint_reason: String = ""
var _restart_timer: float = 0.0
var _grab_anchor_pos: Vector2 = Vector2.ZERO

@onready var visuals: Node2D = $Visuals
@onready var camera: Camera2D = $Camera2D
@onready var flashlight: Flashlight = get_node_or_null("Flashlight")
@onready var threat_system: ThreatSystem = get_node_or_null("ThreatSystem")
@onready var anim_sprite: AnimatedSprite2D = $Visuals/AnimatedSprite2D


func _ready() -> void:
	if not is_in_group("players"):
		add_to_group("players")
	sanity = max_sanity
	sanity_changed.emit.call_deferred(sanity, max_sanity)
	camera.enabled = is_multiplayer_authority()
	_update_animation()


func _physics_process(delta: float) -> void:
	if not is_multiplayer_authority():
		return

	if is_dead:
		velocity.x = move_toward(velocity.x, 0.0, friction * delta)
		_apply_gravity(delta)
		move_and_slide()
		_update_animation()
		if auto_restart_solo:
			_restart_timer -= delta
			if _restart_timer <= 0.0:
				get_tree().reload_current_scene()
		return

	if is_fainted:
		velocity.x = move_toward(velocity.x, 0.0, friction * delta)
		_apply_gravity(delta)
		move_and_slide()
		_process_faint(delta)
		_update_animation()
		return

	if is_grabbed:
		if grabber == null or not is_instance_valid(grabber):
			release_grab()
		else:
			_apply_gravity(delta)
			var dx := _grab_anchor_pos.x - global_position.x
			velocity.x = clampf(dx * 16.0, -260.0, 260.0)
			move_and_slide()
			_update_animation()
			return

	_apply_gravity(delta)
	_handle_jump()
	_handle_horizontal_move(delta)
	move_and_slide()
	_update_animation()


func take_sanity_damage(amount: float = -1.0, reason: String = "hit") -> void:
	if is_fainted or is_dead:
		return
	var dmg := sanity_damage_per_hit if amount < 0.0 else amount
	if dmg <= 0.0:
		return
	sanity = maxf(sanity - dmg, 0.0)
	sanity_changed.emit(sanity, max_sanity)
	if reason == "hit" and sanity > 0.0 and anim_sprite != null and anim_sprite.sprite_frames != null and anim_sprite.sprite_frames.has_animation("Hurt"):
		anim_sprite.play("Hurt")
	if sanity <= 0.0:
		faint(reason)


func heal_sanity(amount: float) -> void:
	if amount <= 0.0 or is_dead:
		return
	sanity = minf(sanity + amount, max_sanity)
	sanity_changed.emit(sanity, max_sanity)


func faint(reason: String = "hit") -> void:
	if is_fainted or is_dead:
		return
	release_grab()
	is_fainted = true
	_faint_reason = reason
	_faint_timer = faint_duration
	velocity.x = 0.0

	if flashlight != null:
		flashlight.set_on(false)
		flashlight.locked = true

	if anim_sprite != null and anim_sprite.sprite_frames != null and anim_sprite.sprite_frames.has_animation("Faint"):
		anim_sprite.play("Faint")
	elif visuals != null:
		visuals.rotation_degrees = 85.0 * facing

	fainted.emit(reason)
	faint_countdown_changed.emit(_faint_timer, faint_duration)


func revive(restore_sanity_ratio: float = 0.4, threat_relief: float = 25.0) -> void:
	if not is_fainted or is_dead:
		return
	is_fainted = false
	_faint_timer = 0.0
	_faint_reason = ""
	sanity = clampf(max_sanity * restore_sanity_ratio, 1.0, max_sanity)
	sanity_changed.emit(sanity, max_sanity)

	if visuals != null:
		visuals.rotation_degrees = 0.0

	if flashlight != null:
		flashlight.locked = false

	if threat_system != null and threat_relief > 0.0:
		threat_system.add_spike(-threat_relief)

	revived.emit()
	_update_animation()


func start_grab(by_monster: Node2D, anchor_world_pos: Vector2) -> void:
	if is_fainted or is_dead:
		return
	is_grabbed = true
	grabber = by_monster
	_grab_anchor_pos = anchor_world_pos
	velocity.x = 0.0
	if anim_sprite != null and anim_sprite.sprite_frames != null and anim_sprite.sprite_frames.has_animation("Hurt"):
		anim_sprite.play("Hurt")


func update_grab_position(anchor_world_pos: Vector2) -> void:
	if not is_grabbed:
		return
	_grab_anchor_pos = anchor_world_pos


func release_grab(by_monster: Node2D = null) -> void:
	if not is_grabbed:
		return
	if by_monster != null and grabber != null and grabber != by_monster:
		return
	is_grabbed = false
	grabber = null
	_grab_anchor_pos = Vector2.ZERO


func _process_faint(delta: float) -> void:
	_faint_timer = maxf(_faint_timer - delta, 0.0)
	faint_countdown_changed.emit(_faint_timer, faint_duration)
	if _faint_timer <= 0.0:
		_die()


func _die() -> void:
	if is_dead:
		return
	release_grab()
	is_dead = true
	is_fainted = false
	_restart_timer = game_over_restart_delay
	player_died.emit(_faint_reason)


func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y += _gravity * delta


func _handle_jump() -> void:
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_velocity


func _handle_horizontal_move(delta: float) -> void:
	var dir: float = Input.get_axis("move_left", "move_right")
	if dir != 0.0:
		velocity.x = move_toward(velocity.x, dir * move_speed, acceleration * delta)
		facing = 1 if dir > 0.0 else -1
		visuals.scale.x = facing
	else:
		velocity.x = move_toward(velocity.x, 0.0, friction * delta)


func _update_animation() -> void:
	if anim_sprite == null or anim_sprite.sprite_frames == null:
		return

	if is_fainted or is_dead:
		if anim_sprite.sprite_frames.has_animation("Faint") and anim_sprite.animation != "Faint":
			anim_sprite.play("Faint")
		return

	if is_grabbed:
		if anim_sprite.sprite_frames.has_animation("Hurt") and anim_sprite.animation != "Hurt":
			anim_sprite.play("Hurt")
		return

	if anim_sprite.sprite_frames.has_animation("Hurt") and anim_sprite.animation == "Hurt" and anim_sprite.is_playing():
		return

	var target_anim := "Idle"
	if not is_on_floor():
		target_anim = "Jump"
	elif absf(velocity.x) > 10.0:
		target_anim = "Run" if absf(velocity.x) > move_speed * 1.15 else "Walk"

	if anim_sprite.sprite_frames.has_animation(target_anim) and anim_sprite.animation != target_anim:
		anim_sprite.play(target_anim)
