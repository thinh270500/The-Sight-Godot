class_name Flashlight
extends Node2D

signal battery_changed(ratio: float)
signal toggled(is_on: bool)
signal monster_lit(monster: Node2D)
signal monster_unlit(monster: Node2D)

@export_group("Pin")
@export var max_battery: float = 100.0
@export var drain_per_second: float = 0.4
@export var lit_drain_multiplier: float = 2.2
@export var flicker_threshold: float = 0.2

@export_group("Chùm sáng")
## Chiều dài chùm (pixel thế giới). Ảnh mẫu: chùm dài ~2/3 chiều rộng màn hình.
@export var cone_range: float = 320.0
## Nửa bề rộng lớn nhất, tính theo tỉ lệ cone_range (ảnh mẫu ~0.24).
@export_range(0.05, 0.5) var max_half_width: float = 0.24
## 1 = nón thẳng. 2 = phình nhanh rồi dẹt dần (giống ảnh mẫu).
@export_range(1.0, 4.0) var body_curve: float = 2.0
## Vị trí (0..1 dọc chùm) bắt đầu bo tròn đầu chùm.
@export_range(0.3, 0.95) var cap_start: float = 0.7
## Bề dày lớp ngoài (halo), tính bằng pixel thế giới từ mép chùm vào trong.
@export var halo_px: float = 12.0
## Độ sáng lớp ngoài so với lớp trong (ảnh mẫu: lớp ngoài nhạt hơn, khoảng 0.5).
@export_range(0.1, 0.9) var halo_brightness: float = 0.5
## Độ phân giải texture ánh sáng. Thấp = khối to hơn (pixel art hơn).
@export var light_resolution: int = 128
@export var light_color: Color = Color(1.0, 0.92, 0.75)
@export var hard_shadows: bool = true

@export_group("Thân chùm (fill trong không khí)")
@export var show_beam_body: bool = true
@export var beam_body_color: Color = Color(1.0, 0.95, 0.8)
## Độ đậm của lõi (lớp trong). Lớp ngoài = alpha này x halo_brightness.
@export_range(0.0, 0.6) var beam_body_alpha: float = 0.18
## Số điểm lấy mẫu dọc mỗi mép chùm (nhiều = mép tròn hơn, tốn raycast hơn).
@export_range(8, 64) var beam_samples: int = 32
## Bật 2 lớp như ảnh mẫu (halo ngoài nhạt + lõi trong sáng hơn). Tắt = fill phẳng một lớp.
@export var beam_body_two_layers: bool = true

@export_group("Điều khiển")
@export var aim_with_mouse: bool = true
## Chỉ layer 6 "light block" mới chặn đèn (trần, vật che, cửa...). World (1), player (2),
## monster (3), interactable (4), item (5) KHÔNG chặn. Dùng chung cho cắt thân chùm và kiểm tra quái bị chiếu.
@export_flags_2d_physics var los_mask: int = 32

@export_group("Flicker Căng Thẳng Theo Intensity")
@export var flicker_trigger_intensity: float = 60.0
@export var flicker_cooldown_min: float = 2.5
@export var flicker_cooldown_max: float = 5.0
@export var max_flicker_drop: float = 0.55

var battery: float
var is_on: bool = false
var locked: bool = false

var _lit: Dictionary = {}
var _flicker_time: float = 0.0
var _base_energy: float
var _beam_pts := PackedVector2Array()

var _threat_system: ThreatSystem
var _rng := RandomNumberGenerator.new()
var _cooldown_timer: float = 2.5
var _burst_pulses_left: int = 0
var _pulse_timer: float = 0.0
var _pulse_dim_active: bool = false

@onready var light: PointLight2D = $Light


func _ready() -> void:
	_rng.randomize()
	battery = max_battery
	_base_energy = light.energy
	light.enabled = false
	light.color = light_color
	# Bóng đổ cứng để tường/cột thật sự chặn chùm sáng (cần LightOccluder2D trên tường)
	light.shadow_enabled = true
	light.shadow_filter = Light2D.SHADOW_FILTER_NONE if hard_shadows else Light2D.SHADOW_FILTER_PCF5
	_build_cone()
	# Thân chùm: cộng sáng (additive) và không bị Light2D/CanvasModulate làm tối
	var mat := CanvasItemMaterial.new()
	mat.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	mat.light_mode = CanvasItemMaterial.LIGHT_MODE_UNSHADED
	material = mat
	battery_changed.emit.call_deferred(1.0)

	var p := get_parent()
	if p != null:
		_threat_system = p.get_node_or_null("ThreatSystem") as ThreatSystem


func _physics_process(delta: float) -> void:
	if is_multiplayer_authority():
		_handle_input()
		_aim()
		_drain_battery(delta)
	_update_flicker(delta)
	_update_beam_shape()
	_update_lit_monsters()


