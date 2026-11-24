extends StaticBody2D
# Tạo LightOccluder2D cho mọi CollisionShape2D hình chữ nhật của node này.
# inset: co occluder vào trong để mép vật vẫn được đèn chiếu sáng.

@export var inset: float = 3.0

func _ready() -> void:
	for child in get_children():
		if child is CollisionShape2D and child.shape is RectangleShape2D:
			var half: Vector2 = child.shape.size / 2.0 - Vector2(inset, inset)
			half = half.max(Vector2(1.0, 1.0))
			var polygon := OccluderPolygon2D.new()
			polygon.polygon = PackedVector2Array([
				Vector2(-half.x, -half.y), Vector2(half.x, -half.y),
				Vector2(half.x, half.y), Vector2(-half.x, half.y)])
			var occluder := LightOccluder2D.new()
			occluder.occluder = polygon
			occluder.position = child.position
			add_child(occluder)
