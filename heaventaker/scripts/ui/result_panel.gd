class_name ResultPanel
extends PanelContainer

signal title_requested()

var is_ending := false

@onready var title_label: Label = $VBoxContainer/TitleLabel
@onready var body_label: Label = $VBoxContainer/BodyLabel
@onready var hint_label: Label = $VBoxContainer/HintLabel

func show_failure(message: String) -> void:
	is_ending = false

	title_label.text = "Failed"
	body_label.text = message
	hint_label.text = "Press R to retry"
	visible = true

func show_ending() -> void:
	is_ending = true

	title_label.text = "HeavenTaker"
	body_label.text = "The five heavenly trials are complete."
	hint_label.text = "Press Enter to return to title"

	visible = true

func hide_panel() -> void:
	is_ending = false
	visible = false

func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if is_ending and event.is_action_pressed("ui_accept"):
		get_viewport().set_input_as_handled()
		title_requested.emit()
