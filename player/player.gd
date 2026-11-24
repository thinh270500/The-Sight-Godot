class_name Player
extends CharacterBody2D

@export var move_speed: float = 110.0
@export var acceleration: float = 900.0
@export var friction: float = 1100.0
@export var jump_velocity: float = -300.0

var facing: int = 1  # 1 = phải, -1 = trái

var _gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var visuals: Node2D = $Visuals
@onready var camera: Camera2D = $Camera2D


func _ready() -> void:
	# Chỉ camera của người điều khiển nhân vật này mới hoạt động
	camera.enabled = is_multiplayer_authority()


func _physics_process(delta: float) -> void:
	# Máy khác chỉ nhận vị trí qua đồng bộ, không tự chạy logic
	if not is_multiplayer_authority():
		return

	_apply_gravity(delta)
	_handle_jump()
	_handle_horizontal_move(delta)
	move_and_slide()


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
