class_name FocusUI
extends Control

@onready var tells_list: TellsList = %TellsList

signal cancel

func _input(event: InputEvent) -> void:
	if (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT):
		cancel.emit()

func hydrate(s: Suspect, guilty: Suspect):
	if (s == null):
		hide()
		return
	else:
		show()
	
	tells_list.clear()
	for t in guilty.profile.tells:
		tells_list.add_tell(t)
	
