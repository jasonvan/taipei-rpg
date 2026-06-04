extends Area2D

@export var speaker_name := "MRT Kid"
@export var dialogue_lines: Array = [
	"The Ximen exit sign blinked twice at me.",
	"That is normal for signs, right?",
	"If it asks where we are going, maybe do not answer too honestly.",
]


func _ready() -> void:
	add_to_group("interactable")


func get_dialogue() -> Dictionary:
	return {
		"speaker": speaker_name,
		"lines": dialogue_lines,
	}
