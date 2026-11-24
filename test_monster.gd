extends StaticBody2D

@export var base_color: Color = Color(0.0, 1.0, 1.0)
@export var lit_color: Color = Color(1.0, 0.0, 0.0)
@export var dazzled_color: Color = Color(1.0, 0.65, 0.0)

@onready var sprite: Sprite2D = $Sprite2D
@onready var light_reaction: LightReaction = $LightReaction


func _ready() -> void:
	add_to_group("monsters")
	sprite.modulate = base_color

	if light_reaction != null:
		light_reaction.exposure_changed.connect(_on_exposure_changed)
		light_reaction.dazzled.connect(_on_dazzled)
		light_reaction.recovered.connect(_on_recovered)


func set_lit(value: bool) -> void:
	if light_reaction != null:
		light_reaction.set_lit(value)
	else:
		# Fallback nếu chưa gắn LightReaction
		sprite.modulate = lit_color if value else base_color


func _on_exposure_changed(ratio: float) -> void:
	if light_reaction != null and light_reaction.state == LightReaction.State.DAZZLED:
		return
	# Đỏ dần theo mức exposure (0..1) từ base_color sang lit_color
	sprite.modulate = base_color.lerp(lit_color, clampf(ratio, 0.0, 1.0))


func _on_dazzled() -> void:
	sprite.modulate = dazzled_color


func _on_recovered() -> void:
	sprite.modulate = base_color
