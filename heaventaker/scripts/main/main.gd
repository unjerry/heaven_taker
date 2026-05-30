class_name Main
extends Node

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
			create_cell(Vector2i(x, y), symbol)

func create_cell(grid_pos: Vector2i, symbol: String) -> void:
	var cell := ColorRect.new()
	cell.size = Vector2(CELL_SIZE, CELL_SIZE)
	cell.position = Vector2(grid_pos.x * CELL_SIZE, grid_pos.y * CELL_SIZE)
	cell.color = get_color_for_symbol(symbol)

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
