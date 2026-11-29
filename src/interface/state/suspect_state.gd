@abstract
class_name SuspectState
extends Resource

@abstract
func start(sus: Suspect)

@abstract
func proc(sus: Suspect, delta: float)

@abstract
func end(sus: Suspect)
