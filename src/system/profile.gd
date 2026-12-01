class_name Profile
extends Resource

@export var suspect_name: String

@export var appearance: Appearance

@export var tells: Array[Tell]

## Replace string[key] with string[val]
@export var speech_impediment: Dictionary[String, String] = {}


func tells_match(other: Profile) -> float:
	
	if (other.tells.size() == 0 or tells.size() == 0):
		return 0.0

	var matches: float = 0
	var total = tells.size()

	for ot in other.tells:
		for mt in tells:
			if mt.describe() == ot.describe():
				matches += 1
				break
	
	return matches / total
	

	
