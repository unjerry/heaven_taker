class_name Main
extends Node

var player_pos: Vector2i
var player_rect: ColorRect

var steps_left: int = 0
var is_failed: bool = false

var current_level_index: int = 0
var angel_pos: Vector2i
var is_level_complete: bool = false
@onready var dialogue_box: DialogueBox = $UIRoot/DialogueBox
@onready var title_screen: TitleScreen = $UIRoot/TitleScreen
@onready var result_panel: ResultPanel = $UIRoot/ResultPanel
var has_started: bool = false

var boxes: Dictionary = {}

const CELL_SIZE := 64

@onready var level_root: Node2D = $LevelRoot
@onready var steps_label: Label = $UIRoot/StepsLabel

const Levels := preload("res://data/levels/levels.gd")

var current_map: Array = []

var current_level_data: Dictionary = {}
var is_dialogue_open: bool = false

func _ready() -> void:
	dialogue_box.visible = false
	result_panel.hide_panel()
	title_screen.visible = true
	steps_label.visible = false
	title_screen.start_requested.connect(_on_title_start_requested)
	dialogue_box.choice_selected.connect(_on_dialogue_choice_selected)
	result_panel.title_requested.connect(_on_result_title_requested)
func _on_result_title_requested():
	result_panel.hide_panel()
	dialogue_box.visible = false
	clear_level()

	has_started = false
	is_failed = false
	is_level_complete = false
	is_dialogue_open = false
	current_level_index = 0
	steps_left = 0

	steps_label.visible = false
	title_screen.visible = true


func _on_title_start_requested() -> void:
	if has_started:
		return
	has_started = true
	title_screen.visible = false
	current_level_index = 0
	steps_label.visible = true
	result_panel.hide_panel()
	load_current_level()

func load_current_level() -> void:
	current_level_data = Levels.LEVELS[current_level_index]
	current_map = current_level_data["map"]
	steps_left = int(current_level_data["steps"])
	is_failed = false
	is_level_complete = false
	is_dialogue_open = false
	clear_level()
	build_current_map()
	update_steps_label()

func build_current_map() -> void:
	for y in current_map.size():
		var line: String = current_map[y]
		for x in line.length():
			var symbol := line[x]
			var grid_pos := Vector2i(x, y)

			if symbol == "P":
				create_cell(grid_pos, ".")
				player_pos = grid_pos
				create_player()
			elif symbol == "B":
				create_cell(grid_pos, ".")
				create_box(grid_pos)
			elif symbol == "A":
				angel_pos = grid_pos
				create_cell(grid_pos, symbol)
			else:
				create_cell(grid_pos, symbol)

func create_box(grid_pos: Vector2i) -> void:
	var box_rect := ColorRect.new()
	box_rect.size = Vector2(CELL_SIZE, CELL_SIZE)
	box_rect.color = Color.SANDY_BROWN
	box_rect.z_index = 5
	box_rect.position = grid_to_world(grid_pos)

	level_root.add_child(box_rect)
	boxes[grid_pos] = box_rect

func grid_to_world(grid_pos: Vector2i) -> Vector2:
	return Vector2(
		grid_pos.x * CELL_SIZE,
		grid_pos.y * CELL_SIZE,
	)

func create_player() -> void:
	player_rect = ColorRect.new()
	player_rect.size = Vector2(CELL_SIZE, CELL_SIZE)
	player_rect.color = Color.DODGER_BLUE
	player_rect.z_index = 10

	level_root.add_child(player_rect)

	update_player_position()

func update_player_position() -> void:
	player_rect.position = grid_to_world(player_pos)

func _unhandled_input(event: InputEvent) -> void:
	if not has_started:
		return
	if event.is_action_pressed("restart"):
		restart_level()
		return
	if event.is_action_pressed("ui_up"):
		try_move_player(Vector2i.UP)
	elif event.is_action_pressed("ui_down"):
		try_move_player(Vector2i.DOWN)
	elif event.is_action_pressed("ui_left"):
		try_move_player(Vector2i.LEFT)
	elif event.is_action_pressed("ui_right"):
		try_move_player(Vector2i.RIGHT)

