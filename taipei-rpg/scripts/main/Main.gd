extends Node2D

@onready var dialogue_box = $DialogueBox

var player: Node = null


func _ready() -> void:
	_ensure_default_input_actions()
	player = get_tree().get_first_node_in_group("player")
	if player != null:
		player.connect("interact_requested", Callable(self, "_on_player_interact_requested"))
	dialogue_box.connect("dialogue_started", Callable(self, "_on_dialogue_started"))
	dialogue_box.connect("dialogue_finished", Callable(self, "_on_dialogue_finished"))


func _on_player_interact_requested(interactable: Node) -> void:
	if dialogue_box.is_dialogue_active():
		return
	if interactable != null and interactable.has_method("get_dialogue"):
		var dialogue: Dictionary = interactable.get_dialogue()
		dialogue_box.show_dialogue(dialogue.get("speaker", ""), dialogue.get("lines", []))


func _on_dialogue_started() -> void:
	if player != null and player.has_method("set_input_enabled"):
		player.set_input_enabled(false)


func _on_dialogue_finished() -> void:
	if player != null and player.has_method("set_input_enabled"):
		player.set_input_enabled(true)


func _ensure_default_input_actions() -> void:
	var keyboard_actions := {
		"move_up": [KEY_W, KEY_UP],
		"move_down": [KEY_S, KEY_DOWN],
		"move_left": [KEY_A, KEY_LEFT],
		"move_right": [KEY_D, KEY_RIGHT],
		"interact": [KEY_SPACE, KEY_ENTER],
		"cancel": [KEY_ESCAPE],
		"menu": [KEY_TAB],
		"pause": [KEY_P],
	}
	var controller_actions := {
		"move_up": [JOY_BUTTON_DPAD_UP],
		"move_down": [JOY_BUTTON_DPAD_DOWN],
		"move_left": [JOY_BUTTON_DPAD_LEFT],
		"move_right": [JOY_BUTTON_DPAD_RIGHT],
		"interact": [JOY_BUTTON_A],
		"cancel": [JOY_BUTTON_B],
		"menu": [JOY_BUTTON_Y],
		"pause": [JOY_BUTTON_START],
	}

	for action_name in keyboard_actions:
		if not InputMap.has_action(action_name):
			InputMap.add_action(action_name)
		for keycode in keyboard_actions[action_name]:
			if not _action_has_key(action_name, keycode):
				var event := InputEventKey.new()
				event.keycode = keycode
				InputMap.action_add_event(action_name, event)
		for button_index in controller_actions[action_name]:
			if not _action_has_joypad_button(action_name, button_index):
				var event := InputEventJoypadButton.new()
				event.button_index = button_index
				InputMap.action_add_event(action_name, event)


func _action_has_key(action_name: String, keycode: int) -> bool:
	for event in InputMap.action_get_events(action_name):
		if event is InputEventKey and event.keycode == keycode:
			return true
	return false


func _action_has_joypad_button(action_name: String, button_index: int) -> bool:
	for event in InputMap.action_get_events(action_name):
		if event is InputEventJoypadButton and event.button_index == button_index:
			return true
	return false
