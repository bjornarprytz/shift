class_name BlushNoseTell
extends ModulateTell

func get_part() -> Tell.Part:
    return Tell.Part.NOSE

func get_root(sus: Suspect) -> Array[Node]:
    return [sus.head.nose]

func describe() -> String:
    return "Blushing nose"