class_name TellVariations
extends Resource

@export var tells: Array[Tell] = []

func get_random(part: Tell.Part) -> Tell:
	var tells_in_part: Array[Tell] = []
	
	for t in tells:
		if t.get_part() == part:
			tells_in_part.push_back(t)
	
	assert(tells_in_part.size() > 0)
	
	return tells_in_part.pick_random()

func get_random_set(parts: Array[Tell.Part]) -> Array[Tell]:
	var tells: Array[Tell] = []
	
	for p in parts:
		tells.push_back(get_random(p))
	
	return tells

func create_random(from: int, to: int) -> Array[Tell]:
	var n_choices = randi_range(from,to)
	assert (n_choices > 0)
	
	var parts: Array[Tell.Part] = [Tell.Part.EXPRESSION] # Always include expression
	
	if (n_choices == 1):
		return get_random_set(parts)
	
	var possibilities = Tell.Part.keys()
	possibilities.shuffle()
	for n in range (n_choices-1):
		parts.push_back(n)
		
	return get_random_set(parts)
	
	
