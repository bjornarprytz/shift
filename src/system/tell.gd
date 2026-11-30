@abstract
class_name Tell
extends Resource

enum Part {
	EARS,
	NOSE,
	FACE,
	CHEEKS,
	BREATHING,
	EXPRESSION,
}

@abstract
func get_part() -> Part
@abstract
func describe() -> String
@abstract
func reveal(sus: Suspect)
@abstract
func conceal(sus: Suspect)