func set_on(value: bool) -> void:
	if value and (battery <= 0.0 or locked):
		value = false
	if value == is_on:
		return
	is_on = value
	light.enabled = is_on
	if not is_on:
		_beam_pts.clear()
		_burst_pulses_left = 0
		_pulse_dim_active = false
	queue_redraw()
	toggled.emit(is_on)


func recharge(amount: float) -> void:
	battery = minf(battery + amount, max_battery)
	battery_changed.emit(battery / max_battery)


# Nửa bề rộng chùm (tỉ lệ cone_range) tại vị trí t (0..1) dọc trục chùm.
# Dùng chung cho texture ánh sáng và kiểm tra quái bị chiếu -> luôn khớp nhau.
func beam_half_width(t: float) -> float:
	if t <= 0.0 or t >= 1.0:
		return 0.0
	var body := max_half_width * (1.0 - pow(1.0 - t, body_curve))
	var cap := 1.0
	if t > cap_start:
		var s := (t - cap_start) / (1.0 - cap_start)
		cap = sqrt(maxf(1.0 - s * s, 0.0))
	return body * cap


func _build_cone() -> void:
	var res := light_resolution
	var c := res / 2.0
	var img := Image.create_empty(res, res, false, Image.FORMAT_RGBA8)
	for y in res:
		for x in res:
			var t := (x + 0.5 - c) / c
			var u := (y + 0.5 - c) / c
			var v := 0.0
			var w := beam_half_width(t)
			if w > 0.0 and absf(u) < w:
				# Khoảng cách tới mép (pixel thế giới): trong halo_px = lớp ngoài nhạt, còn lại = lõi sáng
				var edge_dist := (w - absf(u)) * cone_range
				v = halo_brightness if edge_dist < halo_px else 1.0
			img.set_pixel(x, y, Color(v, v, v, 1.0))

	light.texture = ImageTexture.create_from_image(img)
	light.texture_scale = cone_range / c
	# Giữ mép răng cưa kiểu pixel. Nếu mép vẫn mịn, đặt Project Settings >
	# Rendering > Textures > Canvas Textures > Default Texture Filter = Nearest.
	light.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST


# Thân chùm nhìn thấy trong không khí: polygon theo hình giọt nước, bị tường cắt bằng raycast.
# Light2D chỉ làm sáng bề mặt nên không khí giữa đèn và đích sẽ không thấy gì nếu thiếu phần này.
func _update_beam_shape() -> void:
	if not show_beam_body or not is_on:
		return
	var space := get_world_2d().direct_space_state
	var upper := PackedVector2Array()
	var lower := PackedVector2Array()
	for i in range(1, beam_samples + 1):
		var t := float(i) / beam_samples
		var w := beam_half_width(t) * cone_range
		upper.append(_clip_to_wall(space, Vector2(t * cone_range, -w)))
		if i < beam_samples:
			lower.append(_clip_to_wall(space, Vector2(t * cone_range, w)))
	lower.reverse()
	_beam_pts = PackedVector2Array([Vector2.ZERO])
	_beam_pts.append_array(upper)
	_beam_pts.append_array(lower)
	queue_redraw()


func _clip_to_wall(space: PhysicsDirectSpaceState2D, local_target: Vector2) -> Vector2:
	var query := PhysicsRayQueryParameters2D.create(
		global_position, to_global(local_target), los_mask)
	var hit: Dictionary = space.intersect_ray(query)
	if hit.is_empty():
		return local_target
	return to_local(hit["position"])


# Hai lớp như ảnh mẫu: halo ngoài nhạt + lõi trong sáng hơn (thu vào đều halo_px), mép cứng, không gradient.
func _draw() -> void:
	if not is_on or not show_beam_body or _beam_pts.size() < 3:
		return
	var energy_scale := clampf(light.energy / maxf(_base_energy, 0.01), 0.0, 1.0)
	if energy_scale <= 0.01:
		return
	var total := beam_body_alpha * energy_scale
	var c := beam_body_color
	# Cộng dồn (additive): ngoài = total*halo_brightness, lõi = ngoài + total*(1 - halo_brightness) = total
	var outer_a := total * halo_brightness if beam_body_two_layers else total
	_draw_layer(_beam_pts, Color(c.r, c.g, c.b, outer_a))
	if beam_body_two_layers:
		var inner_a := total * (1.0 - halo_brightness)
		for item in Geometry2D.offset_polygon(_beam_pts, -halo_px, Geometry2D.JOIN_ROUND):
			_draw_layer(item, Color(c.r, c.g, c.b, inner_a))


func _draw_layer(poly: PackedVector2Array, col: Color) -> void:
	# Tránh lỗi triangulation khi chùm bị tường ép sát (polygon suy biến)
	if poly.size() < 3 or Geometry2D.triangulate_polygon(poly).is_empty():
		return
	draw_colored_polygon(poly, col)


func _handle_input() -> void:
	if locked:
		return
	if Input.is_action_just_pressed("flashlight_toggle"):
		set_on(not is_on)


