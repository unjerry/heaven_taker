class_name TitleScreen
extends PanelContainer

signal start_requested()

func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed("ui_accept"):
		start_requested.emit()
