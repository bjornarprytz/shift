class_name FaceSweatTell
extends ParticlesTell

func get_part() -> Tell.Part:
	return Tell.Part.FACE

func get_root(sus: Suspect) -> Array[Node]:
	return [sus.head.head]

func describe() -> String:
	return "Sweaty forehead"
