extends PointLight2D
# Ánh sáng môi trường hình elip quanh người chơi, luôn bật.

@export var radius_x: float = 120.0
@export var radius_y: float = 100.0


func _ready() -> void:
	var gradient := Gradient.new()
	gradient.offsets = PackedFloat32Array([0.0, 1.0])
	gradient.colors = PackedColorArray([Color.WHITE, Color.BLACK])

	var tex := GradientTexture2D.new()
	tex.gradient = gradient
	tex.fill = GradientTexture2D.FILL_RADIAL
	tex.fill_from = Vector2(0.5, 0.5)
	tex.fill_to = Vector2(1.0, 0.5)
	tex.width = int(radius_x * 2.0)
	tex.height = int(radius_y * 2.0)
	texture = tex
