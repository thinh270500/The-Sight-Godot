class_name Inventory
extends Node
## Simple counter dictionary attached to the Player (as a child node "Inventory").
## No weight/slot limits: it only counts how many of each item were collected.

signal count_changed(total: int)

var counters: Dictionary = {}


func add_item(item_id: String) -> void:
	if not counters.has(item_id):
		counters[item_id] = 0
	counters[item_id] += 1
	emit_signal("count_changed", total_count())


func total_count() -> int:
	var sum: int = 0
	for key in counters:
		sum += int(counters[key])
	return sum
