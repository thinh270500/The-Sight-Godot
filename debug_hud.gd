extends CanvasLayer

@export var threat_system_path: NodePath
@export var toggle_key: Key = KEY_F3

@export var stalker_path: NodePath
var _stalker: Node
var _stalker_retry_timer: float = 0.0

@onready var threat_label: Label = $PanelContainer/VBoxContainer/ThreatLabel
@onready var threat_bar: ProgressBar = $PanelContainer/VBoxContainer/ThreatBar
@onready var intensity_label: Label = $PanelContainer/VBoxContainer/IntensityLabel
@onready var intensity_bar: ProgressBar = $PanelContainer/VBoxContainer/IntensityBar
@onready var stalker_state_label: Label = $PanelContainer/VBoxContainer/StalkerStateLabel

var _threat_system: ThreatSystem


func _ready() -> void:
	threat_bar.min_value = 0.0
	threat_bar.max_value = 100.0
	intensity_bar.min_value = 0.0
	intensity_bar.max_value = 100.0
	set_stalker_state("NONE")
	_connect_threat_system()

func _process(delta: float) -> void:
	if _stalker == null or not is_instance_valid(_stalker):
		_stalker_retry_timer -= delta
		if _stalker_retry_timer <= 0.0:
			_stalker_retry_timer = 0.25
			_connect_stalker()
			
func _connect_stalker() -> void:
	var target: Node = null
	if not stalker_path.is_empty():
		target = get_node_or_null(stalker_path)
	else:
		for node in get_tree().get_nodes_in_group("monsters"):
			if node.has_signal("state_changed") and node.has_method("get_state_name"):
				target = node
				break

	if target == null:
		set_stalker_state("NONE")
		return

	_stalker = target
	if not _stalker.state_changed.is_connected(set_stalker_state):
		_stalker.state_changed.connect(set_stalker_state)
	set_stalker_state(str(_stalker.call("get_state_name")))

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == toggle_key:
			visible = not visible


func bind_threat_system(ts: ThreatSystem) -> void:
	if _threat_system == ts:
		return
	if _threat_system != null:
		if _threat_system.threat_changed.is_connected(_on_threat_changed):
			_threat_system.threat_changed.disconnect(_on_threat_changed)
		if _threat_system.intensity_changed.is_connected(_on_intensity_changed):
			_threat_system.intensity_changed.disconnect(_on_intensity_changed)

	_threat_system = ts
	if _threat_system != null:
		_threat_system.threat_changed.connect(_on_threat_changed)
		_threat_system.intensity_changed.connect(_on_intensity_changed)
		_on_threat_changed(_threat_system.threat, ThreatSystem.MAX_THREAT)
		_on_intensity_changed(_threat_system.intensity, ThreatSystem.MAX_THREAT)


func set_stalker_state(state_name: String) -> void:
	stalker_state_label.text = "Stalker: %s" % state_name


func _connect_threat_system() -> void:
	if not threat_system_path.is_empty():
		var ts := get_node_or_null(threat_system_path) as ThreatSystem
		if ts != null:
			bind_threat_system(ts)
			return

	# Tự tìm ThreatSystem đầu tiên trong group "players" nếu chưa gán NodePath
	for node in get_tree().get_nodes_in_group("players"):
		var ts := node.get_node_or_null("ThreatSystem") as ThreatSystem
		if ts != null:
			bind_threat_system(ts)
			return


func _on_threat_changed(value: float, max_value: float) -> void:
	threat_bar.max_value = max_value
	threat_bar.value = value
	threat_label.text = "Threat: %.1f / %.0f" % [value, max_value]


func _on_intensity_changed(value: float, max_value: float) -> void:
	intensity_bar.max_value = max_value
	intensity_bar.value = value
	intensity_label.text = "Intensity: %.1f / %.0f" % [value, max_value]
