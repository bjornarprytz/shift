@abstract
class_name ParticlesTell
extends Tell

func reveal(sus: Suspect):
	var nodes = get_root(sus)
	
	for root in nodes:
		for c in root.get_children():
			if c is CPUParticles2D:
				c.emitting = true

func conceal(sus: Suspect):
	var nodes = get_root(sus)
	
	for root in nodes:
		for c in root.get_children():
			if c is CPUParticles2D:
				c.emitting = false

@abstract
func get_root(sus: Suspect) -> Array[Node]