func _aim() -> void:
	if aim_with_mouse:
		global_rotation = (get_global_mouse_position() - global_position).angle()
	else:
		var player := get_parent() as Player
		rotation = 0.0 if player == null or player.facing == 1 else PI


func _drain_battery(delta: float) -> void:
	if not is_on:
		return
	var mult: float = lit_drain_multiplier if not _lit.is_empty() else 1.0
	battery = maxf(battery - drain_per_second * mult * delta, 0.0)
	battery_changed.emit(battery / max_battery)
	if battery <= 0.0:
		set_on(false)


func _update_flicker(delta: float) -> void:
	if not is_on or locked:
		light.energy = 0.0
		_burst_pulses_left = 0
		_pulse_dim_active = false
		return

	# 1. Ưu tiên flicker pin yếu khi pin dưới ngưỡng
	if battery / max_battery < flicker_threshold:
		_flicker_time -= delta
		if _flicker_time <= 0.0:
			_flicker_time = randf_range(0.03, 0.16)
			if randf() < 0.22:
				light.energy = 0.0
			else:
				light.energy = _base_energy * randf_range(0.25, 1.0)
		return

	# 2. Nhấp nháy vài nhịp ngắn (~2/10) khi Intensity căng thẳng
	if _update_intensity_flicker(delta):
		return

	# Bình thường: đèn sáng đều
	light.energy = _base_energy


func _update_intensity_flicker(delta: float) -> bool:
	var intensity := _threat_system.intensity if _threat_system != null else 0.0

	if _burst_pulses_left > 0:
		_pulse_timer -= delta
		if _pulse_timer <= 0.0:
			if not _pulse_dim_active:
				_pulse_dim_active = true
				var severity := clampf(
					(intensity - flicker_trigger_intensity) / maxf(100.0 - flicker_trigger_intensity, 1.0),
					0.25,
					1.0
				)
				var drop := _rng.randf_range(0.25, max_flicker_drop) * severity
				light.energy = maxf(_base_energy * (1.0 - drop), _base_energy * 0.15)
				_pulse_timer = _rng.randf_range(0.04, 0.08)
			else:
				_pulse_dim_active = false
				light.energy = _base_energy
				_burst_pulses_left -= 1
				_pulse_timer = _rng.randf_range(0.05, 0.11)
				if _burst_pulses_left <= 0:
					_cooldown_timer = _rng.randf_range(flicker_cooldown_min, flicker_cooldown_max)
		return true

	if intensity >= flicker_trigger_intensity:
		_cooldown_timer -= delta
		if _cooldown_timer <= 0.0:
			_burst_pulses_left = _rng.randi_range(2, 3)
			_pulse_timer = 0.0
			_pulse_dim_active = false
			return true

	return false


# Điểm dùng để kiểm tra chiếu sáng, ưu tiên: Marker2D "LightTarget" -> tâm CollisionShape2D -> gốc quái.
# Phải là giữa thân, không phải chân: sàn chặn đèn nên tia tới chân quái sẽ trúng sàn và quái không bao giờ bị chiếu.
func _target_point(m: Node2D) -> Vector2:
	var marker := m.get_node_or_null("LightTarget") as Node2D
	if marker != null:
		return marker.global_position
	for child in m.get_children():
		if child is CollisionShape2D:
			return (child as CollisionShape2D).global_position
	return m.global_position


func _is_in_beam(point: Vector2) -> bool:
	var local := to_local(point)
	var t := local.x / cone_range
	if t <= 0.0 or t >= 1.0:
		return false
	return absf(local.y) <= beam_half_width(t) * cone_range


# Quái bị chiếu = nằm trong hình chùm (cùng hình với texture) + không bị tường chắn
func _update_lit_monsters() -> void:
	var now: Dictionary = {}
	if is_on and light.energy > _base_energy * 0.3:
		var space := get_world_2d().direct_space_state
		for node in get_tree().get_nodes_in_group("monsters"):
			var m := node as Node2D
			if m == null:
				continue
			var p := _target_point(m)
			if not _is_in_beam(p):
				continue
			var query := PhysicsRayQueryParameters2D.create(global_position, p, los_mask)
			var hit: Dictionary = space.intersect_ray(query)
			# Ray trúng chính quái = quái là đích, không phải vật chắn -> được chiếu sáng
			if hit.is_empty() or hit["collider"] == m:
				now[m.get_instance_id()] = m

	for id in now:
		if not _lit.has(id):
			_notify(now[id], true)
	for id in _lit:
		if not now.has(id) and is_instance_valid(_lit[id]):
			_notify(_lit[id], false)
	_lit = now


func _notify(monster: Node2D, lit: bool) -> void:
	if lit:
		monster_lit.emit(monster)
	else:
		monster_unlit.emit(monster)
	if monster.has_method("set_lit"):
		monster.set_lit(lit)
