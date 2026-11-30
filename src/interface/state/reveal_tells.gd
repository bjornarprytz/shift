class_name RevealTellsState
extends SuspectState

func start(sus: Suspect):
	for tell in sus.profile.tells:
		tell.reveal(sus)

func proc(sus: Suspect, delta: float):
	pass

func end(sus: Suspect):
	for tell in sus.profile.tells:
		tell.conceal(sus)
