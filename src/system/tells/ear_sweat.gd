class_name EarSweatTell
extends ParticlesTell

func get_part() -> Tell.Part:
    return Tell.Part.EARS

func get_root(sus: Suspect) -> Array[Node]:
    return [sus.head.ear_l, sus.head.ear_r]

func describe() -> String:
    return "Ear Sweat"