extends CharacterBody2D

signal interact_requested(interactable: Node)

@export var speed := 115.0
@export var walk_frames_per_second := 8.0

@onready var body_sprite: Sprite2D = $BodySprite

const DIRECTION_ROWS = {
	"down": 0,
	"left": 1,
	"right": 2,
	"up": 3,
}

var facing_direction := "down"
var animation_time := 0.0
var input_enabled := true
var nearby_interactables: Array[Area2D] = []


func _ready() -> void:
	add_to_group("player")


func _physics_process(delta: float) -> void:
	if not input_enabled:
		velocity = Vector2.ZERO
		move_and_slide()
		_update_sprite(Vector2.ZERO, delta)
		return

	var input_vector: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_vector * speed
	move_and_slide()
	_update_sprite(input_vector, delta)


func _unhandled_input(event: InputEvent) -> void:
	if not input_enabled:
		return
	if event.is_action_pressed("interact"):
		var target: Node = _get_best_interactable()
		if target != null:
			interact_requested.emit(target)
			get_viewport().set_input_as_handled()


func set_input_enabled(is_enabled: bool) -> void:
	input_enabled = is_enabled
	if not input_enabled:
		_update_sprite(Vector2.ZERO, 0.0)


func _update_sprite(input_vector: Vector2, delta: float) -> void:
	if input_vector != Vector2.ZERO:
		facing_direction = _direction_from_input(input_vector)
		animation_time += delta
	else:
		animation_time = 0.0

	var row: int = DIRECTION_ROWS[facing_direction]
	var column: int = 0
	if input_vector != Vector2.ZERO:
		column = int(animation_time * walk_frames_per_second) % 4

	body_sprite.frame = row * 4 + column


func _direction_from_input(input_vector: Vector2) -> String:
	if absf(input_vector.x) > absf(input_vector.y):
		if input_vector.x < 0.0:
			return "left"
		return "right"
	if input_vector.y < 0.0:
		return "up"
	return "down"


func _get_best_interactable() -> Node:
	nearby_interactables = nearby_interactables.filter(func(node: Area2D) -> bool:
		return is_instance_valid(node)
	)
	if nearby_interactables.is_empty():
		return null

	nearby_interactables.sort_custom(func(a: Area2D, b: Area2D) -> bool:
		return global_position.distance_squared_to(a.global_position) < global_position.distance_squared_to(b.global_position)
	)
	return nearby_interactables[0]


func _on_interaction_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("interactable") and not nearby_interactables.has(area):
		nearby_interactables.append(area)


func _on_interaction_area_area_exited(area: Area2D) -> void:
	nearby_interactables.erase(area)
