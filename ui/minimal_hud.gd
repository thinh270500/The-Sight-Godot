class_name MinimalHUD
extends CanvasLayer
## Minimal HUD for the factory run: interaction prompt, fuse counter,
## and a Win/Lose screen with a working Restart button.
## Attached to a CanvasLayer (process_mode ALWAYS) so it still works
## when the tree is paused after the run ends.

@onready var prompt_label: Label = $PromptLabel
@onready var fuse_label: Label = $FusesLabel
@onready var end_screen: Control = $EndScreen
@onready var win_label: Label = $EndScreen/Panel/WinLabel
@onready var lose_label: Label = $EndScreen/Panel/LoseLabel
@onready var restart_button: Button = $EndScreen/Panel/RestartButton


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if restart_button:
		restart_button.process_mode = Node.PROCESS_MODE_ALWAYS
		if not restart_button.pressed.is_connected(_on_restart):
			restart_button.pressed.connect(_on_restart)
	add_to_group("hud")
	set_interact_prompt("")
	var gs: Node = get_node("/root/GameState")
	if gs.has_signal("phase_changed"):
		gs.phase_changed.connect(_on_phase_changed)
	_connect_inventory()
	_refresh_fuses()


func set_interact_prompt(text: String) -> void:
	if text.is_empty():
		prompt_label.visible = false
	else:
		prompt_label.text = text
		prompt_label.visible = true


func _on_phase_changed(phase_name: String) -> void:
	if phase_name == "WON":
		_show_end(true)
	elif phase_name == "LOST":
		_show_end(false)


func _show_end(is_win: bool) -> void:
	end_screen.visible = true
	win_label.visible = is_win
	lose_label.visible = not is_win


func _connect_inventory() -> void:
	for node in get_tree().get_nodes_in_group("players"):
		if node is Node2D and is_instance_valid(node):
			var p := node as Node2D
			var inv := p.get_node_or_null("Inventory")
			if inv is Inventory:
				(inv as Inventory).count_changed.connect(_on_inventory_count_changed)
			break


func _on_inventory_count_changed(_total: int) -> void:
	_refresh_fuses()


func _refresh_fuses() -> void:
	var total: int = 0
	for node in get_tree().get_nodes_in_group("players"):
		if node is Node2D and is_instance_valid(node):
			var p := node as Node2D
			var inv := p.get_node_or_null("Inventory")
			if inv is Inventory:
				total = (inv as Inventory).total_count()
				break
	fuse_label.text = "Fuses: %d/2" % [total]


func _on_restart() -> void:
	get_tree().paused = false
	var gs: Node = get_node_or_null("/root/GameState")
	if gs and gs.has_method("set_phase"):
		gs.set_phase("LOBBY")
	get_tree().reload_current_scene()
