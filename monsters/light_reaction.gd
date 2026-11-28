class_name LightReaction
extends Node
## Gắn làm node con của quái (tên "LightReaction").
## Quái chỉ bị chói khi bị chiếu LIÊN TỤC đủ lâu. Quét đèn lướt qua chỉ làm đỏ nhẹ rồi nhạt đi.

signal exposure_changed(ratio: float)  # 0..1, dùng để tint đỏ dần
signal dazzled                         # đủ ngưỡng -> quái bỏ chạy / choáng
signal recovered                       # hết choáng

## Số giây phải chiếu liên tục để quái bị chói. Quét lướt qua (~0.2-0.3s) sẽ không đủ.
@export var dazzle_time: float = 1
## Số giây để mức tiếp xúc tụt từ đầy về 0 khi đèn rời đi.
@export var decay_time: float = 0.4
## Thời gian quái bị chói / bỏ chạy.
@export var dazzle_duration: float = 2.0
## Miễn nhiễm sau khi hồi, để người chơi không khóa quái bằng đèn mãi mãi.
@export var immune_after: float = 3.0
## Đặt false khi quái đang lao tới / chạy nước rút -> bỏ qua đèn (chiếu theo cũng không ăn thua).
@export var enabled: bool = true

enum State { NORMAL, DAZZLED, IMMUNE }

var exposure: float = 0.0
var state: State = State.NORMAL

var _lit: bool = false
var _timer: float = 0.0

func force_dazzle() -> void:
	if not enabled:
		return
	exposure = 1.0
	exposure_changed.emit(exposure)
	state = State.DAZZLED
	_timer = dazzle_duration
	dazzled.emit()


# Flashlight gọi hàm này (qua set_lit của quái) khi quái vào / ra khỏi chùm sáng.
func set_lit(lit: bool) -> void:
	_lit = lit


func _physics_process(delta: float) -> void:
	match state:
		State.NORMAL:
			var target := 1.0 if (_lit and enabled) else 0.0
			var rate := (1.0 / dazzle_time) if target > exposure else (1.0 / decay_time)
			var prev := exposure
			exposure = move_toward(exposure, target, rate * delta)
			if exposure != prev:
				exposure_changed.emit(exposure)
			if exposure >= 1.0:
				state = State.DAZZLED
				_timer = dazzle_duration
				dazzled.emit()
		State.DAZZLED:
			_timer -= delta
			if _timer <= 0.0:
				state = State.IMMUNE
				_timer = immune_after
				exposure = 0.0
				exposure_changed.emit(0.0)
				recovered.emit()
		State.IMMUNE:
			_timer -= delta
			if _timer <= 0.0:
				state = State.NORMAL
