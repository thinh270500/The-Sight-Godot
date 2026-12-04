class_name Interactable
extends Area2D
## Base class for interactable objects (Area2D). Concrete subclasses implement
## interact() to perform the interaction when the player presses "interact".
## The InteractSensor on the Player picks the closest overlapping Interactable
## and triggers it.

@export var interact_prompt: String = "Press E"


func _ready() -> void:
	add_to_group("interactables")


func interact() -> void:
	pass


func get_interact_prompt() -> String:
	return interact_prompt
