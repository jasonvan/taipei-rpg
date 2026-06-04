extends Node2D

const PlayerScene = preload("res://scenes/characters/Player.tscn")
const NpcScript = preload("res://scripts/interactions/InteractableNpc.gd")

const MAP_LEFT = -720
const MAP_TOP = -420
const MAP_SIZE = Vector2(1440, 840)


func _ready() -> void:
	_build_map()
	_spawn_player()
	_spawn_npc()


func _build_map() -> void:
	_add_ground()
	_add_label("Ximending Test Blockout", Vector2(-640, -360), Color(0.95, 0.93, 0.82))
	_add_label("MRT Exit 6", Vector2(-560, 230), Color(0.74, 0.93, 1.0))
	_add_label("Cinema Street", Vector2(170, -308), Color(1.0, 0.76, 0.88))
	_add_label("Snack Alley", Vector2(385, 164), Color(1.0, 0.86, 0.55))
	_add_label("Neon Crossing", Vector2(-65, -16), Color(0.72, 0.9, 1.0))

	_add_block("Northwest Shopfronts", Vector2(-430, -295), Vector2(360, 58), Color(0.25, 0.18, 0.34))
	_add_block("North Arcade Row", Vector2(55, -295), Vector2(360, 58), Color(0.22, 0.16, 0.38))
	_add_block("Cinema Facade", Vector2(445, -270), Vector2(240, 110), Color(0.34, 0.14, 0.28))
	_add_block("South Snack Stalls", Vector2(-260, 305), Vector2(460, 54), Color(0.45, 0.22, 0.18))
	_add_block("Tea Shop Row", Vector2(300, 305), Vector2(360, 54), Color(0.31, 0.28, 0.16))
	_add_block("MRT Entrance", Vector2(-540, 228), Vector2(130, 84), Color(0.12, 0.32, 0.45))
	_add_block("Neon Sign Stack", Vector2(580, 0), Vector2(72, 280), Color(0.36, 0.16, 0.42))
	_add_block("Tiny Alley Wall", Vector2(-105, 78), Vector2(52, 190), Color(0.18, 0.24, 0.28))
	_add_block("Back Alley Shops", Vector2(208, 96), Vector2(260, 52), Color(0.16, 0.27, 0.30))
	_add_block("Scooter Line", Vector2(-515, -32), Vector2(150, 44), Color(0.20, 0.22, 0.24))
	_add_block("Poster Kiosk", Vector2(22, -112), Vector2(56, 92), Color(0.48, 0.28, 0.12))


func _add_ground() -> void:
	var ground := ColorRect.new()
	ground.color = Color(0.11, 0.12, 0.14)
	ground.position = Vector2(MAP_LEFT, MAP_TOP)
	ground.size = MAP_SIZE
	add_child(ground)

	var crosswalk := ColorRect.new()
	crosswalk.color = Color(0.32, 0.33, 0.35)
	crosswalk.position = Vector2(MAP_LEFT, -34)
	crosswalk.size = Vector2(MAP_SIZE.x, 68)
	add_child(crosswalk)

	var vertical_street := ColorRect.new()
	vertical_street.color = Color(0.24, 0.25, 0.28)
	vertical_street.position = Vector2(-42, MAP_TOP)
	vertical_street.size = Vector2(84, MAP_SIZE.y)
	add_child(vertical_street)


func _add_block(label: String, center: Vector2, size: Vector2, color: Color) -> void:
	var body := StaticBody2D.new()
	body.name = label
	body.position = center
	add_child(body)

	var shape := CollisionShape2D.new()
	var rect_shape := RectangleShape2D.new()
	rect_shape.size = size
	shape.shape = rect_shape
	body.add_child(shape)

	var visual := ColorRect.new()
	visual.color = color
	visual.position = -size / 2.0
	visual.size = size
	body.add_child(visual)


func _add_label(text: String, position: Vector2, color: Color) -> void:
	var label := Label.new()
	label.text = text
	label.position = position
	label.z_index = 20
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", Color(0.03, 0.035, 0.04))
	label.add_theme_constant_override("outline_size", 4)
	add_child(label)


func _spawn_player() -> void:
	var player := PlayerScene.instantiate()
	player.position = Vector2(-520, 120)
	add_child(player)
	var camera: Camera2D = player.get_node("Camera2D")
	camera.limit_left = MAP_LEFT
	camera.limit_top = MAP_TOP
	camera.limit_right = MAP_LEFT + int(MAP_SIZE.x)
	camera.limit_bottom = MAP_TOP + int(MAP_SIZE.y)


func _spawn_npc() -> void:
	var npc: Area2D = NpcScript.new()
	npc.name = "TransitRumorFriend"
	npc.set("speaker_name", "Transit Rumor Friend")
	npc.set("dialogue_lines", [
		"I swear the MRT announcement said your name.",
		"Then every sign pointed to Exit 6, even the ones that were not signs.",
		"Maybe Ximending is just in a dramatic mood today.",
	])
	npc.position = Vector2(-15, 64)
	add_child(npc)

	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 18.0
	shape.shape = circle
	npc.add_child(shape)

	var visual := ColorRect.new()
	visual.color = Color(0.9, 0.72, 0.28)
	visual.position = Vector2(-10, -18)
	visual.size = Vector2(20, 28)
	npc.add_child(visual)

	var name_label := Label.new()
	name_label.text = "NPC"
	name_label.position = Vector2(-16, -40)
	name_label.z_index = 20
	name_label.add_theme_color_override("font_color", Color(1.0, 0.96, 0.72))
	name_label.add_theme_color_override("font_outline_color", Color(0.03, 0.035, 0.04))
	name_label.add_theme_constant_override("outline_size", 4)
	npc.add_child(name_label)
