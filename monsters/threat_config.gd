class_name ThreatConfig
extends Resource

@export_group("Tăng threat (điểm / giây)")
@export var dark_gain: float = 8.0
@export var light_off_gain: float = 10.0
@export var low_battery_gain: float = 5.0
@export var idle_gain: float = 4.0
@export var monster_near_gain: float = 18.0
@export var monster_detect_radius: float = 260.0
@export var idle_speed_threshold: float = 8.0

@export_group("Giảm threat (điểm / giây)")
@export var lit_area_decay: float = 14.0
@export var near_ally_decay: float = 6.0
@export var ally_radius: float = 180.0
@export var passive_decay: float = 3.0

@export_group("Đột biến (cộng thẳng)")
@export var damage_spike: float = 25.0
@export var graze_spike: float = 15.0

@export_group("Intensity (làm mượt)")
@export var intensity_rise_speed: float = 1.2
@export var intensity_fall_speed: float = 0.6
