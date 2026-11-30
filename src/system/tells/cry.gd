class_name CryTell
extends ParticlesTell

var tweens: Array[Tween] = []

func get_part() -> Tell.Part:
	return Tell.Part.EXPRESSION

func reveal(sus: Suspect):
	super.reveal(sus)

	var t1 = sus.create_tween()
	t1.tween_method(sus.head.set_lid_gap_upper, sus.head.eye_l.lid_gap_upper, 4.0, .2)

	var t2 = sus.create_tween()
	t2.tween_method(sus.head.set_lit_gap_lower, sus.head.eye_l.lid_gap_lower, 2.0, .2)

	tweens.append(t1)
	tweens.append(t2)

func get_root(sus: Suspect) -> Array[Node]:
	return [sus.head.eyes]

func describe() -> String:
	return "Cries"
