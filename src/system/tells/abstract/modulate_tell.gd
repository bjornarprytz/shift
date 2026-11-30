@abstract
class_name ModulateTell
extends Tell

var tweens: Array[Tween] = []

var _target_color: Color = Color(1, 0, 0, 1)

func reveal(sus: Suspect):
	var nodes = get_root(sus)
	
	_clear_tweens()

	for root in nodes:
		for c in root.get_children():
			var t = sus.create_tween()
			t.tween_property(c, "modulate", _target_color, 0.5)
			tweens.append(t)

func conceal(sus: Suspect):
	var nodes = get_root(sus)

	_clear_tweens()
	
	for root in nodes:
		for c in root.get_children():
			var t = sus.create_tween()
			t.tween_property(c, "modulate", Color.WHITE, 0.5)
			tweens.append(t)

func _clear_tweens():
	for tween in tweens:
		tween.kill()
	
	tweens.clear()

@abstract
func get_root(sus: Suspect) -> Array[Node]
