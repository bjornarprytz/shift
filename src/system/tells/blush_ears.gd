class_name BlushEarsTell
extends ModulateTell

func get_part() -> Tell.Part:
    return Tell.Part.EARS

func get_root(sus: Suspect) -> Array[Node]:
    return [sus.head.ear_l, sus.head.ear_r]

func describe() -> String:
    return "Blushing ears"