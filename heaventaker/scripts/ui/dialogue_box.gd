class_name DialogueBox
extends PanelContainer

signal closed()

@onready var name_label: Label = $VBoxContainer/NameLabel
@onready var text_label: Label = $VBoxContainer/TextLabel


func open(character_name: String, line: String) -> void:
	name_label.text = character_name
	text_label.text = line
	visible = true

func close() -> void:
	visible = false
	closed.emit()

func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	
	if event.is_action_pressed("ui_accept"):
		close()
