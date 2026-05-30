class_name DialogueBox
extends PanelContainer

signal choice_selected(is_correct:bool)

var choices: Array = []

@onready var name_label: Label = $VBoxContainer/NameLabel
@onready var text_label: Label = $VBoxContainer/TextLabel
@onready var choice_button_a: Button = $VBoxContainer/ChoicesContainer/ChoiceButtonA
@onready var choice_button_b: Button = $VBoxContainer/ChoicesContainer/ChoiceButtonB

func _ready() -> void:
	choice_button_a.pressed.connect(_on_choice_a_pressed)
	choice_button_b.pressed.connect(_on_choice_b_pressed)

func open(character_name: String, line: String, choice_data: Array) -> void:
	name_label.text = character_name
	text_label.text = line
	choices = choice_data

	choice_button_a.text = str(choices[0].get("text", "Choice A"))
	choice_button_b.text = str(choices[1].get("text", "Choice B"))

	visible = true

func close() -> void:
	visible = false
	
func _on_choice_a_pressed() -> void:
	choose(0)

func _on_choice_b_pressed() -> void:
	choose(1)

func choose(index: int) -> void:
	var choice: Dictionary = choices[index]
	close()
	choice_selected.emit(bool(choice.get("is_correct", false)))
