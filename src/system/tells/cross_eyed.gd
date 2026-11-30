class_name CrossEyedTell
extends Tell

var tweens: Array[Tween] = []

func get_part() -> Tell.Part:
	return Tell.Part.EXPRESSION

func reveal(sus: Suspect):
	var t = sus.head.eyes.create_tween()
	t.tween_method(sus.head.set_focal_point, sus.head.focal_point, sus.head.eyes.global_position, 0.5)
	tweens.append(t)
	sus.say("O")

func conceal(sus: Suspect):
	for tween in tweens:
		tween.kill()
	tweens.clear()

func describe() -> String:
	return "Cross-eyed"
