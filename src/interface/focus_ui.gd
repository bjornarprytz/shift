class_name FocusUI
extends Control

@onready var name_tag: NameTag = %NameTag

func load(s: Suspect):
	if (s == null):
		hide()
		return
	else:
		show()

	name_tag.load(s)

signal cancel

func _input(event: InputEvent) -> void:
	if (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT):
		cancel.emit()
