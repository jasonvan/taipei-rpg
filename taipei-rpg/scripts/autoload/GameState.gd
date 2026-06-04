extends Node

const DEFAULT_CITY_MOOD = "normal"

var city_mood := DEFAULT_CITY_MOOD
var story_flags: Dictionary = {}
var party_setup := {
	"lead_slot": 0,
	"characters": [
		{"name": "A-Ming", "presentation": "boy"},
		{"name": "Xiao-Yu", "presentation": "girl"},
		{"name": "Bo", "presentation": "boy"},
	],
}


func set_flag(flag_name: String, value: bool = true) -> void:
	story_flags[flag_name] = value


func has_flag(flag_name: String) -> bool:
	return story_flags.get(flag_name, false)


func set_city_mood(next_mood: String) -> void:
	city_mood = next_mood


func reset_for_new_game() -> void:
	city_mood = DEFAULT_CITY_MOOD
	story_flags.clear()
