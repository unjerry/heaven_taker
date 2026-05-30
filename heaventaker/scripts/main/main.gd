class_name Main
extends Node

var player_pos: Vector2i
var player_rect: ColorRect

const CELL_SIZE := 64

@onready var level_root: Node2D = $LevelRoot

const TEST_MAP := [
	"########",
	"#P..B.A#",
	"#..##..#",
	"#......#",
	"########",
]

func _ready() -> void:
	build_test_map()

func build_test_map() -> void:
	for y in TEST_MAP.size():
		var line: String = TEST_MAP[y]
		for x in line.length():
			var symbol := line[x]
			var grid_pos := Vector2i(x, y)

			if symbol == "P":
				create_cell(grid_pos, ".")
				player_pos = grid_pos
				create_player()
			else:
				create_cell(grid_pos, symbol)

func create_player() -> void:
	player_rect = ColorRect.new()
	player_rect.size = Vector2(CELL_SIZE, CELL_SIZE)
	player_rect.color = Color.DODGER_BLUE
	player_rect.z_index = 10

	level_root.add_child(player_rect)

	update_player_position()

func update_player_position() -> void:
	player_rect.position = Vector2(
		player_pos.x * CELL_SIZE,
		player_pos.y * CELL_SIZE,
	)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_up"):
		try_move_player(Vector2i.UP)
	elif event.is_action_pressed("ui_down"):
		try_move_player(Vector2i.DOWN)
	elif event.is_action_pressed("ui_left"):
		try_move_player(Vector2i.LEFT)
	elif event.is_action_pressed("ui_right"):
		try_move_player(Vector2i.RIGHT)

func try_move_player(direction: Vector2i) -> void:
	var target_pos := player_pos + direction
	if is_out_of_bounds(target_pos):
		return
	if is_wall(target_pos):
		return
	player_pos = target_pos
	update_player_position()

func is_out_of_bounds(grid_pos: Vector2i) -> bool:
	if grid_pos.y < 0 or grid_pos.y >= TEST_MAP.size():
		return true
	
	var line: String = TEST_MAP[grid_pos.y]
	if grid_pos.x < 0 or grid_pos.x >= line.length():
		return true
	return false

func is_wall(grid_pos: Vector2i) -> bool:
	var line: String = TEST_MAP[grid_pos.y]
	return line[grid_pos.x] == "#"

func create_cell(grid_pos: Vector2i, symbol: String) -> void:
	var cell := ColorRect.new()
	cell.size = Vector2(CELL_SIZE, CELL_SIZE)
	cell.position = Vector2(grid_pos.x * CELL_SIZE, grid_pos.y * CELL_SIZE)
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
