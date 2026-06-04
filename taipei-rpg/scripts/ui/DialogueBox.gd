extends CanvasLayer

signal dialogue_started
signal dialogue_finished

@onready var panel: Panel = $Panel
@onready var speaker_label: Label = $Panel/MarginContainer/VBoxContainer/SpeakerLabel
@onready var text_label: Label = $Panel/MarginContainer/VBoxContainer/TextLabel
@onready var prompt_label: Label = $Panel/MarginContainer/VBoxContainer/PromptLabel

var lines: Array[String] = []
var current_index := 0


func _ready() -> void:
	hide()


func show_dialogue(speaker: String, dialogue_lines: Array) -> void:
	if dialogue_lines.is_empty():
		return
	lines.clear()
	for line in dialogue_lines:
		lines.append(str(line))
	current_index = 0
	speaker_label.text = speaker
	_show_current_line()
	show()
	dialogue_started.emit()


func is_dialogue_active() -> bool:
	return visible


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed("interact") or event.is_action_pressed("cancel"):
		_advance()
		get_viewport().set_input_as_handled()


func _advance() -> void:
	current_index += 1
	if current_index >= lines.size():
		hide()
		dialogue_finished.emit()
		return
	_show_current_line()


func _show_current_line() -> void:
	text_label.text = lines[current_index]
	prompt_label.text = "Space / Enter: continue"