func restart_level() -> void:
	if not has_started:
		return
	
	dialogue_box.visible = false
	result_panel.hide_panel()
	load_current_level()

func update_steps_label() -> void:
	if is_failed:
		steps_label.text = "Steps: 0 - Press R"
	else:
		steps_label.text = "Steps: " + str(steps_left)

func clear_level() -> void:
	for child in level_root.get_children():
		child.free()
	boxes.clear()
	player_rect = null
	player_pos = Vector2i.ZERO

func try_move_player(direction: Vector2i) -> void:
	if is_failed or is_level_complete or is_dialogue_open:
		return
	var target_pos := player_pos + direction
	if is_out_of_bounds(target_pos):
		return
	if is_wall(target_pos):
		return
	if has_box(target_pos):
		var box_target_pos := target_pos + direction
		if is_out_of_bounds(box_target_pos):
			return
		if is_wall(box_target_pos):
			return
		if has_box(box_target_pos):
			return
		move_box(target_pos, box_target_pos)
	
	player_pos = target_pos
	update_player_position()
	spend_step()
	check_level_complete()
	check_failed()

func check_failed() -> void:
	if is_level_complete:
		return
	if steps_left <= 0:
		steps_left = 0
		is_failed = true
		update_steps_label()
		result_panel.show_failure("You ran out of steps.")

func check_level_complete() -> void:
	if player_pos != angel_pos:
		return
	is_level_complete = true
	is_dialogue_open = true
	var character_name := str(current_level_data.get("character_name", "Angel"))
	var dialogue := str(current_level_data.get("dialogue", "..."))
	var choices: Array = current_level_data.get("choices", [])
	dialogue_box.open(character_name, dialogue, choices)


func _on_dialogue_choice_selected(is_correct: bool) -> void:
	if not is_dialogue_open:
		return
	is_dialogue_open = false
	if not is_correct:
		is_failed = true
		steps_left = 0
		update_steps_label()
		result_panel.show_failure("Wrong answer.")
		return

	if current_level_index + 1 >= Levels.LEVELS.size():
		steps_label.text = "Complete!"
		result_panel.show_ending()
		return

	current_level_index += 1
	load_current_level()

func spend_step() -> void:
	steps_left -= 1

	if steps_left <= 0:
		steps_left = 0
	
	update_steps_label()

func move_box(from_pos: Vector2i, to_pos: Vector2i) -> void:
	var box_rect: ColorRect = boxes[from_pos]
	boxes.erase(from_pos)
	boxes[to_pos] = box_rect
	box_rect.position = grid_to_world(to_pos)

func is_out_of_bounds(grid_pos: Vector2i) -> bool:
	if grid_pos.y < 0 or grid_pos.y >= current_map.size():
		return true
	
	var line: String = current_map[grid_pos.y]
	if grid_pos.x < 0 or grid_pos.x >= line.length():
		return true
	return false

func is_wall(grid_pos: Vector2i) -> bool:
	var line: String = current_map[grid_pos.y]
	return line[grid_pos.x] == "#"

func has_box(grid_pos: Vector2i) -> bool:
	return boxes.has(grid_pos)

func create_cell(grid_pos: Vector2i, symbol: String) -> void:
	var cell := ColorRect.new()
	cell.size = Vector2(CELL_SIZE, CELL_SIZE)
	cell.position = grid_to_world(grid_pos)
	cell.color = get_color_for_symbol(symbol)
	cell.z_index = 0

	level_root.add_child(cell)

func get_color_for_symbol(symbol: String) -> Color:
	match symbol:
		"#":
			return Color.DIM_GRAY
		".":
			return Color.LIGHT_GRAY
		"P":
			return Color.DODGER_BLUE
		"B":
			return Color.SANDY_BROWN
		"A":
			return Color.GOLD
		_:
			return Color.MAGENTA
