class_name SnotTell
extends ParticlesTell

func get_part() -> Tell.Part:
    return Tell.Part.NOSE

func get_root(sus: Suspect) -> Node:
    return sus.head.nose

func describe() -> String:
    return "Snotty"