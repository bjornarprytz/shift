class_name BlushCheeksTell
extends ModulateTell

func get_part() -> Tell.Part:
    return Tell.Part.CHEEKS

func get_root(sus: Suspect) -> Array[Node]:
    return [sus.head.cheeks]

func describe() -> String:
    return "Blushing cheeks"