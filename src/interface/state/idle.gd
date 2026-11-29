class_name Idle
extends SuspectState

func start(_sus: Suspect) -> void:
	pass

func proc(sus: Suspect, _delta: float) -> void:
	sus.head.set_focal_point(sus.get_global_mouse_position())

func end(_sus: Suspect) -> void:
	pass
