class_name FocusUI
extends Control

@onready var tells_list: TellsList = %TellsList

signal cancel
signal convict(sus: Suspect)

var current_sus: Suspect

func _input(event: InputEvent) -> void:
	if (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT):
		cancel.emit()

func hydrate(s: Suspect, guilty: Suspect):
	current_sus = s
	if (s == null):
		hide()
		return
	else:
		show()
	
	tells_list.clear()
	for t in guilty.profile.tells:
		tells_list.add_tell(t)
	


func _on_button_pressed() -> void:
	if (current_sus == null):
		return
	convict.emit(current_sus)
