class_name Talk
extends SuspectState

var phrase: String

func _init(phrase_: String) -> void:
	phrase = phrase_

func start(_sus: Suspect) -> void:
	pass

func proc(sus: Suspect, _delta: float) -> void:
	sus.head.set_focal_point(sus.get_global_mouse_position())

func end(_sus: Suspect) -> void:
	pass
